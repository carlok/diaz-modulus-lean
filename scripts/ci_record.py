#!/usr/bin/env python3
"""Write the JSON record CI uploads with its verification results.

    python3 scripts/ci_record.py --out FILE [--job NAME] [--build-log FILE] [--result NAME=FILE]...

The record holds the exact versions the results were obtained with (commit, `lean-toolchain`,
`lean --version`, `lake --version`, every package of `lake-manifest.json` with its revision, the
pinned lean-action, the runner), the counts of a build log (warnings, `sorry` warnings, errors),
and, for each `--result NAME=FILE`, the `ok` field of that JSON file (or "absent" when the step
that writes it did not run). It never fails: it records.
"""
import argparse
import json
import os
import platform
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def run(*cmd: str) -> str | None:
    try:
        return subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, check=True).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        return None


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--job", default="")
    ap.add_argument("--build-log", type=Path)
    ap.add_argument("--result", action="append", default=[], metavar="NAME=FILE")
    args = ap.parse_args()

    manifest = json.loads((ROOT / "lake-manifest.json").read_text())
    record = {
        "job": args.job,
        "commit": os.environ.get("GITHUB_SHA") or run("git", "rev-parse", "HEAD"),
        "ref": os.environ.get("GITHUB_REF"),
        "run": {key: os.environ.get(var) for key, var in
                [("id", "GITHUB_RUN_ID"), ("attempt", "GITHUB_RUN_ATTEMPT"), ("event", "GITHUB_EVENT_NAME"),
                 ("workflow", "GITHUB_WORKFLOW"), ("repository", "GITHUB_REPOSITORY")]},
        "runner": {"os": os.environ.get("RUNNER_OS"), "arch": os.environ.get("RUNNER_ARCH"),
                   "image": os.environ.get("ImageOS"), "image_version": os.environ.get("ImageVersion"),
                   "platform": platform.platform()},
        "lean_toolchain_file": (ROOT / "lean-toolchain").read_text().strip(),
        "lean_version": run("lean", "--version"),
        "lean_githash": run("lean", "--githash"),
        "lake_version": run("lake", "--version"),
        "lean_action": os.environ.get("LEAN_ACTION"),
        "packages": [{key: pkg.get(key) for key in ("name", "type", "url", "rev", "inputRev", "scope")}
                     for pkg in manifest.get("packages", [])],
    }
    if args.build_log and args.build_log.exists():
        log = args.build_log.read_text(errors="replace")
        record["build_log"] = {
            "warnings": len(re.findall(r"^warning:", log, re.M)),
            "sorry_warnings": len(re.findall(r"declaration uses ['`]sorry['`]", log)),
            "errors": len(re.findall(r"^error:", log, re.M)),
        }
    results = {}
    for item in args.result:
        name, _, path = item.partition("=")
        file = Path(path)
        if not file.exists():
            results[name] = "absent"
            continue
        try:
            results[name] = json.loads(file.read_text()).get("ok")
        except (json.JSONDecodeError, AttributeError):
            results[name] = "unreadable"
    record["results"] = results
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(record, indent=1) + "\n")
    print(json.dumps(record, indent=1))


if __name__ == "__main__":
    main()
