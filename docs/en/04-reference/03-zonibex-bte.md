**English** · [Español](../../es/04-reference/03-zonibex-bte.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_BTE — Business transaction event handlers

This package connects the OneConnect Data Modeler to SAP Business Transaction Events (BTE) in Financial Accounting. When a document is posted or a master record is changed, the handlers check whether the event is configured as an OneConnect process and, if so, send the data to the configured destination. It lets OneConnect capture changes in areas where the standard business object events are not enough.

## What it does

- **Event handlers:** the function group `ZONFG_OC_BTE` contains one process function module per supported event.
  - `ZONFM_PROCESS_00001030`: sends accounting documents when they are posted.
  - `ZONFM_PROCESS_00001050`: sends accounting documents posted for the budgetary ledger.
  - `ZONFM_PROCESS_00001320`: sends customer master data when a customer is created or changed.
  - `ZONFM_PROCESS_00001421`: sends vendor master data when a vendor is created or changed.
  - `ZONFM_PROCESS_00002310`: sends G/L account master data when an account is created or changed.
  - `ZONFM_PROCESS_RBUS1093`: sends exchange-rate changes (inserted, updated or deleted rates).
- **Common sending function:** `ZONFM_BTE_PROCESS` sends the data of a configured OneConnect entity to its destination once the business event has been saved.
- **Accounting documents:** `ZONFM_BTE_PROCESS_ACCTDOC` prepares and sends accounting-document data, including the open vendor and customer items that are cleared.
- **G/L accounts:** `ZONFM_BTE_PROCESS_GL` prepares and sends G/L account company-code data when an account is changed.
- **Data types:** `ZONST_OC_BTE` (settings passed to the event processing: domain, entity, destination, options, endpoints and where conditions) and `ZONTT_OC_BTE` (list of those settings).

Each handler runs only if the corresponding process is defined as an OneConnect entity of kind `BTE_PROCESS`; otherwise it does nothing. Errors are written to the application log (transaction `SLG1`).

## Main entry points

This package has no transactions or reports. The handlers are called by SAP when the corresponding business transaction event is triggered.

| Trigger | Function module | Result |
|---|---|---|
| Posting of an accounting document (process event `00001030`) | `ZONFM_PROCESS_00001030` | Accounting document data sent to OneConnect |
| Posting for the budgetary ledger (process event `00001050`) | `ZONFM_PROCESS_00001050` | Accounting document data sent to OneConnect |
| Customer created or changed (process event `00001320`) | `ZONFM_PROCESS_00001320` | Customer master data sent to OneConnect |
| Vendor created or changed (process event `00001421`) | `ZONFM_PROCESS_00001421` | Vendor master data sent to OneConnect |
| G/L account created or changed (process event `00002310`) | `ZONFM_PROCESS_00002310` | G/L account data sent to OneConnect |
| Exchange rate changed (process event `RBUS1093`) | `ZONFM_PROCESS_RBUS1093` | Exchange-rate changes sent to OneConnect |

To use a handler, the event has to be linked to its function module in the SAP BTE configuration of the system and the process has to be defined as an OneConnect entity; the package delivers the code, not that configuration.

## Tables

This package defines no transparent tables. It reads the OneConnect configuration tables of package `ZONIBEX_ONECONNECT`:

| Table | Role |
|---|---|
| `ZONTA_OBJ_OC` | Definition of the OneConnect entities; the handlers look up their process here |
| `ZONTA_OC_PARAM` | General OneConnect configuration parameters |
| `ZONTA_OC_ENDP` | Endpoints (destinations) configured for each entity |
| `ZONTA_RELATIONS` | Table relations (joins) of each entity, used to select the data to send |

## SAP standard objects used

| Type | Object | Use |
|---|---|---|
| Business transaction events (process) | `00001030`, `00001050`, `00001320`, `00001421`, `00002310`, `RBUS1093` | Events whose interfaces the handlers implement |
| Tables | `BKPF`, `BSEC`, `LFA1`, `LFB1`, `SKB1`, `TCURF` | Standard data delivered by the events and read for sending |
| Table | `RFCDES` | Checks that the configured destination exists (transaction `SM59`) |
| Function module | `DDIF_TABL_GET` | Reads table field definitions |
| Application log | `SLG1` | Error log of the handlers |

## Related user manuals

- [Architecture and components](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [FI module: real-time events reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- [Entity creation and main customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Object list of this package (1 object)](04-object-list/zonibex-bte.md)

← Previous: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) · Next: [Object list](04-object-list/README.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
