#!/usr/bin/env python3
"""Reconcile the lists that name the library's results.

Four lists name results: scripts/Audit.lean (the theorems whose axioms CI audits), the blueprint
(the `\\lean{}` names of blueprint/nodes/*.toml, given or derived by scripts/gen_blueprint.py),
blueprint/lean_status.json (what the blueprint's `\\leanok` marks rest on) and, when present,
comparator.json (the statements pinned by Challenge.lean). This script checks that they agree with
each other and with the compiled environment.

Usage, from the project root:

  python3 scripts/check_ledgers.py names
      Print every name the environment audit must report on (Audit.lean, the blueprint,
      comparator.json), one per line, for the environment audit's --names; CI keeps the output in
      scripts/ledger-names.txt, which lean-proof-guard.toml names.

  python3 scripts/check_ledgers.py static [--json FILE]
      The checks that need no Lean:
      S1 every theorem in Audit.lean is a blueprint name, or is listed in
         scripts/ledger_exceptions.toml [audit_not_in_blueprint] with a reason;
      S2 every `\\lean{}` name of a root node (`root = true`) is in Audit.lean, or is listed in
         [root_not_audited] with a reason;
      S3 no exception is stale (its rule would pass without it) and every reason is non-empty;
      S4 every theorem comparator.json pins is in Audit.lean;
      S5 blueprint/lean_status.json has an entry for every blueprint name and no other;
      S6 comparator.json pins exactly the theorems stated in Challenge.lean, with no definition
         holes and the three standard axioms, and challenge.sha256 (`sha256sum` format) lists
         the SHA-256 of Challenge.lean and of every file under Challenge/, and no other file
         (so a change to a pinned statement or definition shows up as a checksum change).

  python3 scripts/check_ledgers.py check --env-audit ENV.json [--json FILE]
      The static checks, and against ENV.json (the env-audit.json of lean-proof-guard's
      environment audit: the artefact lean-proof-guard-env-audit, or `lean-proof-guard env-audit
      --json ENV.json` run locally):
      E1 the environment audit found no violation;
      E2 every blueprint name exists in the compiled environment (not just in a regex index);
      E3 every Audit.lean, blueprint and comparator.json name depends on propext,
         Classical.choice and Quot.sound only;
      E4 blueprint/lean_status.json says what the environment says: "proved" for a name that
         exists and uses only those axioms, "stated" for one that exists and uses another
         (sorryAx, say), "missing" for one that does not exist.

  python3 scripts/check_ledgers.py write-status --env-audit ENV.json
      Rewrite blueprint/lean_status.json from ENV.json. Then run scripts/gen_blueprint.py,
      which marks a statement `\\leanok` when its declarations exist and a proof `\\leanok` when
      they are "proved".

Exit status 0 when every check passes, 1 otherwise.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import gen_blueprint  # noqa: E402  (the blueprint's own reading of the node files)

AUDIT = ROOT / "scripts" / "Audit.lean"
EXCEPTIONS = ROOT / "scripts" / "ledger_exceptions.toml"
COMPARATOR = ROOT / "comparator.json"
CHALLENGE = ROOT / "Challenge.lean"
CHALLENGE_SHA = ROOT / "challenge.sha256"
STATUS = gen_blueprint.LEAN_STATUS
STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def audit_names() -> list[str]:
    return [line.split()[2] for line in AUDIT.read_text(encoding="utf-8").splitlines()
            if line.startswith("#print axioms ")]


def blueprint_names() -> tuple[set[str], set[str]]:
    """All `\\lean{}` names of the blueprint, and those of its root nodes."""
    _, nodes, _, _, _, _ = gen_blueprint.build(False)
    names, roots = set(), set()
    for node in nodes.values():
        names |= set(node.lean)
        if node.root:
            roots |= set(node.lean)
    return names, roots


def pinned_names() -> list[str]:
    if not COMPARATOR.exists():
        return []
    return list(json.loads(COMPARATOR.read_text(encoding="utf-8"))["theorem_names"])


def challenge_theorems() -> list[str]:
    """The fully qualified names of the theorems stated in Challenge.lean (top-level namespaces)."""
    if not CHALLENGE.exists():
        return []
    names, namespace = [], None
    for line in CHALLENGE.read_text(encoding="utf-8").splitlines():
        if match := re.match(r"namespace (\S+)\s*$", line):
            namespace = match.group(1)
        elif re.match(r"end \S+\s*$", line):
            namespace = None
        elif match := re.match(r"theorem (\S+)", line):
            names.append(f"{namespace}.{match.group(1)}" if namespace else match.group(1))
    return names


def challenge_files() -> list[Path]:
    """Challenge.lean and the definition files under Challenge/."""
    files = [CHALLENGE] if CHALLENGE.exists() else []
    return files + sorted((ROOT / "Challenge").rglob("*.lean"))


def challenge_digests() -> dict[str, str]:
    return {path.relative_to(ROOT).as_posix(): hashlib.sha256(path.read_bytes()).hexdigest()
            for path in challenge_files()}


def static_checks(results: dict) -> list[str]:
    failures: list[str] = []
    audit = audit_names()
    audit_set = set(audit)
    blueprint, roots = blueprint_names()
    exceptions = tomllib.loads(EXCEPTIONS.read_text(encoding="utf-8"))
    not_in_blueprint = exceptions.get("audit_not_in_blueprint", {})
    not_audited = exceptions.get("root_not_audited", {})

    duplicates = sorted({n for n in audit if audit.count(n) > 1})
    for name in duplicates:
        failures.append(f"Audit.lean: {name} is listed twice")

    # S1
    for name in sorted(audit_set - blueprint - set(not_in_blueprint)):
        failures.append(f"S1 {name}: audited in Audit.lean but not a blueprint node; "
                        "add a node, or an entry with a reason to [audit_not_in_blueprint]")
    # S2
    for name in sorted(roots - audit_set - set(not_audited)):
        failures.append(f"S2 {name}: blueprint root with no `#print axioms` line in Audit.lean; "
                        "add one, or an entry with a reason to [root_not_audited]")
    # S3
    for name, reason in not_in_blueprint.items():
        if name not in audit_set or name in blueprint:
            failures.append(f"S3 [audit_not_in_blueprint] {name}: stale exception, remove it")
        if not str(reason).strip():
            failures.append(f"S3 [audit_not_in_blueprint] {name}: no reason given")
    for name, reason in not_audited.items():
        if name not in roots or name in audit_set:
            failures.append(f"S3 [root_not_audited] {name}: stale exception, remove it")
        if not str(reason).strip():
            failures.append(f"S3 [root_not_audited] {name}: no reason given")
    # S4
    pinned = pinned_names()
    for name in pinned:
        if name not in audit_set:
            failures.append(f"S4 {name}: pinned by comparator.json but not audited in Audit.lean")
    # S5
    status = gen_blueprint.load_lean_status()
    for name in sorted(blueprint - set(status)):
        failures.append(f"S5 {name}: blueprint name with no entry in {STATUS.relative_to(ROOT)}; "
                        "run the environment audit and `check_ledgers.py write-status`")
    for name in sorted(set(status) - blueprint):
        failures.append(f"S5 {name}: entry in {STATUS.relative_to(ROOT)} for a name that is no "
                        "longer in the blueprint; run `check_ledgers.py write-status`")

    # S6
    if CHALLENGE.exists() or COMPARATOR.exists():
        config = json.loads(COMPARATOR.read_text(encoding="utf-8")) if COMPARATOR.exists() else {}
        stated = challenge_theorems()
        if sorted(stated) != sorted(pinned):
            failures.append("S6 comparator.json theorem_names differ from the theorems of "
                            f"Challenge.lean: only in Challenge {sorted(set(stated) - set(pinned))}, "
                            f"only in comparator.json {sorted(set(pinned) - set(stated))}")
        if config.get("definition_names"):
            failures.append("S6 comparator.json: definition_names must stay empty (the pinned "
                            "definitions are compared in full, not as holes)")
        if sorted(config.get("permitted_axioms", [])) != sorted(STANDARD):
            failures.append(f"S6 comparator.json: permitted_axioms must be {sorted(STANDARD)}")
        actual = challenge_digests()
        recorded = {}
        if CHALLENGE_SHA.exists():
            for line in CHALLENGE_SHA.read_text(encoding="utf-8").splitlines():
                if line.strip() and not line.startswith("#"):
                    digest, path = line.split(maxsplit=1)
                    recorded[path.lstrip("*")] = digest
        for path in sorted(set(actual) | set(recorded)):
            if actual.get(path) != recorded.get(path):
                failures.append(f"S6 {path}: {CHALLENGE_SHA.name} records {recorded.get(path)}, the "
                                f"file hashes to {actual.get(path)}; a change to the pinned statements "
                                "must update the checksum in the same commit, for review "
                                "(`sha256sum Challenge.lean Challenge/*.lean > challenge.sha256`)")
        results["challenge_sha256"] = actual

    results.update({
        "audit_names": len(audit_set),
        "blueprint_names": len(blueprint),
        "blueprint_root_names": len(roots),
        "pinned_names": len(pinned),
        "exceptions": {"audit_not_in_blueprint": len(not_in_blueprint),
                       "root_not_audited": len(not_audited)},
        "blueprint_status": {s: sum(1 for v in status.values() if v == s)
                             for s in ("proved", "stated", "missing")},
    })
    return failures


def status_of(entry: dict | None) -> str:
    if not entry or not entry.get("exists"):
        return "missing"
    return "proved" if set(entry.get("axioms", [])) <= STANDARD else "stated"


def env_checks(env: dict, results: dict) -> list[str]:
    failures: list[str] = []
    reports: dict = env.get("names", {})
    # E1
    if not env.get("ok"):
        failures.append(f"E1 the environment audit reports {len(env.get('violations', []))} "
                        "violations (see its JSON)")
    blueprint, _ = blueprint_names()
    audit = set(audit_names())
    pinned = set(pinned_names())
    # E2, E3
    for name in sorted(blueprint | audit | pinned):
        entry = reports.get(name)
        if entry is None:
            failures.append(f"E2 {name}: the environment audit was not asked about it "
                            "(run it with the output of `check_ledgers.py names`)")
        elif not entry.get("exists"):
            failures.append(f"E2 {name}: no such declaration in the compiled environment")
        elif not set(entry.get("axioms", [])) <= STANDARD:
            extra = sorted(set(entry["axioms"]) - STANDARD)
            failures.append(f"E3 {name}: depends on {extra}")
    # E4
    status = gen_blueprint.load_lean_status()
    for name in sorted(blueprint):
        want = status_of(reports.get(name))
        have = status.get(name)
        if have != want:
            failures.append(f"E4 {name}: lean_status.json says {have!r}, the environment says "
                            f"{want!r}; run `check_ledgers.py write-status`")
    results.update({
        "env_audit_ok": bool(env.get("ok")),
        "env_audit_lean_version": env.get("lean_version"),
        "axioms": {name: reports.get(name, {}).get("axioms")
                   for name in sorted(audit | pinned)},
    })
    return failures


def write_status(env: dict) -> None:
    blueprint, _ = blueprint_names()
    reports = env.get("names", {})
    declarations = {name: status_of(reports.get(name)) for name in sorted(blueprint)}
    gen_blueprint.save_lean_status(declarations)
    counts = {s: sum(1 for v in declarations.values() if v == s) for s in ("proved", "stated", "missing")}
    print(f"wrote {STATUS.relative_to(ROOT)}: {counts}")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("command", choices=["names", "static", "check", "write-status"])
    ap.add_argument("--env-audit", type=Path, help="env-audit.json written by lean-proof-guard env-audit --json")
    ap.add_argument("--json", type=Path, help="write the results here")
    args = ap.parse_args()

    if args.command == "names":
        blueprint, _ = blueprint_names()
        for name in sorted(set(audit_names()) | blueprint | set(pinned_names())):
            print(name)
        return 0

    env = None
    if args.command in ("check", "write-status"):
        if args.env_audit is None:
            ap.error(f"{args.command} needs --env-audit")
        env = json.loads(args.env_audit.read_text(encoding="utf-8"))
    if args.command == "write-status":
        write_status(env)
        return 0

    results: dict = {"tool": "scripts/check_ledgers.py", "command": args.command}
    failures = static_checks(results)
    if env is not None:
        failures += env_checks(env, results)
    results["failures"] = failures
    results["ok"] = not failures
    if args.json:
        args.json.write_text(json.dumps(results, indent=1, sort_keys=True) + "\n", encoding="utf-8")
    for failure in failures:
        print(f"::error::{failure}")
    print(f"ledgers ({args.command}): {results['audit_names']} audited, "
          f"{results['blueprint_names']} blueprint names ({results['blueprint_root_names']} of roots), "
          f"{results['pinned_names']} pinned; {len(failures)} failures")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
