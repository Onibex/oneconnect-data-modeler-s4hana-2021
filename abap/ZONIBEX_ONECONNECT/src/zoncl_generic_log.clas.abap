* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_generic_log DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS set_log IMPORTING iv_subobject   TYPE balsubobj
                              iv_external_id TYPE balnrext
                    RETURNING VALUE(log)     TYPE REF TO if_xco_cp_bal_log.

    METHODS add_message IMPORTING log     TYPE REF TO if_xco_cp_bal_log
                                  message TYPE string.

  PROTECTED SECTION.
  PRIVATE SECTION.

    CONSTANTS gc_log_object TYPE sxco_aplo_object_name VALUE 'ZONI_OC' ##NO_TEXT.

ENDCLASS.



CLASS ZONCL_GENERIC_LOG IMPLEMENTATION.


  METHOD add_message.

    log->add_text( xco_cp=>string( message ) ).

  ENDMETHOD.


  METHOD set_log.

    log =  xco_cp_bal=>for->database( )->log->create(
             iv_object      = gc_log_object
             iv_subobject   = iv_subobject
             iv_external_id = iv_external_id
           ).

  ENDMETHOD.
ENDCLASS.
