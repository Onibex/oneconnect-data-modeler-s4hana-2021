**English** · [Español](../../../es/04-reference/04-object-list/zonibex-bte.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_BTE`

The development object of the package in `abap/ZONIBEX_BTE/`, grouped by type. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Function groups](#fugr) | 1 |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 function modules | Function group with the OneConnect handlers for SAP Business Transaction Events on accounting documents, G/L accounts, customers and vendors. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | function module | Sends the data of a configured OneConnect entity to its destination, once the business event has been saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | function module | Prepares and sends accounting-document data, including open vendor and customer items that are cleared, to the configured OneConnect destination. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | function module | Prepares and sends G/L account company-code data to the configured OneConnect destination when an account is changed. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | Schnittstellenbeschreibung zum Event 00001030 | function module | Event handler that triggers the OneConnect send of accounting documents when the document is posted, if the process is configured. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | To post G/L account for Budgetary Ledger | function module | Event handler that triggers the OneConnect send of accounting documents posted for the budgetary ledger, if the process is configured. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | Schnittstellenbeschreibung zum Event 00001320 | function module | Event handler that sends customer master data to OneConnect when a customer is created or changed, if the process is configured. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001420` | Beschreibung der Prozess-Schnittstelle 00001420 | function module |  |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | Interface Description for Event 00001421 (Vendor) | function module | Event handler that sends vendor master data to OneConnect when a vendor is created or changed, if the process is configured. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | NOTRANSL: Schnittstellenbeschreibung zu Event 00002310 | function module | Event handler that triggers the OneConnect send of G/L account master data when an account is created or changed, if the process is configured. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_0001421` | Interface Description for Event 00001421 (Vendor) | function module |  |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | SAMPLE_INTERFACE_RBUS1093 | function module | Event handler that sends exchange-rate changes (inserted, updated or deleted rates) to OneConnect, if the process is configured. |

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Commercial license](../../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
