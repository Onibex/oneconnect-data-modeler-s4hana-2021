* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
class ZONCL_CENTRAL_BOR_EVENT definition
  public
  final
  create public .

public section.

  constants CO_CREATE type CHAR01 value 'I' ##NO_TEXT.
  constants CO_UPDATE type CHAR01 value 'U' ##NO_TEXT.
  constants CO_DELETE type CHAR01 value 'D' ##NO_TEXT.

  methods SET_ASSET
    importing
      !IS_ANLA type ANLA
      !IV_ACTION type CHAR01 .
  methods SET_MEAS_DOC
    importing
      !IS_IMRG type IMRG
      !IV_ACTION type CHAR01 .
  methods SET_PROJ
    importing
      !IV_ACTION type CHAR01
      !IS_PROJ type PROJ .
  PROTECTED SECTION.
private section.

  methods SEND_EVENT
    importing
      !IV_OBJ_TYPE type SWETYPECOU-OBJTYPE
      !IV_OBJ_KEY type SWEINSTCOU-OBJKEY
      !IV_EVENT type SWETYPECOU-EVENT
      !IV_UPDATE_TASK type ABAP_BOOLEAN default 'X' .
ENDCLASS.



CLASS ZONCL_CENTRAL_BOR_EVENT IMPLEMENTATION.


  METHOD send_event.

* Container-Tabelle.
    DATA:  lt_container TYPE TABLE OF swcont.

    IF iv_update_task = abap_true.

      CALL FUNCTION 'SWE_EVENT_CREATE' IN UPDATE TASK
        EXPORTING
          objtype           = iv_obj_type
          objkey            = iv_obj_key
          event             = iv_event
*         CREATOR           = ' '
*         TAKE_WORKITEM_REQUESTER       = ' '
*         START_WITH_DELAY  = ' '
*         START_RECFB_SYNCHRON          = ' '
*         NO_COMMIT_FOR_QUEUE           = ' '
*         DEBUG_FLAG        = ' '
*         NO_LOGGING        = ' '
*         IDENT             =
* IMPORTING
*         EVENT_ID          =
*         RECEIVER_COUNT    =
        TABLES
          event_container   = lt_container
        EXCEPTIONS
          objtype_not_found = 1
          OTHERS            = 2.

    ELSE.

      CALL FUNCTION 'SWE_EVENT_CREATE'
        EXPORTING
          objtype           = iv_obj_type
          objkey            = iv_obj_key
          event             = iv_event
*         CREATOR           = ' '
*         TAKE_WORKITEM_REQUESTER       = ' '
*         START_WITH_DELAY  = ' '
*         START_RECFB_SYNCHRON          = ' '
*         NO_COMMIT_FOR_QUEUE           = ' '
*         DEBUG_FLAG        = ' '
*         NO_LOGGING        = ' '
*         IDENT             =
* IMPORTING
*         EVENT_ID          =
*         RECEIVER_COUNT    =
        TABLES
          event_container   = lt_container
        EXCEPTIONS
          objtype_not_found = 1
          OTHERS            = 2.


    ENDIF.

    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

  ENDMETHOD.


  METHOD set_asset.

* Object key
    DATA: lv_obj_key TYPE sweinstcou-objkey.

    CONCATENATE is_anla-bukrs is_anla-anln1 is_anla-anln2  INTO lv_obj_key.

    DATA(lv_event) = SWITCH swetypecou-event( iv_action WHEN co_create THEN 'created'
                                                        WHEN co_update THEN 'changed' ).

    send_event( EXPORTING iv_obj_type = 'BUS1022' iv_obj_key = lv_obj_key  iv_event = lv_event ).

  ENDMETHOD.


  METHOD set_meas_doc.

* Object key
    DATA: lv_obj_key TYPE sweinstcou-objkey.

    lv_obj_key = is_imrg-mdocm.

    DATA(lv_event) = SWITCH swetypecou-event( iv_action WHEN co_create THEN 'created'
                                                        WHEN co_update THEN 'changed' ).

    send_event( EXPORTING iv_obj_type = 'ZBUSMEADOC' iv_obj_key = lv_obj_key  iv_event = lv_event ).

  ENDMETHOD.


  METHOD set_proj.

* Object key
    DATA: lv_obj_key TYPE sweinstcou-objkey.

    lv_obj_key = is_proj-pspid.
    lv_obj_key+24 = is_proj-pspnr.
*    CONCATENATE is_proj-pspid(24) is_proj-pspnr  INTO lv_obj_key.

    DATA(lv_event) = SWITCH swetypecou-event( iv_action WHEN co_create THEN 'created'
                                                        WHEN co_update THEN 'changed' ).

    send_event( EXPORTING iv_obj_type = 'BUS2001' iv_obj_key = lv_obj_key  iv_event = lv_event iv_update_task = abap_false ).

  ENDMETHOD.
ENDCLASS.
