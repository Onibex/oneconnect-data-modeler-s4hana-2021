**English** · [Español](../../es/04-reference/02-zonibex-oneconnect-bor-event.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Business object events

This package lets the OneConnect Data Modeler react in real time to changes in SAP master and transactional data that have no standard business object event. It raises SAP business object (BOR) events for fixed assets, measurement documents and projects, plus a set of business object type definitions that OneConnect uses. Entities configured in OneConnect can then be triggered by those events, so the data is sent as soon as it changes in SAP.

## What it does

- **Fixed assets:** the asset master enhancement `ZONEI_ASSET_BOR` and the customer enhancement project `ZON_BORE` (component `AIST0002`) support the "created" and "changed" events of fixed assets. The exit include `ZXAISU05` raises the "created" event from the asset master data exit.
- **Measurement documents:** the enhancement `ZONIE_BOR_IK11_12` raises an event for each measurement document created or changed.
- **Projects:** the BAdI implementation `ZONIMPROJDEF_UPDATE` (class `ZCL_IM_ONIMPROJDEF_UPDATE`) raises a "created" or "changed" event when a project definition is saved.
- **Central event class:** `ZONCL_CENTRAL_BOR_EVENT` is the single point that builds the object key and raises the event for assets, measurement documents and projects.
- **Business object types:** `ZBUS0015` (profit center), `ZBUS1011` (bank), `ZBUS1031` and `ZBUS1031_2` (activity type), `ZBUSBOM` (material BOM), `ZBUSMEADOC` (measurement document) and `ZBUSMAITEM` (maintenance item), with their implementation programs `ZONBO_0015`, `ZONBO_1011`, `ZONBO_1031`, `ZONBO10312`, `ZONBO_BOM`, `ZONBO_MEDO` and `ZONBO_MNIT`.
- **Change documents:** the change document object `ZONCD_PROS` tracks changes to orders (table `AUFK`) for OneConnect events.
- **Event manager function group:** `ZONFG_SWE` holds functions related to event handling.
- **Data types:** `ZON000202SSEQ001`, `ZON000202SSEQ001TABLE` and `ZON000202TTSEQ001` describe the event records of a measurement document result.

## Main entry points

This package has no transactions or reports. Everything runs automatically when the SAP transaction that saves the object is executed.

| Trigger | Object | Event raised |
|---|---|---|
| Create or change a fixed asset (asset master data) | `ZONEI_ASSET_BOR`, `ZON_BORE`, `ZXAISU05` | `created` / `changed` on object type `BUS1022` |
| Create or change a measurement document | `ZONIE_BOR_IK11_12` | `created` / `changed` on object type `ZBUSMEADOC` |
| Save a project definition | `ZONIMPROJDEF_UPDATE` | `created` / `changed` on object type `BUS2001` |

## Tables

This package defines no transparent tables. It defines the structures and the table type listed above, and works with the SAP tables `ANLA` (fixed assets), `IMRG` (measurement documents), `PROJ` (project definitions) and `AUFK` (orders, in the change document object). The events it raises are the ones that OneConnect entities configured with a business object trigger listen to; that configuration is kept in the tables of package `ZONIBEX_ONECONNECT`.

## SAP standard objects used

| Type | Object | Use |
|---|---|---|
| BAdI | `PROJECTDEF_UPDATE` | Detects creation and change of project definitions |
| Customer enhancement | `AIST0002` | Exits for asset master data |
| Enhancement point | End of function `RA_ASSET_MODIFIKATION` (group `A02S`) | Detects asset creation and change |
| Enhancement point | End of function `TABLE_IMRG_UPDATE` (group `IMR1`) | Detects measurement document creation and change |
| BOR object type | `BUS1022` (fixed asset), `BUS2001` (project definition) | Object types on which events are raised |
| Function module | `SWE_EVENT_CREATE` | Raises the business object event |
| Tables | `ANLA`, `IMRG`, `PROJ`, `AUFK` | Source of the object keys and change documents |

## Related user manuals

- [Business events in SAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- [Architecture and components](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [SAP transactions and roles required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- [Entity creation and main customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Object list of this package (26 objects)](04-object-list/zonibex-oneconnect-bor-event.md)

← Previous: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Next: [ZONIBEX_BTE](03-zonibex-bte.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
