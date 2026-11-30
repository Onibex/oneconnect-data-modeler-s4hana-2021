**English** · [Español](../../es/04-reference/01-zonibex-oneconnect.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT — Core of the OneConnect Data Modeler

ZONIBEX_ONECONNECT is the main package of the OneConnect Data Modeler. It lets a consultant define OneConnect entities (data products) from SAP tables, columns, joins and filters, and sends their data as JSON messages to the configured destinations. It also holds the configuration tables, the event triggers, the batch execution, the logging and the reprocessing of messages.

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical designer for table joins, the upload of entities, fields and filters from Excel, and the automatic sending of output-control messages as events. For the complete product, contact contact@onibex.com.

## What it does

- **Entity definition and execution.** The main program `ZONPG_ONECONNECT_CUST_EXE` (transaction `ZONT_ONECM`) defines entities: tables, columns, joins, filters, authorizations and endpoints. It generates the structures and runs the send. `ZONCL_OC_CUSTOMIZING` supports the configuration screens.
- **Data extraction and sending.** `ZONCL_FETCH_DATA_V2` reads the SAP data per entity, builds the JSON message and sends it to the destination. The handlers `ZONCL_OC_TABLE_HANDLER`, `ZONCL_OC_KDOC_HANDLER` and `ZONCL_OC_ANY_HANDLER` cover table-based, document-based and generic (ANY) entities. `ZONCL_JSON_VALIDATOR` and `ZONCL_UI2_CL_JSON` handle the JSON message; `ZONCL_UI2_CL_JSON` is based on the open-source project SAP/abap-to-json (Apache-2.0; see [THIRD-PARTY-NOTICES](../../../THIRD-PARTY-NOTICES.md)).
- **Batch and generic (ANY) entities.** `ZONPG_OC_ANY_UI` and `ZONPG_OC_ANY_ENTITY` launch background jobs with free selections, `ZONPG_OC_ANY_WORKER` sends the data of each table, and `ZONPG_ONECONNECT_BATCH` runs a send with a stored selection or variant. The function groups `ZONFG_ONE_CONNECT_BATCH` and `ZONFG_ONE_CONNECT_OPENCURS` send large packages in separate tasks.
- **Real-time events.** `ZONCL_QUEUE_MANAGER` receives SAP business events and triggers the send. BAdI implementations send changes of goods movements (`ZONCONN_EVENT_GM`), material documents (`ZONCL_MB_DOCUMENT_V2`), price conditions (`ZON_COND_SAVE`), shipments (`ZONIM_LE_SHIPMENT`) and HR master and organizational data (`ZONIM_HRPAD00INFTY`, `ZONIM_HRBAS00INFTY`). The enhancements `ZONEI_DELIVERY_DELETE` and `ZONEI_INTERNAL_ORDER` notify OneConnect when a delivery is deleted or an internal order is created. `ZONFM_OC_EVENTSEND` sends as an event the output-control message (NAST) that the calling program passes to it.
- **Selection variants and filters.** `ZONCL_VARIANTS` and `ZONCL_DYNAMIC_INTERPRETER` manage variants and resolve relative dates and variable values into filter ranges.
- **Logging and reprocessing.** `ZONCL_OC_LOG`, `ZONCL_GENERIC_LOG` and `ZONCL_OC_LOG_MSG` write to the SAP application log and store each sent message with its status. `ZONRE_OC_DISPLAY_LOG` displays the log and `ZONRE_OC_FETCH_REPRO` lists stored messages to review, delete or resend.
- **Metadata and maintenance.** `ZONRE_OC_SYNCH_METADATA` exports the entity metadata to a file or a remote destination. `ZONPG_REGENERATE_ALL` regenerates entity structures, and `ZONPG_ONECONNECT_DELALL` deletes entities with their generated objects. The view cluster `ZONT_INTCUST` maintains the internal customizing.
- **Extensibility.** The interface `ZONIF_CODE` and the example class `ZONCL_SAMPLE_CODE` show how a custom class sends its own data to OneConnect.

## Main entry points

| Transaction / program | Purpose |
|---|---|
| `ZONT_ONECM` | Main transaction: define and run the entities of the Data Modeler. |
| `ZONT_VARIANT` | Starts the main program on its selection screen to work with variants. |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Send the data of an entity in a background job using free selections. |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Display the OneConnect log by date, table, key, user or message type. |
| `ZONT_REPRO` (`ZONRE_OC_FETCH_REPRO`) | Review and reprocess stored messages. |
| `ZONT_OC_PARAM` | Maintain the OneConnect parameter table. |
| `ZONT_INTCUST` | Maintain the internal customizing through the view cluster. |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | Export the entity metadata to a file or send it to a destination. |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenerate the structures of all active entities. |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Upload a list of pricing condition tables and send their data. |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Delete all configured entities and, optionally, their generated objects. |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Clean the data of finished batch executions and, optionally, old batch log entries. |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Move entity column definitions into the shared column table. |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Change the original system and owner of objects listed in a file. |
| `ZONPG_ONECONNECT_BATCH` | Background job program that runs a send with a stored selection or variant. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor that shows whether the trigger configuration of each OneConnect event is in place. |

## Tables

| Table | Role |
|---|---|
| `ZONTA_DOMAINS`, `ZONTA_DATAPRODC` | Domains (top grouping of entities) and classification of data products. |
| `ZONTA_OBJ_OC` | Entity definition: domain, process, event, change document object, tags, log type and class. |
| `ZONTA_OC_COL_ALL`, `ZONTA_OC_COLUMNS` | Column configuration per entity and table. |
| `ZONTA_OC_CONV` | Conversion fields per entity, table and alias. |
| `ZONTA_RELATIONS`, `ZONTA_OC_ANYALIA` | Joins between the tables of an entity and the aliases assigned to tables. |
| `ZONTA_OC_DDIC` | Dictionary objects associated with each entity. |
| `ZONTA_OC_AUTH` | Authorization object, fields and values required to access each entity. |
| `ZONTA_OC_ENDP` | Endpoints and transmission medium of each entity. |
| `ZONTA_OC_PARAM` | General configuration parameters. |
| `ZONTA_OC_RESERV` | Reserved words that cannot be used as names. |
| `ZONTA_OC_EVENTS`, `ZONTA_OC_EVT_CON`, `ZONTA_OC_OTY_STR` | Catalog of events, conversion of event tables and structure assigned to each object type. |
| `ZONTA_OC_FILTERS`, `ZONTA_OC_FRANGES` | Filter conditions and range filters per entity, table and field. |
| `ZONTA_OC_VARIANT`, `ZONTA_OC_VAR_IT`, `ZONTA_OC_VARDYN` | Variant definitions, their item values and the available dynamic date values. |
| `ZONTA_OC_BATCH`, `ZONTCONNECTBATCH` | Background job information per entity and stored selection conditions of a background execution. |
| `ZONTA_OC_FETCH_R`, `ZONTA_OC_FETCHRP` | Header and items of the records saved for resending (status, destination, JSON content, message). |

## SAP standard objects used

| Object | Type | Use |
|---|---|---|
| `SD_COND_SAVE_A` | BAdI | Sends price condition changes when they are saved. |
| `MB_DOCUMENT_BADI` | BAdI | Raises events when goods movements and material documents are posted. |
| `BADI_LE_SHIPMENT` | BAdI | Records shipment changes so they can be sent. |
| `HRPAD00INFTY`, `HRBAS00INFTY` | BAdIs | Send HR personnel and organizational data changes. |
| `SAPMV50A` (`USEREXIT_DELETE_DOCUMENT`) | Enhancement point | Notifies OneConnect when an outbound delivery is deleted. |
| `SAPMKAUF` (`SICHERN`) | Enhancement point | Raises an event when an internal order is created. |
| `BUS2017`, `BUS2032` | BOR object types | Events for goods movements (created) and sales orders from deliveries (changed). |
| `ZONCONNSHIPMENT` | Change document object | Changes of shipment headers (`VTTK`). |
| `SWE_EVENT_CREATE` | Function module | Raises the business events. |
| `BAL_*` function modules | Function modules | SAP application log: create, save, search, display and delete. |
| `JOB_OPEN`, `JOB_CLOSE` | Function modules | Schedule the background jobs of batch sends. |
| `TRINT_*` function modules | Function modules | Collect generated objects in a transport request. |
| `NAST` | Table | Output-control message passed to `ZONFM_OC_EVENTSEND`. |
| `SM30`, `SM34` | Transactions | Maintenance of the parameter table and the view cluster. |

The internal order and material document events are raised for the BOR object types `ZBUS2075` and `ZBUSONEMD`, included in this package with their implementation programs `ZONBO_2075` and `ZONECONNECT_MATERIAL_DOCUMENT`.

## Related user manuals

- [Entity creation and main customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Batch mode entity sending](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md)
- [Sending data with the ANY entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md)
- [OneConnect parameter adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md)
- [Working with logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Working with variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md)
- [JSON reprocessing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md)
- [SAP transactions and roles required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- [Object list of this package (374 objects)](04-object-list/zonibex-oneconnect.md)

← Previous: [Reference](README.md) · Next: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
