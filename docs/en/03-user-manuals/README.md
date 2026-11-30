**English** · [Español](../../es/03-user-manuals/README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# User manuals

The official Onibex user manuals are published in the [Onibex/oneconnect-docs](https://github.com/Onibex/oneconnect-docs) repository, in English. The manuals below cover functions included in this repository.

## Overview

| Manual | What it covers |
|---|---|
| [Introduction (SAP Data Modeler)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md) | What the OneConnect Data Modeler is and its main features for modeling entities and sending data in batch or real time. |
| [OneConnect: Product Overview](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/01-OneConnect_Overview.md) | General description of OneConnect and what it is used for. |
| [OneConnect Architecture and Components](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md) | Components of OneConnect and the path the data follows from SAP to its destination. |

## Installation and configuration

| Manual | What it covers |
|---|---|
| [OneConnect Parameter Adjustments](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | The OneConnect parameter table and why it is configured before sending data. |
| [How to Configure the Z Range When Creating Entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | The number ranges needed to create entities and columns, and the "Please configure Z Range" message. |
| [Endpoint Customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | Creating the RFC destination that connects SAP to the destination endpoint. |
| [How to Set Up High Availability for One Connect for SAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | Configuring a primary and a secondary endpoint with automatic failover. |
| [SAP Transactions and Roles Required for OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | Transactions and authorizations needed to install and operate OneConnect. |

## Entity modeling

| Manual | What it covers |
|---|---|
| [Entity Creation and Main Customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Step-by-step creation of an entity in transaction `ZONT_ONECM`: tables, relations, aliases and main settings. |
| [Identifying Compatible CDS Views](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md) | How to find the CDS views that the Data Modeler can use. |

## Sending data

| Manual | What it covers |
|---|---|
| [Batch Mode Entity Sending](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Running an entity and sending its data in batch mode. |
| [Working with Variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Creating and using variants with predefined parameters, dynamic dates and selections. |
| [Sending Data with the "ANY" Entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Sending the data of any SAP table on demand without predefining its structure. |
| [Sending Z Tables via SAP Data Modeler and Custom Z Program](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) | Sending custom Z tables with an ANY entity and a program that reacts to create, update and delete events. |
| [Sending Z Tables from an Internal Table](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | Sending custom Z tables with an ANY entity when the data comes from an ABAP internal table. |

## Real-time events

| Manual | What it covers |
|---|---|
| [Business Events in SAP: BOR and RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | What business events are and how BOR and RAP events relate to OneConnect. |

## Monitoring and recovery

| Manual | What it covers |
|---|---|
| [Working with Logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | The two ways to review entity logs: the standard OneConnect log and a text file on the server. |
| [JSON Reprocessing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | Reviewing and resending JSON messages that failed or need to be sent again. |

← Previous: [Steps after the import](../02-installation/02-post-installation.md) · Next: [Reference](../04-reference/README.md) →

---

© 2026 Onibex, LLC · License: [PolyForm Strict 1.0.0 or PolyForm Free Trial 1.0.0](../../../LICENSE) · [Commercial license](../../../COMMERCIAL-LICENSE.md) · SAP and other SAP products and services mentioned herein are trademarks or registered trademarks of SAP SE or an SAP affiliate company in Germany and other countries; names are used for identification only.
