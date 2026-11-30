[English](../../en/02-installation/01-import-with-abapgit.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Importar los paquetes con abapGit

El OneConnect Data Modeler para SAP S/4HANA 2021 se entrega en tres paquetes en formato abapGit. Esta página indica qué necesita el sistema de destino y cómo importar cada paquete.

## Requisitos

- **Sistema de origen.** Los paquetes se exportaron de un sistema con `SAP_BASIS` 756 (nivel de support package 0002) y `S4CORE` 106 (nivel de support package 0002).
- **abapGit** instalado en el sistema de destino, para importar los paquetes como repositorios offline.
- **Idioma original.** Cada `.abapgit.xml` define el idioma original en inglés (`E`).

## Paquetes

| Carpeta en `abap/` | Paquete | Objetos | Función |
|---|---|---|---|
| `ZONIBEX_ONECONNECT/` | `ZONIBEX_ONECONNECT` | 374 | Núcleo del OneConnect Data Modeler: definición de entidades, extracción y envío de datos, eventos en tiempo real, logs y reprocesamiento. |
| `ZONIBEX_ONECONNECT_BOR_EVENT/` | `ZONIBEX_ONECONNECT_BOR_EVENT` | 26 | Eventos de objetos de negocio para activos, documentos de medición y proyectos, y definiciones de tipos de objeto de negocio. |
| `ZONIBEX_BTE/` | `ZONIBEX_BTE` | 1 | Grupo de funciones con los manejadores de los eventos de transacción de negocio (BTE) de SAP en Contabilidad Financiera. |

El detalle de cada paquete está en la [referencia](../04-reference/README.md).

## Orden de importación

Se importa primero `ZONIBEX_ONECONNECT`. Los otros dos paquetes usan objetos de él:

- `ZONIBEX_BTE` usa la tabla `ZONTA_OBJ_OC`, la estructura `ZONST_OC_BTE` y la clase `ZONCL_FETCH_DATA`, que pertenecen a `ZONIBEX_ONECONNECT`.
- `ZONIBEX_ONECONNECT_BOR_EVENT` usa elementos de datos de `ZONIBEX_ONECONNECT`, por ejemplo `ZONDE_OC_TAG2` en la estructura `ZON000202SSEQ001`.

`ZONIBEX_ONECONNECT` no usa las clases, estructuras ni grupos de funciones de los otros dos, así que `ZONIBEX_ONECONNECT_BOR_EVENT` y `ZONIBEX_BTE` pueden importarse en cualquier orden después de él.

## Pasos para cada paquete

1. Disponer en el sistema de destino de un paquete con el mismo nombre que la carpeta.
2. En abapGit, crear un repositorio offline para ese paquete.
3. Cargar en el repositorio offline el contenido de la carpeta del paquete. La carpeta contiene `.abapgit.xml` y `src/`; ambos van en la raíz del archivo ZIP. El `.abapgit.xml` define la carpeta inicial `/src/` y la lógica de carpetas `PREFIX`, por lo que todos los objetos del paquete están en `src/`.
4. Hacer el pull del repositorio, revisar la lista de objetos y comprobar el log de activación.

Repetir los pasos con el siguiente paquete, siguiendo el orden de importación.

## Siguiente

Continuar con [Pasos después de la importación](02-post-installation.md).

← Anterior: [Instalación](README.md) · Siguiente: [Pasos después de la importación](02-post-installation.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
