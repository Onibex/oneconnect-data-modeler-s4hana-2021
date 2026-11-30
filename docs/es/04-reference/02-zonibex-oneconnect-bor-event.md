[English](../../en/04-reference/02-zonibex-oneconnect-bor-event.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Eventos de objetos de negocio

Este paquete permite que el OneConnect Data Modeler reaccione en tiempo real a cambios en datos maestros y transaccionales de SAP que no tienen un evento estándar de objeto de negocio. Genera eventos de objetos de negocio (BOR) para activos fijos, documentos de medición y proyectos, además de un conjunto de definiciones de tipos de objeto de negocio que usa OneConnect. Las entidades configuradas en OneConnect pueden dispararse con esos eventos, de modo que los datos se envían apenas cambian en SAP.

## Qué hace

- **Activos fijos:** la mejora de datos maestros de activos `ZONEI_ASSET_BOR` y el proyecto de ampliación de cliente `ZON_BORE` (componente `AIST0002`) dan soporte a los eventos "created" y "changed" de los activos fijos. El include de exit `ZXAISU05` genera el evento "created" desde el exit de datos maestros de activos.
- **Documentos de medición:** la mejora `ZONIE_BOR_IK11_12` genera un evento por cada documento de medición creado o modificado.
- **Proyectos:** la implementación de BAdI `ZONIMPROJDEF_UPDATE` (clase `ZCL_IM_ONIMPROJDEF_UPDATE`) genera un evento "created" o "changed" al guardar una definición de proyecto.
- **Clase central de eventos:** `ZONCL_CENTRAL_BOR_EVENT` es el punto único que arma la clave del objeto y genera el evento para activos, documentos de medición y proyectos.
- **Tipos de objeto de negocio:** `ZBUS0015` (centro de beneficio), `ZBUS1011` (banco), `ZBUS1031` y `ZBUS1031_2` (tipo de actividad), `ZBUSBOM` (lista de materiales), `ZBUSMEADOC` (documento de medición) y `ZBUSMAITEM` (posición de mantenimiento), con sus programas de implementación `ZONBO_0015`, `ZONBO_1011`, `ZONBO_1031`, `ZONBO10312`, `ZONBO_BOM`, `ZONBO_MEDO` y `ZONBO_MNIT`.
- **Documentos de cambio:** el objeto de documentos de cambio `ZONCD_PROS` registra los cambios de órdenes (tabla `AUFK`) para los eventos de OneConnect.
- **Grupo de funciones del gestor de eventos:** `ZONFG_SWE` contiene funciones relacionadas con el manejo de eventos.
- **Tipos de datos:** `ZON000202SSEQ001`, `ZON000202SSEQ001TABLE` y `ZON000202TTSEQ001` describen los registros de evento de un resultado de documento de medición.

## Puntos de entrada

Este paquete no tiene transacciones ni reportes. Todo se ejecuta de forma automática cuando se corre la transacción de SAP que guarda el objeto.

| Disparador | Objeto | Evento generado |
|---|---|---|
| Crear o modificar un activo fijo (datos maestros) | `ZONEI_ASSET_BOR`, `ZON_BORE`, `ZXAISU05` | `created` / `changed` sobre el tipo de objeto `BUS1022` |
| Crear o modificar un documento de medición | `ZONIE_BOR_IK11_12` | `created` / `changed` sobre el tipo de objeto `ZBUSMEADOC` |
| Guardar una definición de proyecto | `ZONIMPROJDEF_UPDATE` | `created` / `changed` sobre el tipo de objeto `BUS2001` |

## Tablas

Este paquete no define tablas transparentes. Define las estructuras y el tipo de tabla indicados arriba, y trabaja con las tablas de SAP `ANLA` (activos fijos), `IMRG` (documentos de medición), `PROJ` (definiciones de proyecto) y `AUFK` (órdenes, en el objeto de documentos de cambio). Los eventos que genera son los que escuchan las entidades de OneConnect configuradas con disparo por objeto de negocio; esa configuración se guarda en las tablas del paquete `ZONIBEX_ONECONNECT`.

## Objetos estándar de SAP utilizados

| Tipo | Objeto | Uso |
|---|---|---|
| BAdI | `PROJECTDEF_UPDATE` | Detecta la creación y modificación de definiciones de proyecto |
| Ampliación de cliente | `AIST0002` | Exits de datos maestros de activos |
| Punto de mejora | Final de la función `RA_ASSET_MODIFIKATION` (grupo `A02S`) | Detecta la creación y modificación de activos |
| Punto de mejora | Final de la función `TABLE_IMRG_UPDATE` (grupo `IMR1`) | Detecta la creación y modificación de documentos de medición |
| Tipo de objeto BOR | `BUS1022` (activo fijo), `BUS2001` (definición de proyecto) | Tipos de objeto sobre los que se generan eventos |
| Módulo de función | `SWE_EVENT_CREATE` | Genera el evento de objeto de negocio |
| Tablas | `ANLA`, `IMRG`, `PROJ`, `AUFK` | Origen de las claves de objeto y de los documentos de cambio |

## Manuales de uso relacionados

- [Eventos de negocio en SAP (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- [Arquitectura y componentes (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Transacciones y roles de SAP requeridos para OneConnect (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- [Creación de entidades y customizing principal (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Lista de objetos de este paquete (26 objetos)](04-object-list/zonibex-oneconnect-bor-event.md)

← Anterior: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Siguiente: [ZONIBEX_BTE](03-zonibex-bte.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
