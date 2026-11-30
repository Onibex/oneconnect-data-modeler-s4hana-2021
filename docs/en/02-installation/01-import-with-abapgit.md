**English** · [Español](../../es/02-installation/01-import-with-abapgit.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Importing the packages with abapGit

The OneConnect Data Modeler for SAP S/4HANA 2021 is delivered as three packages in abapGit format. This page lists what the target system needs and how to import each package.

## Requirements

- **Source system.** The packages were exported from a system with `SAP_BASIS` 756 (support package level 0002) and `S4CORE` 106 (support package level 0002).
- **abapGit** installed in the target system, to import the packages as offline repositories.
- **Original language.** Each `.abapgit.xml` sets the original language to English (`E`).

## Packages

| Folder in `abap/` | Package | Objects | Function |
|---|---|---|---|
| `ZONIBEX_ONECONNECT/` | `ZONIBEX_ONECONNECT` | 374 | Core of the OneConnect Data Modeler: entity definition, data extraction and sending, real-time events, logging and reprocessing. |
| `ZONIBEX_ONECONNECT_BOR_EVENT/` | `ZONIBEX_ONECONNECT_BOR_EVENT` | 26 | Business object events for assets, measurement documents and projects, and business object type definitions. |
| `ZONIBEX_BTE/` | `ZONIBEX_BTE` | 1 | Function group with the handlers for SAP Business Transaction Events in Financial Accounting. |

Details of each package are in the [reference](../04-reference/README.md).

## Import order

Import `ZONIBEX_ONECONNECT` first. The other two packages use objects of it:

- `ZONIBEX_BTE` uses the table `ZONTA_OBJ_OC`, the structure `ZONST_OC_BTE` and the class `ZONCL_FETCH_DATA`, which belong to `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT_BOR_EVENT` uses data elements of `ZONIBEX_ONECONNECT`, for example `ZONDE_OC_TAG2` in the structure `ZON000202SSEQ001`.

`ZONIBEX_ONECONNECT` does not use the classes, structures or function groups of the other two, so `ZONIBEX_ONECONNECT_BOR_EVENT` and `ZONIBEX_BTE` can be imported in either order after it.

## Steps for each package

1. Have a package with the same name as the folder available in the target system.
2. In abapGit, create an offline repository for that package.
3. Load the content of the package folder into the offline repository. The folder contains `.abapgit.xml` and `src/`; both go at the root of the ZIP file. The `.abapgit.xml` sets the starting folder to `/src/` and the folder logic to `PREFIX`, so all the objects of the package are in `src/`.
4. Pull the repository, review the list of objects and check the activation log.

Repeat the steps for the next package, following the import order.

## Next

Continue with [Steps after the import](02-post-installation.md).

← Previous: [Installation](README.md) · Next: [Steps after the import](02-post-installation.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
