#!/usr/bin/env python3
# SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
# Copyright (c) 2026 Onibex, LLC. All rights reserved.
#
# Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
# Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
# Commercial licenses: contact@onibex.com — see LICENSE.

"""Verify that the abapGit XML files carry no SAP documentation or extra translations.

    python scripts/xml_provenance.py            check every tracked XML under abap/
    python scripts/xml_provenance.py FILE ...   check only these files

abapGit stores the long-text documentation of function modules in the XML of
the function group (`<LONGTEXTS_...>` blocks), where the license header check
does not look. SAP's template documentation lands there when a module is
created from an SAP sample, and SAP's translations land in the translation
blocks when an object is copied from an SAP original. The product ships its
texts in English and Spanish only, so this check fails (exit 1) when an XML file:
  - includes SAP documentation (`INCLUDE ... OBJECT DOKU`),
  - has a text in a language other than English (E) or Spanish (S) inside a
    translation block (`<I18N_TPOOL>`, `<I18N_LANGS>`, `<I18N_LINES>`, `<T100T>`,
    `<..._TEXTS>`) or a long-text block (`<LONGTEXTS_...>`),
  - cannot be read as UTF-8,
or when an explicit path does not exist or no XML file was checked.
"""

from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

DOKU_INCLUDE = re.compile(r"\bOBJECT\s+DOKU\b", re.IGNORECASE)
BLOCK_OPEN = re.compile(r"<(LONGTEXTS_[^>\s/]+|I18N_TPOOL|I18N_LANGS|I18N_LINES|T100T|[A-Z0-9_]+_TEXTS)>")
LANGUAGE = re.compile(r"<(LANGU|LANGUAGE|SPRSL|SPRAS|DDLANGUAGE|TDSPRAS)>([^<]*)</\1>")
KEPT_LANGUAGES = {"E", "S"}


def tracked_xml() -> list[Path]:
    try:
        out = subprocess.run(
            ["git", "ls-files", "-z", "--", "abap"],
            cwd=ROOT, capture_output=True, check=True,
        ).stdout.decode("utf-8")
        return [ROOT / p for p in out.split("\0") if p.endswith(".xml")]
    except (OSError, subprocess.CalledProcessError):
        return sorted((ROOT / "abap").rglob("*.xml"))


def check_file(path: Path) -> list[str]:
    try:
        text = path.read_bytes().decode("utf-8")
    except UnicodeDecodeError:
        return [f"{path}: not readable as UTF-8"]
    problems = []
    block = None
    for n, line in enumerate(text.splitlines(), 1):
        if DOKU_INCLUDE.search(line):
            problems.append(f"{path}:{n}: includes SAP documentation (OBJECT DOKU)")
        opened = BLOCK_OPEN.search(line)
        if opened and block is None:
            block = opened.group(1)
        found = LANGUAGE.search(line) if block else None
        if found and found.group(2).strip() not in KEPT_LANGUAGES:
            kind = "long text" if block.startswith("LONGTEXTS_") else "translation"
            problems.append(f"{path}:{n}: {kind} in language {found.group(2).strip()!r} "
                            f"in <{block}> (only E and S are kept)")
        if block and f"</{block}>" in line:
            block = None
    return problems


def main(argv: list[str]) -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")  # the messages carry an em dash
    if argv:
        files = [Path(a).resolve() for a in argv]
        missing = [f for f in files if not f.is_file()]
        if missing:
            for f in missing:
                print(f"{f}: no such file")
            return 1
    else:
        files = tracked_xml()
    if not files:
        print("no XML file checked")
        return 1
    problems = [p for f in files for p in check_file(f)]
    for p in problems:
        print(p)
    if problems:
        print(f"\nXML provenance: {len(problems)} problem(s). Delete the documentation "
              "in SAP (SE37 > Function Module Documentation) or replace it with "
              "Onibex's own text, delete the translations in languages other than "
              "English and Spanish, then export the object again.")
        return 1
    print(f"XML provenance OK — {len(files)} XML files, no SAP documentation, "
          "texts in English and Spanish only")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
