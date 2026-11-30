**English** · [Español](../../../es/04-reference/04-object-list/zonibex-oneconnect.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT`

The 374 development objects of the package in `abap/ZONIBEX_ONECONNECT/`, grouped by type. *Description in SAP* is the short text maintained in the system; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Transactions](#tran) | 14 |
| [Programs](#prog) | 43 |
| [Classes](#clas) | 28 |
| [Interfaces](#intf) | 4 |
| [Function groups](#fugr) | 8 |
| [Tables and structures](#tabl) | 68 |
| [Dictionary views](#view) | 3 |
| [Table types](#ttyp) | 29 |
| [Data elements](#dtel) | 96 |
| [Domains](#doma) | 23 |
| [Search helps](#shlp) | 7 |
| [Message classes](#msag) | 1 |
| [Number range objects](#nrob) | 2 |
| [Table maintenance objects](#tobj) | 20 |
| [View clusters](#vcls) | 1 |
| [BOR object types](#sobj) | 5 |
| [Change document objects](#chdo) | 2 |
| [Enhancement implementations](#enho) | 5 |
| [Composite enhancements](#enhc) | 1 |
| [Classic BAdI implementations](#sxci) | 7 |
| [Authorization default values](#sush) | 6 |
| [Classifications](#avas) | 1 |

<a id="tran"></a>

## Transactions

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_A_TABLE` | ONECONNECT Send A Tables | program ZONPG_ONECONNECT_A_TABLES | Transaction to upload a list of tables from a file and send their data to OneConnect. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | program ZONPG_OC_ANY_UI | Transaction to send the data of an entity in a batch job, using free selections. |
| `ZONT_DELETE` | Delete all entities | program ZONPG_ONECONNECT_DELALL | Transaction to delete all configured OneConnect entities or their generated data. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Transaction to maintain the OneConnect internal customizing through a view cluster. |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | program ZONPG_CONVERT_COLUMNS | Transaction to convert entity column definitions to the newer column table. |
| `ZONT_OC_DELMEM` | Delete memory areas | program ZONPG_ONECONNECT_DELETE_MEM | Transaction to delete the stored data of OneConnect batch executions. |
| `ZONT_OC_LOG` | One Connect Transactional Log | program ZONRE_OC_DISPLAY_LOG | Transaction to display the OneConnect transactional log. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Transaction to maintain the OneConnect parameter table. |
| `ZONT_OC_SYNCH_META` | Send Metadata to ASK | program ZONRE_OC_SYNCH_METADATA | Transaction to export the OneConnect metadata. |
| `ZONT_ONECM` | One Connect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Main OneConnect transaction for defining and running the entities of the Data Modeler. |
| `ZONT_REGEN_ALL` | Regenerate all entities | program ZONPG_REGENERATE_ALL | Transaction to regenerate the structures of all or selected OneConnect entities. |
| `ZONT_REORG` | Reorganization of objects | program ZONPG_ONECONNECT_REORG | Transaction to change the original system and owner of a list of objects uploaded from a file. |
| `ZONT_REPRO` | OneConnect Json Reprocess | program ZONRE_OC_FETCH_REPRO | Transaction to review and reprocess stored OneConnect messages. |
| `ZONT_VARIANT` | One Connect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Transaction that starts the main OneConnect program through its screen 1000. |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `Z_PROGRAM_CUD_ZTABLES` | send table to any | Executable | Report that creates, changes, deletes or resends a sample sales order and sends it to OneConnect. |
| `ZONBO_2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Business object type definition for internal orders, keyed by order number, used by OneConnect. |
| `ZONECONNECT_BUS_90001` | Program for object type ZBUS_90001 : Price Conditions | Subroutine pool | Business object type definition for price condition records, keyed by condition record number. |
| `ZONECONNECT_MATERIAL_DOCUMENT` | Program for object type ZBUSONEMD : Material Document | Subroutine pool | Business object type definition for material documents, keyed by document number and year. |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Business object type definition for price condition records, keyed by condition record number. |
| `ZONECONNECT_SHIPMENT` | Program for object type ZBUSONESH : Shipment | Subroutine pool | Business object type definition for shipments, keyed by shipment number. |
| `ZONIN_OC_ANY_ENTITY_F01` | Include ZONPG_OC_ANY_EXECUTOR_F01 | Include | Routines of the report that sends a generic (ANY) entity: free selection, key resolution, job launch and data extraction. |
| `ZONIN_OC_ANY_ENTITY_TOP` | Include ZONPG_OC_ANY_EXECUTOR_TOP | Include | Selection screen and global declarations of the report that sends a generic (ANY) entity. |
| `ZONIN_OC_ANY_WORKER_F01` | Include ZONIN_OC_ANY_WORKGER_F01 | Include | Routines of the worker report that reads the received keys and sends the data of one table of a generic (ANY) entity. |
| `ZONIN_OC_ANY_WORKER_TOP` | Include ZONIN_OC_ANY_WORKGER_TOP | Include | Parameters and global declarations of the worker report that sends one table of a generic (ANY) entity. |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Routines to save OneConnect entity metadata as a JSON file, preview it, or send it to a destination with a log of the result. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Selection screen of the metadata synchronization report: domain and entity ranges and the choice to save to file, preview or send. |
| `ZONPG_BILLING_WORKER1` | Billing worker | Executable | Worker report that sends billing documents of a configured OneConnect entity, selected by document number or date. |
| `ZONPG_CONVERT_COLUMNS` | Convert column Table | Executable | Report that moves the column definitions of entities into the shared column table used by OneConnect. |
| `ZONPG_JOURNAL_ENTRY_WORKER` |  | Executable | Worker report that sends accounting document headers of a configured OneConnect entity, selected by document number. |
| `ZONPG_MM_OPEN_PERIODOS` |  | Executable | Report that opens materials management posting periods of a company code over a range of periods. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Executable | Report that sends a generic (ANY) entity to the target, selecting its data by the entity keys and filters. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch mode | Executable | Report to send a generic (ANY) entity in batch mode: the user sets the selection and OneConnect launches the background job. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Executable | Worker report that sends the data of one table of a generic (ANY) entity, using the keys passed by the launching report. |
| `ZONPG_ONECONNECT_A_TABLES` | ONECONNECT A Tables (Pricing) | Executable | Report that sends the pricing condition (A) tables listed in an uploaded file and shows the result of each table in a list. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Executable | Background job report that runs a OneConnect send with the stored selection or variant and records the result in the batch log. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Routine of the OneConnect batch report that rebuilds the selection conditions from a stored variant. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Event-handling classes for the grids and the entity tree of the OneConnect main program. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Global declarations and constants of the OneConnect main program. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Main OneConnect program for configuring entities and sending their data: tables, columns, filters, structure generation and execution. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Routines of the OneConnect main program: grids, save of the customization, structure generation, execution and log display. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | User-action processing of the OneConnect main program screens. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Screen preparation of the OneConnect main program: status, grids and lists shown to the user. |
| `ZONPG_ONECONNECT_DEL_CUSENT` | Deletion of Entities | Executable | Report that deletes one custom OneConnect entity and its related tables after confirmation. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Executable | Report that deletes all OneConnect entities, optionally with their generated structures and tables, recording the deletions in a transport request. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Executable | Report that cleans the memory areas of finished OneConnect background jobs and optionally deletes old batch log entries. |
| `ZONPG_ONECONNECT_DELSING` | Deletion of Entities | Executable | Report that deletes selected OneConnect entities by domain and entity, optionally with their generated structures and tables. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Executable | Report that changes the responsible person and original system of development objects listed in an uploaded file. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Executable | Report that regenerates the structures of all active OneConnect entities, collecting the objects in a transport request. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Routines of the regeneration report: processing of entities, registration in the transport request and handling of its locks. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Executable | Monitor that shows, for each configured OneConnect event, whether its triggering configuration is in place. |
| `ZONRE_OC_DISPLAY_LOG` | One Connect Report Log | Executable | Report that displays the OneConnect application log filtered by date, table, key, user or message type. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | Include with the handler for toolbar function clicks in the OneConnect log display grid. |
| `ZONRE_OC_DISPLAY_LOG_F01` |  | Include | Provides the data retrieval and display routines of the OneConnect log report. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Selection screen of the OneConnect log display: application log object and subobject, entity, date, table, key, user, code and program, plus a result-type choice. |
| `ZONRE_OC_DISPLAY_LOG_TOP` |  | Include | Declares the global data used by the OneConnect log report. |
| `ZONRE_OC_FETCH_REPRO` | Report - Repro Fetch Records | Executable | Report that lists stored OneConnect messages and lets the user review, delete or resend them. |
| `ZONRE_OC_SYNCH_METADATA` | Send Metadata to ASK | Executable | Report that exports the OneConnect metadata of selected domains and entities, to a file or to a remote destination. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ON_COND_SAVE` | Imp. class for BAdI imp. ZON_COND_SAVE |  | BAdI implementation that sends pricing condition changes to OneConnect when conditions are saved. |
| `ZCL_IM_ONCONN_EVENT_BILL` | Imp. class for BAdI imp. ZONCONN_EVENT_BILL |  | BAdI implementation for invoice creation that is reserved for sending billing events to OneConnect. |
| `ZCL_IM_ONCONN_EVENT_GM` | Imp. class for BAdI imp. ZONCONN_EVENT_GM |  | BAdI implementation that triggers a OneConnect event when a goods movement document is posted. |
| `ZCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY |  | BAdI implementation that sends organizational structure changes from HR infotypes to OneConnect. |
| `ZCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY |  | BAdI implementation that sends personnel master data (HCM infotype) changes to OneConnect. |
| `ZCL_IM_ONIM_WORKORDER_UPD` | Imp. class for BAdI imp. ZONIM_WORKORDER_UPD |  | BAdI implementation for work order updates that is reserved for OneConnect events. |
| `ZONCL_DYNAMIC_COMBINER` | DYNAMIC_COMBINER |  | Utility that merges two records of the same structure, keeping the non-empty field values. |
| `ZONCL_DYNAMIC_INTERPRETER` | One Connect Dynamic Interpreter |  | Resolves date, time and variable-based selection values (such as relative dates) into filter ranges for data extraction. |
| `ZONCL_FETCH_DATA` | Main class One Connect |  | Main OneConnect class that reads SAP data, builds the JSON message and sends it to the configured destination. |
| `ZONCL_FETCH_DATA_V2` | One Connect |  | Main OneConnect class that gathers SAP data per entity, builds the JSON message and sends it to the destination. |
| `ZONCL_GENERIC_LOG` | Generic Log |  | Writes generic OneConnect messages to the SAP application log. |
| `ZONCL_IM_ONIM_LE_SHIPMENT` | Imp. class for BAdI imp. ZONIM_LE_SHIPMENT |  | BAdI implementation that records shipment changes as change documents for OneConnect. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Gives access to the OneConnect parameter that controls saving of sent JSON messages in the log. |
| `ZONCL_JSON_VALIDATOR` | validate json to send |  | Checks that a OneConnect JSON message has the expected structure before it is sent. |
| `ZONCL_MB_DOCUMENT_V2` |  |  | BAdI implementation that triggers a OneConnect event when a material document is created. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for One Connect |  | Handler that builds and sends OneConnect JSON data for any configured table, CDS view or condition. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for One Connect procedure |  | Base class with the shared logic that OneConnect handlers use to read, filter and package SAP data. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for One Connect |  | Supports the OneConnect configuration screens: joins, fields, keys, filters, and metadata export. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for One Connect |  | Handler that reads and sends OneConnect data for document-based (KDOC) entities. |
| `ZONCL_OC_LOG` | Process to Log |  | Writes OneConnect process messages to the SAP application log, optionally saving them with commit. |
| `ZONCL_OC_LOG_MSG` | Process message to Log |  | Stores each sent OneConnect message and its status so failed messages can be reprocessed. |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for One Connect |  | Handler that reads and sends OneConnect data for table-based entities. |
| `ZONCL_OC_UTILITY` | OC - Utility |  | Utility to select, upload and download Excel files from the SAP GUI. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Event handler that receives SAP business events and sends the related data through OneConnect. |
| `ZONCL_SAMPLE_CODE` | One Connect Sample Code |  | Sample implementation showing how to send custom data to OneConnect from a user-defined class. |
| `ZONCL_SETGET_CL` | Set/get |  | Singleton that holds the current selection filters so other OneConnect parts can share them. |
| `ZONCL_UI2_CL_JSON` | JSON converter |  | JSON converter used by OneConnect to serialize and deserialize messages. Based on the open-source project SAP/abap-to-json (Apache-2.0) — see [THIRD-PARTY-NOTICES](../../../../THIRD-PARTY-NOTICES.md). |
| `ZONCL_VARIANTS` | Variants |  | Manages OneConnect selection variants: lists variable types, resolves values and saves them. |

<a id="intf"></a>

## Interfaces

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIF_CODE` | One Connect |  | Interface for custom classes that send their own data to OneConnect. |
| `ZONIF_OC_DATA_HANDLER` | Interface for One Connect |  | Common interface of the OneConnect data handlers: set context, read, send and delete data. |
| `ZONIF_OC_LOG_MSG` | Interface - Log Message |  | Defines the status codes and structures used to log sent OneConnect messages. |
| `ZONIF_XCO_CP_BAL_LOG` | XCO CP BAL: Log |  |  |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 function modules | Function group for maintaining the structure definitions assigned to OneConnect object types. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | function module |  |
| `ZONFG_DOMAINS` | Function group for Domain View | 2 function modules | Function group for maintaining the data product classification table of OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Upper-level extended table maintenance | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | function module |  |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 function modules | Function group for maintaining the OneConnect fetch records table. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | function module |  |
| `ZONFG_OC_FUNCTIONS` | Function Group for One Connect | 3 function modules, 2 RFC | Function group with OneConnect helper functions: event sending from output control, price conditions and delivery events. |
| &nbsp;&nbsp;&#8627; `ZONFM_BUS2032_FROM_LIKP` | Send Bus2032 from LIKP | function module, RFC | Raises the change event of the sales orders related to a delivery, e.g. when the delivery is deleted. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON One Connect | function module | Sends an output-control message (NAST) as a OneConnect event to the configured destination. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | function module, RFC | Sends price condition records to OneConnect in real time when conditions are saved. |
| `ZONFG_ONE_CONNECT_BATCH` | One Connect Batch Process | 3 function modules, 2 RFC | Function group for the OneConnect batch send and the event queue handling. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Mailversendung als Verbraucher von Ereignissen | function module, RFC | Sends the price condition records of a condition record to OneConnect when a pricing event occurs. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | function module | Runs a OneConnect send in batch for a configured entity or for any table, to the chosen destination. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Mailversendung als Verbraucher von Ereignissen | function module, RFC | Event receiver that forwards a business object event, including deletions, to the OneConnect send. |
| `ZONFG_ONE_CONNECT_HCM` | One Connect HCM | 2 function modules | Function group that sends human resources master data and organizational data changes to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | function module | Sends a changed human resources infotype record of an employee to OneConnect. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | function module | Sends a changed organizational management record to OneConnect. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 function modules, 2 RFC | Function group that sends large OneConnect payloads to the destination in a separate task. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | function module | Sends a OneConnect JSON payload to its destination and returns the result of the send. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_OPENCURSOR` | OneConnect open cursor in separate task | function module, RFC | Sends a OneConnect JSON payload to its destination in a separate session and returns the result. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_OPENCURSOR_A` | OneConnect open cursor in separate task | function module, RFC | Sends a OneConnect JSON payload to its destination and returns the result. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 function modules | Function group for maintaining the main OneConnect configuration tables (domains, entities, endpoints, parameters, events, variants, relations). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | function module |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | function module |  |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONS_BODY` | structure for body json | Structure | Body of the OneConnect JSON message: table name and data rows. |
| `ZONS_FIELD_METADATA` | Fields Metadata | Structure | Metadata of a field in the OneConnect JSON message: name, offset, length, type, text, key flag and decimals. |
| `ZONS_ONECONNECT` | Structure for oneconnect | Structure | OneConnect JSON message: properties, table metadata and body. |
| `ZONS_ONECONNECT_ROOT` | Structure root json | Structure | Root of the OneConnect JSON message. |
| `ZONS_PROPERTIES` | Structure for properties json | Structure | Properties of the OneConnect JSON message: message type, change and delete flags, domain, entity, description and five tags. |
| `ZONS_TABLE_METADATA` | Structure for table metadata | Structure | Metadata of one table in the OneConnect JSON message: table name and its field metadata. |
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Structure | Authorization field and value pair shown in the OneConnect customizing ALV. |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Structure | Column definition (table, field, alias and key, selection and description flags) shown in the OneConnect customizing ALV. |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Structure | Column definition for the customizing ALV extended with cell styles and field position. |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Structure | Key (object ID and type) of a work center. |
| `ZONST_FIELD50` | Structure Field 50 char | Structure | Single 50-character text field. |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Structure | Structured log entry (event, severity, message, service, details, context and metadata) in OpenTelemetry style. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Structure | Context segment of a structured log entry: trace, span, user, request and correlation identifiers. |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Structure | Correlation identifier of a structured log entry. |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Structure | Details segment of a structured log entry: query, database, duration, rows, error code and stack. |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Structure | Metadata segment of a structured log entry: environment, region, custom key, error code, possible cause and fix. |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Structure | Service segment of a structured log entry: name, instance and version. |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Structure | Key (document number and year) of a material document. |
| `ZONST_OC_BTE` | BTE structure | Structure | Settings passed to the OneConnect business transaction event processing: domain, entity, destination, options, endpoints and where conditions. |
| `ZONST_OC_DATE` | Date from/to | Structure | Date range (from and to). |
| `ZONST_OC_EVENTID` | Structure for Eventid | Structure | Event identification for OneConnect: change document object, event ID and five tags. |
| `ZONST_OC_EXCEL_TABLELINE` | Excel table line | Structure | Cell of an Excel sheet (row, column, value and sheet name). |
| `ZONST_OC_FETCH` | for output alv send again json | Structure | Record of data saved for resending, with status, domain, entity, destination, user, message and JSON content. |
| `ZONST_OC_LOG_EXT` | Structure for Log extension | Structure | Log extension record: entity, object, message type, table, key, message text, endpoint and JSON ID. |
| `ZONST_OC_LOG_EXT_ALV` | Structure for Log in ALV | Structure | Log line shown in the OneConnect log display report: icon, date, time, user, entity, key, message and endpoint. |
| `ZONST_OC_LOG_EXTU` | Structure for Log | Structure | Log extension record: entity, object, message type, table, key, comments and endpoint. |
| `ZONST_OC_RSDSWHERE` | Line for WHERE clauses (dynamic selections) | Structure | Line of a dynamic WHERE condition. |
| `ZONST_OC_RSPARAMS` | ABAP: General Structure for PARAMETERS and SELECT-OPTIONS | Structure | General structure for parameters and select-options (name, kind, sign, option, low and high values). |
| `ZONST_OC_VAR` | One Connect variant structure | Structure | Variant value selection (variable, sign and option). |
| `ZONST_OC_VARIANT` | Structure to show variant information | Structure | Variant information shown to the user: field, variable, option, text, type and name. |
| `ZONST_POSITIONS` | Structure to store positions in join | Structure | Field name and its position within a join. |
| `ZONST_RESULT` | Execution Resuls | Structure | Execution result: size of data sent and number of records. |
| `ZONST_RSDS_WHERE` | Structure RSDS_WHERE | Structure | Table name with its list of dynamic WHERE condition lines. |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Structure | Table definition (alias, description, relation, join type and sequence) shown in the OneConnect customizing ALV. |
| `ZONST_VARIANT_VTYPE` | Structure for VTYPE | Structure | Variant variable type with its description. |
| `ZONST_VBELNR` |  | Structure | Range line (sign, option, low and high) for sales and distribution document numbers. |
| `ZONST_WTABLE` | Structure for where | Structure | Table name with a line of WHERE condition text. |
| `ZONTA_DATAPRODC` | Data Product Classification | Table, delivery class A | Classification of data products by process prefix, language, module, submodule, end-to-end process, line of business and solution. |
| `ZONTA_DOMAINS` | Domain | Table, delivery class A | OneConnect domains with their description per language. |
| `ZONTA_OBJ_OC` | Object Customizing for One Connect. | Table, delivery class A | Definition of each OneConnect entity: domain, process, event, change document object, tags, log type, class and version. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Table, delivery class A | Alias assigned to a table so it can be used in OneConnect models. |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Table, delivery class A | Authorization object, fields and values required to access each OneConnect entity. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for One Connect | Table, delivery class A | Background job information (parent and child jobs, program, variant, status) for OneConnect executions per entity. |
| `ZONTA_OC_CDS_PAR` | CDS Parameters | Table, delivery class A | Parameter values for the CDS views used by each OneConnect entity. |
| `ZONTA_OC_COL_ALL` | Column Definition for One Connect. | Table, delivery class A | Column configuration per entity ID, table and alias: alias and key, selection, description and secondary key flags, with position. |
| `ZONTA_OC_COLUMNS` | Column Definition for One Connect. | Table, delivery class A | Column configuration per entity and table: alias and key, selection, description and secondary key flags, with position. |
| `ZONTA_OC_CONV` | Column Definition for One Connect. | Table, delivery class A | Conversion fields configured per entity ID, table and alias, with their alternative field names and aliases. |
| `ZONTA_OC_DDIC` | Table of  DDIC objects per Entity | Table, delivery class A | Dictionary objects associated with each OneConnect entity. |
| `ZONTA_OC_ENDP` | EndPoint data for One Connect | Table, delivery class A | Endpoints (destinations) and transmission medium configured for each OneConnect entity. |
| `ZONTA_OC_EVENTS` | Events for One Connect | Table, delivery class A | Catalog of events available to OneConnect: change document object class, object type and description. |
| `ZONTA_OC_EVT_CON` | Conversion table for Events in One Connect | Table, delivery class C | Conversion of event table names and reference fields for OneConnect events. |
| `ZONTA_OC_EXLOG` | Execution Logs from One Connect App | Table, delivery class A | Execution log of OneConnect: size sent, number of requests, mode, duration, date, time, user and transaction. |
| `ZONTA_OC_FETCH_R` | Fetch Records for One Connect | Table, delivery class A | Header of a record saved for resending: domain, entity, object reference, event, status, destination and change data. |
| `ZONTA_OC_FETCHRP` | Items for Json | Table, delivery class A | Items (JSON content, status, message and return code) of a record saved for resending. |
| `ZONTA_OC_FILTERS` | Table of Variant Variables | Table, delivery class A | Filter conditions (WHERE clauses) per entity, variant, table and field. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for One Connect | Table, delivery class A | Filters in range form (sign, option, low and high) per entity, variant, table and field. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for One Connect | Table, delivery class A | Table structure assigned to each OneConnect object type, with options to omit the client and keep only key fields. |
| `ZONTA_OC_PARAM` | Parameter Customizing for One Connect | Table, delivery class A | General OneConnect configuration parameters (name, kind, sign, option, low and high values). |
| `ZONTA_OC_RESERV` | Reserved words | Table, delivery class A | List of reserved words that cannot be used as names in OneConnect models. |
| `ZONTA_OC_VAR_IT` | One Connect variant table | Table, delivery class A | Variant item values (sign, option, low and high integers) linked to a variant by identifier. |
| `ZONTA_OC_VARATT` | Dynamic Values for Dates One Connect | Table, delivery class A | Dynamic date values available for variants, with description and time window. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates One Connect | Table, delivery class A | Dynamic date values available for variants, with description, time window and an enabled flag. |
| `ZONTA_OC_VARIANT` | One Connect variant table | Table, delivery class A | Variant definitions per entity and table field: variable, type, sign, option, dynamic values and creator. |
| `ZONTA_RELATIONS` | Relation table for One Connect | Table, delivery class C | Table relations (join definition) of each OneConnect entity: main and secondary fields, join type, sequence and alias. |
| `ZONTA_SO_H` | heder sales order | Table, delivery class A | Sales order header data: order, customer, net amount and currency. |
| `ZONTA_SO_ITEM` | sales order item | Table, delivery class A | Sales order item data: product, quantity, units, unit price and currency. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Table, delivery class A | Cluster table where OneConnect stores the selection conditions of a background execution. |
| `ZONTRSDSWHERE` | Line for WHERE clauses (dynamic selections) | Structure | Line of a dynamic WHERE condition. |

<a id="view"></a>

## Dictionary views

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTV_OC_EWMHU` | EWM HUHDR | root table /SCWM/HUHDR | View of extended warehouse management handling units, with handling unit identifier and warehouse number. |
| `ZONTV_OC_ORDIM_C` | View for ORDIM_C | root table /SCWM/ORDIM_C | View of confirmed warehouse tasks in extended warehouse management, with client, warehouse order and warehouse number. |
| `ZONTV_OC_ORDIM_O` | EWM ORDIM O | root table /SCWM/ORDIM_O | View of open warehouse tasks in extended warehouse management, with warehouse number and warehouse order. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for One Connect | row type RSDSSELOPT | List of selection ranges. |
| `ZONTA_TT_VAR_IT` | Table type of zonta_oc_var_it | row type ZONTA_OC_VAR_IT | List of OneConnect variant items. |
| `ZONTA_TT_VARIANT` | Table type for zonta_oc_variant | row type ZONTA_OC_VARIANT | List of OneConnect variants. |
| `ZONTT_COL_ALL` | Columns Table type | row type ZONTA_OC_COL_ALL | List of all column definitions of an entity. |
| `ZONTT_COLUMNS` | Columns Table type | row type ZONTA_OC_COLUMNS | List of column definitions of an entity. |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | row type ZONST_COLUMNS_ALV_EXT | List of columns shown in the entity column editor. |
| `ZONTT_DD03P` | Table type dd03p  for One Connect | row type DD03P | List of Dictionary table fields used to read table structures. |
| `ZONTT_E071` | Table type for E071 | row type E071 | List of transport object entries (E071). |
| `ZONTT_FILTERS` | Filters Table type | row type ZONTA_OC_FILTERS | List of filters of an entity. |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | row type ZONST_LOG_OTEL_CORR | List of correlation IDs attached to log entries. |
| `ZONTT_METADATA_FIELDS` | Table type for metadata fields | row type ZONS_FIELD_METADATA | List of field descriptions (name, offset, length, type, text, key flag, decimals) of one table, nested in the table metadata used to validate OneConnect JSON. |
| `ZONTT_OC_BTE` | Table type | row type ZONST_OC_BTE | List of BTE data sent to OneConnect. |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | row type ZONTA_OC_COLUMNS | List of column definitions of an entity. |
| `ZONTT_OC_DATE` | Date table | row type ZONST_OC_DATE | List of date ranges (from/to). |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | row type ZONTA_OC_DDIC | List of the Dictionary objects that make up an entity. |
| `ZONTT_OC_ENDP` | Table type | row type ZONTA_OC_ENDP | List of endpoint definitions. |
| `ZONTT_OC_LOG_EXT` | Table type | row type ZONST_OC_LOG_EXT | Collection of extended log entries, each with process, table, key, message and endpoint, passed between OneConnect handlers when logging results. |
| `ZONTT_OC_RSDS_SELOPT_T` | Table type for ranges | row type RSDSSELOPT | List of selection ranges. |
| `ZONTT_OC_RSDSWHERE` | Table type for where | row type ZONST_OC_RSDSWHERE | List of WHERE condition lines for dynamic selections. |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | row type ZONST_OC_RSPARAMS | List of parameters and selection options of a variant. |
| `ZONTT_POSITIONS` | Table to store positions | row type ZONST_POSITIONS | List of table positions within a join. |
| `ZONTT_RANGES` | Type table of ranges | row type ZONTA_OC_FRANGES | List of filter ranges of an entity. |
| `ZONTT_RELATIONS` | Table type for Relations table | row type ZONTA_RELATIONS | Set of rows from the OneConnect relations table that link a table to its parent by fields and join type, passed when saving or reading entity relations. |
| `ZONTT_RESULT` | Execution Resuls | row type ZONST_RESULT | List of execution results. |
| `ZONTT_RSDS_WHERE` | Table type RSDS_WHERE | row type ZONST_RSDS_WHERE | List of WHERE condition lines. |
| `ZONTT_TABLE_METADATA` | Table type for metadate table | row type ZONS_TABLE_METADATA | List of table descriptions, each with its field list, used by the OneConnect JSON validator and by the OneConnect structure that carries them. |
| `ZONTT_VBELNR` |  | row type ZONST_VBELNR | List of sales or delivery document numbers. |
| `ZONTT_WTABLE` | Table type for where | row type ZONST_WTABLE | List of WHERE conditions per table. |
| `ZONTTRSDSWHERE` | Where Conditions | row type ZONTRSDSWHERE | List of WHERE conditions built for dynamic selections. |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | domain ZABAP_BOOLEAN | True/false flag. |
| `ZOND_STRING` | String |  |  |
| `ZOND_XSTRING` | XString | domain RAWSTRING | Byte string that holds the content of a message to be sent. |
| `ZONDE_ALIAS` | Use Alias | domain CHAR1 | Flag indicating whether an alias is used. |
| `ZONDE_ALIASFLD` | Field Alias | domain ZONDO_ALIASFLD | Alias of a field in an OneConnect entity. |
| `ZONDE_ALIASTAB` | Table Alias | domain CHAR54 | Alias of a table in an OneConnect entity. |
| `ZONDE_COUNTER` | Counter. | domain INT3 | Sequential counter of an entry within a configuration list. |
| `ZONDE_CREATEAT` | Creation Time | domain TIMEST | Time stamp of when a record was created. |
| `ZONDE_DE_RAW` | Raw value | domain ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Field Description | domain CHAR120 | Description of a field in an OneConnect entity. |
| `ZONDE_DESCRIPTION` | Description | domain CHAR150 | Description text of up to 150 characters. |
| `ZONDE_DESCRIPTIONS` | Description | domain ZONDO_DESCRIPTIONS | Description of a variable or variant. |
| `ZONDE_DESCTAB` | Table Description | domain CHAR120 | Description of a table in an OneConnect entity. |
| `ZONDE_DOMAIN` | Domain | domain CHAR50 | Name of the SAP domain, or functional area, of an entity or data product. |
| `ZONDE_E2E` | E2E Solution Scenario | domain CHAR100 | End-to-end solution scenario that a data product belongs to. |
| `ZONDE_EVENTIDACTN` | Event ID Active | domain XFELD | Flag showing whether the event ID is active. |
| `ZONDE_FIELD50` | Field 50 Char | domain CHAR50 | Free 50-character text element behind the single generic field of an OneConnect structure that holds field-name values. |
| `ZONDE_FIELDM` | Field Main | domain CHAR120 | Main (primary) field of a relation between two tables. |
| `ZONDE_FIELDNAME_LONG` | Field Name | domain CHAR120 | Long field name of up to 120 characters. |
| `ZONDE_FIELDNAME1` | Feldname Part1 | domain FDNAME | First part of a field name. |
| `ZONDE_FIELDNAME2` | Feldname Part2 | domain CHAR100 | Second part of a field name. |
| `ZONDE_FIELDS` | Field Secondary | domain CHAR120 | Secondary field of a relation between two tables. |
| `ZONDE_ID` | ID | domain ZONDO_ID | Six-digit identifier of an OneConnect configuration record. |
| `ZONDE_IDJ` | ID Job | domain CHAR20 | Identifier of a batch job. |
| `ZONDE_INDEX` | ID | domain NUM3 |  |
| `ZONDE_JOINTYP` | Join Type | domain ZONDO_JOINT | Join type between two tables of an entity. |
| `ZONDE_JSON_ID` | JSON ID | domain NUMC10 | Identifier of a JSON message sent by OneConnect. |
| `ZONDE_KEYFLAG` | Key Flag | domain XFELD | Flag marking a field as a key field. |
| `ZONDE_LEVEL` | Level | domain NUM2 | Hierarchy level of a table within an entity. |
| `ZONDE_LOB` | Line of Business(LoB) | domain CHAR100 | Line of business a data product belongs to. |
| `ZONDE_MEMORY` | Memory Deleted | domain BOOLEAN | Flag showing whether the memory was deleted. |
| `ZONDE_MODULE` | Module | domain CHAR10 | SAP module (functional area) a data product belongs to. |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | domain OBJECTCL | Change document object class that identifies which SAP change documents trigger an OneConnect event; used in event and object configuration and in search helps. |
| `ZONDE_OC_COMMENTS` | Comments | domain CHAR88 | Comment text on a log entry. |
| `ZONDE_OC_DESCRIPTION` | Description | domain CHAR250 | Description of an object or event configured in OneConnect. |
| `ZONDE_OC_DURATION` | Duration in Secs | domain ZONDO_OC_NUM30 | Duration of an OneConnect execution, in seconds. |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | domain ZONDO_OC_ENDP_TYPE | Type of destination endpoint: REST or [Apache Kafka®](https://kafka.apache.org/). |
| `ZONDE_OC_EVENTID` | EventID | domain CHAR80 | Identifier of an event, up to 80 characters. |
| `ZONDE_OC_KEY` | Key | domain CHAR20 | Key value of up to 20 characters that identifies a log entry. |
| `ZONDE_OC_LEVEL` | Level | domain NUM3 | Level of a table in the relation hierarchy of an entity. |
| `ZONDE_OC_LOG_TYPE` | Log Type | domain ZONDO_OC_LOG_TYPE | Where OneConnect writes its log: application log or server file. |
| `ZONDE_OC_LOGID` | Execution ID | domain INT10 | Identifier of an OneConnect execution. |
| `ZONDE_OC_MODE` | Execution mode | domain ZONDO_OC_MODE | Execution mode of an OneConnect run: background or online. |
| `ZONDE_OC_NUM30` | Num30 | domain ZONDO_OC_NUM30 | Numeric value of up to 30 digits. |
| `ZONDE_OC_REQ` | Number of Requests | domain ZONDO_OC_NUM30 | Number of requests made in an OneConnect execution. |
| `ZONDE_OC_RSVARSVAR` | Variable type | domain ZONDO_OC_RSVARSVAR | Kind of variable used in selections: table variable or dynamic date/time. |
| `ZONDE_OC_RSVARSVARS` | Variable type | domain ZONDO_OC_RSVARSVARS | Kind of variable for selections (table variable). |
| `ZONDE_OC_SAPVAR` | SAP Variable | domain CHAR50 | Name of the SAP variable (such as a TVARVC entry) used in a selection. |
| `ZONDE_OC_SIBFTYPEID` | Object Type | domain SIBFTYPEID | Business object type name (BOR or class) whose events start an OneConnect process; used in event configuration and object type search helps. |
| `ZONDE_OC_SIZE` | Size of JSON sent | domain ZONDO_OC_NUM30 | Size of the JSON message sent by OneConnect. |
| `ZONDE_OC_STATUS` | Status send json | domain ZOND_OC_STATUS | Processing status of an item in a data send. |
| `ZONDE_OC_STATUS_HEADER` | Status send json | domain ZOND_OC_STATUS | Processing status of the header of a data send. |
| `ZONDE_OC_TABNAME` | Table Name | domain AS4TAB | Name of a table used in an event connection. |
| `ZONDE_OC_TABNAME_CONV` | Conversion Tablename | domain AS4TAB | Name of the table that a conversion applies to, in an event connection. |
| `ZONDE_OC_TAG_DATA` | Tag Data | domain XFELD | Flag that marks whether a tag carries the entity data. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | domain XFELD | Flag that marks whether a tag carries the entity metadata. |
| `ZONDE_OC_TAG1` | Tag1 | domain ZONDO_OC_TAG | Free-text tag value (up to 200 characters) used to label an entity event. |
| `ZONDE_OC_TAG2` | Tag2 | domain ZONDO_OC_TAG | Free-text tag value (up to 200 characters) used to label an entity event. |
| `ZONDE_OC_TAG3` | Tag3 | domain ZONDO_OC_TAG | Free-text tag value (up to 200 characters) used to label an entity event. |
| `ZONDE_OC_TAG4` | Tag4 | domain ZONDO_OC_TAG | Free-text tag value (up to 200 characters) used to label an entity event. |
| `ZONDE_OC_TAG5` | Tag5 | domain ZONDO_OC_TAG | Free-text tag value (up to 200 characters) used to label an entity event. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | domain ZONDO_OC_TRANSMEDIUM | Selects how an OneConnect endpoint sends data: from a table, from a KDOC document, or both. |
| `ZONDE_OC_TRESENAME` | Reserved name | domain ZONDO_OC_OBJNAME | Name of an object reserved by OneConnect. |
| `ZONDE_OC_VERSION` | Object version | domain ZONDO_OC_DDPOSITION | Version number of an entity definition. |
| `ZONDE_OFFSET1` | Offset 1 | domain ZONDO_OFFSET | Start offset of a dynamic date or time variable. |
| `ZONDE_OFFSET2` | Offset 2 | domain ZONDO_OFFSET | End offset of a dynamic date or time variable. |
| `ZONDE_OPTIONF` | Option enabled? | domain XFELD | Flag that indicates whether an option is enabled. |
| `ZONDE_PARENTREL` | Parent Relation | domain TABNAME | Name of the parent table in a relation between entity tables. |
| `ZONDE_PID` | Process ID | domain NUM3 |  |
| `ZONDE_POSITION` | Position | domain NUM2 | Position of a table within a join of an entity. |
| `ZONDE_POSNR` | Item Number | domain POSNR | Item number of a line in a variant. |
| `ZONDE_PROCESS` | Entity | domain CHAR40 | Name of the entity (process) being sent by OneConnect. |
| `ZONDE_PROCPREF` | ProcessID Prefix | domain CHAR12 | Prefix used to build process (entity) identifiers. |
| `ZONDE_REGISTROSN` | Number of Records | domain NUMC4 | Number of records processed or sent. |
| `ZONDE_SELFLAG` | Selection Field | domain XFELD | Flag that marks a column as selected for the entity. |
| `ZONDE_SEQUENCE` | Sequence | domain INT3 | Sequence number that orders the tables of an entity. |
| `ZONDE_SIGN` | Sign | domain ZONDO_SIGN | Sign (+ or -) of a dynamic date or time offset. |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | domain XFELD | Flag that marks a column as a secondary key of the entity table. |
| `ZONDE_SMODULE` | Sub-Module | domain CHAR10 | Sub-module under which an entity is classified. |
| `ZONDE_SOLPG` | Solution Process Group | domain CHAR100 | Solution process group under which an entity is classified. |
| `ZONDE_STRING` | String | domain STRING |  |
| `ZONDE_SUBMNAME` | Submodule Name | domain CHAR100 | Name of the sub-module under which an entity is classified. |
| `ZONDE_SUBSEQUENCE` | Sub-Sequence | domain INT3 | Sub-sequence number that orders tables within a sequence of an entity. |
| `ZONDE_TAG1` | Tag1 | domain STRING | Free-text tag value used to label an event. |
| `ZONDE_TAG2` | Tag2 | domain STRING | Free-text tag value used to label an event. |
| `ZONDE_TAG3` | Tag3 | domain STRING | Free-text tag value used to label an event. |
| `ZONDE_TAG4` | Tag4 | domain STRING | Free-text tag value used to label an event. |
| `ZONDE_TAG5` | Tag5 | domain STRING | Free-text tag value used to label an event. |
| `ZONDE_TYPE` | Type of data | domain ZONDO_TIPE | Classification of an entity as master data, transactional data or configuration. |
| `ZONDE_UPDATEAT` | Last Changed | domain TIMEST | Timestamp of the last change. |
| `ZONDE_UPDATEDBY` | Updated By | domain USNAM | User who last changed the record. |
| `ZONDE_UPDATEDON` | Updated on | domain DATS | Date of the last change. |
| `ZONDE_VDESC` | Variant Description | domain CHAR120 | Description of a variant. |
| `ZONDE_VTYPE` | Variant Type | domain ZONDO_VTYPE | Marks an OneConnect variant line as dynamic or fixed, so its value is either determined at run time or set by configuration. |
| `ZONDE_WHERE` | Where Clause |  | Free-text WHERE condition applied to filter the data of an entity. |
| `ZONDE_WINDOW` | Window | domain ZONDO_WINDOW | Whether a variable is entered with a single value, a double value (range) or no window. |

<a id="doma"></a>

## Domains

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 | One-character true/false flag; "X" means true and blank means false. |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 | Processing status of a data send: process, reprocess or error. |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 | Free-text alias (up to 60 characters) given to a field in an OneConnect entity. |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 | Free-text description of up to 60 characters. |
| `ZONDO_ID` | ID for One Connect | NUMC 6 | Six-digit numeric identifier used for OneConnect configuration records. |
| `ZONDO_JOINT` | Join Type | CHAR 10 | Join type between two tables of an entity: left outer or inner join. |
| `ZONDO_OC_DDPOSITION` | Dictionary: Line item | NUMC 2 | Two-digit position number of an item in a version or dictionary listing. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 | Type of destination to which OneConnect sends data: REST service or Kafka. |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 | Where OneConnect writes its log: SAP application log (SLG1) or a file on the server. |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 | Execution mode of an OneConnect run: background or online. |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 | Numeric-only text domain, 30 digits long, used as the base for OneConnect counters such as request count, duration and JSON size. |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 | Name of an SAP object (up to 30 characters, case sensitive). |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 | Kind of variable used to build selection values: TVARVC table variable or dynamic date/time calculation. |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 | Kind of variable for selections, limited to TVARVC table variables. |
| `ZONDO_OC_TAG` | Tag | CHAR 200 | Free-text tag of up to 200 characters. |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 | How data is transmitted: as a table, as a KDOC, or both. |
| `ZONDO_OFFSET` | Offset | INT2 5 | Small integer offset applied to a date or time in a dynamic variable. |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 | Binary (RAW) value of up to 3200 bytes. |
| `ZONDO_SIGN` | Sign | CHAR 1 | Sign of an offset: plus or minus. |
| `ZONDO_TIPE` | Type | CHAR 1 | Classification of the data of an object: master data, transactional data or configuration. |
| `ZONDO_TYPE` | Type | CHAR 1 | Classification of the data of an object: master data or transactional data. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 | Whether a variant value is dynamic or fixed. |
| `ZONDO_WINDOW` | Window | CHAR 1 | Whether a dynamic variable uses a single parameter, a double parameter, or no window. |

<a id="shlp"></a>

## Search helps

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Search help that lists the change document object classes and object types configured as OneConnect events. |
| `ZONSH_CHD` | Search help for Change doc |  | Search help that lists the change document object classes and object types configured as OneConnect events. |
| `ZONSH_DOMAIN` | Seach help for domain |  | Search help that lists the OneConnect domains by language. |
| `ZONSH_ENTITY` | Entity |  | Search help that lists the entities defined for a OneConnect domain. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Search help that lists the instance IDs of the records saved for resending in OneConnect. |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Search help that lists the object types of the records saved for resending in OneConnect. |
| `ZONSH_TABNAME` | Search help for Table name |  | Search help that lists database table names. |

<a id="msag"></a>

## Message classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_CL_OC` |  | 129 messages | Message class with the texts OneConnect shows for the Data Modeler, entity generation, logging and data selection. |

<a id="nrob"></a>

## Number range objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | number length from ZONDO_ID; intervals are not transported | Number range for the IDs of column definitions stored in table ZONTA_OC_COL_ALL. |
| `ZONR_ENTIT` | Entity for One Connect | number length from ZONDO_ID; intervals are not transported | Number range for the IDs of OneConnect entities. |

<a id="tobj"></a>

## Table maintenance objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | function group  | Customizing object that groups all OneConnect configuration tables for transport and maintenance. |
| `ZONTA_DATAPRODCS` | Data Product Classification | function group ZONFG_DOMAINS | Maintenance object for the data product classification table (process prefix, module, solution). |
| `ZONTA_DOMAINSS` | Domain | function group ZONFG_ONECONNECT | Maintenance object for the list of domains, the top grouping of OneConnect entities. |
| `ZONTA_OBJ_OCS` | Object Customizing for One Connect. | function group ZONFG_ONECONNECT | Maintenance object for the main entity customizing (entity, domain, business process, event and log settings). |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | function group ZONFG_ONECONNECT | Maintenance object for the aliases assigned to tables used in OneConnect entities. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | function group ZONFG_ONECONNECT | Maintenance object for the authorization object and field values that protect each entity. |
| `ZONTA_OC_COL_ALLS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance object for the shared column definitions identified by a column ID. |
| `ZONTA_OC_COLUMNSS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance object for the column definitions of each entity (key, selection and description fields). |
| `ZONTA_OC_CONVS` | Column Definition for One Connect. | function group ZONFG_ONECONNECT | Maintenance object for the column conversion definitions applied to entity fields. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | function group ZONFG_ONECONNECT | Maintenance object for the Dictionary objects associated with each entity. |
| `ZONTA_OC_ENDPS` | EndPoint data for One Connect | function group ZONFG_ONECONNECT | Maintenance object for the endpoints and transmission settings where each entity is sent. |
| `ZONTA_OC_EVENTSS` | Events for One Connect | function group ZONFG_ONECONNECT | Maintenance object for the change document objects and object types that trigger OneConnect events. |
| `ZONTA_OC_EVT_CONS` | Conversion table for Events in One Connect | function group ZONFG_ONECONNECT | Maintenance object for the event conversion table that maps event tables and key fields. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for One Connect | function group ZONFG_OC_FETCH | Maintenance object for the records of data fetched and sent per entity, with status and timestamps. |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for One Connect | function group ZFG_OC_OTY_STR | Maintenance object that links each object type to the structure used for its data. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for One Connect | function group ZONFG_ONECONNECT | Maintenance object for the general OneConnect parameters, such as the destination used for sending. |
| `ZONTA_OC_RESERVS` | Reserved words | function group ZONFG_ONECONNECT | Maintenance object for the list of reserved words that cannot be used as names. |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates One Connect | function group ZONFG_ONECONNECT | Maintenance object for the dynamic date values available for selection variants. |
| `ZONTA_OC_VARIANTS` | One Connect variant table | function group ZONFG_ONECONNECT | Maintenance object for the selection variants saved for each entity. |
| `ZONTA_RELATIONSS` | Relation table for One Connect | function group ZONFG_ONECONNECT | Maintenance object for the relations (joins) between the tables of each entity. |

<a id="vcls"></a>

## View clusters

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objects: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | View cluster for maintaining OneConnect internal customizing: objects, relations, columns, parameters, aliases, domains, reserved words, authorizations and conversions. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS_90001` | Price Conditions | events: CREATE, DELETE, UPDATE; methods: DISPLAY, EXISTENCECHECK; program ZONECONNECT_BUS_90001 | BOR object type for price condition records, with events CREATE, DELETE and UPDATE; key CONDITIONRECORDNO. |
| `ZBUS2075` | Internal Order SUB | events: CREATED_Z; program ZONBO_2075 | Subtype of BUS2075 for internal orders, with events CREATED_Z. |
| `ZBUSONEMD` | Material Document | events: CHANGED, CREATED; program ZONECONNECT_MATERIAL_DOCUMENT | BOR object type for material documents, with events CHANGED and CREATED; key MBLNR and MJAHR. |
| `ZBUSONEPR` | Price Conditions | events: CREATED, DELETE, UPDATE; program ZONECONNECT_PRICE_CONDITIONS | BOR object type for price condition records, with events CREATED, DELETE and UPDATE; key CONDITIONRECORDNO. |
| `ZBUSONESH` | Shipment | events: CHANGED, CREATED, DELETED; methods: DISPLAY, EXISTENCECHECK; program ZONECONNECT_SHIPMENT | BOR object type for shipments, with events CHANGED, CREATED and DELETED; key TKNUM. |

<a id="chdo"></a>

## Change document objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCONNBILL` | Oneconnect Bill Change Document | tables: VBRK | Change document object that records changes to billing document headers (VBRK) for OneConnect. |
| `ZONCONNSHIPMENT` | Oneconnect Shipment Change Document | tables: VTTK | Change document object that records changes to shipment headers (VTTK) for OneConnect. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCONN_EI_MATERIAL_DOCUMENT` | One Connect Material Document Event | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Enhancement implementations of the material document BAdI that raise the OneConnect goods movement events. |
| `ZONEI_DELIVERY_DELETE` |  | HOOK_IMPL | Enhancement that notifies OneConnect when a delivery is deleted. |
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Enhancement that raises a OneConnect event when an internal order is created. |
| `ZONEI_WORKORDER_UPD` |  | BADI_IMPL / WORKORDER_UPDATE / WORKORDER_UPDATE | Enhancement implementation for the work order update BAdI, reserved for OneConnect. |
| `ZONEI_WORKORDER_UPDATE` | WorkOrder Update | BADI_IMPL | Enhancement implementation for work order updates, reserved for OneConnect. |

<a id="enhc"></a>

## Composite enhancements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONECONNECTV2` |  | contains: ZONCONN_EI_MATERIAL_DOCUMENT | Composite enhancement that groups the OneConnect material document event implementation. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_COND_SAVE` | OneConnect Price Condition Real Time | BAdI SD_COND_SAVE_A | Implementation of the price condition save BAdI that sends saved conditions to OneConnect in real time. |
| `ZONCONN_EVENT_BILL` | Event Bill on VA01 | BAdI SD_CIN_LV60AU02 | Implementation of the excise invoice BAdI intended to raise billing events for OneConnect. |
| `ZONCONN_EVENT_GM` | Event Material Document | BAdI MB_DOCUMENT_BADI | Implementation of the material document BAdI that raises a created-event when a goods movement is posted. |
| `ZONIM_HRBAS00INFTY` | OneConnect | BAdI HRBAS00INFTY | Implementation of the HR infotype BAdI that sends organizational data changes to OneConnect. |
| `ZONIM_HRPAD00INFTY` | OneConnect | BAdI HRPAD00INFTY | Implementation of the HR personnel infotype BAdI that sends personnel data changes to OneConnect. |
| `ZONIM_LE_SHIPMENT` | OneConnect Shipment Event | BAdI BADI_LE_SHIPMENT | Implementation of the shipment BAdI that records shipment changes so OneConnect can send them. |
| `ZONIM_WORKORDER_UPD` | Work Order Update | BAdI WORKORDER_UPDATE | Implementation of the work order update BAdI for OneConnect. |

<a id="sush"></a>

## Authorization default values

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFM_BUS2032_FROM_LIKP       RF` | Send Bus2032 from LIKP |  | Authorization defaults for the function that raises sales order change events from outbound deliveries. |
| `ZONFM_COND_PRICE              RF` | Mailversendung als Verbraucher von Ereignissen |  | Authorization defaults for the function that sends price condition records to OneConnect. |
| `ZONFM_OC_PRICE_EVENT          RF` | PRICE CONDITION REAL TIME |  | Authorization defaults for the function that sends price condition changes to OneConnect in real time. |
| `ZONFM_ONE_CONNECT_OPENCURSOR  RF` | OneConnect open cursor in separate task |  | Authorization defaults for the function that sends an OneConnect data package in a separate task. |
| `ZONFM_ONE_CONNECT_OPENCURSOR_ARF` | OneConnect open cursor in separate task |  | Authorization defaults for the function that performs the actual send of an OneConnect data package. |
| `ZONFM_QUEUE_MANAGER           RF` | Mailversendung als Verbraucher von Ereignissen |  | Authorization defaults for the function that receives SAP business object events and triggers OneConnect sends. |

<a id="avas"></a>

## Classifications

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `8D4984DB48ED1FD089EE2CACE46B746D` |  |  | Table logging requirement setting for the OneConnect event configuration table. |

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Commercial license](../../../../COMMERCIAL-LICENSE.md) · Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
