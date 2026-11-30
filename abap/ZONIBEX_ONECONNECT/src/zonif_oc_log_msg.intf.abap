INTERFACE zonif_oc_log_msg
  PUBLIC .
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.

  CONSTANTS: co_msg_status_reprocess TYPE zonta_oc_fetchrp-status VALUE 'R', "Reprocess
             co_msg_status_process   TYPE zonta_oc_fetchrp-status VALUE 'P', "Process
             co_msg_status_error     TYPE zonta_oc_fetchrp-status VALUE 'E'. "Error

  CONSTANTS: co_PARAM_LOG2DB_NAME TYPE zonta_oc_param-name VALUE 'JSON_TO_DB',
             co_PARAM_LOG2DB_type TYPE zonta_oc_param-type VALUE 'P'.

  TYPES: BEGIN OF ty_uuid_pos,
           uuid_rpos TYPE zonta_oc_fetchrp-uuid_rpos,
           status    TYPE zonta_oc_fetchrp-status,
         END OF tY_UUID_POS.

  DATA tt_UUID_POS TYPE STANDARD TABLE OF tY_UUID_POS.

  TYPES: BEGIN OF ty_rg_uuid,
           uuid_rec  TYPE zonta_oc_fetchrp-uuid_rec,
*           uuid_rpos TYPE RANGE OF zonta_oc_fetchrp-uuid_rpos,
           pos       LIKE  tt_UUID_POS,
         END OF ty_RG_UUID.

  TYPES: BEGIN OF ty_rg_uuid_process,
           uuid_rec  TYPE zonta_oc_fetchrp-uuid_rec,
           uuid_rpos TYPE RANGE OF zonta_oc_fetchrp-uuid_rpos,
         END OF ty_rg_uuid_process.

  TYPES tt_RG_UUID TYPE STANDARD TABLE OF ty_RG_UUID.

ENDINTERFACE.
