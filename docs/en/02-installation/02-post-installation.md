**English** · [Español](../../es/02-installation/02-post-installation.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Steps after the import

The packages carry the code and the object definitions, but not the content of tables or the configuration of the system. This page lists what the code expects to find after the import. Each step says only what the repository and the source data show; the values depend on each installation.

## 1. RFC destination

The data is sent through an HTTP connection opened from a destination maintained in the system (transaction `SM59`). The destination itself is not part of the packages.

| Destination | Use | Used by |
|---|---|---|
| The name in parameter `RFC_DESTINATION` | Primary destination for sending the data. When the parameter is not set, the code uses the name `ONIBEX_KDOCS`. | `ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`, `ZONCL_OC_LOG_MSG` and the business transaction event handlers of `ZONIBEX_BTE` |
| The name in parameter `RFC_SECONDARY` | Tried when sending through the primary destination fails. If it is empty, an error is written to the application log. | `ZONCL_OC_BASE_HANDLER` |
| The name in parameter `RFC_OTEL` | Receives the errors as JSON log messages when `ERROR_JSON` is `X`. If it is empty, an error is written to the application log. | `ZONCL_OC_BASE_HANDLER` |

Manual: [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md).

## 2. Parameters

The parameters are the entries of the table `ZONTA_OC_PARAM`. They are maintained with transaction `ZONT_OC_PARAM` (table maintenance of `ZONTA_OC_PARAM`) or through the view cluster of transaction `ZONT_INTCUST`. The source data holds 24 entries:

| Parameter | Value in the source data | What the code shows |
|---|---|---|
| `DEBUGRT` | empty | — |
| `ERROR_JSON` | `X` | When set to `X`, errors are also sent as a JSON log message to the destination of `RFC_OTEL` (`ZONCL_OC_BASE_HANDLER`). |
| `JSON_TO_DB` | `X` | Parameter named by the log interface `ZONIF_OC_LOG_MSG` for storing the message in the database. |
| `JSON_TO_LOG` | `X` | — |
| `MAX_JSON_SIZE` | `8000000` | Size limit compared with the size of each JSON message before it is sent (`ZONCL_OC_BASE_HANDLER`). |
| `MAX_NO_JOBS` | `5` | — |
| `OPEN_CURSOR_OFFSET` | `1000` | Package size used when data is read with `OPEN CURSOR`; if the parameter is missing, the record count of the entity is used. |
| `OPEN_MAX_RECORDS` | `100` | Maximum number of records, read by `ZONCL_OC_ANY_HANDLER`. |
| `PROCESS_LOG` | `X` | When set to `X`, the process log is written to the application log (subobject `PROCESS_LOG`). |
| `RFC_DESTINATION` | Set per installation | Destination used to send the data (see step 1). |
| `RFC_OTEL` | Set per installation | Destination for the JSON error log (see step 1). |
| `RFC_SECONDARY` | empty | Destination tried when sending through the primary destination fails (see step 1). |
| `SEND_IMM` | empty | Read by `ZONCL_OC_TABLE_HANDLER` as the flag to send immediately. |
| `SET_TRY_OFF` | empty | Read by `ZONCL_FETCH_DATA` and `ZONCL_OC_BASE_HANDLER`. |
| `SYSID` | `X` | — |
| `SYSTEM_OPEN` | `X` | Read by the main program `ZONPG_ONECONNECT_CUST_EXE`. |
| `TAG2` | Set per installation | Read by the main program `ZONPG_ONECONNECT_CUST_EXE`. |
| `TAG3` | Set per installation | Read by the main program `ZONPG_ONECONNECT_CUST_EXE`. |
| `TEST` | `t` | — |
| `TRANSMISSION_MEDIUM` | `T` | Selects what is sent: `T` (table messages), `K` (document messages) or `B` (both); any other value behaves as `T` (`ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`). |
| `USE_ALIAS` | empty | Alias option, read by `ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`, `ZONCL_OC_ANY_HANDLER` and other classes. |
| `USE_ALIAS_ANY` | `X` | Alias option for the generic (ANY) entities, read by `ZONCL_OC_ANY_HANDLER`. |
| `USE_RESEND_JSON` | `X` | Read by `ZONCL_OC_ANY_HANDLER` and `ZONCL_OC_BASE_HANDLER`. |
| `WAIT_JOBS` | `2` | Wait value used by the background-job program of the ANY entities; 900 is used when it is 0 (`ZONIN_OC_ANY_ENTITY_F01`). |

Values marked "Set per installation" are specific to each system and are not published. A dash means the code shows nothing more than the parameter being read.

Manual: [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md).

The other `ZONTA_*` tables with data in the source system are listed below. Their content is not transported in the abapGit packages and is set up in each installation.

| Table | Function | Entries in the source data |
|---|---|---|
| `ZONTA_DATAPRODC` | Classification of data products by process prefix, language, module, submodule, end-to-end process, line of business and solution. | 83 |
| `ZONTA_DOMAINS` | OneConnect domains with their description per language. | 27 |
| `ZONTA_OC_EVENTS` | Catalog of events available to OneConnect: change document object class, object type and description. | 157 |
| `ZONTA_OC_RESERV` | Reserved words that cannot be used as names in OneConnect models. | 13 |
| `ZONTA_OC_VARDYN` | Dynamic date values available for variants, with description, time window and an enabled flag. | 17 |

## 3. Number ranges

The package `ZONIBEX_ONECONNECT` contains the definitions of two number range objects. The intervals are not part of the package.

| Object | Use |
|---|---|
| `ZONR_ENTIT` | IDs of OneConnect entities. |
| `ZONR_COL_A` | IDs of the column definitions stored in `ZONTA_OC_COL_ALL`. |

The code takes the next number from interval `01` of each object. When no number can be obtained, the main program shows the message "Please configure Z Range".

Manual: [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md).

## 4. Application logs

The code writes to the application log under the object `ZONI_OC`. The packages do not include the log object, so it has to be created (transaction `SLG0`). The subobject is the domain of the entity, `PROCESS_LOG` for the process log and `FETCH_LOG` for the reprocessing of stored messages. The source system has these subobjects of `ZONI_OC`:

| Subobject | Text |
|---|---|
| `ANY` | ANY |
| `ASSET ACCOUNTING / M` | Asset Accounting / Management |
| `BTE_EVENT` | BTE Events |
| `CUSTOMER SERVICE` | Customer Service |
| `ENVIRONMENT, HEALTH` | Environment, Health & Safety |
| `EXTENDED WAREHOUSE M` | Extended Warehouse Management |
| `FETCH_LOG` | Log of send again json |
| `FINANCE` | FINANCE |
| `FORECAST TO PLAN` | Forecast To Plan |
| `GOVERNANCE, RISK & C` | Governance, Risk & Compliance |
| `HIRE TO RETIRE` | Hire To Retire |
| `HUMAN CAPITAL MANAGE` | HUMAN CAPITAL MANAGEMENT |
| `INVENTORY MANAGEMENT` | INVENTORY MANAGEMENT |
| `JSON_SEND` | SAVE JSON SEND IN LOG |
| `LEAD TO CASH` | Lead To Cash |
| `MAKE TO ORDER / MAKE` | Make To Order / Make To Stock |
| `ORDER TO CASH` | ORDER TO CASH |
| `ORGANIZATIONAL STRUC` | ORGANIZATIONAL STRUCTURE |
| `PLANT MAINTENANCE` | PLANT MAINTENANCE |
| `PLANT TO PRODUCE` | PLANT TO PRODUCE |
| `PROCESS_LOG` | Process Log |
| `PROCURE TO PAY` | Procure To Pay |
| `PRODUCT LIFECYCLE MA` | Product Lifecycle Management |
| `PROJECT SYSTEM` | Project System |
| `QUALITY MANAGEMENT` | Quality Management |
| `RAP_EVENT` | Rap Events |
| `RECORD TO REPORT (R2` | Record To Report (R2R) |
| `SALES & OPERATIONS P` | Sales & Operations Planning |
| `SUPPLY CHAIN MANAGEM` | Supply Chain Management |
| `TREASURY & RISK MANA` | Treasury & Risk Management |
| `WAREHOUSE MANAGEMENT` | Warehouse Management |

Manual: [Working with Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

## 5. Business Transaction Events (FI)

The function group `ZONFG_OC_BTE` of `ZONIBEX_BTE` has 11 function modules. The name of each process module carries the number of its event.

| Function module | Event | What it does |
|---|---|---|
| `ZONFM_PROCESS_00001030` | `00001030` | Triggers the send of accounting documents when the document is posted. |
| `ZONFM_PROCESS_00001050` | `00001050` | Triggers the send of accounting documents posted for the budgetary ledger. |
| `ZONFM_PROCESS_00001320` | `00001320` | Sends customer master data when a customer is created or changed. |
| `ZONFM_PROCESS_00001421` | `00001421` | Sends vendor master data when a vendor is created or changed. |
| `ZONFM_PROCESS_00002310` | `00002310` | Triggers the send of G/L account master data when an account is created or changed. |
| `ZONFM_PROCESS_RBUS1093` | `RBUS1093` | Sends exchange-rate changes (inserted, updated or deleted rates). |
| `ZONFM_PROCESS_00001420` | `00001420` | Interface of the event; it contains no processing. |
| `ZONFM_PROCESS_0001421` | `00001421` | Vendor interface, with the number written with one zero fewer; it contains no processing. |
| `ZONFM_BTE_PROCESS` | none | Update module that sends the data of a configured entity to its destination. |
| `ZONFM_BTE_PROCESS_ACCTDOC` | none | Update module that prepares and sends accounting-document data. |
| `ZONFM_BTE_PROCESS_GL` | none | Update module that prepares and sends G/L account company-code data. |

The handlers run only for processes defined as OneConnect entities of kind `BTE_PROCESS`. The source data holds no business transaction event configuration, and the registration of the modules in SAP is not part of the repository. See also the [package reference](../04-reference/03-zonibex-bte.md) and the manual [FI Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md).

## 6. Event linkages

**Events raised by the code.** These objects raise SAP business object events (`SWE_EVENT_CREATE`):

| Object type | Event | Raised by | When |
|---|---|---|---|
| `BUS2017` | `CREATED` | `ZCL_IM_ONCONN_EVENT_GM` | A goods movement document is posted. |
| `ZBUSONEMD` | `CREATED` | `ZONCL_MB_DOCUMENT_V2` | A material document is created. |
| `BUS2032` | `CHANGED` | `ZONFM_BUS2032_FROM_LIKP` | A sales order related to a delivery changes. |
| `BUS1022` | `created`, `changed` | `ZONCL_CENTRAL_BOR_EVENT`, `ZXAISU05` | A fixed asset is created or changed. |
| `ZBUSMEADOC` | `created` | `ZONCL_CENTRAL_BOR_EVENT` | A measurement document is created. |
| `BUS2001` | `created`, `changed` | `ZONCL_CENTRAL_BOR_EVENT` (from `ZCL_IM_ONIMPROJDEF_UPDATE`) | A project definition is created or updated. |

**BOR object types.** The repository includes the BOR object types (`SOBJ`) named by the code. Each one points to its implementation program:

| Object type | Program | Package |
|---|---|---|
| `ZBUS0015` | `ZONBO_0015` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUS1011` | `ZONBO_1011` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUS1031` | `ZONBO_1031` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUS1031_2` | `ZONBO10312` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUSBOM` | `ZONBO_BOM` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUSMEADOC` | `ZONBO_MEDO` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUSMAITEM` | `ZONBO_MNIT` | `ZONIBEX_ONECONNECT_BOR_EVENT` |
| `ZBUS2075` | `ZONBO_2075` | `ZONIBEX_ONECONNECT` |
| `ZBUS_90001` | `ZONECONNECT_BUS_90001` | `ZONIBEX_ONECONNECT` |
| `ZBUSONEMD` | `ZONECONNECT_MATERIAL_DOCUMENT` | `ZONIBEX_ONECONNECT` |
| `ZBUSONEPR` | `ZONECONNECT_PRICE_CONDITIONS` | `ZONIBEX_ONECONNECT` |
| `ZBUSONESH` | `ZONECONNECT_SHIPMENT` | `ZONIBEX_ONECONNECT` |

**Receivers.** The function module `ZONFM_QUEUE_MANAGER` and the class `ZONCL_QUEUE_MANAGER` receive the events and trigger the OneConnect send. The report `ZONRE_OC_CONFIG_EVENT_CHECK` shows, for each event of `ZONTA_OC_EVENTS`, whether its configuration is in place, and can add the entries in `SWEC` and in the event linkage table (`SWE2`): the receiver type is `ONECONNECT_` followed by the event, and the receiver is `ZONFM_QUEUE_MANAGER` or `ZONCL_QUEUE_MANAGER`. The source data holds no event linkages.

Manual: [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md).

## 7. Transactions and authorizations

**Transactions.** The package `ZONIBEX_ONECONNECT` contains these transactions:

| Transaction | Program or view | Function |
|---|---|---|
| `ZONT_ONECM` | `ZONPG_ONECONNECT_CUST_EXE` | Define and run the entities of the Data Modeler. |
| `ZONT_VARIANT` | `ZONPG_ONECONNECT_CUST_EXE` | Start the main program on its selection screen to work with variants. |
| `ZONT_BATCH_ENTITY` | `ZONPG_OC_ANY_UI` | Send the data of an entity in a background job using free selections. |
| `ZONT_A_TABLE` | `ZONPG_ONECONNECT_A_TABLES` | Upload a list of tables from a file and send their data. |
| `ZONT_OC_LOG` | `ZONRE_OC_DISPLAY_LOG` | Display the OneConnect log. |
| `ZONT_REPRO` | `ZONRE_OC_FETCH_REPRO` | Review and reprocess stored messages. |
| `ZONT_OC_PARAM` | Table maintenance of `ZONTA_OC_PARAM` | Maintain the OneConnect parameter table. |
| `ZONT_INTCUST` | View cluster `ZONT_INTCUST` | Maintain the internal customizing. |
| `ZONT_OC_SYNCH_META` | `ZONRE_OC_SYNCH_METADATA` | Export the entity metadata. |
| `ZONT_REGEN_ALL` | `ZONPG_REGENERATE_ALL` | Regenerate the structures of the entities. |
| `ZONT_DELETE` | `ZONPG_ONECONNECT_DELALL` | Delete all configured entities and, optionally, their generated objects. |
| `ZONT_OC_DELMEM` | `ZONPG_ONECONNECT_DELETE_MEM` | Delete the stored data of batch executions. |
| `ZONT_OC_CONVERT` | `ZONPG_CONVERT_COLUMNS` | Convert the entity column definitions to the shared column table. |
| `ZONT_REORG` | `ZONPG_ONECONNECT_REORG` | Change the original system and owner of objects listed in a file. |

**Authorization objects.** The packages contain no authorization objects (`SUSO`).

**Authorization defaults (`SUSH`).** The package `ZONIBEX_ONECONNECT` contains the defaults of six function modules:

| Function module | Function | Authorization object in the defaults |
|---|---|---|
| `ZONFM_BUS2032_FROM_LIKP` | Raises the change event of the sales orders of a delivery. | none |
| `ZONFM_COND_PRICE` | Sends price condition records to OneConnect. | `S_RFC` |
| `ZONFM_OC_PRICE_EVENT` | Sends price condition changes to OneConnect in real time. | none |
| `ZONFM_ONE_CONNECT_OPENCURSOR` | Sends a data package in a separate task. | none |
| `ZONFM_ONE_CONNECT_OPENCURSOR_ARF` | Performs the send of a data package. | none |
| `ZONFM_QUEUE_MANAGER` | Receives business object events and triggers the send. | `S_RFC` |

Manual: [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

← Previous: [Importing the packages with abapGit](01-import-with-abapgit.md) · Next: [User manuals](../03-user-manuals/README.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
