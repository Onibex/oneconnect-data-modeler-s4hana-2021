<!-- Copyright (c) 2026 Onibex, LLC. All rights reserved. -->

# Contributing

## Source-available, not open source

This repository is source-available, not open source. Read [`LICENSE`](LICENSE) before you contribute. You may use the code under either of these licenses, at your option:

- **PolyForm Strict License 1.0.0:** permits noncommercial use; it does not permit distribution, changes, or new works based on the software.
- **PolyForm Free Trial License 1.0.0:** permits evaluation of the software for your business for less than 32 consecutive calendar days.

Production or any other commercial use requires a commercial license (see [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md)). Contributions are accepted under the terms of this repository.

## Before a pull request

1. Open an issue that describes the problem or the proposal and wait for a reply from Onibex.
2. Keep each pull request focused on one subject.
3. Run the checks listed below and make sure they pass.
4. Do not include credentials, production data or other confidential information.

## Changing ABAP code

- Keep the abapGit structure intact: one folder per package in `abap/`, each with its `.abapgit.xml` and its `src/` folder.
- Do not add `.zip` files; the repository holds the unpacked files.
- Keep the license header of each file.
- Run `python -B scripts/license_headers.py --check` and `python -B scripts/xml_provenance.py`.
- Run abaplint with the configuration in `.github/abaplint.json` (syntax `v756`).

## Changing documentation

- Change the English and Spanish pages together: `docs/en/` and `docs/es/` keep the same file names and the same structure.
- Use relative links between pages.

## Commits

Write commit messages in English, following [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) (for example, `fix: correct the message for an empty destination`).

## Checks

- `python -B scripts/license_headers.py --check`
- `python -B scripts/xml_provenance.py`
- abaplint with `.github/abaplint.json`
- `python -B scripts/repo_checks.py` (relative links, English/Spanish parity and content)

Files that are not Onibex's own work, as listed in `scripts/license_headers.py` and in [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md), carry no Onibex header. Do not add one. The third-party class `ZONCL_UI2_CL_JSON` carries instead the notice defined in `scripts/license_headers.py` (`THIRD_PARTY_NOTICE`); keep it unchanged.

## Security

Report vulnerabilities privately; see [`SECURITY.md`](SECURITY.md). For help, see [`SUPPORT.md`](SUPPORT.md).

## Terms of a contribution

By submitting a contribution, you confirm that you have the right to submit it and you license it to Onibex, LLC under the terms of [`LICENSE`](LICENSE).

---

# Cómo contribuir (español)

## Código disponible, no código abierto

Este repositorio es de código disponible (source-available), no de código abierto. Lea [`LICENSE`](LICENSE) antes de contribuir. Puede usar el código bajo cualquiera de estas licencias, a su elección:

- **PolyForm Strict License 1.0.0:** permite el uso no comercial; no permite la distribución, los cambios ni las obras nuevas basadas en el software.
- **PolyForm Free Trial License 1.0.0:** permite evaluar el software para su empresa durante menos de 32 días naturales consecutivos.

El uso en producción o cualquier otro uso comercial requiere una licencia comercial (vea [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md)). Las contribuciones se aceptan bajo los términos de este repositorio.

## Antes de un pull request

1. Abra un issue que describa el problema o la propuesta y espere la respuesta de Onibex.
2. Mantenga cada pull request enfocado en un solo tema.
3. Ejecute las verificaciones que se listan más abajo y compruebe que pasan.
4. No incluya credenciales, datos de producción ni otra información confidencial.

## Cambios en el código ABAP

- Mantenga intacta la estructura de abapGit: una carpeta por paquete en `abap/`, cada una con su `.abapgit.xml` y su carpeta `src/`.
- No agregue archivos `.zip`; el repositorio contiene los archivos descomprimidos.
- Conserve el encabezado de licencia de cada archivo.
- Ejecute `python -B scripts/license_headers.py --check` y `python -B scripts/xml_provenance.py`.
- Ejecute abaplint con la configuración de `.github/abaplint.json` (sintaxis `v756`).

## Cambios en la documentación

- Cambie las páginas en inglés y en español juntas: `docs/en/` y `docs/es/` mantienen los mismos nombres de archivo y la misma estructura.
- Use enlaces relativos entre páginas.

## Commits

Escriba los mensajes de commit en inglés, siguiendo [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/) (por ejemplo, `fix: correct the message for an empty destination`).

## Verificaciones

- `python -B scripts/license_headers.py --check`
- `python -B scripts/xml_provenance.py`
- abaplint con `.github/abaplint.json`
- `python -B scripts/repo_checks.py` (enlaces relativos, paridad inglés/español y contenido)

Los archivos que no son obra propia de Onibex, según se listan en `scripts/license_headers.py` y en [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md), no llevan encabezado de Onibex. No agregue uno. La clase de terceros `ZONCL_UI2_CL_JSON` lleva en su lugar el aviso definido en `scripts/license_headers.py` (`THIRD_PARTY_NOTICE`); consérvelo sin cambios.

## Seguridad

Reporte las vulnerabilidades de forma privada; vea [`SECURITY.md`](SECURITY.md). Para obtener ayuda, vea [`SUPPORT.md`](SUPPORT.md).

## Términos de una contribución

Al enviar una contribución, usted confirma que tiene derecho a enviarla y la licencia a Onibex, LLC bajo los términos de [`LICENSE`](LICENSE).

---

"Onibex", "OneConnect" and "Onibex OneConnect Data Modeler" are trademarks of Onibex, LLC. Nothing in this repository grants any right to use them.
