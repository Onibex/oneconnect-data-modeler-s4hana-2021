[English](../../../en/04-reference/04-object-list/zonibex-oneconnect-bor-event.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT_BOR_EVENT`

Los 26 objetos de desarrollo del paquete en `abap/ZONIBEX_ONECONNECT_BOR_EVENT/`, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Programas](#prog) | 8 |
| [Clases](#clas) | 2 |
| [Grupos de funciones](#fugr) | 1 |
| [Tablas y estructuras](#tabl) | 2 |
| [Tipos de tabla](#ttyp) | 1 |
| [Tipos de objeto BOR](#sobj) | 7 |
| [Objetos de documentos de modificación](#chdo) | 1 |
| [Implementaciones de ampliación](#enho) | 2 |
| [Implementaciones de BAdI clásicas](#sxci) | 1 |
| [Proyectos de ampliación](#cmod) | 1 |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONBO_0015` | Program for object type ZBUS0015 : Profit center | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para centros de beneficio. |
| `ZONBO_1011` | Program for object type ZBUS1011 : Bank | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para bancos. |
| `ZONBO_1031` | Program for object type ZBUS1031 : Activity Type | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para tipos de actividad. |
| `ZONBO_BOM` | Program for object type ZBUSBOM : Material BOM | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para listas de materiales. |
| `ZONBO_MEDO` |  | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para documentos de medición. |
| `ZONBO_MNIT` |  | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para posiciones de mantenimiento. |
| `ZONBO10312` |  | Subroutine pool | Define el tipo de objeto de negocio que OneConnect usa para tipos de actividad, con clave de área de control y tipo de actividad. |
| `ZXAISU05` |  | Include | Dispara el evento estándar de creación de un activo fijo, desde el exit de cliente de datos maestros de activos. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Implementación del BAdI de actualización de definición de proyecto que genera eventos de creación y modificación de proyectos de OneConnect. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Clase central que genera eventos de objetos de negocio de SAP para activos fijos, documentos de medición y proyectos. |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_SWE` | Event Manager | 1 módulos de función | Conjunto de funciones de OneConnect relacionadas con eventos; hoy contiene solo una plantilla vacía para cambiar el tipo de objeto de un evento. |
| &nbsp;&nbsp;&#8627; `ZONFM_SWE_CD_OBJTYPE_FB` | Template für einen Objekttyp-Funktionsbaustein bei der Änderungsbelegkopp. | módulo de función | Plantilla de exit vacía que permite cambiar el tipo de objeto antes de lanzar un evento desde un documento de modificación, recibiendo cabecera y posiciones del documento. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON000202SSEQ001` |  | Estructura | Registro de evento de un resultado de documento de medición con el identificador de evento y las etiquetas de OneConnect. |
| `ZON000202SSEQ001TABLE` |  | Estructura | Nombre de tabla con la lista de registros de evento de un resultado de documento de medición. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON000202TTSEQ001` | ZON000202SSEQ001 | tipo de línea ZON000202SSEQ001 | Lista de líneas de secuencia del objeto de evento generado. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS0015` | Profit center | eventos: CHANGED, CREATED; programa ZONBO_0015 | Subtipo de BUS0015 para centros de beneficio, con los eventos CHANGED y CREATED. |
| `ZBUS1011` | Bank | eventos: CHANGED, CREATED; programa ZONBO_1011 | Subtipo de BUS1011 para bancos, con los eventos CHANGED y CREATED. |
| `ZBUS1031` | Activity Type | eventos: CHANGED, CREATED; programa ZONBO_1031 | Subtipo de BUS1031 para tipos de actividad, con los eventos CHANGED y CREATED. |
| `ZBUS1031_2` | Activity Type | eventos: CHANGED, CREATED; programa ZONBO10312 | Tipo de objeto BOR para tipos de actividad, con los eventos CHANGED y CREATED; clave ACTIVITYTYPE y CONTROLLINGAREA. |
| `ZBUSBOM` | Material BOM | eventos: CHANGED, CREATED, DELETED; programa ZONBO_BOM | Tipo de objeto BOR para listas de materiales, con los eventos CHANGED, CREATED y DELETED; clave BILLOFMATERIAL y BOMCATEGORY. |
| `ZBUSMAITEM` | Maintenance Item | eventos: CHANGED, CREATED; programa ZONBO_MNIT | Tipo de objeto BOR para posiciones de mantenimiento, con los eventos CHANGED y CREATED; clave MAINTENANCEITEM. |
| `ZBUSMEADOC` | Measurement Document | eventos: CHANGED, CREATED; programa ZONBO_MEDO | Tipo de objeto BOR para documentos de medición, con los eventos CHANGED y CREATED; clave MEASUREMENTDOCUMENT. |

<a id="chdo"></a>

## Objetos de documentos de modificación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCD_PROS` | Process Ordes | tablas: AUFK | Objeto de documentos de cambio que registra los cambios de órdenes (AUFK) para los eventos de OneConnect. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Mejora que genera un evento por cada activo fijo creado o modificado en la actualización del maestro de activos. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Mejora que genera un evento por cada documento de medición creado o modificado. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Implementación del BAdI de actualización de definiciones de proyecto que genera eventos de proyecto de OneConnect. |

<a id="cmod"></a>

## Proyectos de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_BORE` |  | ampliaciones: AIST0002 | Proyecto de ampliación de cliente que genera eventos de objetos de negocio de OneConnect para activos fijos. |

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Licencia comercial](../../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
