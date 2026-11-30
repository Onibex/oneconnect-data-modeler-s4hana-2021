[English](../../en/04-reference/01-zonibex-oneconnect.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT — Núcleo del OneConnect Data Modeler

ZONIBEX_ONECONNECT es el paquete principal del OneConnect Data Modeler. Permite definir entidades de OneConnect (data products) a partir de tablas, columnas, uniones y filtros de SAP, y envía sus datos como mensajes JSON a los destinos configurados. También contiene las tablas de configuración, los disparadores de eventos, la ejecución por lotes, el registro (log) y el reprocesamiento de mensajes.

**Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: el diseñador gráfico de uniones de tablas, la carga de entidades, campos y filtros desde Excel y el envío automático de mensajes de control de salida como eventos. Para el producto completo, escriba a contact@onibex.com.

## Qué hace

- **Definición y ejecución de entidades.** El programa principal `ZONPG_ONECONNECT_CUST_EXE` (transacción `ZONT_ONECM`) define las entidades: tablas, columnas, uniones, filtros, autorizaciones y endpoints. Genera las estructuras y ejecuta el envío. `ZONCL_OC_CUSTOMIZING` da soporte a las pantallas de configuración.
- **Extracción y envío de datos.** `ZONCL_FETCH_DATA_V2` lee los datos de SAP por entidad, arma el mensaje JSON y lo envía al destino. Los manejadores `ZONCL_OC_TABLE_HANDLER`, `ZONCL_OC_KDOC_HANDLER` y `ZONCL_OC_ANY_HANDLER` cubren las entidades basadas en tablas, en documentos y genéricas (ANY). `ZONCL_JSON_VALIDATOR` y `ZONCL_UI2_CL_JSON` tratan el mensaje JSON; `ZONCL_UI2_CL_JSON` se basa en el proyecto de código abierto SAP/abap-to-json (Apache-2.0; ver [THIRD-PARTY-NOTICES](../../../THIRD-PARTY-NOTICES.md)).
- **Lotes y entidades genéricas (ANY).** `ZONPG_OC_ANY_UI` y `ZONPG_OC_ANY_ENTITY` lanzan jobs en segundo plano con selecciones libres, `ZONPG_OC_ANY_WORKER` envía los datos de cada tabla y `ZONPG_ONECONNECT_BATCH` ejecuta un envío con una selección o variante guardada. Los grupos de funciones `ZONFG_ONE_CONNECT_BATCH` y `ZONFG_ONE_CONNECT_OPENCURS` envían paquetes grandes en tareas separadas.
- **Eventos en tiempo real.** `ZONCL_QUEUE_MANAGER` recibe eventos de negocio de SAP y dispara el envío. Implementaciones de BAdI envían los cambios de movimientos de mercancías (`ZONCONN_EVENT_GM`), documentos de material (`ZONCL_MB_DOCUMENT_V2`), condiciones de precio (`ZON_COND_SAVE`), transportes (`ZONIM_LE_SHIPMENT`) y datos maestros y organizativos de RR. HH. (`ZONIM_HRPAD00INFTY`, `ZONIM_HRBAS00INFTY`). Las mejoras `ZONEI_DELIVERY_DELETE` y `ZONEI_INTERNAL_ORDER` avisan a OneConnect cuando se borra una entrega o se crea una orden interna. `ZONFM_OC_EVENTSEND` envía como evento el mensaje de control de salida (NAST) que le pasa el programa que lo llama.
- **Variantes de selección y filtros.** `ZONCL_VARIANTS` y `ZONCL_DYNAMIC_INTERPRETER` gestionan las variantes y convierten fechas relativas y valores de variables en rangos de filtro.
- **Log y reprocesamiento.** `ZONCL_OC_LOG`, `ZONCL_GENERIC_LOG` y `ZONCL_OC_LOG_MSG` escriben en el log de aplicación de SAP y guardan cada mensaje enviado con su estado. `ZONRE_OC_DISPLAY_LOG` muestra el log y `ZONRE_OC_FETCH_REPRO` lista los mensajes guardados para revisarlos, borrarlos o reenviarlos.
- **Metadatos y mantenimiento.** `ZONRE_OC_SYNCH_METADATA` exporta los metadatos de las entidades a un archivo o a un destino remoto. `ZONPG_REGENERATE_ALL` regenera las estructuras de las entidades y `ZONPG_ONECONNECT_DELALL` borra entidades con sus objetos generados. El clúster de vistas `ZONT_INTCUST` mantiene el customizing interno.
- **Extensibilidad.** La interfaz `ZONIF_CODE` y la clase de ejemplo `ZONCL_SAMPLE_CODE` muestran cómo una clase propia envía sus datos a OneConnect.

## Puntos de entrada

| Transacción / programa | Propósito |
|---|---|
| `ZONT_ONECM` | Transacción principal: definir y ejecutar las entidades del Data Modeler. |
| `ZONT_VARIANT` | Inicia el programa principal en su pantalla de selección para trabajar con variantes. |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Enviar los datos de una entidad en un job en segundo plano con selecciones libres. |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Mostrar el log de OneConnect por fecha, tabla, clave, usuario o tipo de mensaje. |
| `ZONT_REPRO` (`ZONRE_OC_FETCH_REPRO`) | Revisar y reprocesar los mensajes guardados. |
| `ZONT_OC_PARAM` | Mantener la tabla de parámetros de OneConnect. |
| `ZONT_INTCUST` | Mantener el customizing interno mediante el clúster de vistas. |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | Exportar los metadatos de las entidades a un archivo o enviarlos a un destino. |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenerar las estructuras de todas las entidades activas. |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Cargar una lista de tablas de condiciones de precio y enviar sus datos. |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Borrar todas las entidades configuradas y, opcionalmente, sus objetos generados. |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Limpiar los datos de ejecuciones por lotes terminadas y, opcionalmente, entradas antiguas del log de lotes. |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Pasar las definiciones de columnas de las entidades a la tabla de columnas compartida. |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Cambiar el sistema original y el responsable de objetos listados en un archivo. |
| `ZONPG_ONECONNECT_BATCH` | Programa de job en segundo plano que ejecuta un envío con una selección o variante guardada. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor que indica si la configuración que dispara cada evento de OneConnect está en su lugar. |

## Tablas

| Tabla | Papel |
|---|---|
| `ZONTA_DOMAINS`, `ZONTA_DATAPRODC` | Dominios (agrupación superior de entidades) y clasificación de data products. |
| `ZONTA_OBJ_OC` | Definición de la entidad: dominio, proceso, evento, objeto de documento de cambio, etiquetas, tipo de log y clase. |
| `ZONTA_OC_COL_ALL`, `ZONTA_OC_COLUMNS` | Configuración de columnas por entidad y tabla. |
| `ZONTA_OC_CONV` | Campos de conversión por entidad, tabla y alias. |
| `ZONTA_RELATIONS`, `ZONTA_OC_ANYALIA` | Uniones entre las tablas de una entidad y alias asignados a las tablas. |
| `ZONTA_OC_DDIC` | Objetos del diccionario asociados a cada entidad. |
| `ZONTA_OC_AUTH` | Objeto de autorización, campos y valores necesarios para acceder a cada entidad. |
| `ZONTA_OC_ENDP` | Endpoints y medio de transmisión de cada entidad. |
| `ZONTA_OC_PARAM` | Parámetros generales de configuración. |
| `ZONTA_OC_RESERV` | Palabras reservadas que no pueden usarse como nombres. |
| `ZONTA_OC_EVENTS`, `ZONTA_OC_EVT_CON`, `ZONTA_OC_OTY_STR` | Catálogo de eventos, conversión de tablas de eventos y estructura asignada a cada tipo de objeto. |
| `ZONTA_OC_FILTERS`, `ZONTA_OC_FRANGES` | Condiciones de filtro y filtros por rango por entidad, tabla y campo. |
| `ZONTA_OC_VARIANT`, `ZONTA_OC_VAR_IT`, `ZONTA_OC_VARDYN` | Definiciones de variantes, sus valores y los valores de fecha dinámicos disponibles. |
| `ZONTA_OC_BATCH`, `ZONTCONNECTBATCH` | Información de jobs en segundo plano por entidad y condiciones de selección guardadas de una ejecución en segundo plano. |
| `ZONTA_OC_FETCH_R`, `ZONTA_OC_FETCHRP` | Cabecera y posiciones de los registros guardados para reenvío (estado, destino, contenido JSON, mensaje). |

## Objetos estándar de SAP utilizados

| Objeto | Tipo | Uso |
|---|---|---|
| `SD_COND_SAVE_A` | BAdI | Envía los cambios de condiciones de precio al guardarlas. |
| `MB_DOCUMENT_BADI` | BAdI | Genera eventos al contabilizar movimientos de mercancías y documentos de material. |
| `BADI_LE_SHIPMENT` | BAdI | Registra los cambios de transportes para poder enviarlos. |
| `HRPAD00INFTY`, `HRBAS00INFTY` | BAdIs | Envían los cambios de datos de personal y organizativos de RR. HH. |
| `SAPMV50A` (`USEREXIT_DELETE_DOCUMENT`) | Punto de mejora | Avisa a OneConnect al borrar una entrega de salida. |
| `SAPMKAUF` (`SICHERN`) | Punto de mejora | Genera un evento al crear una orden interna. |
| `BUS2017`, `BUS2032` | Tipos de objeto BOR | Eventos de movimientos de mercancías (creado) y de pedidos de venta desde entregas (modificado). |
| `ZONCONNSHIPMENT` | Objeto de documento de cambio | Cambios en cabeceras de transporte (`VTTK`). |
| `SWE_EVENT_CREATE` | Módulo de funciones | Genera los eventos de negocio. |
| Módulos de funciones `BAL_*` | Módulos de funciones | Log de aplicación de SAP: crear, guardar, buscar, mostrar y borrar. |
| `JOB_OPEN`, `JOB_CLOSE` | Módulos de funciones | Planifican los jobs en segundo plano de los envíos por lotes. |
| Módulos de funciones `TRINT_*` | Módulos de funciones | Recogen los objetos generados en una orden de transporte. |
| `NAST` | Tabla | Mensaje de control de salida que recibe `ZONFM_OC_EVENTSEND`. |
| `SM30`, `SM34` | Transacciones | Mantenimiento de la tabla de parámetros y del clúster de vistas. |

Los eventos de orden interna y de documento de material se generan para los tipos de objeto BOR `ZBUS2075` y `ZBUSONEMD`, incluidos en este paquete con sus programas de implementación `ZONBO_2075` y `ZONECONNECT_MATERIAL_DOCUMENT`.

## Manuales de uso relacionados

- [Creación de entidades y customizing principal (Entity creation and main customizing)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Envío de entidades en modo batch (Batch mode entity sending)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md)
- [Envío de datos con la entidad ANY (Sending data with the ANY entity)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md)
- [Ajuste de parámetros de OneConnect (OneConnect parameter adjustments)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md)
- [Trabajo con logs (Working with logs)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Trabajo con variantes (Working with variants)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md)
- [Reprocesamiento de JSON (JSON reprocessing)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md)
- [Transacciones y roles SAP necesarios para OneConnect (SAP transactions and roles required for OneConnect)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- [Lista de objetos de este paquete (374 objetos)](04-object-list/zonibex-oneconnect.md)

← Anterior: [Referencia](README.md) · Siguiente: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
