[English](../../en/03-user-manuals/README.md) · **Español** | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Manuales de uso

Los manuales de uso oficiales de Onibex están publicados, en inglés, en el repositorio [Onibex/oneconnect-docs](https://github.com/Onibex/oneconnect-docs). Los manuales siguientes cubren funciones incluidas en este repositorio.

## Descripción general

| Manual | Qué cubre |
|---|---|
| [Introduction (SAP Data Modeler)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md) | Qué es el OneConnect Data Modeler y sus funciones principales para modelar entidades y enviar datos por lotes o en tiempo real. |
| [OneConnect: Product Overview](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/01-OneConnect_Overview.md) | Descripción general de OneConnect y para qué se usa. |
| [OneConnect Architecture and Components](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md) | Componentes de OneConnect y el recorrido de los datos desde SAP hasta su destino. |

## Instalación y configuración

| Manual | Qué cubre |
|---|---|
| [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | La tabla de parámetros de OneConnect y por qué se configura antes de enviar datos. |
| [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | Los rangos de números necesarios para crear entidades y columnas, y el mensaje "Please configure Z Range". |
| [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | Creación del destino RFC que conecta SAP con el endpoint de destino. |
| [How to Set Up High Availability for One Connect for SAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | Configuración de un endpoint principal y uno secundario con conmutación automática. |
| [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | Transacciones y autorizaciones necesarias para instalar y operar OneConnect. |

## Modelado de entidades

| Manual | Qué cubre |
|---|---|
| [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Creación paso a paso de una entidad en la transacción `ZONT_ONECM`: tablas, relaciones, alias y ajustes principales. |
| [Identifying Compatible CDS Views](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md) | Cómo identificar las vistas CDS que puede usar el Data Modeler. |

## Envío de datos

| Manual | Qué cubre |
|---|---|
| [Batch Mode Entity Sending](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Ejecución de una entidad y envío de sus datos en modo batch. |
| [Working with Variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Creación y uso de variantes con parámetros predefinidos, fechas dinámicas y selecciones. |
| [Sending Data with the "ANY" Entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Envío de los datos de cualquier tabla SAP bajo demanda, sin definir antes su estructura. |
| [Sending Z Tables via SAP Data Modeler and Custom Z Program](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) | Envío de tablas Z propias con una entidad ANY y un programa que reacciona a eventos de creación, modificación y borrado. |
| [Sending Z Tables from an Internal Table](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | Envío de tablas Z propias con una entidad ANY cuando los datos provienen de una tabla interna ABAP. |

## Eventos en tiempo real

| Manual | Qué cubre |
|---|---|
| [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | Qué son los eventos de negocio y cómo se relacionan los eventos BOR y RAP con OneConnect. |

## Monitoreo y recuperación

| Manual | Qué cubre |
|---|---|
| [Working with Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | Las dos formas de revisar los logs de una entidad: el log estándar de OneConnect y un archivo de texto en el servidor. |
| [JSON Reprocessing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | Revisión y reenvío de los mensajes JSON que fallaron o que hay que enviar de nuevo. |

← Anterior: [Pasos después de la importación](../02-installation/02-post-installation.md) · Siguiente: [Referencia](../04-reference/README.md) →

---

© 2026 Onibex, LLC · Licencia: [PolyForm Strict 1.0.0 o PolyForm Free Trial 1.0.0](../../../LICENSE) · [Licencia comercial](../../../COMMERCIAL-LICENSE.md) · SAP y otros productos y servicios de SAP mencionados aquí son marcas comerciales o marcas registradas de SAP SE o de una empresa afiliada a SAP en Alemania y otros países; los nombres se usan solo con fines de identificación.
