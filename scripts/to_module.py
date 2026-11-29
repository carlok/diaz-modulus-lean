#!/usr/bin/env python3
"""Convert library files to the Lean module system, by a fixed rule.

    python3 scripts/to_module.py                 # convert Diaz.lean, Diaz/*.lean, Diaz/Mirror.lean in place
    python3 scripts/to_module.py FILE...         # convert the named files in place
    python3 scripts/to_module.py --check REV     # undo the edits and compare with the files at git revision REV

The rule, per file (the rule of the INF3 memo, sections 2.4 and 8.1):

  1. after the leading plain comment, insert `module` and a blank line;
  2. rewrite every `import X` of the header as `public import X` (the order is kept);
  3. after the last import, insert a blank line and `@[expose] public section` if the file declares a
     `def`, `abbrev`, `instance`, `structure`, `class` or `inductive` (private ones included) or has an
     `attribute [instance]`, else `public section`; comments are ignored when deciding.

Nothing else is edited. A file that already starts with `module` is left alone, so the script is
idempotent. `Diaz/Mirror/*.lean` are not converted here: the porter writes them as modules, by the same
rule (`prove2me/bin/port_mirror.v2.py`); `--check` reads them too.

`--check REV` undoes the three edits of every file it is given (default: the files above and
`Diaz/Mirror/*.lean`) and compares the result byte for byte with the file at REV, and converts the file
at REV and compares it with the current file. Exit status 1 if any file differs either way.
"""
import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

DEFS = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+)?(?:private\s+|protected\s+)?(?:noncomputable\s+)?"
    r"(?:def|abbrev|instance|structure|class|inductive)\s"
    r"|attribute\s*\[(?:local\s+|scoped\s+)?instance", re.M)
EXPOSE, PLAIN = "@[expose] public section", "public section"


def strip_comments(text):
    text = re.sub(r"/-.*?-/", "", text, flags=re.S)
    return re.sub(r"--[^\n]*", "", text)


def section_for(text):
    return EXPOSE if DEFS.search(strip_comments(text)) else PLAIN


def header_end(text):
    """Index just after the leading whitespace and plain comments (a doc comment ends the scan)."""
    i = 0
    while i < len(text):
        if text[i] in " \r\n":
            i += 1
        elif text.startswith("--", i):
            j = text.find("\n", i)
            i = len(text) if j < 0 else j + 1
        elif text.startswith("/-", i) and not text.startswith(("/--", "/-!"), i):
            depth, i = 1, i + 2
            while depth and i < len(text):
                if text.startswith("/-", i):
                    depth += 1
                    i += 2
                elif text.startswith("-/", i):
                    depth -= 1
                    i += 2
                else:
                    i += 1
        else:
            break
    return i


def is_module(text):
    k = header_end(text)
    return re.match(r"module(?![\w'.])", text[k:]) is not None


def convert(text):
    """The module form of a non-module file (a module file is returned unchanged)."""
    if is_module(text):
        return text
    k = header_end(text)
    head, lines = text[:k], text[k:].split("\n")
    last = -1
    for n, line in enumerate(lines):
        if line.startswith("import "):
            last = n
        elif line.strip():
            break
    new = [("public " + l) if n <= last and l.startswith("import ") else l for n, l in enumerate(lines)]
    new.insert(last + 1, "\n" + section_for(text))
    return head + "module\n\n" + "\n".join(new)


def unconvert(text):
    """Undo exactly the three edits of `convert`; None if the file is not in that form."""
    k = header_end(text)
    rest = text[k:]
    if not rest.startswith("module\n\n"):
        return None
    lines = rest[len("module\n\n"):].split("\n")
    last = -1
    for n, line in enumerate(lines):
        if line.startswith("public import "):
            last = n
        elif line.strip():
            break
    if last + 2 >= len(lines) or lines[last + 1] != "" or lines[last + 2] not in (EXPOSE, PLAIN):
        return None
    del lines[last + 1:last + 3]
    old = [l[len("public "):] if n <= last and l.startswith("public import ") else l for n, l in enumerate(lines)]
    return text[:k] + "\n".join(old)


def default_files(with_mirror):
    files = [ROOT / "Diaz.lean", ROOT / "Diaz" / "Mirror.lean"]
    files += sorted(p for p in (ROOT / "Diaz").glob("*.lean") if p.name != "Mirror.lean")
    if with_mirror:
        files += sorted((ROOT / "Diaz" / "Mirror").glob("*.lean"))
    return files


def at_rev(rev, path):
    rel = path.resolve().relative_to(ROOT).as_posix()
    r = subprocess.run(["git", "show", f"{rev}:{rel}"], cwd=ROOT, capture_output=True)
    return r.stdout.decode("utf-8") if r.returncode == 0 else None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("files", nargs="*", type=Path)
    ap.add_argument("--check", metavar="REV", help="undo the edits and compare with the files at git revision REV")
    a = ap.parse_args()
    files = [p if p.is_absolute() else Path.cwd() / p for p in a.files] or default_files(bool(a.check))

    if a.check:
        bad, kinds = [], {EXPOSE: 0, PLAIN: 0}
        for p in files:
            rel = p.resolve().relative_to(ROOT).as_posix()
            cur, old = p.read_text(encoding="utf-8"), at_rev(a.check, p)
            back = unconvert(cur)
            if old is None:
                bad.append(f"{rel}: not in {a.check}")
            elif back is None:
                bad.append(f"{rel}: not in the module form this script writes")
            elif back != old:
                bad.append(f"{rel}: differs from {a.check} beyond the three edits")
            elif convert(old) != cur:
                bad.append(f"{rel}: the rule applied to {a.check} gives another section line")
            else:
                kinds[section_for(old)] += 1
        print(f"check against {a.check}: {len(files) - len(bad)} of {len(files)} files are exactly the three edits "
              f"({kinds[EXPOSE]} `{EXPOSE}`, {kinds[PLAIN]} `{PLAIN}`)")
        for b in bad:
            print("  " + b)
        return 1 if bad else 0

    done = {EXPOSE: 0, PLAIN: 0}
    kept = 0
    for p in files:
        text = p.read_text(encoding="utf-8")
        new = convert(text)
        if new == text:
            kept += 1
            continue
        p.write_text(new, encoding="utf-8")
        done[section_for(text)] += 1
    print(f"converted {done[EXPOSE] + done[PLAIN]} files ({done[EXPOSE]} `{EXPOSE}`, {done[PLAIN]} `{PLAIN}`); "
          f"{kept} already modules, left alone")
    return 0


if __name__ == "__main__":
    sys.exit(main())
