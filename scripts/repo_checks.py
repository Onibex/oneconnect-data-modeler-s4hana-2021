#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com — see LICENSE.

"""Repository checks for links, English/Spanish parity and content hygiene.

    python scripts/repo_checks.py              run every check
    python scripts/repo_checks.py links        relative links resolve
    python scripts/repo_checks.py parity       docs/en and docs/es match
    python scripts/repo_checks.py content      no environment data, no stray files

Every check reads the files tracked by git, so run it from a clone. Exit code 0
when every check passes, 1 when any finding is reported, 2 when the repository
cannot be read.

links
    Every Markdown link and image in a tracked `.md` file, and every link in
    `llms.txt`, that points into this repository resolves to a tracked file or
    folder. Relative paths are resolved from the file that holds the link;
    absolute links to this repository on github.com are resolved from the root.
    Fragments (`#...`) are not checked. `llms.txt` uses absolute links only,
    because it is read outside the repository.

parity
    `docs/en/` and `docs/es/` hold the same files. Each pair of pages has the
    same number of headings, the same number of table rows and the same set of
    link targets, leaving out the link that switches language.

content
    No file carries data of a particular SAP landscape: transport request
    numbers, IPv4 addresses, host names of private networks, comparisons of the
    system ID, client or user name with a literal, or e-mail addresses outside
    the Onibex domain. No archive, environment file, cache or temporary file is tracked.
    These are patterns, not names: they need no private list.
"""

from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote

REPO = Path(__file__).resolve().parent.parent
REPO_URL = "https://github.com/Onibex/oneconnect-data-modeler-s4hana-2021"

LINK = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
HEADING = re.compile(r"^#{1,6}\s")
FENCE = re.compile(r"^\s*(```|~~~)")
# The language switch at the top of each page points at the same page in the
# other language; it is the one link the two versions do not share.
LANGUAGE_SWITCH = re.compile(r"(^|/)(en|es)/")

TEXT_SUFFIXES = {
    ".abap", ".xml", ".md", ".txt", ".py", ".yml", ".yaml", ".toml", ".json",
    ".cff", ".svg", ".asddls", ".asbdef", ".asdcls", ".asddlxs", ".srvdsrv",
}
TEXT_NAMES = {
    "LICENSE", "NOTICE", ".gitattributes", ".gitignore", ".gitleaksignore",
}

CONTENT_PATTERNS = [
    ("transport request number", re.compile(r"\b[A-Z][A-Z0-9]{2}K9\d{5}\b")),
    ("IPv4 address", re.compile(
        r"(?<![\d.])(?:(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\.){3}(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)(?![\d.])")),
    ("private network host name", re.compile(r"\b[a-z0-9-]+(?:\.[a-z0-9-]+)*\.(?:local|lan|corp|internal|intranet)\b", re.I)),
    ("system ID, client or user compared with a literal", re.compile(
        r"\bsy-(?:sysid|mandt|uname)\s*(?:=|<>|eq|ne)\s*'", re.I)),
    ("e-mail address outside the Onibex domain", re.compile(
        r"\b[A-Za-z0-9._%+-]+@(?!onibex\.com\b)(?!example\.(?:com|org|net)\b)[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}\b")),
]
FORBIDDEN_FILES = [
    ("archive", re.compile(r"\.(zip|rar|7z|tar|gz|tgz|sar|car)$", re.I)),
    ("environment file", re.compile(r"(^|/)\.env(\.|$)", re.I)),
    ("cache or temporary file", re.compile(r"(^|/)(__pycache__|node_modules)/|\.(pyc|tmp|bak|swp)$|~$", re.I)),
]


def tracked() -> list[str]:
    try:
        out = subprocess.run(
            ["git", "-C", str(REPO), "ls-files", "-z"],
            check=True, capture_output=True,
        ).stdout
    except (OSError, subprocess.CalledProcessError) as exc:
        print(f"cannot list the tracked files: {exc}")
        sys.exit(2)
    files = [f for f in out.decode("utf-8").split("\0") if f]
    if not files:
        print("no tracked files: run this from a clone of the repository")
        sys.exit(2)
    return files


def read_text(rel: str) -> list[str] | None:
    try:
        return (REPO / rel).read_text(encoding="utf-8-sig").split("\n")
    except (UnicodeDecodeError, OSError):
        return None


def links_of(lines: list[str]):
    """(line number, target) for every link outside fenced code blocks."""
    in_code = False
    for n, line in enumerate(lines, 1):
        if FENCE.match(line):
            in_code = not in_code
            continue
        if in_code:
            continue
        for m in LINK.finditer(line):
            yield n, m.group(1)


def check_links(files: list[str]) -> list[str]:
    known = set(files)
    folders = {str(Path(f).parent.as_posix()) for f in files}
    for f in files:
        p = Path(f).parent
        while p.as_posix() not in ("", "."):
            folders.add(p.as_posix())
            p = p.parent
    findings = []

    def exists(rel: str) -> bool:
        rel = rel.rstrip("/")
        return rel in known or rel in folders or rel == ""

    for rel in files:
        if not (rel.endswith(".md") or rel == "llms.txt"):
            continue
        lines = read_text(rel)
        if lines is None:
            findings.append(f"{rel}: cannot be read as UTF-8")
            continue
        for n, target in links_of(lines):
            path = unquote(target.split("#", 1)[0].split("?", 1)[0])
            for prefix in (REPO_URL + "/blob/main/", REPO_URL + "/tree/main/", REPO_URL + "/raw/main/"):
                if path.startswith(prefix):
                    if not exists(path[len(prefix):]):
                        findings.append(f"{rel}:{n}: {target} does not exist in the repository")
                    break
            else:
                if path == REPO_URL or re.match(r"^[a-z][a-z0-9+.-]*:", path, re.I) or path == "":
                    continue
                if rel == "llms.txt":
                    findings.append(f"{rel}:{n}: {target} is relative; llms.txt uses absolute links")
                    continue
                if path.startswith("/"):
                    resolved = path.lstrip("/")
                else:
                    parts = []
                    for part in (Path(rel).parent / path).as_posix().split("/"):
                        if part in ("", "."):
                            continue
                        if part == "..":
                            if not parts:
                                parts = None
                                break
                            parts.pop()
                        else:
                            parts.append(part)
                    if parts is None:
                        findings.append(f"{rel}:{n}: {target} points outside the repository")
                        continue
                    resolved = "/".join(parts)
                if not exists(resolved):
                    findings.append(f"{rel}:{n}: {target} does not exist")
    return findings


def page_shape(lines: list[str]) -> tuple[int, int, frozenset[str]]:
    headings = rows = 0
    in_code = False
    for line in lines:
        if FENCE.match(line):
            in_code = not in_code
            continue
        if in_code:
            continue
        if HEADING.match(line):
            headings += 1
        if line.startswith("|"):
            rows += 1
    targets = frozenset(
        t.split("#", 1)[0] for _, t in links_of(lines) if not LANGUAGE_SWITCH.search(t.split("#", 1)[0])
    )
    return headings, rows, targets


def check_parity(files: list[str]) -> list[str]:
    en = {f[len("docs/en/"):] for f in files if f.startswith("docs/en/")}
    es = {f[len("docs/es/"):] for f in files if f.startswith("docs/es/")}
    findings = []
    if not en and not es:
        return ["docs/en and docs/es hold no files"]
    for name in sorted(en - es):
        findings.append(f"docs/en/{name}: no Spanish counterpart in docs/es/")
    for name in sorted(es - en):
        findings.append(f"docs/es/{name}: no English counterpart in docs/en/")
    for name in sorted(en & es):
        if not name.endswith(".md"):
            continue
        a, b = read_text("docs/en/" + name), read_text("docs/es/" + name)
        if a is None or b is None:
            findings.append(f"{name}: cannot be read as UTF-8")
            continue
        (ha, ra, ta), (hb, rb, tb) = page_shape(a), page_shape(b)
        if ha != hb:
            findings.append(f"{name}: {ha} headings in English, {hb} in Spanish")
        if ra != rb:
            findings.append(f"{name}: {ra} table rows in English, {rb} in Spanish")
        if ta != tb:
            only_en, only_es = sorted(ta - tb)[:3], sorted(tb - ta)[:3]
            findings.append(f"{name}: different link targets (English only: {only_en}; Spanish only: {only_es})")
    return findings


def check_content(files: list[str]) -> list[str]:
    findings = []
    for rel in files:
        for label, rx in FORBIDDEN_FILES:
            if rx.search(rel):
                findings.append(f"{rel}: {label} tracked in the repository")
        path = Path(rel)
        if path.suffix.lower() not in TEXT_SUFFIXES and path.name not in TEXT_NAMES:
            continue
        lines = read_text(rel)
        if lines is None:
            findings.append(f"{rel}: cannot be read as UTF-8")
            continue
        for n, line in enumerate(lines, 1):
            for label, rx in CONTENT_PATTERNS:
                m = rx.search(line)
                if m:
                    findings.append(f"{rel}:{n}: {label}")
    return findings


CHECKS = {"links": check_links, "parity": check_parity, "content": check_content}


def main(argv: list[str]) -> int:
    names = argv or list(CHECKS)
    unknown = [n for n in names if n not in CHECKS]
    if unknown:
        print(f"unknown check(s): {', '.join(unknown)}; choose from {', '.join(CHECKS)}")
        return 2
    files = tracked()
    failed = False
    for name in names:
        findings = CHECKS[name](files)
        if findings:
            failed = True
            print(f"{name}: {len(findings)} finding(s)")
            for line in findings:
                print(f"  {line}")
        else:
            print(f"{name}: OK")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
