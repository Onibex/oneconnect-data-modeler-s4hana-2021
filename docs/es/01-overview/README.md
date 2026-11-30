[English](../../en/01-overview/README.md) · **Español** | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Descripción general

Esta página describe qué es el OneConnect Data Modeler, qué paquetes contiene este repositorio y cómo se relacionan, y a qué versión de SAP corresponde el código fuente.

## Qué es el OneConnect Data Modeler

El OneConnect Data Modeler es la Fase 1 ("Model") de OneConnect, "The Real-Time Data Bridge for SAP". Onibex lo describe como "A visual, low-code tool installed directly inside your SAP system." Los manuales oficiales están en el [repositorio oneconnect-docs de Onibex](https://github.com/Onibex/oneconnect-docs).

Con él, un consultor define entidades de OneConnect (data products) a partir de tablas, columnas, joins y filtros de SAP. Los datos de cada entidad se envían como mensajes JSON a destinos REST o [Apache Kafka®](https://kafka.apache.org/); el tipo de destino es un valor de dominio en el código (`R` = Restful, `K` = Kafka). El envío se ejecuta por lotes o en tiempo real. El envío en tiempo real se dispara con eventos de objetos de negocio (BOR) y con Business Transaction Events.

## Paquetes y cómo se relacionan

El repositorio contiene tres paquetes abapGit dentro de `abap/`, con 401 objetos en total.

| Paquete | Objetos | Función |
|---|---:|---|
| [`ZONIBEX_ONECONNECT`](../04-reference/01-zonibex-oneconnect.md) | 374 | Núcleo: definición de entidades, extracción y envío de datos, ejecución por lotes, eventos en tiempo real, registro y reprocesamiento. |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../04-reference/02-zonibex-oneconnect-bor-event.md) | 26 | Eventos de objetos de negocio para activos fijos, documentos de medición y proyectos, y definiciones de tipos de objeto de negocio. |
| [`ZONIBEX_BTE`](../04-reference/03-zonibex-bte.md) | 1 | Grupo de funciones con los manejadores de Business Transaction Events en Contabilidad Financiera. |

`ZONIBEX_ONECONNECT` es la base de los otros dos:

- `ZONIBEX_BTE` usa la tabla `ZONTA_OBJ_OC`, la estructura `ZONST_OC_BTE` y la clase `ZONCL_FETCH_DATA`, que pertenecen a `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT_BOR_EVENT` usa elementos de datos de `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT` no usa objetos de los otros dos.

Por eso `ZONIBEX_ONECONNECT` se importa primero, y los otros dos pueden seguir en cualquier orden. Los pasos están en [Importar los paquetes con abapGit](../02-installation/01-import-with-abapgit.md). La lista de los 401 objetos de `abap/` está en la [lista de objetos](../04-reference/04-object-list/README.md).

## Requisitos de SAP

- **Versión de SAP.** SAP S/4HANA 2021: el código fuente corresponde a `SAP_BASIS` 756 (nivel de support package 0002) y `S4CORE` 106 (nivel de support package 0002).
- **abapGit** instalado en el sistema de destino. Cada carpeta de paquete se importa como repositorio offline, a partir de un archivo ZIP por carpeta de paquete.
- **Idioma original.** Inglés (`E`) en cada `.abapgit.xml`.
- **Después de la importación.** Los paquetes traen código y definiciones de objetos, no la configuración del sistema. Consulte [Pasos después de la importación](../02-installation/02-post-installation.md).

← Anterior: [Índice de la documentación](../README.md) · Siguiente: [Instalación](../02-installation/README.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · Apache Kafka y el logotipo de Kafka son marcas comerciales de la Apache Software Foundation. SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
