**English** · [Español](../../../es/04-reference/04-object-list/zonibex-oneconnect-bor-event.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT_BOR_EVENT`

The 26 development objects of the package in `abap/ZONIBEX_ONECONNECT_BOR_EVENT/`, grouped by type. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Programs](#prog) | 8 |
| [Classes](#clas) | 2 |
| [Function groups](#fugr) | 1 |
| [Tables and structures](#tabl) | 2 |
| [Table types](#ttyp) | 1 |
| [BOR object types](#sobj) | 7 |
| [Change document objects](#chdo) | 1 |
| [Enhancement implementations](#enho) | 2 |
| [Classic BAdI implementations](#sxci) | 1 |
| [Customer enhancement projects](#cmod) | 1 |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONBO_0015` | Program for object type ZBUS0015 : Profit center | Subroutine pool | Defines the business object type used by OneConnect for profit centers. |
| `ZONBO_1011` | Program for object type ZBUS1011 : Bank | Subroutine pool | Defines the business object type used by OneConnect for banks. |
| `ZONBO_1031` | Program for object type ZBUS1031 : Activity Type | Subroutine pool | Defines the business object type used by OneConnect for activity types. |
| `ZONBO_BOM` | Program for object type ZBUSBOM : Material BOM | Subroutine pool | Defines the business object type used by OneConnect for material bills of materials. |
| `ZONBO_MEDO` |  | Subroutine pool | Defines the business object type used by OneConnect for measurement documents. |
| `ZONBO_MNIT` |  | Subroutine pool | Defines the business object type used by OneConnect for maintenance items. |
| `ZONBO10312` |  | Subroutine pool | Defines the business object type used by OneConnect for activity types, keyed by controlling area and activity type. |
| `ZXAISU05` |  | Include | Raises the standard event that an asset was created, from the asset master data customer exit. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Implementation of the project definition update BAdI that raises OneConnect project create and update events. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Central class that raises SAP business object events for assets, measurement documents and projects. |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_SWE` | Event Manager | 1 function modules | Set of OneConnect event-related functions; currently holds only an empty template for changing the object type of an event. |
| &nbsp;&nbsp;&#8627; `ZONFM_SWE_CD_OBJTYPE_FB` | Template für einen Objekttyp-Funktionsbaustein bei der Änderungsbelegkopp. | function module | Empty exit template that can change the object type before an event is raised from a change document, receiving the change document header and items. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON000202SSEQ001` |  | Structure | Event record for a measurement document result with OneConnect event identifier and tags. |
| `ZON000202SSEQ001TABLE` |  | Structure | Table name with the list of event records for a measurement document result. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON000202TTSEQ001` | ZON000202SSEQ001 | row type ZON000202SSEQ001 | List of sequence lines for the generated event object. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS0015` | Profit center | events: CHANGED, CREATED; program ZONBO_0015 | Subtype of BUS0015 for profit centers, with events CHANGED and CREATED. |
| `ZBUS1011` | Bank | events: CHANGED, CREATED; program ZONBO_1011 | Subtype of BUS1011 for banks, with events CHANGED and CREATED. |
| `ZBUS1031` | Activity Type | events: CHANGED, CREATED; program ZONBO_1031 | Subtype of BUS1031 for activity types, with events CHANGED and CREATED. |
| `ZBUS1031_2` | Activity Type | events: CHANGED, CREATED; program ZONBO10312 | BOR object type for activity types, with events CHANGED and CREATED; key ACTIVITYTYPE and CONTROLLINGAREA. |
| `ZBUSBOM` | Material BOM | events: CHANGED, CREATED, DELETED; program ZONBO_BOM | BOR object type for material BOMs, with events CHANGED, CREATED and DELETED; key BILLOFMATERIAL and BOMCATEGORY. |
| `ZBUSMAITEM` | Maintenance Item | events: CHANGED, CREATED; program ZONBO_MNIT | BOR object type for maintenance items, with events CHANGED and CREATED; key MAINTENANCEITEM. |
| `ZBUSMEADOC` | Measurement Document | events: CHANGED, CREATED; program ZONBO_MEDO | BOR object type for measurement documents, with events CHANGED and CREATED; key MEASUREMENTDOCUMENT. |

<a id="chdo"></a>

## Change document objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCD_PROS` | Process Ordes | tables: AUFK | Change document object that tracks changes to orders (AUFK) for OneConnect events. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Enhancement that raises an event for each fixed asset created or changed in the asset master update. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Enhancement that raises an event for each measurement document created or changed. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Implementation of the project definition update BAdI that raises OneConnect project events. |

<a id="cmod"></a>

## Customer enhancement projects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_BORE` |  | enhancements: AIST0002 | Customer enhancement project that raises OneConnect business object events for fixed assets. |

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Commercial license](../../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
