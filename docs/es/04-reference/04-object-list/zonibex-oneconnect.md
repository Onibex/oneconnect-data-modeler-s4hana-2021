[English](../../../en/04-reference/04-object-list/zonibex-oneconnect.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT`

Los 374 objetos de desarrollo del paquete en `abap/ZONIBEX_ONECONNECT/`, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Transacciones](#tran) | 14 |
| [Programas](#prog) | 43 |
| [Clases](#clas) | 28 |
| [Interfaces](#intf) | 4 |
| [Grupos de funciones](#fugr) | 8 |
| [Tablas y estructuras](#tabl) | 68 |
| [Vistas de diccionario](#view) | 3 |
| [Tipos de tabla](#ttyp) | 29 |
| [Elementos de datos](#dtel) | 96 |
| [Dominios](#doma) | 23 |
| [Ayudas de búsqueda](#shlp) | 7 |
| [Clases de mensajes](#msag) | 1 |
| [Objetos de rango de números](#nrob) | 2 |
| [Objetos de mantenimiento de tablas](#tobj) | 20 |
| [Clusters de vistas](#vcls) | 1 |
| [Tipos de objeto BOR](#sobj) | 5 |
| [Objetos de documentos de modificación](#chdo) | 2 |
| [Implementaciones de ampliación](#enho) | 5 |
| [Ampliaciones compuestas](#enhc) | 1 |
| [Implementaciones de BAdI clásicas](#sxci) | 7 |
| [Valores de propuesta de autorización](#sush) | 6 |
| [Clasificaciones](#avas) | 1 |

<a id="tran"></a>

## Transacciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_A_TABLE` | ONECONNECT Send A Tables | programa ZONPG_ONECONNECT_A_TABLES | Transacción para cargar desde un archivo una lista de tablas y enviar sus datos a OneConnect. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | programa ZONPG_OC_ANY_UI | Transacción para enviar los datos de una entidad en un trabajo batch, con selecciones libres. |
| `ZONT_DELETE` | Delete all entities | programa ZONPG_ONECONNECT_DELALL | Transacción para eliminar todas las entidades de OneConnect configuradas o sus datos generados. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Transacción para mantener la configuración interna de OneConnect mediante un cluster de vistas. |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | programa ZONPG_CONVERT_COLUMNS | Transacción para convertir las definiciones de columnas de las entidades a la tabla de columnas más reciente. |
| `ZONT_OC_DELMEM` | Delete memory areas | programa ZONPG_ONECONNECT_DELETE_MEM | Transacción para borrar los datos almacenados de las ejecuciones batch de OneConnect. |
| `ZONT_OC_LOG` | Visualiar Log One Connect | programa ZONRE_OC_DISPLAY_LOG | Transacción para consultar el log transaccional de OneConnect. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Transacción para mantener la tabla de parámetros de OneConnect. |
| `ZONT_OC_SYNCH_META` | Send Metadata to ASK | programa ZONRE_OC_SYNCH_METADATA | Transacción para exportar los metadatos de OneConnect. |
| `ZONT_ONECM` | One Connect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Transacción principal de OneConnect para definir y ejecutar las entidades del Data Modeler. |
| `ZONT_REGEN_ALL` | Regenerate all entities | programa ZONPG_REGENERATE_ALL | Transacción para regenerar las estructuras de todas las entidades de OneConnect o de las seleccionadas. |
| `ZONT_REORG` | Reorganization of objects | programa ZONPG_ONECONNECT_REORG | Transacción para cambiar el sistema original y el responsable de una lista de objetos cargada desde un archivo. |
| `ZONT_REPRO` | OneConnect Json Reprocess | programa ZONRE_OC_FETCH_REPRO | Transacción para revisar y reprocesar los mensajes almacenados de OneConnect. |
| `ZONT_VARIANT` | One Connect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Transacción que inicia el programa principal de OneConnect por su pantalla 1000. |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `Z_PROGRAM_CUD_ZTABLES` | send table to any | Ejecutable | Reporte que crea, modifica, elimina o reenvía un pedido de ejemplo y lo envía a OneConnect. |
| `ZONBO_2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Definición de tipo de objeto de negocio (BOR) para órdenes internas, con el número de orden como clave, usada por OneConnect. |
| `ZONECONNECT_BUS_90001` | Program for object type ZBUS_90001 : Price Conditions | Subroutine pool | Definición de tipo de objeto de negocio (BOR) para registros de condiciones de precio, con el número de registro como clave. |
| `ZONECONNECT_MATERIAL_DOCUMENT` | Program for object type ZBUSONEMD : Material Document | Subroutine pool | Definición de tipo de objeto de negocio (BOR) para documentos de material, con número y ejercicio como clave. |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Definición de tipo de objeto de negocio (BOR) para registros de condiciones de precio, con el número de registro como clave. |
| `ZONECONNECT_SHIPMENT` | Program for object type ZBUSONESH : Shipment | Subroutine pool | Definición de tipo de objeto de negocio (BOR) para transportes (shipments), con el número de transporte como clave. |
| `ZONIN_OC_ANY_ENTITY_F01` | Include ZONPG_OC_ANY_EXECUTOR_F01 | Include | Rutinas del reporte que envía una entidad genérica (ANY): selección libre, resolución de claves, lanzamiento de jobs y extracción de datos. |
| `ZONIN_OC_ANY_ENTITY_TOP` | Include ZONPG_OC_ANY_EXECUTOR_TOP | Include | Pantalla de selección y declaraciones globales del reporte que envía una entidad genérica (ANY). |
| `ZONIN_OC_ANY_WORKER_F01` | Include ZONIN_OC_ANY_WORKGER_F01 | Include | Rutinas del reporte trabajador que lee las claves recibidas y envía los datos de una tabla de una entidad genérica (ANY). |
| `ZONIN_OC_ANY_WORKER_TOP` | Include ZONIN_OC_ANY_WORKGER_TOP | Include | Parámetros y declaraciones globales del reporte trabajador que envía una tabla de una entidad genérica (ANY). |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Rutinas para guardar los metadatos de entidades de OneConnect en un archivo JSON, previsualizarlos o enviarlos a un destino, con log del resultado. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Pantalla de selección del reporte de sincronización de metadatos: rangos de dominio y entidad y opción de guardar en archivo, previsualizar o enviar. |
| `ZONPG_BILLING_WORKER1` | Billing worker | Ejecutable | Reporte trabajador que envía documentos de facturación de una entidad OneConnect configurada, seleccionados por número o fecha. |
| `ZONPG_CONVERT_COLUMNS` | Conversión de tabla de Columnas | Ejecutable | Reporte que traslada las definiciones de columnas de las entidades a la tabla compartida de columnas que usa OneConnect. |
| `ZONPG_JOURNAL_ENTRY_WORKER` |  | Ejecutable | Reporte trabajador que envía cabeceras de documentos contables de una entidad OneConnect configurada, seleccionadas por número. |
| `ZONPG_MM_OPEN_PERIODOS` |  | Ejecutable | Reporte que abre los periodos contables de materiales de una sociedad en un rango de periodos. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Ejecutable | Reporte que envía una entidad genérica (ANY) al destino, seleccionando sus datos por las claves y filtros de la entidad. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch mode | Ejecutable | Reporte para enviar una entidad genérica (ANY) en modo batch: el usuario fija la selección y OneConnect lanza el job en segundo plano. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Ejecutable | Reporte trabajador que envía los datos de una tabla de una entidad genérica (ANY), con las claves recibidas del reporte que lo lanza. |
| `ZONPG_ONECONNECT_A_TABLES` | ONECONNECT A Tables (Pricing) | Ejecutable | Reporte que envía las tablas de condiciones de precio (tablas A) listadas en un archivo cargado y muestra el resultado de cada una. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Ejecutable | Reporte de job en segundo plano que ejecuta un envío de OneConnect con la selección o variante almacenada y registra el resultado en el log batch. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Rutina del reporte batch de OneConnect que reconstruye las condiciones de selección a partir de una variante guardada. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Clases de manejo de eventos de las grillas y del árbol de entidades del programa principal de OneConnect. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Declaraciones globales y constantes del programa principal de OneConnect. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Programa principal de OneConnect para configurar entidades y enviar sus datos: tablas, columnas, filtros, generación de estructuras y ejecución. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Rutinas del programa principal de OneConnect: grillas, guardado de la configuración, generación de estructuras, ejecución y visualización del log. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | Procesamiento de las acciones del usuario en las pantallas del programa principal de OneConnect. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Preparación de las pantallas del programa principal de OneConnect: estados, grillas y listas que ve el usuario. |
| `ZONPG_ONECONNECT_DEL_CUSENT` | Deletion of Entities | Ejecutable | Reporte que elimina una entidad personalizada de OneConnect y sus tablas relacionadas tras confirmación. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Ejecutable | Reporte que elimina todas las entidades de OneConnect, opcionalmente con sus estructuras y tablas generadas, registrando los borrados en una orden de transporte. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Ejecutable | Reporte que limpia las áreas de memoria de jobs en segundo plano de OneConnect ya terminados y, opcionalmente, borra entradas antiguas del log batch. |
| `ZONPG_ONECONNECT_DELSING` | Deletion of Entities | Ejecutable | Reporte que elimina entidades de OneConnect seleccionadas por dominio y entidad, opcionalmente con sus estructuras y tablas generadas. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Ejecutable | Reporte que cambia el responsable y el sistema original de objetos de desarrollo listados en un archivo cargado. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Ejecutable | Reporte que regenera las estructuras de todas las entidades activas de OneConnect, reuniendo los objetos en una orden de transporte. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Rutinas del reporte de regeneración: procesamiento de entidades, registro en la orden de transporte y manejo de sus bloqueos. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Ejecutable | Monitor que muestra, para cada evento de OneConnect configurado, si su configuración de disparo está definida. |
| `ZONRE_OC_DISPLAY_LOG` | Reporte de Log One Connect | Ejecutable | Reporte que muestra el log de aplicación de OneConnect filtrado por fecha, tabla, clave, usuario o tipo de mensaje. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | Include con el manejador de los clics en las funciones de la barra de herramientas del grid de visualización del log de OneConnect. |
| `ZONRE_OC_DISPLAY_LOG_F01` | Include ZONRE_ONI_DISPLAY_LOG_F01 | Include | Aporta las rutinas de lectura y presentación de datos del reporte de log de OneConnect. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Pantalla de selección de la visualización del log de OneConnect: objeto y subobjeto del log de aplicación, entidad, fecha, tabla, clave, usuario, código y programa, más una opción de tipo de resultado. |
| `ZONRE_OC_DISPLAY_LOG_TOP` | Declaración variables para Log One Connect | Include | Declara los datos globales que usa el reporte de log de OneConnect. |
| `ZONRE_OC_FETCH_REPRO` | Report - Repro Fetch Records | Ejecutable | Reporte que lista los mensajes de OneConnect almacenados y permite revisarlos, eliminarlos o reenviarlos. |
| `ZONRE_OC_SYNCH_METADATA` | Send Metadata to ASK | Ejecutable | Reporte que exporta los metadatos de OneConnect de dominios y entidades seleccionados, a un archivo o a un destino remoto. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ON_COND_SAVE` | Imp. class for BAdI imp. ZON_COND_SAVE |  | Implementación de BAdI que envía a OneConnect los cambios de condiciones de precio al grabarlas. |
| `ZCL_IM_ONCONN_EVENT_BILL` | Imp. class for BAdI imp. ZONCONN_EVENT_BILL |  | Implementación de BAdI en la creación de facturas reservada para enviar eventos de facturación a OneConnect. |
| `ZCL_IM_ONCONN_EVENT_GM` | Imp. class for BAdI imp. ZONCONN_EVENT_GM |  | Implementación de BAdI que dispara un evento de OneConnect al contabilizar un documento de movimiento de mercancías. |
| `ZCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY |  | Implementación de BAdI que envía a OneConnect los cambios de estructura organizativa de infotipos de RR.HH. |
| `ZCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY |  | Implementación de BAdI que envía a OneConnect los cambios de datos maestros de personal (infotipos de HCM). |
| `ZCL_IM_ONIM_WORKORDER_UPD` | Imp. class for BAdI imp. ZONIM_WORKORDER_UPD |  | Implementación de BAdI para actualizaciones de órdenes de trabajo reservada para eventos de OneConnect. |
| `ZONCL_DYNAMIC_COMBINER` | DYNAMIC_COMBINER |  | Utilidad que combina dos registros de la misma estructura conservando los valores de campos no vacíos. |
| `ZONCL_DYNAMIC_INTERPRETER` | One Connect Dynamic Interpreter |  | Resuelve valores de selección basados en fechas, horas y variables (como fechas relativas) en rangos de filtro para la extracción de datos. |
| `ZONCL_FETCH_DATA` | Main class One Connect |  | Clase principal de OneConnect que lee datos de SAP, arma el mensaje JSON y lo envía al destino configurado. |
| `ZONCL_FETCH_DATA_V2` | One Connect |  | Clase principal de OneConnect que reúne datos de SAP por entidad, arma el mensaje JSON y lo envía al destino. |
| `ZONCL_GENERIC_LOG` | Generic Log |  | Escribe mensajes genéricos de OneConnect en el log de aplicación de SAP. |
| `ZONCL_IM_ONIM_LE_SHIPMENT` | Imp. class for BAdI imp. ZONIM_LE_SHIPMENT |  | Implementación de BAdI que registra los cambios de transportes como documentos de modificación para OneConnect. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Da acceso al parámetro de OneConnect que controla si los mensajes JSON enviados se guardan en el log. |
| `ZONCL_JSON_VALIDATOR` | validate json to send |  | Comprueba que un mensaje JSON de OneConnect tenga la estructura esperada antes de enviarlo. |
| `ZONCL_MB_DOCUMENT_V2` |  |  | Implementación de BAdI que dispara un evento de OneConnect al crearse un documento de material. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for One Connect |  | Manejador que arma y envía datos JSON de OneConnect para cualquier tabla, vista CDS o condición configurada. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for One Connect procedure |  | Clase base con la lógica compartida que usan los manejadores de OneConnect para leer, filtrar y empaquetar datos de SAP. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for One Connect |  | Apoya las pantallas de configuración de OneConnect: uniones, campos, claves, filtros y exportación de metadatos. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for One Connect |  | Manejador que lee y envía datos de OneConnect para entidades basadas en documentos (KDOC). |
| `ZONCL_OC_LOG` | Process to Log |  | Escribe mensajes de proceso de OneConnect en el log de aplicación de SAP, con opción de guardarlos con commit. |
| `ZONCL_OC_LOG_MSG` | Process message to Log |  | Guarda cada mensaje enviado de OneConnect y su estado para poder reprocesar los que fallaron. |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for One Connect |  | Manejador que lee y envía datos de OneConnect para entidades basadas en tablas. |
| `ZONCL_OC_UTILITY` | OC - Utility |  | Utilidad para seleccionar, cargar y descargar archivos Excel desde SAP GUI. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Manejador que recibe eventos de negocio de SAP y envía los datos relacionados mediante OneConnect. |
| `ZONCL_SAMPLE_CODE` | One Connect Sample Code |  | Implementación de ejemplo que muestra cómo enviar datos propios a OneConnect desde una clase definida por el usuario. |
| `ZONCL_SETGET_CL` | Set/get |  | Objeto único que guarda los filtros de selección vigentes para compartirlos entre partes de OneConnect. |
| `ZONCL_UI2_CL_JSON` | JSON converter |  | Convertidor JSON que usa OneConnect para serializar y deserializar mensajes. Basado en el proyecto de código abierto SAP/abap-to-json (Apache-2.0) — ver [THIRD-PARTY-NOTICES](../../../../THIRD-PARTY-NOTICES.md). |
| `ZONCL_VARIANTS` | Variants |  | Gestiona las variantes de selección de OneConnect: lista tipos de variable, resuelve valores y los guarda. |

<a id="intf"></a>

## Interfaces

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIF_CODE` | One Connect |  | Interfaz para clases propias que envían sus datos a OneConnect. |
| `ZONIF_OC_DATA_HANDLER` | Interface for One Connect |  | Interfaz común de los manejadores de datos de OneConnect: definir contexto, leer, enviar y eliminar datos. |
| `ZONIF_OC_LOG_MSG` | Interface - Log Message |  | Define los códigos de estado y las estructuras usadas para registrar los mensajes enviados de OneConnect. |
| `ZONIF_XCO_CP_BAL_LOG` | XCO CP BAL: Log |  |  |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 módulos de función | Grupo de funciones para mantener las definiciones de estructura asignadas a los tipos de objeto de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | módulo de función |  |
| `ZONFG_DOMAINS` | Function group for Domain View | 2 módulos de función | Grupo de funciones para mantener la tabla de clasificación de productos de datos de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Upper-level extended table maintenance | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | módulo de función |  |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 módulos de función | Grupo de funciones para mantener la tabla de registros de extracción (fetch) de OneConnect. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | módulo de función |  |
| `ZONFG_OC_FUNCTIONS` | Function Group for One Connect | 3 módulos de función, 2 RFC | Grupo de funciones con funciones auxiliares de OneConnect: envío de eventos desde el control de salida, condiciones de precio y eventos de entrega. |
| &nbsp;&nbsp;&#8627; `ZONFM_BUS2032_FROM_LIKP` | Send Bus2032 from LIKP | módulo de función, RFC | Dispara el evento de modificación de los pedidos de venta relacionados con una entrega, por ejemplo al borrarla. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON One Connect | módulo de función | Envía un mensaje de control de salida (NAST) como evento de OneConnect al destino configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | módulo de función, RFC | Envía a OneConnect en tiempo real los registros de condiciones de precio cuando se guardan. |
| `ZONFG_ONE_CONNECT_BATCH` | One Connect Batch Process | 3 módulos de función, 2 RFC | Grupo de funciones para el envío por lotes de OneConnect y el manejo de la cola de eventos. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Mailversendung als Verbraucher von Ereignissen | módulo de función, RFC | Envía a OneConnect los registros de condición de precio de un registro de condición cuando ocurre un evento de precios. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | módulo de función | Ejecuta en lote un envío de OneConnect para una entidad configurada o para cualquier tabla, hacia el destino elegido. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Mailversendung als Verbraucher von Ereignissen | módulo de función, RFC | Receptor de eventos que reenvía a OneConnect un evento de objeto de negocio, incluidas las bajas. |
| `ZONFG_ONE_CONNECT_HCM` | One Connect HCM | 2 módulos de función | Grupo de funciones que envía a OneConnect los cambios de datos maestros de recursos humanos y de datos organizacionales. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | módulo de función | Envía a OneConnect un registro de infotipo de recursos humanos modificado de un empleado. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | módulo de función | Envía a OneConnect un registro modificado de gestión organizacional. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 módulos de función, 2 RFC | Grupo de funciones que envía a su destino las cargas grandes de OneConnect en una tarea separada. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | módulo de función | Envía a su destino una carga JSON de OneConnect y devuelve el resultado del envío. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_OPENCURSOR` | OneConnect open cursor in separate task | módulo de función, RFC | Envía a su destino una carga JSON de OneConnect en una sesión separada y devuelve el resultado. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_OPENCURSOR_A` | OneConnect open cursor in separate task | módulo de función, RFC | Envía a su destino una carga JSON de OneConnect y devuelve el resultado. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 módulos de función | Grupo de funciones para mantener las tablas principales de configuración de OneConnect (dominios, entidades, destinos, parámetros, eventos, variantes, relaciones). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | módulo de función |  |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | módulo de función |  |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONS_BODY` | structure for body json | Estructura | Cuerpo del mensaje JSON de OneConnect: nombre de tabla y filas de datos. |
| `ZONS_FIELD_METADATA` | Fields Metadata | Estructura | Metadatos de un campo del mensaje JSON de OneConnect: nombre, desplazamiento, longitud, tipo, texto, indicador de clave y decimales. |
| `ZONS_ONECONNECT` | Structure for oneconnect | Estructura | Mensaje JSON de OneConnect: propiedades, metadatos de tablas y cuerpo. |
| `ZONS_ONECONNECT_ROOT` | Structure root json | Estructura | Raíz del mensaje JSON de OneConnect. |
| `ZONS_PROPERTIES` | Structure for properties json | Estructura | Propiedades del mensaje JSON de OneConnect: tipo de mensaje, indicadores de cambio y borrado, dominio, entidad, descripción y cinco etiquetas. |
| `ZONS_TABLE_METADATA` | Structure for table metadata | Estructura | Metadatos de una tabla del mensaje JSON de OneConnect: nombre de la tabla y metadatos de sus campos. |
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Estructura | Par de campo y valor de autorización mostrado en el ALV de customizing de OneConnect. |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Estructura | Definición de columna (tabla, campo, alias e indicadores de clave, selección y descripción) mostrada en el ALV de customizing de OneConnect. |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Estructura | Definición de columna del ALV de customizing ampliada con estilos de celda y posición del campo. |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Estructura | Clave (identificador y tipo de objeto) de un centro de trabajo. |
| `ZONST_FIELD50` | Structure Field 50 char | Estructura | Campo de texto único de 50 caracteres. |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Estructura | Entrada de log estructurada (evento, severidad, mensaje, servicio, detalles, contexto y metadatos) al estilo OpenTelemetry. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Estructura | Segmento de contexto de una entrada de log estructurada: identificadores de traza, tramo, usuario, solicitud y correlación. |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Estructura | Identificador de correlación de una entrada de log estructurada. |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Estructura | Segmento de detalles de una entrada de log estructurada: consulta, base de datos, duración, filas, código de error y pila. |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Estructura | Segmento de metadatos de una entrada de log estructurada: entorno, región, clave personalizada, código de error, posible causa y solución. |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Estructura | Segmento de servicio de una entrada de log estructurada: nombre, instancia y versión. |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Estructura | Clave (número y año) de un documento de material. |
| `ZONST_OC_BTE` | BTE structure | Estructura | Parámetros que recibe el procesamiento de eventos BTE de OneConnect: dominio, entidad, destino, opciones, endpoints y condiciones. |
| `ZONST_OC_DATE` | Date from/to | Estructura | Rango de fechas (desde y hasta). |
| `ZONST_OC_EVENTID` | Structure for Eventid | Estructura | Identificación de un evento de OneConnect: objeto de documento de modificación, identificador de evento y cinco etiquetas. |
| `ZONST_OC_EXCEL_TABLELINE` | Excel table line | Estructura | Celda de una hoja de Excel (fila, columna, valor y nombre de hoja). |
| `ZONST_OC_FETCH` | for output alv send again json | Estructura | Registro de datos guardado para reenvío, con estado, dominio, entidad, destino, usuario, mensaje y contenido JSON. |
| `ZONST_OC_LOG_EXT` | Log extension fields | Estructura | Registro de extensión de log: entidad, objeto, tipo de mensaje, tabla, clave, texto, endpoint e identificador JSON. |
| `ZONST_OC_LOG_EXT_ALV` | Estructura de Log para ALV | Estructura | Línea de log mostrada en el reporte de log de OneConnect: icono, fecha, hora, usuario, entidad, clave, mensaje y endpoint. |
| `ZONST_OC_LOG_EXTU` | Log extension fields | Estructura | Registro de extensión de log: entidad, objeto, tipo de mensaje, tabla, clave, comentarios y endpoint. |
| `ZONST_OC_RSDSWHERE` | Línea para cláusulas WHERE (selecciones dinámicas) | Estructura | Línea de una condición WHERE dinámica. |
| `ZONST_OC_RSPARAMS` | ABAP: Estructura general para PARAMETERs y SELECT OPTIONs | Estructura | Estructura general para parámetros y opciones de selección (nombre, tipo, signo, opción, valores inferior y superior). |
| `ZONST_OC_VAR` | One Connect variant structure | Estructura | Selección de valor de variante (variable, signo y opción). |
| `ZONST_OC_VARIANT` | Structure to show variant information | Estructura | Información de variante mostrada al usuario: campo, variable, opción, texto, tipo y nombre. |
| `ZONST_POSITIONS` | Structure to store positions in join | Estructura | Nombre de campo y su posición dentro de una unión de tablas. |
| `ZONST_RESULT` | Execution Resuls | Estructura | Resultado de una ejecución: tamaño de los datos enviados y número de registros. |
| `ZONST_RSDS_WHERE` | Structure RSDS_WHERE | Estructura | Nombre de tabla con su lista de líneas de condición WHERE dinámica. |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Estructura | Definición de tabla (alias, descripción, relación, tipo de unión y secuencia) mostrada en el ALV de customizing de OneConnect. |
| `ZONST_VARIANT_VTYPE` | Structure for VTYPE | Estructura | Tipo de variable de variante con su descripción. |
| `ZONST_VBELNR` |  | Estructura | Línea de rango (signo, opción, inferior y superior) para números de documento de ventas y distribución. |
| `ZONST_WTABLE` | Structure for where | Estructura | Nombre de tabla con una línea de texto de condición WHERE. |
| `ZONTA_DATAPRODC` | Valores de Dominio | Tabla, clase de entrega A | Clasificación de productos de datos por prefijo de proceso, idioma, módulo, submódulo, proceso extremo a extremo, línea de negocio y solución. |
| `ZONTA_DOMAINS` | Valores de Dominio | Tabla, clase de entrega A | Dominios de OneConnect con su descripción por idioma. |
| `ZONTA_OBJ_OC` | Object Customizing for One Connect. | Tabla, clase de entrega A | Definición de cada entidad de OneConnect: dominio, proceso, evento, objeto de documento de modificación, etiquetas, tipo de log, clase y versión. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Tabla, clase de entrega A | Alias asignado a una tabla para usarla en los modelos de OneConnect. |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Tabla, clase de entrega A | Objeto de autorización, campos y valores requeridos para acceder a cada entidad de OneConnect. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for One Connect | Tabla, clase de entrega A | Información de jobs en segundo plano (jobs padre e hijo, programa, variante, estado) de las ejecuciones de OneConnect por entidad. |
| `ZONTA_OC_CDS_PAR` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Valores de parámetros de las vistas CDS que usa cada entidad de OneConnect. |
| `ZONTA_OC_COL_ALL` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Configuración de columnas por identificador de entidad, tabla y alias: alias e indicadores de clave, selección, descripción y clave secundaria, con posición. |
| `ZONTA_OC_COLUMNS` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Configuración de columnas por entidad y tabla: alias e indicadores de clave, selección, descripción y clave secundaria, con posición. |
| `ZONTA_OC_CONV` | Configuración de Columnas para tablas de One Connect | Tabla, clase de entrega A | Campos de conversión configurados por identificador de entidad, tabla y alias, con sus nombres y alias alternativos. |
| `ZONTA_OC_DDIC` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Objetos del diccionario asociados a cada entidad de OneConnect. |
| `ZONTA_OC_ENDP` | Valores de Dominio | Tabla, clase de entrega A | Endpoints (destinos) y medio de transmisión configurados para cada entidad de OneConnect. |
| `ZONTA_OC_EVENTS` | Events for One Connect | Tabla, clase de entrega A | Catálogo de eventos disponibles para OneConnect: clase de objeto de documento de modificación, tipo de objeto y descripción. |
| `ZONTA_OC_EVT_CON` | Conversion table for Events in One Connect | Tabla, clase de entrega C | Conversión de nombres de tabla y campos de referencia de eventos de OneConnect. |
| `ZONTA_OC_EXLOG` | Execution Logs from One Connect App | Tabla, clase de entrega A | Log de ejecuciones de OneConnect: tamaño enviado, número de solicitudes, modo, duración, fecha, hora, usuario y transacción. |
| `ZONTA_OC_FETCH_R` | Fetch Records for One Connect | Tabla, clase de entrega A | Cabecera de un registro guardado para reenvío: dominio, entidad, referencia de objeto, evento, estado, destino y datos de cambio. |
| `ZONTA_OC_FETCHRP` | Items for Json | Tabla, clase de entrega A | Posiciones (contenido JSON, estado, mensaje y código de retorno) de un registro guardado para reenvío. |
| `ZONTA_OC_FILTERS` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Condiciones de filtro (cláusulas WHERE) por entidad, variante, tabla y campo. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for One Connect | Tabla, clase de entrega A | Filtros en forma de rango (signo, opción, inferior y superior) por entidad, variante, tabla y campo. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for One Connect | Tabla, clase de entrega A | Estructura de tabla asignada a cada tipo de objeto de OneConnect, con opciones para omitir el mandante y conservar solo los campos clave. |
| `ZONTA_OC_PARAM` | Configuración de Parámetros para One Connect | Tabla, clase de entrega A | Parámetros generales de configuración de OneConnect (nombre, tipo, signo, opción, valores inferior y superior). |
| `ZONTA_OC_RESERV` | Reserved words | Tabla, clase de entrega A | Lista de palabras reservadas que no se pueden usar como nombres en los modelos de OneConnect. |
| `ZONTA_OC_VAR_IT` | One Connect variant table | Tabla, clase de entrega A | Valores de posición de variante (signo, opción, enteros inferior y superior) enlazados a una variante por identificador. |
| `ZONTA_OC_VARATT` | Dynamic Values for Dates One Connect | Tabla, clase de entrega A | Valores de fecha dinámicos disponibles para variantes, con descripción y ventana de tiempo. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates One Connect | Tabla, clase de entrega A | Valores de fecha dinámicos disponibles para variantes, con descripción, ventana de tiempo e indicador de habilitación. |
| `ZONTA_OC_VARIANT` | One Connect variant table | Tabla, clase de entrega A | Definiciones de variantes por entidad y campo de tabla: variable, tipo, signo, opción, valores dinámicos y creador. |
| `ZONTA_RELATIONS` | Valores de Dominio | Tabla, clase de entrega C | Relaciones entre tablas (definición de uniones) de cada entidad de OneConnect: campos principal y secundario, tipo de unión, secuencia y alias. |
| `ZONTA_SO_H` | heder sales order | Tabla, clase de entrega A | Datos de cabecera de un pedido de ventas: pedido, cliente, importe neto y moneda. |
| `ZONTA_SO_ITEM` | sales order item | Tabla, clase de entrega A | Datos de posición de un pedido de ventas: producto, cantidad, unidades, precio unitario y moneda. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Tabla, clase de entrega A | Tabla de cluster donde OneConnect guarda las condiciones de selección de una ejecución en segundo plano. |
| `ZONTRSDSWHERE` | Línea para cláusulas WHERE (selecciones dinámicas) | Estructura | Línea de una condición WHERE dinámica. |

<a id="view"></a>

## Vistas de diccionario

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTV_OC_EWMHU` | EWM HUHDR | tabla base /SCWM/HUHDR | Vista de las unidades de manipulación de la gestión ampliada de almacenes, con identificador de unidad y número de almacén. |
| `ZONTV_OC_ORDIM_C` | View for ORDIM_C | tabla base /SCWM/ORDIM_C | Vista de tareas de almacén confirmadas de la gestión ampliada de almacenes, con mandante, orden de almacén y número de almacén. |
| `ZONTV_OC_ORDIM_O` | EWM ORDIM O | tabla base /SCWM/ORDIM_O | Vista de tareas de almacén abiertas de la gestión ampliada de almacenes, con número de almacén y orden de almacén. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for One Connect | tipo de línea RSDSSELOPT | Lista de rangos de selección. |
| `ZONTA_TT_VAR_IT` | Table type of zonta_oc_var_it | tipo de línea ZONTA_OC_VAR_IT | Lista de líneas de variantes de OneConnect. |
| `ZONTA_TT_VARIANT` | Table type for zonta_oc_variant | tipo de línea ZONTA_OC_VARIANT | Lista de variantes de OneConnect. |
| `ZONTT_COL_ALL` | Columns Table type | tipo de línea ZONTA_OC_COL_ALL | Lista con todas las definiciones de columnas de una entidad. |
| `ZONTT_COLUMNS` | Columns Table type | tipo de línea ZONTA_OC_COLUMNS | Lista de definiciones de columnas de una entidad. |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | tipo de línea ZONST_COLUMNS_ALV_EXT | Lista de columnas que se muestran en el editor de columnas de una entidad. |
| `ZONTT_DD03P` | Table type dd03p  for One Connect | tipo de línea DD03P | Lista de campos del diccionario (DD03P) usada para leer la estructura de tablas. |
| `ZONTT_E071` | Table type for E071 | tipo de línea E071 | Lista de objetos de transporte (E071). |
| `ZONTT_FILTERS` | Filters Table type | tipo de línea ZONTA_OC_FILTERS | Lista de filtros de una entidad. |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | tipo de línea ZONST_LOG_OTEL_CORR | Lista de identificadores de correlación asociados a los registros de log. |
| `ZONTT_METADATA_FIELDS` | Table type for metadata fields | tipo de línea ZONS_FIELD_METADATA | Lista de descripciones de campo (nombre, desplazamiento, longitud, tipo, texto, indicador de clave, decimales) de una tabla, anidada en los metadatos de tabla usados para validar el JSON de OneConnect. |
| `ZONTT_OC_BTE` | Table type | tipo de línea ZONST_OC_BTE | Lista de datos de eventos BTE que se envían a OneConnect. |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | tipo de línea ZONTA_OC_COLUMNS | Lista de definiciones de columnas de una entidad. |
| `ZONTT_OC_DATE` | Date table | tipo de línea ZONST_OC_DATE | Lista de rangos de fechas (desde/hasta). |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | tipo de línea ZONTA_OC_DDIC | Lista de los objetos del diccionario que componen una entidad. |
| `ZONTT_OC_ENDP` | Table type | tipo de línea ZONTA_OC_ENDP | Lista de definiciones de endpoints. |
| `ZONTT_OC_LOG_EXT` | Table type | tipo de línea ZONST_OC_LOG_EXT | Colección de entradas de log extendido, cada una con proceso, tabla, clave, mensaje y endpoint, que los manejadores de OneConnect se pasan al registrar resultados. |
| `ZONTT_OC_RSDS_SELOPT_T` | Table type for ranges | tipo de línea RSDSSELOPT | Lista de rangos de selección. |
| `ZONTT_OC_RSDSWHERE` | Table type for where | tipo de línea ZONST_OC_RSDSWHERE | Lista de líneas de condición WHERE para selecciones dinámicas. |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | tipo de línea ZONST_OC_RSPARAMS | Lista de parámetros y opciones de selección de una variante. |
| `ZONTT_POSITIONS` | Table to store positions | tipo de línea ZONST_POSITIONS | Lista de posiciones de tablas dentro de un join. |
| `ZONTT_RANGES` | Type table of ranges | tipo de línea ZONTA_OC_FRANGES | Lista de rangos de filtros de una entidad. |
| `ZONTT_RELATIONS` | Table type for Relations table | tipo de línea ZONTA_RELATIONS | Conjunto de filas de la tabla de relaciones de OneConnect que enlazan una tabla con su padre por campos y tipo de unión, usado al guardar o leer relaciones de una entidad. |
| `ZONTT_RESULT` | Execution Resuls | tipo de línea ZONST_RESULT | Lista de resultados de ejecución. |
| `ZONTT_RSDS_WHERE` | Table type RSDS_WHERE | tipo de línea ZONST_RSDS_WHERE | Lista de líneas de condición WHERE. |
| `ZONTT_TABLE_METADATA` | Table type for metadate table | tipo de línea ZONS_TABLE_METADATA | Lista de descripciones de tablas, cada una con su lista de campos, usada por el validador de JSON de OneConnect y por la estructura que las transporta. |
| `ZONTT_VBELNR` |  | tipo de línea ZONST_VBELNR | Lista de números de documentos de ventas o de entrega. |
| `ZONTT_WTABLE` | Table type for where | tipo de línea ZONST_WTABLE | Lista de condiciones WHERE por tabla. |
| `ZONTTRSDSWHERE` | Where Conditions | tipo de línea ZONTRSDSWHERE | Lista de condiciones WHERE armadas para selecciones dinámicas. |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | dominio ZABAP_BOOLEAN | Indicador verdadero/falso. |
| `ZOND_STRING` | String |  |  |
| `ZOND_XSTRING` | XString | dominio RAWSTRING | Cadena de bytes que contiene el contenido de un mensaje a enviar. |
| `ZONDE_ALIAS` | Use Alias | dominio CHAR1 | Indicador de si se usa un alias. |
| `ZONDE_ALIASFLD` | Alias Campo | dominio ZONDO_ALIASFLD | Alias de un campo en una entidad de OneConnect. |
| `ZONDE_ALIASTAB` | Alias Tabla | dominio CHAR54 | Alias de una tabla en una entidad de OneConnect. |
| `ZONDE_COUNTER` | Counter. | dominio INT3 | Contador secuencial de un registro dentro de una lista de configuración. |
| `ZONDE_CREATEAT` | Creation Time | dominio TIMEST | Marca de tiempo de la creación de un registro. |
| `ZONDE_DE_RAW` | ID único global para objeto de Dictionary ABAP | dominio ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Descripción Campo | dominio CHAR120 | Descripción de un campo en una entidad de OneConnect. |
| `ZONDE_DESCRIPTION` | Description | dominio CHAR150 | Texto de descripción de hasta 150 caracteres. |
| `ZONDE_DESCRIPTIONS` | Description | dominio ZONDO_DESCRIPTIONS | Descripción de una variable o de una variante. |
| `ZONDE_DESCTAB` | Descripción Tabla | dominio CHAR120 | Descripción de una tabla en una entidad de OneConnect. |
| `ZONDE_DOMAIN` | Dominio | dominio CHAR50 | Nombre del dominio de SAP o área funcional de una entidad o producto de datos. |
| `ZONDE_E2E` | Solución E2E | dominio CHAR100 | Escenario de solución de extremo a extremo al que pertenece un producto de datos. |
| `ZONDE_EVENTIDACTN` | Event ID Active | dominio XFELD | Indicador de si el ID de evento está activo. |
| `ZONDE_FIELD50` | Field 50 Char | dominio CHAR50 | Elemento de texto libre de 50 caracteres detrás del único campo genérico de una estructura de OneConnect que guarda nombres de campo. |
| `ZONDE_FIELDM` | Campo Principal | dominio CHAR120 | Campo principal de una relación entre dos tablas. |
| `ZONDE_FIELDNAME_LONG` | Nombre de campo | dominio CHAR120 | Nombre de campo largo de hasta 120 caracteres. |
| `ZONDE_FIELDNAME1` | Nombre de campo | dominio FDNAME | Primera parte de un nombre de campo. |
| `ZONDE_FIELDNAME2` | Nombre de campo | dominio CHAR100 | Segunda parte de un nombre de campo. |
| `ZONDE_FIELDS` | Campo Secundario | dominio CHAR120 | Campo secundario de una relación entre dos tablas. |
| `ZONDE_ID` | ID | dominio ZONDO_ID | Identificador de seis dígitos de un registro de configuración de OneConnect. |
| `ZONDE_IDJ` | ID Job | dominio CHAR20 | Identificador de un job por lotes. |
| `ZONDE_INDEX` | ID | dominio NUM3 |  |
| `ZONDE_JOINTYP` | Tipo Unión | dominio ZONDO_JOINT | Tipo de unión entre dos tablas de una entidad. |
| `ZONDE_JSON_ID` | JSON ID | dominio NUMC10 | Identificador de un mensaje JSON enviado por OneConnect. |
| `ZONDE_KEYFLAG` | Campo llave | dominio XFELD | Indicador que marca un campo como campo llave. |
| `ZONDE_LEVEL` | Level | dominio NUM2 | Nivel jerárquico de una tabla dentro de una entidad. |
| `ZONDE_LOB` | Línea de Negocio(LoB) | dominio CHAR100 | Línea de negocio a la que pertenece un producto de datos. |
| `ZONDE_MEMORY` | Memory Deleted | dominio BOOLEAN | Indicador de si la memoria fue borrada. |
| `ZONDE_MODULE` | Dominio | dominio CHAR10 | Módulo de SAP (área funcional) al que pertenece un producto de datos. |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | dominio OBJECTCL | Clase de objeto de documentos de modificación de SAP que identifica qué cambios disparan un evento de OneConnect; usada en la configuración de eventos y objetos y en ayudas de búsqueda. |
| `ZONDE_OC_COMMENTS` | Comments | dominio CHAR88 | Texto de comentario de una entrada de log. |
| `ZONDE_OC_DESCRIPTION` | Description | dominio CHAR250 | Descripción de un objeto o evento configurado en OneConnect. |
| `ZONDE_OC_DURATION` | Duration in Secs | dominio ZONDO_OC_NUM30 | Duración de una ejecución de OneConnect, en segundos. |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | dominio ZONDO_OC_ENDP_TYPE | Tipo de punto de destino: REST o [Apache Kafka®](https://kafka.apache.org/). |
| `ZONDE_OC_EVENTID` | EventID | dominio CHAR80 | Identificador de un evento, de hasta 80 caracteres. |
| `ZONDE_OC_KEY` | Key | dominio CHAR20 | Valor clave de hasta 20 caracteres que identifica una entrada de log. |
| `ZONDE_OC_LEVEL` | Proceso | dominio NUM3 | Nivel de una tabla en la jerarquía de relaciones de una entidad. |
| `ZONDE_OC_LOG_TYPE` | Log Type | dominio ZONDO_OC_LOG_TYPE | Dónde escribe OneConnect su registro: log de aplicación o archivo del servidor. |
| `ZONDE_OC_LOGID` | Execution ID | dominio INT10 | Identificador de una ejecución de OneConnect. |
| `ZONDE_OC_MODE` | Execution mode | dominio ZONDO_OC_MODE | Modo de ejecución de una corrida de OneConnect: en segundo plano o en línea. |
| `ZONDE_OC_NUM30` | Num30 | dominio ZONDO_OC_NUM30 | Valor numérico de hasta 30 dígitos. |
| `ZONDE_OC_REQ` | Número de Req. | dominio ZONDO_OC_NUM30 | Cantidad de solicitudes realizadas en una ejecución de OneConnect. |
| `ZONDE_OC_RSVARSVAR` | Variable type | dominio ZONDO_OC_RSVARSVAR | Clase de variable usada en selecciones: variable de tabla o fecha u hora dinámica. |
| `ZONDE_OC_RSVARSVARS` | Variable type | dominio ZONDO_OC_RSVARSVARS | Clase de variable para selecciones (variable de tabla). |
| `ZONDE_OC_SAPVAR` | SAP Variable | dominio CHAR50 | Nombre de la variable de SAP (por ejemplo una entrada de TVARVC) usada en una selección. |
| `ZONDE_OC_SIBFTYPEID` | Object Type | dominio SIBFTYPEID | Nombre del tipo de objeto de negocio (BOR o clase) cuyos eventos inician un proceso de OneConnect; usado en la configuración de eventos y en ayudas de búsqueda. |
| `ZONDE_OC_SIZE` | Size of JSON sent | dominio ZONDO_OC_NUM30 | Tamaño del mensaje JSON enviado por OneConnect. |
| `ZONDE_OC_STATUS` | Status send json | dominio ZOND_OC_STATUS | Estado de procesamiento de un elemento en un envío de datos. |
| `ZONDE_OC_STATUS_HEADER` | Status send json | dominio ZOND_OC_STATUS | Estado de procesamiento de la cabecera de un envío de datos. |
| `ZONDE_OC_TABNAME` | Nombre de tabla | dominio AS4TAB | Nombre de una tabla usada en una conexión de eventos. |
| `ZONDE_OC_TABNAME_CONV` | Nombre de tabla | dominio AS4TAB | Nombre de la tabla a la que se aplica una conversión, en una conexión de eventos. |
| `ZONDE_OC_TAG_DATA` | Tag Data | dominio XFELD | Indicador que señala si la etiqueta lleva los datos de la entidad. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | dominio XFELD | Indicador que señala si la etiqueta lleva los metadatos de la entidad. |
| `ZONDE_OC_TAG1` | Tag1 | dominio ZONDO_OC_TAG | Valor de etiqueta de texto libre (hasta 200 caracteres) que sirve para identificar un evento de entidad. |
| `ZONDE_OC_TAG2` | Tag2 | dominio ZONDO_OC_TAG | Valor de etiqueta de texto libre (hasta 200 caracteres) que sirve para identificar un evento de entidad. |
| `ZONDE_OC_TAG3` | Tag3 | dominio ZONDO_OC_TAG | Valor de etiqueta de texto libre (hasta 200 caracteres) que sirve para identificar un evento de entidad. |
| `ZONDE_OC_TAG4` | Tag4 | dominio ZONDO_OC_TAG | Valor de etiqueta de texto libre (hasta 200 caracteres) que sirve para identificar un evento de entidad. |
| `ZONDE_OC_TAG5` | Tag5 | dominio ZONDO_OC_TAG | Valor de etiqueta de texto libre (hasta 200 caracteres) que sirve para identificar un evento de entidad. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | dominio ZONDO_OC_TRANSMEDIUM | Indica cómo envía datos un endpoint de OneConnect: desde una tabla, desde un documento KDOC o ambos. |
| `ZONDE_OC_TRESENAME` | Reserved name | dominio ZONDO_OC_OBJNAME | Nombre de un objeto reservado por OneConnect. |
| `ZONDE_OC_VERSION` | Versión de la entidad | dominio ZONDO_OC_DDPOSITION | Número de versión de la definición de una entidad. |
| `ZONDE_OFFSET1` | Offset 1 | dominio ZONDO_OFFSET | Desplazamiento inicial de una variable dinámica de fecha u hora. |
| `ZONDE_OFFSET2` | Offset 2 | dominio ZONDO_OFFSET | Desplazamiento final de una variable dinámica de fecha u hora. |
| `ZONDE_OPTIONF` | Option enabled? | dominio XFELD | Indicador de si una opción está habilitada. |
| `ZONDE_PARENTREL` | Relación Padre | dominio TABNAME | Nombre de la tabla padre en una relación entre tablas de una entidad. |
| `ZONDE_PID` | Dominio | dominio NUM3 |  |
| `ZONDE_POSITION` | Position | dominio NUM2 | Posición de una tabla dentro del join de una entidad. |
| `ZONDE_POSNR` | Item Number | dominio POSNR | Número de posición de una línea de una variante. |
| `ZONDE_PROCESS` | Proceso | dominio CHAR40 | Nombre de la entidad (proceso) que envía OneConnect. |
| `ZONDE_PROCPREF` | Dominio | dominio CHAR12 | Prefijo con el que se construyen los identificadores de proceso (entidad). |
| `ZONDE_REGISTROSN` | Número de Registros | dominio NUMC4 | Cantidad de registros procesados o enviados. |
| `ZONDE_SELFLAG` | Campo Selección | dominio XFELD | Indicador que marca una columna como seleccionada para la entidad. |
| `ZONDE_SEQUENCE` | Secuencia | dominio INT3 | Número de secuencia que ordena las tablas de una entidad. |
| `ZONDE_SIGN` | Sign | dominio ZONDO_SIGN | Signo (+ o -) de un desplazamiento dinámico de fecha u hora. |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | dominio XFELD | Indicador que marca una columna como clave secundaria de la tabla de la entidad. |
| `ZONDE_SMODULE` | Dominio | dominio CHAR10 | Submódulo bajo el que se clasifica una entidad. |
| `ZONDE_SOLPG` | Grupo de Proceso de Soluciones | dominio CHAR100 | Grupo de procesos de solución bajo el que se clasifica una entidad. |
| `ZONDE_STRING` | String | dominio STRING |  |
| `ZONDE_SUBMNAME` | Nombre Submódulo | dominio CHAR100 | Nombre del submódulo bajo el que se clasifica una entidad. |
| `ZONDE_SUBSEQUENCE` | Sub-Secuencia | dominio INT3 | Número de subsecuencia que ordena las tablas dentro de una secuencia de una entidad. |
| `ZONDE_TAG1` | Tag1 | dominio STRING | Valor de etiqueta de texto libre que sirve para identificar un evento. |
| `ZONDE_TAG2` | Tag2 | dominio STRING | Valor de etiqueta de texto libre que sirve para identificar un evento. |
| `ZONDE_TAG3` | Tag3 | dominio STRING | Valor de etiqueta de texto libre que sirve para identificar un evento. |
| `ZONDE_TAG4` | Tag4 | dominio STRING | Valor de etiqueta de texto libre que sirve para identificar un evento. |
| `ZONDE_TAG5` | Tag5 | dominio STRING | Valor de etiqueta de texto libre que sirve para identificar un evento. |
| `ZONDE_TYPE` | Type of data | dominio ZONDO_TIPE | Clasificación de una entidad como datos maestros, transaccionales o de configuración. |
| `ZONDE_UPDATEAT` | Last Changed | dominio TIMEST | Marca de tiempo de la última modificación. |
| `ZONDE_UPDATEDBY` | Updated By | dominio USNAM | Usuario que modificó el registro por última vez. |
| `ZONDE_UPDATEDON` | Updated on | dominio DATS | Fecha de la última modificación. |
| `ZONDE_VDESC` | Campo Principal | dominio CHAR120 | Descripción de una variante. |
| `ZONDE_VTYPE` | Campo Principal | dominio ZONDO_VTYPE | Marca una línea de variante de OneConnect como dinámica o fija: su valor se determina al ejecutar o lo fija la configuración. |
| `ZONDE_WHERE` | Where Clause |  | Condición WHERE de texto libre que filtra los datos de una entidad. |
| `ZONDE_WINDOW` | Window | dominio ZONDO_WINDOW | Indica si una variable se captura con un valor, con dos valores (rango) o sin ventana. |

<a id="doma"></a>

## Dominios

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 | Indicador de un carácter verdadero/falso; "X" es verdadero y en blanco es falso. |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 | Estado de procesamiento de un envío de datos: procesar, reprocesar o error. |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 | Alias de texto libre (hasta 60 caracteres) que se da a un campo en una entidad de OneConnect. |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 | Descripción de texto libre de hasta 60 caracteres. |
| `ZONDO_ID` | ID for One Connect | NUMC 6 | Identificador numérico de seis dígitos usado en los registros de configuración de OneConnect. |
| `ZONDO_JOINT` | Tipo de Datos | CHAR 10 | Tipo de unión entre dos tablas de una entidad: unión externa izquierda o unión interna. |
| `ZONDO_OC_DDPOSITION` | Posición Versión | NUMC 2 | Número de posición de dos dígitos de un elemento en una lista de versión o de diccionario. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 | Tipo de destino al que OneConnect envía los datos: servicio REST o Kafka. |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 | Dónde escribe OneConnect su registro: el log de aplicación de SAP (SLG1) o un archivo en el servidor. |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 | Modo de ejecución de una corrida de OneConnect: en segundo plano o en línea. |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 | Dominio de texto solo numérico de 30 dígitos, base de los contadores de OneConnect como número de solicitudes, duración y tamaño del JSON. |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 | Nombre de un objeto de SAP (hasta 30 caracteres, distingue mayúsculas y minúsculas). |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 | Clase de variable usada para armar valores de selección: variable de tabla TVARVC o cálculo dinámico de fecha u hora. |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 | Clase de variable para selecciones, limitada a variables de tabla TVARVC. |
| `ZONDO_OC_TAG` | Tag | CHAR 200 | Etiqueta de texto libre de hasta 200 caracteres. |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 | Cómo se transmiten los datos: como tabla, como KDOC o ambos. |
| `ZONDO_OFFSET` | Offset | INT2 5 | Desplazamiento entero pequeño aplicado a una fecha o una hora en una variable dinámica. |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 | Valor binario (RAW) de hasta 3200 bytes. |
| `ZONDO_SIGN` | Sign | CHAR 1 | Signo de un desplazamiento: más o menos. |
| `ZONDO_TIPE` | Type | CHAR 1 | Clasificación de los datos de un objeto: datos maestros, datos transaccionales o configuración. |
| `ZONDO_TYPE` | Tipo de Datos | CHAR 1 | Clasificación de los datos de un objeto: datos maestros o datos transaccionales. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 | Indica si el valor de una variante es dinámico o fijo. |
| `ZONDO_WINDOW` | Window | CHAR 1 | Indica si una variable dinámica usa un parámetro simple, un parámetro doble o ninguna ventana. |

<a id="shlp"></a>

## Ayudas de búsqueda

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Ayuda de búsqueda que lista las clases de objeto de documento de modificación y los tipos de objeto configurados como eventos de OneConnect. |
| `ZONSH_CHD` | Search help for Change doc |  | Ayuda de búsqueda que lista las clases de objeto de documento de modificación y los tipos de objeto configurados como eventos de OneConnect. |
| `ZONSH_DOMAIN` | Seach help for domain |  | Ayuda de búsqueda que lista los dominios de OneConnect por idioma. |
| `ZONSH_ENTITY` | Entity |  | Ayuda de búsqueda que lista las entidades definidas para un dominio de OneConnect. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Ayuda de búsqueda que lista los identificadores de instancia de los registros guardados para reenvío en OneConnect. |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Ayuda de búsqueda que lista los tipos de objeto de los registros guardados para reenvío en OneConnect. |
| `ZONSH_TABNAME` | Search help for Table name |  | Ayuda de búsqueda que lista nombres de tablas de base de datos. |

<a id="msag"></a>

## Clases de mensajes

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_CL_OC` |  | 129 mensajes | Clase de mensajes con los textos que OneConnect muestra en el Data Modeler, la generación de entidades, el registro y la selección de datos. |

<a id="nrob"></a>

## Objetos de rango de números

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de numeración para los identificadores de las definiciones de columnas guardadas en la tabla ZONTA_OC_COL_ALL. |
| `ZONR_ENTIT` | Entity for One Connect | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de numeración para los identificadores de las entidades de OneConnect. |

<a id="tobj"></a>

## Objetos de mantenimiento de tablas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | grupo de funciones  | Objeto de customizing que agrupa todas las tablas de configuración de OneConnect para su transporte y mantenimiento. |
| `ZONTA_DATAPRODCS` | Data Product Classification | grupo de funciones ZONFG_DOMAINS | Objeto de mantenimiento de la tabla de clasificación de productos de datos (prefijo de proceso, módulo, solución). |
| `ZONTA_DOMAINSS` | Domain | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de la lista de dominios, la agrupación superior de las entidades de OneConnect. |
| `ZONTA_OBJ_OCS` | Object Customizing for One Connect. | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de la configuración principal de entidades (entidad, dominio, proceso de negocio, evento y registro). |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los alias asignados a las tablas usadas en las entidades de OneConnect. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento del objeto de autorización y los valores de campo que protegen cada entidad. |
| `ZONTA_OC_COL_ALLS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de las definiciones de columnas compartidas, identificadas por un ID de columna. |
| `ZONTA_OC_COLUMNSS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de las definiciones de columnas de cada entidad (campos clave, de selección y de descripción). |
| `ZONTA_OC_CONVS` | Column Definition for One Connect. | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de las definiciones de conversión de columnas aplicadas a los campos de las entidades. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los objetos del diccionario asociados a cada entidad. |
| `ZONTA_OC_ENDPS` | EndPoint data for One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los puntos finales y la configuración de transmisión a los que se envía cada entidad. |
| `ZONTA_OC_EVENTSS` | Events for One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los objetos de documentos de cambio y tipos de objeto que disparan eventos de OneConnect. |
| `ZONTA_OC_EVT_CONS` | Conversion table for Events in One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de la tabla de conversión de eventos que relaciona tablas de eventos y campos clave. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for One Connect | grupo de funciones ZONFG_OC_FETCH | Objeto de mantenimiento de los registros de datos obtenidos y enviados por entidad, con estado y marcas de tiempo. |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for One Connect | grupo de funciones ZFG_OC_OTY_STR | Objeto de mantenimiento que relaciona cada tipo de objeto con la estructura usada para sus datos. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los parámetros generales de OneConnect, como el destino usado para los envíos. |
| `ZONTA_OC_RESERVS` | Reserved words | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de la lista de palabras reservadas que no pueden usarse como nombres. |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de los valores dinámicos de fecha disponibles para las variantes de selección. |
| `ZONTA_OC_VARIANTS` | One Connect variant table | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de las variantes de selección guardadas para cada entidad. |
| `ZONTA_RELATIONSS` | Relation table for One Connect | grupo de funciones ZONFG_ONECONNECT | Objeto de mantenimiento de las relaciones (uniones) entre las tablas de cada entidad. |

<a id="vcls"></a>

## Clusters de vistas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objetos: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | Cluster de vistas para mantener el customizing interno de OneConnect: objetos, relaciones, columnas, parámetros, alias, dominios, palabras reservadas, autorizaciones y conversiones. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS_90001` | Price Conditions | eventos: CREATE, DELETE, UPDATE; métodos: DISPLAY, EXISTENCECHECK; programa ZONECONNECT_BUS_90001 | Tipo de objeto BOR para registros de condiciones de precio, con los eventos CREATE, DELETE y UPDATE; clave CONDITIONRECORDNO. |
| `ZBUS2075` | Internal Order SUB | eventos: CREATED_Z; programa ZONBO_2075 | Subtipo de BUS2075 para órdenes internas, con los eventos CREATED_Z. |
| `ZBUSONEMD` | Material Document | eventos: CHANGED, CREATED; programa ZONECONNECT_MATERIAL_DOCUMENT | Tipo de objeto BOR para documentos de material, con los eventos CHANGED y CREATED; clave MBLNR y MJAHR. |
| `ZBUSONEPR` | Price Conditions | eventos: CREATED, DELETE, UPDATE; programa ZONECONNECT_PRICE_CONDITIONS | Tipo de objeto BOR para registros de condiciones de precio, con los eventos CREATED, DELETE y UPDATE; clave CONDITIONRECORDNO. |
| `ZBUSONESH` | Shipment | eventos: CHANGED, CREATED, DELETED; métodos: DISPLAY, EXISTENCECHECK; programa ZONECONNECT_SHIPMENT | Tipo de objeto BOR para transportes, con los eventos CHANGED, CREATED y DELETED; clave TKNUM. |

<a id="chdo"></a>

## Objetos de documentos de modificación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCONNBILL` | Oneconnect Bill Change Document | tablas: VBRK | Objeto de documentos de modificación que registra los cambios en las cabeceras de facturas (VBRK) para OneConnect. |
| `ZONCONNSHIPMENT` | Oneconnect Shipment Change Document | tablas: VTTK | Objeto de documentos de modificación que registra los cambios en las cabeceras de transporte (VTTK) para OneConnect. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCONN_EI_MATERIAL_DOCUMENT` | One Connect Material Document Event | BADI_IMPL / MB_DOCUMENT_BADI / MB_GOODSMOVEMENT | Implementaciones del BAdI de documento de material que generan los eventos de movimiento de mercancías de OneConnect. |
| `ZONEI_DELIVERY_DELETE` |  | HOOK_IMPL | Enhancement que avisa a OneConnect cuando se elimina una entrega. |
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Enhancement que genera un evento de OneConnect al crear una orden interna. |
| `ZONEI_WORKORDER_UPD` |  | BADI_IMPL / WORKORDER_UPDATE / WORKORDER_UPDATE | Implementación de enhancement del BAdI de actualización de órdenes de trabajo, reservada para OneConnect. |
| `ZONEI_WORKORDER_UPDATE` | WorkOrder Update | BADI_IMPL | Implementación de enhancement para actualizaciones de órdenes de trabajo, reservada para OneConnect. |

<a id="enhc"></a>

## Ampliaciones compuestas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONECONNECTV2` |  | contiene: ZONCONN_EI_MATERIAL_DOCUMENT | Enhancement compuesto que agrupa la implementación del evento de documento de material de OneConnect. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_COND_SAVE` | OneConnect Price Condition Real Time | BAdI SD_COND_SAVE_A | Implementación del BAdI de grabación de condiciones de precio que envía a OneConnect las condiciones grabadas en tiempo real. |
| `ZONCONN_EVENT_BILL` | Event Bill on VA01 | BAdI SD_CIN_LV60AU02 | Implementación del BAdI de factura de impuestos especiales pensada para generar eventos de facturación de OneConnect. |
| `ZONCONN_EVENT_GM` | Event Material Document | BAdI MB_DOCUMENT_BADI | Implementación del BAdI de documentos de material que genera un evento de creación al contabilizar un movimiento de mercancías. |
| `ZONIM_HRBAS00INFTY` | OneConnect | BAdI HRBAS00INFTY | Implementación del BAdI de infotipos de HR que envía a OneConnect los cambios de datos organizativos. |
| `ZONIM_HRPAD00INFTY` | OneConnect | BAdI HRPAD00INFTY | Implementación del BAdI de infotipos de personal de HR que envía a OneConnect los cambios de datos de personal. |
| `ZONIM_LE_SHIPMENT` | OneConnect Shipment Event | BAdI BADI_LE_SHIPMENT | Implementación del BAdI de transportes que registra los cambios de transporte para que OneConnect los envíe. |
| `ZONIM_WORKORDER_UPD` | Work Order Update | BAdI WORKORDER_UPDATE | Implementación del BAdI de actualización de órdenes de trabajo para OneConnect. |

<a id="sush"></a>

## Valores de propuesta de autorización

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFM_BUS2032_FROM_LIKP       RF` | Send Bus2032 from LIKP |  | Valores de autorización por defecto de la función que dispara eventos de cambio de pedidos de venta a partir de entregas. |
| `ZONFM_COND_PRICE              RF` | Mailversendung als Verbraucher von Ereignissen |  | Valores de autorización por defecto de la función que envía registros de condiciones de precio a OneConnect. |
| `ZONFM_OC_PRICE_EVENT          RF` | PRICE CONDITION REAL TIME |  | Valores de autorización por defecto de la función que envía a OneConnect los cambios de condiciones de precio en tiempo real. |
| `ZONFM_ONE_CONNECT_OPENCURSOR  RF` | OneConnect open cursor in separate task |  | Valores de autorización por defecto de la función que envía un paquete de datos de OneConnect en una tarea separada. |
| `ZONFM_ONE_CONNECT_OPENCURSOR_ARF` | OneConnect open cursor in separate task |  | Valores de autorización por defecto de la función que realiza el envío de un paquete de datos de OneConnect. |
| `ZONFM_QUEUE_MANAGER           RF` | Mailversendung als Verbraucher von Ereignissen |  | Valores de autorización por defecto de la función que recibe eventos de objetos de negocio de SAP y dispara envíos de OneConnect. |

<a id="avas"></a>

## Clasificaciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `8D4984DB48ED1FD089EE2CACE46B746D` |  |  | Ajuste del requisito de registro de cambios de la tabla de configuración de eventos de OneConnect. |

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Licencia comercial](../../../../COMMERCIAL-LICENSE.md) · Apache Kafka y el logotipo de Kafka son marcas comerciales de la Apache Software Foundation. SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
