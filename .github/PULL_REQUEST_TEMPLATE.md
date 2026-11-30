## Purpose

<!-- Why the change is needed and what it changes for the people who install or use the Data Modeler. -->

## Scope

<!-- Keep the lines that apply. -->

- [ ] ABAP code in `abap/`. Package(s): …
- [ ] Documentation in `docs/` (English and Spanish).
- [ ] Repository files (README, CI, templates, scripts).

## ABAP code

- [ ] Changed and activated in an SAP S/4HANA 2021 system (`SAP_BASIS` 756), then exported with abapGit in English, in the native format (`.abapgit.xml` and `src/`, no `.zip`).
- [ ] The license header of each file is kept.
- [ ] No customer names, system IDs, clients, users, host names or credentials in code, texts or comments.

## Documentation

- [ ] The change affects documented behavior, and the pages in `docs/en/` and `docs/es/` are updated in this pull request.
- [ ] The change does not affect documented behavior.

## Checks run

- [ ] `npx --yes @abaplint/cli@2.120.70 .github/abaplint.json`
- [ ] `python scripts/license_headers.py --check` and `python scripts/xml_provenance.py`
- [ ] `python scripts/repo_checks.py`
- [ ] Run in an SAP system: …

## Notes for the reviewer

<!-- The part that deserves the closest look. -->
