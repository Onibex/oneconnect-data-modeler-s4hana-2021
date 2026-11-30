* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_oc_log DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    CLASS-METHODS set_log IMPORTING is_log_header TYPE bal_s_log
                                    iv_create_new TYPE abap_boolean oPTIONAL
                                    is_message    TYPE symsg OPTIONAL
                                    iv_save       TYPE char02 OPTIONAL. " WITHOUT COMMIT (WOC), WITH COMMIT (WC), WITH COMMIT AND WAIT (WCW)

  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-DATA: gv_log_hdl TYPE balloghndl.

    CLASS-METHODS create_log IMPORTING is_log_header        TYPE bal_s_log.

    CLASS-METHODS add_message IMPORTING  is_msg     TYPE bal_s_msg.

    CLASS-METHODS save_log.

    CLASS-METHODS commit IMPORTING iv_wait TYPE boolean_flg.

ENDCLASS.



CLASS ZONCL_OC_LOG IMPLEMENTATION.


  METHOD add_message.

    CALL FUNCTION 'BAL_LOG_MSG_ADD' ##FM_SUBRC_OK
      EXPORTING
        i_log_handle     = gv_log_hdl
        i_s_msg          = is_msg
      EXCEPTIONS
        log_not_found    = 1
        msg_inconsistent = 2
        log_is_full      = 3
        OTHERS           = 4.

  ENDMETHOD.


  METHOD commit.

    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = iv_wait
*    IMPORTING
*       return =
      .
  ENDMETHOD.


  METHOD create_log.

    CLEAR gv_log_hdl.

    " Create LOG
    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING
        i_s_log                 = is_log_header
      IMPORTING
        e_log_handle            = gv_log_hdl
      EXCEPTIONS
        log_header_inconsistent = 1
        OTHERS                  = 2.

  ENDMETHOD.


  METHOD save_log.

    DATA: lt_log_handle TYPE bal_t_logh.

    APPEND gv_log_hdl TO lt_log_handle. " Append your log handle(s) to a table

    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING
        i_t_log_handle   = lt_log_handle " Table of log handles to save
        i_save_all       = 'X'           " Save all logs in memory
      EXCEPTIONS
        log_not_found    = 1
        save_not_allowed = 2
        numbering_error  = 3
        OTHERS           = 4.

  ENDMETHOD.


  METHOD set_log.

    DATA lv_log_handle TYPE balloghndl.
    DATA ls_log_header TYPE bal_s_log.
    DATA ls_msg        TYPE bal_s_msg.
    DATA lv_wait TYPE abap_boolean.

    " Header info
    ls_log_header = is_log_header.
*    ls_log_header-object    = 'ZONI_OC'.     " Your object from SLG0
*    ls_log_header-subobject = 'PROCESS_LOG'.  " Your subobject from SLG0 (optional)
*    ls_log_header-extnumber = i_process. " External number (e.g., document number, unique ID)
*    ls_log_header-aluser    = sy-uname.     " User who created the log
*    ls_log_header-alprog    = sy-repid.     " Program that created the log

    IF gv_log_hdl IS INITIAL OR iv_create_new = abap_true.

      CALL METHOD create_log( EXPORTING is_log_header = ls_log_header ).

    ENDIF.

    IF is_message IS NOT INITIAL.

      MOVE-CORRESPONDING is_message TO ls_msg.
      IF ls_msg-msgty IS INITIAL.
        ls_msg-msgty     = 'S'.
      ENDIF.
      IF ls_msg-msgid IS INITIAL.
        ls_msg-msgid     = '99'.
      ENDIF.
      IF ls_msg-msgid IS INITIAL.
        ls_msg-msgno     = '999'.
      ENDIF.
      ls_msg-probclass = 2.

      CALL METHOD add_message EXPORTING is_msg = ls_msg.

    ENDIF.

    IF iv_save IS NOT INITIAL. " WITHOUT COMMIT (WOC), WITH COMMIT (WC), WITH COMMIT AND WAIT (WCW)
      CALL METHOD save_log.

      IF iv_save EQ 'WOC'.
        RETURN.
      ENDIF.

      IF iv_save EQ 'WCW'.
        lv_wait = abap_true.
      ENDIF.

      CALL METHOD commit EXPORTING iv_wait = lv_wait.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
