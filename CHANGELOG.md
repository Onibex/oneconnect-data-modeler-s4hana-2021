<!-- Copyright (c) 2026 Onibex, LLC. All rights reserved. -->

# Changelog

All notable changes to the Onibex OneConnect Data Modeler for SAP S/4HANA 2021 are documented in this file. The format is based on [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0]

### Added

- Three abapGit packages with 401 objects in `abap/`: `ZONIBEX_ONECONNECT` (374 objects), `ZONIBEX_ONECONNECT_BOR_EVENT` (26 objects) and `ZONIBEX_BTE` (1 object), in the native abapGit structure (one folder per package) for offline import into SAP S/4HANA 2021 (`SAP_BASIS` 756, `S4CORE` 106).
- Definition of data products from SAP tables and delivery of JSON messages, in batch or in real time (BOR events and Business Transaction Events), to REST or Apache Kafka® destinations.
- English and Spanish documentation in `docs/en/` and `docs/es/`.
- License files: `LICENSE` (PolyForm Strict License 1.0.0 or PolyForm Free Trial License 1.0.0), `COMMERCIAL-LICENSE.md`, `NOTICE` and `THIRD-PARTY-NOTICES.md`, and `CITATION.cff`.
- Check scripts in `scripts/` (`license_headers.py` and `xml_provenance.py`) and the abaplint configuration in `.github/abaplint.json` (syntax `v756`).

[Unreleased]: https://github.com/Onibex/oneconnect-data-modeler-s4hana-2021/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/Onibex/oneconnect-data-modeler-s4hana-2021/releases/tag/v1.0.0

---

# Registro de cambios (español)

Los cambios relevantes del Onibex OneConnect Data Modeler for SAP S/4HANA 2021 se documentan en este archivo. El formato se basa en [Keep a Changelog 1.1.0](https://keepachangelog.com/es-ES/1.1.0/) y este proyecto sigue el [Versionado Semántico](https://semver.org/lang/es/).

## [Sin publicar]

## [1.0.0 (es)]

### Añadido

- Tres paquetes abapGit con 401 objetos en `abap/`: `ZONIBEX_ONECONNECT` (374 objetos), `ZONIBEX_ONECONNECT_BOR_EVENT` (26 objetos) y `ZONIBEX_BTE` (1 objeto), en la estructura nativa de abapGit (una carpeta por paquete) para importación sin conexión en SAP S/4HANA 2021 (`SAP_BASIS` 756, `S4CORE` 106).
- Definición de data products a partir de tablas SAP y envío de mensajes JSON, por lotes o en tiempo real (eventos BOR y Business Transaction Events), a destinos REST o Apache Kafka®.
- Documentación en inglés y español en `docs/en/` y `docs/es/`.
- Archivos de licencia: `LICENSE` (PolyForm Strict License 1.0.0 o PolyForm Free Trial License 1.0.0), `COMMERCIAL-LICENSE.md`, `NOTICE` y `THIRD-PARTY-NOTICES.md`, y `CITATION.cff`.
- Scripts de verificación en `scripts/` (`license_headers.py` y `xml_provenance.py`) y la configuración de abaplint en `.github/abaplint.json` (sintaxis `v756`).

[Sin publicar]: https://github.com/Onibex/oneconnect-data-modeler-s4hana-2021/compare/v1.0.0...HEAD
[1.0.0 (es)]: https://github.com/Onibex/oneconnect-data-modeler-s4hana-2021/releases/tag/v1.0.0

---

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP, SAP S/4HANA and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. "Onibex", "OneConnect", "Onibex OneConnect Data Modeler" and the Onibex logos are trademarks of Onibex, LLC. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation or SAP SE.
