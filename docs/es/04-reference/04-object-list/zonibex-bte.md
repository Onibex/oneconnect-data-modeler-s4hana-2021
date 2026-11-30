[English](../../../en/04-reference/04-object-list/zonibex-bte.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_BTE`

El objeto de desarrollo del paquete en `abap/ZONIBEX_BTE/`, agrupado por tipo. *Descripción en SAP* es el texto breve que tiene el sistema; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Grupos de funciones](#fugr) | 1 |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 módulos de función | Grupo de funciones con los manejadores de OneConnect para eventos de transacción de negocio (BTE) de SAP sobre documentos contables, cuentas de mayor, clientes y proveedores. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | módulo de función | Envía a su destino los datos de una entidad de OneConnect configurada, una vez que se guardó el evento de negocio. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | módulo de función | Prepara y envía los datos de documentos contables, incluidas las partidas abiertas de proveedor y cliente que se compensan, al destino de OneConnect configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | módulo de función | Prepara y envía los datos de la cuenta de mayor por sociedad al destino de OneConnect configurado cuando se modifica la cuenta. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | Schnittstellenbeschreibung zum Event 00001030 | módulo de función | Manejador de evento que dispara el envío de OneConnect de los documentos contables al contabilizarse, si el proceso está configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | To post G/L account for Budgetary Ledger | módulo de función | Manejador de evento que dispara el envío de OneConnect de los documentos contables registrados para el libro de presupuesto, si el proceso está configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | Schnittstellenbeschreibung zum Event 00001320 | módulo de función | Manejador de evento que envía a OneConnect los datos maestros del cliente al crearlo o modificarlo, si el proceso está configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001420` | Beschreibung der Prozess-Schnittstelle 00001420 | módulo de función |  |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | Interface Description for Event 00001421 (Vendor) | módulo de función | Manejador de evento que envía a OneConnect los datos maestros del proveedor al crearlo o modificarlo, si el proceso está configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | NOTRANSL: Schnittstellenbeschreibung zu Event 00002310 | módulo de función | Manejador de evento que dispara el envío de OneConnect de los datos maestros de la cuenta de mayor al crearla o modificarla, si el proceso está configurado. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_0001421` | Interface Description for Event 00001421 (Vendor) | módulo de función |  |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | SAMPLE_INTERFACE_RBUS1093 | módulo de función | Manejador de evento que envía a OneConnect los cambios de tipos de cambio (altas, modificaciones y bajas), si el proceso está configurado. |

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../../LICENSE) · [Licencia comercial](../../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
