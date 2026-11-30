FUNCTION zonfm_oc_eventsend.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(OBJECT) LIKE  NAST STRUCTURE  NAST
*"     REFERENCE(I_DELETION) TYPE  BOOLEAN OPTIONAL
*"  EXCEPTIONS
*"      ERROR_MESSAGE_RECEIVED
*"      DATA_NOT_RELEVANT_FOR_SENDING
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.

  DATA: lo_json_automatic TYPE REF TO zoncl_fetch_data.
  DATA: sender TYPE sibflporb,
        event  TYPE sibfevent.

  CREATE OBJECT lo_json_automatic.

  lo_json_automatic->send_output_type( i_object = object ).

ENDFUNCTION.
