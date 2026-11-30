[English](../../en/04-reference/03-zonibex-bte.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_BTE — Manejadores de eventos de transacción de negocio

Este paquete conecta el OneConnect Data Modeler con los eventos de transacción de negocio (BTE) de SAP en Contabilidad Financiera. Cuando se contabiliza un documento o se modifica un registro maestro, los manejadores verifican si el evento está configurado como proceso de OneConnect y, de ser así, envían los datos al destino configurado. Permite a OneConnect capturar cambios en áreas donde los eventos estándar de objetos de negocio no son suficientes.

## Qué hace

- **Manejadores de eventos:** el grupo de funciones `ZONFG_OC_BTE` contiene un módulo de función de proceso por cada evento soportado.
  - `ZONFM_PROCESS_00001030`: envía los documentos contables al contabilizarse.
  - `ZONFM_PROCESS_00001050`: envía los documentos contables registrados para el libro de presupuesto.
  - `ZONFM_PROCESS_00001320`: envía los datos maestros del cliente al crearlo o modificarlo.
  - `ZONFM_PROCESS_00001421`: envía los datos maestros del proveedor al crearlo o modificarlo.
  - `ZONFM_PROCESS_00002310`: envía los datos maestros de la cuenta de mayor al crearla o modificarla.
  - `ZONFM_PROCESS_RBUS1093`: envía los cambios de tipos de cambio (altas, modificaciones y bajas).
- **Función común de envío:** `ZONFM_BTE_PROCESS` envía a su destino los datos de una entidad de OneConnect configurada, una vez que se guardó el evento de negocio.
- **Documentos contables:** `ZONFM_BTE_PROCESS_ACCTDOC` prepara y envía los datos de documentos contables, incluidas las partidas abiertas de proveedor y cliente que se compensan.
- **Cuentas de mayor:** `ZONFM_BTE_PROCESS_GL` prepara y envía los datos de la cuenta de mayor por sociedad cuando se modifica la cuenta.
- **Tipos de datos:** `ZONST_OC_BTE` (parámetros que recibe el procesamiento de eventos: dominio, entidad, destino, opciones, endpoints y condiciones) y `ZONTT_OC_BTE` (lista de esos parámetros).

Cada manejador actúa solo si el proceso correspondiente está definido como una entidad de OneConnect de tipo `BTE_PROCESS`; de lo contrario no hace nada. Los errores se registran en el log de aplicación (transacción `SLG1`).

## Puntos de entrada

Este paquete no tiene transacciones ni reportes. SAP llama a los manejadores cuando se dispara el evento de transacción de negocio correspondiente.

| Disparador | Módulo de función | Resultado |
|---|---|---|
| Contabilización de un documento contable (evento de proceso `00001030`) | `ZONFM_PROCESS_00001030` | Datos del documento contable enviados a OneConnect |
| Contabilización para el libro de presupuesto (evento de proceso `00001050`) | `ZONFM_PROCESS_00001050` | Datos del documento contable enviados a OneConnect |
| Cliente creado o modificado (evento de proceso `00001320`) | `ZONFM_PROCESS_00001320` | Datos maestros del cliente enviados a OneConnect |
| Proveedor creado o modificado (evento de proceso `00001421`) | `ZONFM_PROCESS_00001421` | Datos maestros del proveedor enviados a OneConnect |
| Cuenta de mayor creada o modificada (evento de proceso `00002310`) | `ZONFM_PROCESS_00002310` | Datos de la cuenta de mayor enviados a OneConnect |
| Tipo de cambio modificado (evento de proceso `RBUS1093`) | `ZONFM_PROCESS_RBUS1093` | Cambios de tipos de cambio enviados a OneConnect |

Para usar un manejador, el evento debe estar vinculado a su módulo de función en la configuración BTE de SAP del sistema y el proceso debe estar definido como entidad de OneConnect; el paquete entrega el código, no esa configuración.

## Tablas

Este paquete no define tablas transparentes. Lee las tablas de configuración de OneConnect del paquete `ZONIBEX_ONECONNECT`:

| Tabla | Papel |
|---|---|
| `ZONTA_OBJ_OC` | Definición de las entidades de OneConnect; los manejadores buscan aquí su proceso |
| `ZONTA_OC_PARAM` | Parámetros generales de configuración de OneConnect |
| `ZONTA_OC_ENDP` | Endpoints (destinos) configurados para cada entidad |
| `ZONTA_RELATIONS` | Relaciones entre tablas (uniones) de cada entidad, usadas para seleccionar los datos a enviar |

## Objetos estándar de SAP utilizados

| Tipo | Objeto | Uso |
|---|---|---|
| Eventos de transacción de negocio (proceso) | `00001030`, `00001050`, `00001320`, `00001421`, `00002310`, `RBUS1093` | Eventos cuyas interfaces implementan los manejadores |
| Tablas | `BKPF`, `BSEC`, `LFA1`, `LFB1`, `SKB1`, `TCURF` | Datos estándar que entregan los eventos y se leen para el envío |
| Tabla | `RFCDES` | Verifica que exista el destino configurado (transacción `SM59`) |
| Módulo de función | `DDIF_TABL_GET` | Lee las definiciones de campos de tablas |
| Log de aplicación | `SLG1` | Log de errores de los manejadores |

## Manuales de uso relacionados

- [Arquitectura y componentes (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Módulo FI: referencia de eventos en tiempo real (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- [Creación de entidades y customizing principal (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- [Personalización de endpoints (SM59) (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- [Configuración y revisión de logs (en inglés)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- [Lista de objetos de este paquete (1 objeto)](04-object-list/zonibex-bte.md)

← Anterior: [ZONIBEX_ONECONNECT_BOR_EVENT](02-zonibex-oneconnect-bor-event.md) · Siguiente: [Lista de objetos](04-object-list/README.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
