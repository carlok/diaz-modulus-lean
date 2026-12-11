#!/usr/bin/env python3
"""Check that scripts/EnvAudit.lean can fail: run it on a module built to be rejected.

Compiles scripts/env_audit_test/EnvAuditNeg.lean on its own, with the project's toolchain and
nothing but `Init`, into a temporary directory, runs the audit on it, and fails unless the audit
exits with status 1 and reports exactly the expected violations: an axiom, `sorry`, a user axiom,
`native_decide`, `unsafe`, `partial`, `implemented_by`, `extern`, and nothing about the
structurally recursive `structRec` or the clean theorem.

Run it from the project root: `python3 scripts/test_env_audit.py`.
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "scripts" / "env_audit_test" / "EnvAuditNeg.lean"
AUDIT = ROOT / "scripts" / "EnvAudit.lean"
NATIVE = "<native_decide axiom>"

EXPECTED = {
    ("EnvAuditNeg.userAxiom", "is an axiom"),
    ("EnvAuditNeg.usesSorry", "uses sorryAx"),
    ("EnvAuditNeg.usesUserAxiom", "uses the axiom EnvAuditNeg.userAxiom"),
    ("EnvAuditNeg.usesNativeDecide", f"uses the axiom {NATIVE}"),
    (NATIVE, "is an axiom"),
    ("EnvAuditNeg.unsafeDef", "is unsafe"),
    ("EnvAuditNeg.partialDef", "is opaque"),
    ("EnvAuditNeg.implementedByDef", "is implemented_by EnvAuditNeg.unsafeDef"),
    ("EnvAuditNeg.externDef", "is opaque"),
    ("EnvAuditNeg.externDef", "is extern"),
    ("sorryAx", "non-standard axiom reachable from the audited modules"),
    ("EnvAuditNeg.userAxiom", "non-standard axiom reachable from the audited modules"),
    (NATIVE, "non-standard axiom reachable from the audited modules"),
}


def normalise(text: str) -> str:
    return " ".join(NATIVE if "native_decide" in word else word for word in text.split(" "))


def main() -> int:
    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = Path(tmp)
        shutil.copy(SOURCE, tmp_path / SOURCE.name)
        compiled = subprocess.run(
            ["lean", "-R", tmp, "-o", str(tmp_path / "EnvAuditNeg.olean"), str(tmp_path / SOURCE.name)],
            cwd=ROOT, capture_output=True, text=True)
        if compiled.returncode != 0:
            print(compiled.stdout + compiled.stderr)
            print("::error::test_env_audit: the test module does not compile")
            return 1
        report = tmp_path / "report.json"
        env = dict(os.environ, LEAN_PATH=tmp)
        audited = subprocess.run(
            ["lean", "--run", str(AUDIT), "--root", "EnvAuditNeg", "--json", str(report)],
            cwd=ROOT, env=env, capture_output=True, text=True)
        print(audited.stdout + audited.stderr, end="")
        if audited.returncode != 1:
            print(f"::error::test_env_audit: the audit exited with {audited.returncode}, not 1")
            return 1
        data = json.loads(report.read_text())
    found = {(normalise(v["declaration"]), normalise(v["problem"])) for v in data["violations"]}
    failed = False
    for item in sorted(EXPECTED - found):
        print(f"::error::test_env_audit: not reported: {item}")
        failed = True
    for item in sorted(found - EXPECTED):
        print(f"::error::test_env_audit: reported but not expected: {item}")
        failed = True
    if "EnvAuditNeg.structRec._unsafe_rec" not in data["compiler_unsafe_rec_auxiliaries"]:
        print("::error::test_env_audit: structRec._unsafe_rec not seen as a compiler auxiliary")
        failed = True
    if not failed:
        print(f"test_env_audit: all {len(EXPECTED)} planted violations reported, nothing else")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
