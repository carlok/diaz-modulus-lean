#!/usr/bin/env bash
set -euo pipefail

# Judge Solution.lean against Challenge.lean (the pinned headline statements) with the
# `lake comparator` of this project's own toolchain, in its bubblewrap sandbox, as the -palomar
# repositories and Palomar do: each theorem named in comparator.json must have the pinned
# statement, every definition the statements reach must be the pinned one, the proofs may use
# propext, Quot.sound and Classical.choice only, and Lean's kernel and the bundled independent
# kernels (nanoda, con-ron) must accept the export.
#
#   scripts/verify-comparator.sh [RESULT.json]
#
# Writes a JSON verdict to RESULT.json when given. Mathlib's cache must already be in place
# (CI fetches it with lean-action); this script fetches nothing.
repository_root=$(cd "$(dirname "$0")/.." && pwd)
cd "$repository_root"
result=${1:-}

for required_command in bwrap lake lean python3; do
  if ! command -v "$required_command" >/dev/null 2>&1; then
    echo "error: $required_command is required to run lake comparator" >&2
    exit 2
  fi
done

toolchain=$(tr -d '[:space:]' < lean-toolchain)
prefix=$(lean --print-prefix)
for tool in lake leanexport leanchecker nanoda_bin con-ron; do
  if [ ! -x "$prefix/bin/$tool" ]; then
    echo "error: toolchain $toolchain does not bundle $tool (lake comparator needs v4.35.0 or later)" >&2
    exit 2
  fi
done

# comparator.json keeps `enable_nanoda`, the form Palomar accepts; the judged copy names the
# bundled kernels explicitly, as Palomar registers them itself.
config=$(mktemp "${TMPDIR:-/tmp}/diaz-comparator.XXXXXX")
log=$(mktemp "${TMPDIR:-/tmp}/diaz-comparator-log.XXXXXX")
trap 'rm -f "$config" "$log"' EXIT
python3 - comparator.json "$config" "$prefix" <<'PY'
import json
import pathlib
import sys

source, destination, prefix = sys.argv[1:]
config = json.loads(pathlib.Path(source).read_text(encoding="utf-8"))
if "external_kernels" in config:
    sys.exit(f"error: {source}: external_kernels is not a submitter field; Palomar rejects it")
config.pop("enable_nanoda", None)
config["external_kernels"] = {
    "nanoda": [f"{prefix}/bin/nanoda_bin"],
    "con-ron": [f"{prefix}/bin/con-ron"],
}
pathlib.Path(destination).write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")
PY

start=$(date +%s)
set +e
lake comparator --config "$config" 2>&1 | tee "$log"
status=${PIPESTATUS[0]}
set -e

if [ -n "$result" ]; then
  mkdir -p "$(dirname "$result")"
  cp "$log" "${result%.json}.log"
  python3 - "$status" "$(( $(date +%s) - start ))" comparator.json "$log" "$result" <<'PY'
import hashlib
import json
import pathlib
import sys

status, seconds, config, log, result = sys.argv[1:]
lines = pathlib.Path(log).read_text(errors="replace").splitlines()
record = {
    "tool": "lake comparator",
    "exit_status": int(status),
    "seconds": int(seconds),
    "ok": status == "0" and "Your solution is okay!" in lines,
    "challenge_sha256": {path.as_posix(): hashlib.sha256(path.read_bytes()).hexdigest()
                         for path in [pathlib.Path("Challenge.lean"),
                                      *sorted(pathlib.Path("Challenge").rglob("*.lean"))]},
    "theorem_names": json.loads(pathlib.Path(config).read_text())["theorem_names"],
    "external_kernels": ["nanoda", "con-ron"],
    "last_lines": [line for line in lines if "sorry" not in line][-40:],
}
pathlib.Path(result).write_text(json.dumps(record, indent=1) + "\n")
PY
fi
exit "$status"
