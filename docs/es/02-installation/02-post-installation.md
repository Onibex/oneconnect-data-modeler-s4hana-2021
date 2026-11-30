[English](../../en/02-installation/02-post-installation.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Pasos después de la importación

Los paquetes traen el código y las definiciones de los objetos, pero no el contenido de las tablas ni la configuración del sistema. Esta página enumera lo que el código espera encontrar después de la importación. Cada paso dice solo lo que muestran el repositorio y los datos de origen; los valores dependen de cada instalación.

## 1. Destino RFC

Los datos se envían por una conexión HTTP abierta desde un destino mantenido en el sistema (transacción `SM59`). El destino en sí no forma parte de los paquetes.

| Destino | Uso | Lo usan |
|---|---|---|
| El nombre del parámetro `RFC_DESTINATION` | Destino principal para enviar los datos. Si el parámetro no está definido, el código usa el nombre `ONIBEX_KDOCS`. | `ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`, `ZONCL_OC_LOG_MSG` y los manejadores de eventos de transacción de negocio de `ZONIBEX_BTE` |
| El nombre del parámetro `RFC_SECONDARY` | Se usa cuando falla el envío por el destino principal. Si está vacío, se escribe un error en el log de aplicación. | `ZONCL_OC_BASE_HANDLER` |
| El nombre del parámetro `RFC_OTEL` | Recibe los errores como mensajes de log JSON cuando `ERROR_JSON` vale `X`. Si está vacío, se escribe un error en el log de aplicación. | `ZONCL_OC_BASE_HANDLER` |

Manual: [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md).

## 2. Parámetros

Los parámetros son las entradas de la tabla `ZONTA_OC_PARAM`. Se mantienen con la transacción `ZONT_OC_PARAM` (mantenimiento de tabla de `ZONTA_OC_PARAM`) o mediante el cluster de vistas de la transacción `ZONT_INTCUST`. Los datos de origen tienen 24 entradas:

| Parámetro | Valor en los datos de origen | Qué muestra el código |
|---|---|---|
| `DEBUGRT` | vacío | — |
| `ERROR_JSON` | `X` | Con `X`, los errores también se envían como mensaje de log JSON al destino de `RFC_OTEL` (`ZONCL_OC_BASE_HANDLER`). |
| `JSON_TO_DB` | `X` | Parámetro nombrado por la interfaz de log `ZONIF_OC_LOG_MSG` para guardar el mensaje en la base de datos. |
| `JSON_TO_LOG` | `X` | — |
| `MAX_JSON_SIZE` | `8000000` | Límite de tamaño que se compara con el de cada mensaje JSON antes de enviarlo (`ZONCL_OC_BASE_HANDLER`). |
| `MAX_NO_JOBS` | `5` | — |
| `OPEN_CURSOR_OFFSET` | `1000` | Tamaño de paquete al leer datos con `OPEN CURSOR`; si el parámetro no existe, se usa la cantidad de registros de la entidad. |
| `OPEN_MAX_RECORDS` | `100` | Cantidad máxima de registros, leída por `ZONCL_OC_ANY_HANDLER`. |
| `PROCESS_LOG` | `X` | Con `X`, el log de proceso se escribe en el log de aplicación (subobjeto `PROCESS_LOG`). |
| `RFC_DESTINATION` | Se ajusta en cada instalación | Destino con el que se envían los datos (ver el paso 1). |
| `RFC_OTEL` | Se ajusta en cada instalación | Destino del log de errores en JSON (ver el paso 1). |
| `RFC_SECONDARY` | vacío | Destino que se usa cuando falla el envío por el destino principal (ver el paso 1). |
| `SEND_IMM` | vacío | Lo lee `ZONCL_OC_TABLE_HANDLER` como indicador de envío inmediato. |
| `SET_TRY_OFF` | vacío | Lo leen `ZONCL_FETCH_DATA` y `ZONCL_OC_BASE_HANDLER`. |
| `SYSID` | `X` | — |
| `SYSTEM_OPEN` | `X` | Lo lee el programa principal `ZONPG_ONECONNECT_CUST_EXE`. |
| `TAG2` | Se ajusta en cada instalación | Lo lee el programa principal `ZONPG_ONECONNECT_CUST_EXE`. |
| `TAG3` | Se ajusta en cada instalación | Lo lee el programa principal `ZONPG_ONECONNECT_CUST_EXE`. |
| `TEST` | `t` | — |
| `TRANSMISSION_MEDIUM` | `T` | Define qué se envía: `T` (mensajes de tabla), `K` (mensajes de documento) o `B` (ambos); cualquier otro valor se comporta como `T` (`ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`). |
| `USE_ALIAS` | vacío | Opción de alias, leída por `ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`, `ZONCL_OC_ANY_HANDLER` y otras clases. |
| `USE_ALIAS_ANY` | `X` | Opción de alias para las entidades genéricas (ANY), leída por `ZONCL_OC_ANY_HANDLER`. |
| `USE_RESEND_JSON` | `X` | Lo leen `ZONCL_OC_ANY_HANDLER` y `ZONCL_OC_BASE_HANDLER`. |
| `WAIT_JOBS` | `2` | Valor de espera del programa de jobs en segundo plano de las entidades ANY; se usa 900 cuando vale 0 (`ZONIN_OC_ANY_ENTITY_F01`). |

Los valores marcados "Se ajusta en cada instalación" son propios de cada sistema y no se publican. Un guion indica que el código no muestra más que la lectura del parámetro.

Manual: [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md).

A continuación se listan las demás tablas `ZONTA_*` con datos en el sistema de origen. Su contenido no viaja en los paquetes de abapGit y se prepara en cada instalación.

| Tabla | Función | Entradas en los datos de origen |
|---|---|---|
| `ZONTA_DATAPRODC` | Clasificación de data products por prefijo de proceso, idioma, módulo, submódulo, proceso de punta a punta, línea de negocio y solución. | 83 |
| `ZONTA_DOMAINS` | Dominios de OneConnect con su descripción por idioma. | 27 |
| `ZONTA_OC_EVENTS` | Catálogo de eventos disponibles para OneConnect: clase de objeto de documento de modificación, tipo de objeto y descripción. | 157 |
| `ZONTA_OC_RESERV` | Palabras reservadas que no pueden usarse como nombres en los modelos de OneConnect. | 13 |
| `ZONTA_OC_VARDYN` | Valores de fecha dinámicos disponibles para las variantes, con descripción, ventana de tiempo e indicador de habilitado. | 17 |

## 3. Rangos de números

El paquete `ZONIBEX_ONECONNECT` contiene las definiciones de dos objetos de rango de números. Los intervalos no forman parte del paquete.

| Objeto | Uso |
|---|---|
| `ZONR_ENTIT` | IDs de las entidades de OneConnect. |
| `ZONR_COL_A` | IDs de las definiciones de columnas guardadas en `ZONTA_OC_COL_ALL`. |

El código toma el siguiente número del intervalo `01` de cada objeto. Cuando no se puede obtener un número, el programa principal muestra el mensaje "Please configure Z Range".

Manual: [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md).

## 4. Logs de aplicación

El código escribe en el log de aplicación bajo el objeto `ZONI_OC`. Los paquetes no incluyen el objeto de log, por lo que hay que crearlo (transacción `SLG0`). El subobjeto es el dominio de la entidad, `PROCESS_LOG` para el log de proceso y `FETCH_LOG` para el reprocesamiento de mensajes guardados. El sistema de origen tiene estos subobjetos de `ZONI_OC` (los textos son los del sistema de origen):

| Subobjeto | Texto |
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

El grupo de funciones `ZONFG_OC_BTE` de `ZONIBEX_BTE` tiene 11 módulos de función. El nombre de cada módulo de proceso lleva el número de su evento.

| Módulo de función | Evento | Qué hace |
|---|---|---|
| `ZONFM_PROCESS_00001030` | `00001030` | Dispara el envío de documentos contables cuando se contabiliza el documento. |
| `ZONFM_PROCESS_00001050` | `00001050` | Dispara el envío de documentos contables contabilizados para el libro mayor presupuestario. |
| `ZONFM_PROCESS_00001320` | `00001320` | Envía los datos maestros de clientes cuando se crea o modifica un cliente. |
| `ZONFM_PROCESS_00001421` | `00001421` | Envía los datos maestros de proveedores cuando se crea o modifica un proveedor. |
| `ZONFM_PROCESS_00002310` | `00002310` | Dispara el envío de los datos maestros de cuentas del libro mayor cuando se crea o modifica una cuenta. |
| `ZONFM_PROCESS_RBUS1093` | `RBUS1093` | Envía los cambios de tipos de cambio (insertados, modificados o eliminados). |
| `ZONFM_PROCESS_00001420` | `00001420` | Interfaz del evento; no contiene procesamiento. |
| `ZONFM_PROCESS_0001421` | `00001421` | Interfaz de proveedor, con el número escrito con un cero menos; no contiene procesamiento. |
| `ZONFM_BTE_PROCESS` | ninguno | Módulo de actualización que envía los datos de una entidad configurada a su destino. |
| `ZONFM_BTE_PROCESS_ACCTDOC` | ninguno | Módulo de actualización que prepara y envía los datos de documentos contables. |
| `ZONFM_BTE_PROCESS_GL` | ninguno | Módulo de actualización que prepara y envía los datos de sociedad de las cuentas del libro mayor. |

Los manejadores se ejecutan solo para procesos definidos como entidades de OneConnect de tipo `BTE_PROCESS`. Los datos de origen no traen configuración de eventos de transacción de negocio, y el registro de los módulos en SAP no forma parte del repositorio. Ver también la [referencia del paquete](../04-reference/03-zonibex-bte.md) y el manual [FI Module: Real-Time Events Reference](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md).

## 6. Enlaces de eventos

**Eventos que genera el código.** Estos objetos generan eventos de objetos de negocio de SAP (`SWE_EVENT_CREATE`):

| Tipo de objeto | Evento | Lo genera | Cuándo |
|---|---|---|---|
| `BUS2017` | `CREATED` | `ZCL_IM_ONCONN_EVENT_GM` | Se contabiliza un documento de movimiento de mercancías. |
| `ZBUSONEMD` | `CREATED` | `ZONCL_MB_DOCUMENT_V2` | Se crea un documento de material. |
| `BUS2032` | `CHANGED` | `ZONFM_BUS2032_FROM_LIKP` | Cambia un pedido de venta relacionado con una entrega. |
| `BUS1022` | `created`, `changed` | `ZONCL_CENTRAL_BOR_EVENT`, `ZXAISU05` | Se crea o modifica un activo fijo. |
| `ZBUSMEADOC` | `created` | `ZONCL_CENTRAL_BOR_EVENT` | Se crea un documento de medición. |
| `BUS2001` | `created`, `changed` | `ZONCL_CENTRAL_BOR_EVENT` (desde `ZCL_IM_ONIMPROJDEF_UPDATE`) | Se crea o actualiza una definición de proyecto. |

**Tipos de objeto BOR.** El repositorio incluye los tipos de objeto BOR (`SOBJ`) que nombra el código. Cada uno apunta a su programa de implementación:

| Tipo de objeto | Programa | Paquete |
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

**Receptores.** El módulo de función `ZONFM_QUEUE_MANAGER` y la clase `ZONCL_QUEUE_MANAGER` reciben los eventos y disparan el envío de OneConnect. El reporte `ZONRE_OC_CONFIG_EVENT_CHECK` muestra, para cada evento de `ZONTA_OC_EVENTS`, si su configuración está hecha, y puede agregar las entradas en `SWEC` y en la tabla de enlaces de eventos (`SWE2`): el tipo de receptor es `ONECONNECT_` seguido del evento, y el receptor es `ZONFM_QUEUE_MANAGER` o `ZONCL_QUEUE_MANAGER`. Los datos de origen no traen enlaces de eventos.

Manual: [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md).

## 7. Transacciones y autorizaciones

**Transacciones.** El paquete `ZONIBEX_ONECONNECT` contiene estas transacciones:

| Transacción | Programa o vista | Función |
|---|---|---|
| `ZONT_ONECM` | `ZONPG_ONECONNECT_CUST_EXE` | Definir y ejecutar las entidades del Data Modeler. |
| `ZONT_VARIANT` | `ZONPG_ONECONNECT_CUST_EXE` | Iniciar el programa principal en su pantalla de selección para trabajar con variantes. |
| `ZONT_BATCH_ENTITY` | `ZONPG_OC_ANY_UI` | Enviar los datos de una entidad en un job en segundo plano con selecciones libres. |
| `ZONT_A_TABLE` | `ZONPG_ONECONNECT_A_TABLES` | Cargar una lista de tablas desde un archivo y enviar sus datos. |
| `ZONT_OC_LOG` | `ZONRE_OC_DISPLAY_LOG` | Mostrar el log de OneConnect. |
| `ZONT_REPRO` | `ZONRE_OC_FETCH_REPRO` | Revisar y reprocesar mensajes guardados. |
| `ZONT_OC_PARAM` | Mantenimiento de tabla de `ZONTA_OC_PARAM` | Mantener la tabla de parámetros de OneConnect. |
| `ZONT_INTCUST` | Cluster de vistas `ZONT_INTCUST` | Mantener el customizing interno. |
| `ZONT_OC_SYNCH_META` | `ZONRE_OC_SYNCH_METADATA` | Exportar los metadatos de las entidades. |
| `ZONT_REGEN_ALL` | `ZONPG_REGENERATE_ALL` | Regenerar las estructuras de las entidades. |
| `ZONT_DELETE` | `ZONPG_ONECONNECT_DELALL` | Eliminar todas las entidades configuradas y, opcionalmente, sus objetos generados. |
| `ZONT_OC_DELMEM` | `ZONPG_ONECONNECT_DELETE_MEM` | Eliminar los datos guardados de las ejecuciones en lote. |
| `ZONT_OC_CONVERT` | `ZONPG_CONVERT_COLUMNS` | Convertir las definiciones de columnas de las entidades a la tabla de columnas compartida. |
| `ZONT_REORG` | `ZONPG_ONECONNECT_REORG` | Cambiar el sistema original y el responsable de objetos listados en un archivo. |

**Objetos de autorización.** Los paquetes no contienen objetos de autorización (`SUSO`).

**Valores por defecto de autorizaciones (`SUSH`).** El paquete `ZONIBEX_ONECONNECT` contiene los valores por defecto de seis módulos de función:

| Módulo de función | Función | Objeto de autorización en los valores por defecto |
|---|---|---|
| `ZONFM_BUS2032_FROM_LIKP` | Genera el evento de cambio de los pedidos de venta de una entrega. | ninguno |
| `ZONFM_COND_PRICE` | Envía registros de condiciones de precio a OneConnect. | `S_RFC` |
| `ZONFM_OC_PRICE_EVENT` | Envía a OneConnect los cambios de condiciones de precio en tiempo real. | ninguno |
| `ZONFM_ONE_CONNECT_OPENCURSOR` | Envía un paquete de datos en una tarea separada. | ninguno |
| `ZONFM_ONE_CONNECT_OPENCURSOR_ARF` | Realiza el envío de un paquete de datos. | ninguno |
| `ZONFM_QUEUE_MANAGER` | Recibe eventos de objetos de negocio y dispara el envío. | `S_RFC` |

Manual: [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

← Anterior: [Importar los paquetes con abapGit](01-import-with-abapgit.md) · Siguiente: [Manuales de uso](../03-user-manuals/README.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
