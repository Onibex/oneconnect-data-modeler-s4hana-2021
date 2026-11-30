**English** · [Español](../../es/01-overview/README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Overview

This page describes what the OneConnect Data Modeler is, which packages this repository contains and how they relate, and which SAP release the source targets.

## What the OneConnect Data Modeler is

The OneConnect Data Modeler is Phase 1 ("Model") of OneConnect, "The Real-Time Data Bridge for SAP". Onibex describes it as "A visual, low-code tool installed directly inside your SAP system." The official manuals are in the [Onibex oneconnect-docs repository](https://github.com/Onibex/oneconnect-docs).

With it, a consultant defines OneConnect entities (data products) from SAP tables, columns, joins and filters. The data of each entity is sent as JSON messages to REST or [Apache Kafka®](https://kafka.apache.org/) destinations; the destination type is a domain value in the code (`R` = Restful, `K` = Kafka). Sending runs in batch or in real time. Real-time sending is triggered by business object (BOR) events and by Business Transaction Events.

## Packages and how they relate

The repository contains three abapGit packages under `abap/`, with 401 objects in total.

| Package | Objects | Role |
|---|---:|---|
| [`ZONIBEX_ONECONNECT`](../04-reference/01-zonibex-oneconnect.md) | 374 | Core: entity definition, data extraction and sending, batch execution, real-time events, logging and reprocessing. |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../04-reference/02-zonibex-oneconnect-bor-event.md) | 26 | Business object events for fixed assets, measurement documents and projects, and business object type definitions. |
| [`ZONIBEX_BTE`](../04-reference/03-zonibex-bte.md) | 1 | Function group with the handlers for Business Transaction Events in Financial Accounting. |

`ZONIBEX_ONECONNECT` is the base of the other two:

- `ZONIBEX_BTE` uses the table `ZONTA_OBJ_OC`, the structure `ZONST_OC_BTE` and the class `ZONCL_FETCH_DATA`, which belong to `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT_BOR_EVENT` uses data elements of `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT` does not use objects of the other two.

For this reason `ZONIBEX_ONECONNECT` is imported first, and the other two can follow in either order. The steps are in [Importing the packages with abapGit](../02-installation/01-import-with-abapgit.md). The list of the 401 objects in `abap/` is in the [object list](../04-reference/04-object-list/README.md).

## SAP requirements

- **SAP release.** SAP S/4HANA 2021: the source corresponds to `SAP_BASIS` 756 (support package level 0002) and `S4CORE` 106 (support package level 0002).
- **abapGit** installed in the target system. Each package folder is imported as an offline repository, from one ZIP file per package folder.
- **Original language.** English (`E`) in each `.abapgit.xml`.
- **After the import.** The packages carry code and object definitions, not the configuration of the system. See [Steps after the import](../02-installation/02-post-installation.md).

← Previous: [Documentation index](../README.md) · Next: [Installation](../02-installation/README.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
