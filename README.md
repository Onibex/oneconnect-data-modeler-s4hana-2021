<!-- Copyright (c) 2026 Onibex, LLC. All rights reserved. -->

![Onibex OneConnect Data Modeler for SAP S/4HANA 2021](docs/images/oneconnect-banner.png)

# Onibex OneConnect Data Modeler for SAP S/4HANA 2021 — ABAP source code (abapGit)

> A visual, low-code tool installed directly inside your SAP system. — The OneConnect Data Modeler defines data products from SAP tables and sends them as JSON messages, in batch or in real time, to REST or [Apache Kafka®](https://kafka.apache.org/) destinations.

![SAP S/4HANA 2021](https://img.shields.io/badge/SAP%20S%2F4HANA-2021%20%C2%B7%20SAP__BASIS%20756-0070f2.svg)
![Installed with abapGit](https://img.shields.io/badge/installed%20with-abapGit-555555.svg)
![Languages: English, Spanish](https://img.shields.io/badge/docs-EN%20%7C%20ES-2ea44f.svg)
![Version 1.0.0](https://img.shields.io/badge/version-1.0.0-blue.svg)
[![Source-available: PolyForm Strict or Free Trial](https://img.shields.io/badge/licence-PolyForm%20Strict%20%7C%20Free%20Trial-6f42c1.svg)](LICENSE)
[![Commercial license available](https://img.shields.io/badge/Commercial%20license-available-orange.svg)](COMMERCIAL-LICENSE.md)

**Languages:** [English](#english) · [Español](#espa%C3%B1ol)

---

## English

### What it is

The OneConnect Data Modeler is Phase 1 ("Model") of OneConnect, "The Real-Time Data Bridge for SAP". It runs inside the SAP system: a consultant defines OneConnect entities (data products) from SAP tables, columns, joins and filters, and the data is sent as JSON messages to REST or [Apache Kafka®](https://kafka.apache.org/) destinations. Sending runs in batch or in real time, triggered by business object (BOR) events and Business Transaction Events. This repository holds the ABAP source code in abapGit format for SAP S/4HANA 2021. The official manuals of OneConnect are in the [Onibex oneconnect-docs repository](https://github.com/Onibex/oneconnect-docs).

**Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical designer for table joins, the upload of entities, fields and filters from Excel, and the automatic sending of output-control messages as events. For the complete product, contact contact@onibex.com.

### Packages

The repository contains three abapGit packages, one folder each under `abap/`, with 401 objects in total.

| Folder in `abap/` | Description | Objects |
|---|---|---:|
| [`ZONIBEX_ONECONNECT/`](abap/ZONIBEX_ONECONNECT) | Core: entity definition, data extraction and sending, batch execution, real-time events, logging and reprocessing. | 374 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT/`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Business object events for fixed assets, measurement documents and projects, and business object type definitions. | 26 |
| [`ZONIBEX_BTE/`](abap/ZONIBEX_BTE) | Handlers for Business Transaction Events in Financial Accounting. | 1 |

### Requirements

- SAP S/4HANA 2021: the source corresponds to `SAP_BASIS` 756 (support package level 0002) and `S4CORE` 106 (support package level 0002).
- abapGit installed in the target system, to import each package folder as an offline repository.
- English as the original language of the objects.

More detail: [SAP requirements](docs/en/01-overview/README.md#sap-requirements).

### Quick start

1. Import `ZONIBEX_ONECONNECT` first.
2. Import `ZONIBEX_ONECONNECT_BOR_EVENT` and `ZONIBEX_BTE`, in either order.
3. Follow the steps after the import: RFC destination, parameters, number ranges, application logs, events and authorizations.

See [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md) and [Steps after the import](docs/en/02-installation/02-post-installation.md).

### Documentation

| Section | Content |
|---|---|
| [Documentation index](docs/en/README.md) | Entry point of the English documentation. |
| [Overview](docs/en/01-overview/README.md) | What the OneConnect Data Modeler is, its packages and the SAP requirements. |
| [Installation](docs/en/02-installation/README.md) | Importing the packages with abapGit and the steps after the import. |
| [User manuals](docs/en/03-user-manuals/README.md) | Official Onibex manuals that apply to the functions in this repository. |
| [Reference](docs/en/04-reference/README.md) | One page per package and the list of the 401 objects in `abap/`. |

### Where to start

| If you are... | Start with |
|---|---|
| Installing the packages in an SAP system | [Installation](docs/en/02-installation/README.md) |
| Looking for what a package does | [Reference](docs/en/04-reference/README.md) |
| Learning to model entities and send data | [User manuals](docs/en/03-user-manuals/README.md) |
| Evaluating the product | [Overview](docs/en/01-overview/README.md) |
| Reviewing the license terms | [License](#license) |

### FAQ

**Is this open source?** No. It is source-available, not open source. You can read the code and use it under the terms of the [License](#license).

**Can I use it in production?** Production or any other commercial use requires a commercial license. See [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md).

**Is there a version for another SAP release?** Other editions of the product, for other SAP releases, are available from Onibex. Contact [contact@onibex.com](mailto:contact@onibex.com).

**Which destinations does it support?** REST and Kafka.

**Does it send data only in real time?** No. It sends data in batch or in real time.

### Related

- [Official OneConnect manuals](https://github.com/Onibex/oneconnect-docs)
- [Onibex Help Center](https://help.onibex.com/portal/en/kb)
- [Onibex website](https://onibex.com)

### About Onibex

Onibex builds OneConnect. Web: [onibex.com](https://onibex.com). Commercial contact: [contact@onibex.com](mailto:contact@onibex.com). Support: [support@onibex.com](mailto:support@onibex.com).

### Citation

To cite this repository, use the metadata in [`CITATION.cff`](CITATION.cff).

### License

**Source-available, not open source.** Licensed under
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** OR
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, at your
option: noncommercial use, research, evaluation and personal study are permitted indefinitely
under Strict, or you can evaluate the software for your business for **less than 32 consecutive
calendar days** under Free Trial. Production or any other commercial use requires a commercial
license from [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): the full terms.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): production and commercial use.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): third-party components and their licenses.

Commercial license available: [contact@onibex.com](mailto:contact@onibex.com).

### Contributing, support and security

[`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SUPPORT.md`](SUPPORT.md) · [`SECURITY.md`](SECURITY.md) · [`CHANGELOG.md`](CHANGELOG.md)

Keywords: OneConnect, Data Modeler, SAP S/4HANA 2021, ABAP, abapGit, data products, Apache Kafka, REST, BOR events, Business Transaction Events, JSON, real-time data, source-available.

---

## Español

### Qué es

El OneConnect Data Modeler es la Fase 1 ("Model") de OneConnect, "The Real-Time Data Bridge for SAP". Funciona dentro del sistema SAP: un consultor define entidades de OneConnect (data products) a partir de tablas, columnas, joins y filtros de SAP, y los datos se envían como mensajes JSON a destinos REST o [Apache Kafka®](https://kafka.apache.org/). El envío se ejecuta por lotes o en tiempo real, disparado por eventos de objetos de negocio (BOR) y por Business Transaction Events. Este repositorio contiene el código fuente ABAP en formato abapGit para SAP S/4HANA 2021. Los manuales oficiales de OneConnect están en el [repositorio oneconnect-docs de Onibex](https://github.com/Onibex/oneconnect-docs).

**Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: el diseñador gráfico de uniones de tablas, la carga de entidades, campos y filtros desde Excel y el envío automático de mensajes de control de salida como eventos. Para el producto completo, escriba a contact@onibex.com.

### Paquetes

El repositorio contiene tres paquetes abapGit, una carpeta cada uno dentro de `abap/`, con 401 objetos en total.

| Carpeta en `abap/` | Descripción | Objetos |
|---|---|---:|
| [`ZONIBEX_ONECONNECT/`](abap/ZONIBEX_ONECONNECT) | Núcleo: definición de entidades, extracción y envío de datos, ejecución por lotes, eventos en tiempo real, registro y reprocesamiento. | 374 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT/`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Eventos de objetos de negocio para activos fijos, documentos de medición y proyectos, y definiciones de tipos de objeto de negocio. | 26 |
| [`ZONIBEX_BTE/`](abap/ZONIBEX_BTE) | Manejadores de Business Transaction Events en Contabilidad Financiera. | 1 |

### Requisitos

- SAP S/4HANA 2021: el código fuente corresponde a `SAP_BASIS` 756 (nivel de support package 0002) y `S4CORE` 106 (nivel de support package 0002).
- abapGit instalado en el sistema de destino, para importar cada carpeta de paquete como repositorio offline.
- Inglés como idioma original de los objetos.

Más detalle: [Requisitos de SAP](docs/es/01-overview/README.md#requisitos-de-sap).

### Inicio rápido

1. Importe primero `ZONIBEX_ONECONNECT`.
2. Importe `ZONIBEX_ONECONNECT_BOR_EVENT` y `ZONIBEX_BTE`, en cualquier orden.
3. Siga los pasos posteriores a la importación: destino RFC, parámetros, rangos de números, logs de aplicación, eventos y autorizaciones.

Consulte [Importar los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md) y [Pasos después de la importación](docs/es/02-installation/02-post-installation.md).

### Documentación

| Sección | Contenido |
|---|---|
| [Índice de la documentación](docs/es/README.md) | Punto de entrada de la documentación en español. |
| [Descripción general](docs/es/01-overview/README.md) | Qué es el OneConnect Data Modeler, sus paquetes y los requisitos de SAP. |
| [Instalación](docs/es/02-installation/README.md) | Importación de los paquetes con abapGit y pasos posteriores a la importación. |
| [Manuales de uso](docs/es/03-user-manuals/README.md) | Manuales oficiales de Onibex que aplican a las funciones de este repositorio. |
| [Referencia](docs/es/04-reference/README.md) | Una página por paquete y la lista de los 401 objetos de `abap/`. |

### Por dónde empezar

| Si usted está... | Empiece por |
|---|---|
| Instalando los paquetes en un sistema SAP | [Instalación](docs/es/02-installation/README.md) |
| Buscando qué hace un paquete | [Referencia](docs/es/04-reference/README.md) |
| Aprendiendo a modelar entidades y enviar datos | [Manuales de uso](docs/es/03-user-manuals/README.md) |
| Evaluando el producto | [Descripción general](docs/es/01-overview/README.md) |
| Revisando los términos de la licencia | [Licencia](#licencia) |

### Preguntas frecuentes

**¿Es open source?** No. Es source-available, no open source. Puede leer el código y usarlo bajo los términos de la [Licencia](#licencia).

**¿Puedo usarlo en producción?** El uso en producción o cualquier otro uso comercial requiere una licencia comercial. Consulte [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md).

**¿Hay una versión para otra versión de SAP?** Otras ediciones del producto, para otras versiones de SAP, están disponibles con Onibex. Escriba a [contact@onibex.com](mailto:contact@onibex.com).

**¿Qué destinos admite?** REST y Kafka.

**¿Envía datos solo en tiempo real?** No. Envía datos por lotes o en tiempo real.

### Relacionado

- [Manuales oficiales de OneConnect](https://github.com/Onibex/oneconnect-docs)
- [Centro de ayuda de Onibex](https://help.onibex.com/portal/es/kb)
- [Sitio web de Onibex](https://onibex.com)

### Acerca de Onibex

Onibex desarrolla OneConnect. Web: [onibex.com](https://onibex.com). Contacto comercial: [contact@onibex.com](mailto:contact@onibex.com). Soporte: [support@onibex.com](mailto:support@onibex.com).

### Citación

Para citar este repositorio, use los metadatos de [`CITATION.cff`](CITATION.cff).

### Licencia

**Source-available, no open source.** Licenciado bajo
**[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** O
**[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, a su
elección: el uso no comercial, la investigación, la evaluación y el estudio personal están permitidos
de forma indefinida bajo Strict, o puede evaluar el software para su empresa durante **menos de 32 días
calendario consecutivos** bajo Free Trial. El uso en producción o cualquier otro uso comercial requiere
una licencia comercial de [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): el texto íntegro de los términos.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): uso en producción y uso comercial.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): componentes de terceros y sus licencias.

Licencia comercial disponible: [contact@onibex.com](mailto:contact@onibex.com).

### Contribuir, soporte y seguridad

[`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SUPPORT.md`](SUPPORT.md) · [`SECURITY.md`](SECURITY.md) · [`CHANGELOG.md`](CHANGELOG.md)

Palabras clave: OneConnect, Data Modeler, SAP S/4HANA 2021, ABAP, abapGit, data products, Apache Kafka, REST, eventos BOR, Business Transaction Events, JSON, datos en tiempo real, source-available.

---

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP, SAP S/4HANA, ABAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. "Onibex", "OneConnect", "Onibex OneConnect", "Onibex OneConnect Data Modeler", and the Onibex logos are trademarks of Onibex, LLC. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation or SAP SE.

Apache Kafka y el logotipo de Kafka son marcas comerciales de la Apache Software Foundation. SAP, SAP S/4HANA, ABAP y los demás productos y servicios SAP mencionados, así como sus logotipos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y otros países. "Onibex", "OneConnect", "Onibex OneConnect", "Onibex OneConnect Data Modeler" y los logotipos de Onibex son marcas comerciales de Onibex, LLC. Onibex es una empresa independiente y no está respaldada, patrocinada ni afiliada a la Apache Software Foundation ni a SAP SE.
