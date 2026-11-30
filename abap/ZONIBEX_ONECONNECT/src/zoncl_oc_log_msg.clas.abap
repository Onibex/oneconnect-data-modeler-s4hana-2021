* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_oc_log_msg DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES zonif_oc_log_msg.

    METHODS: constructor.

    METHODS: save_header IMPORTING is_sender    TYPE sibflporb
                                   iv_event     TYPE sibfevent
                                   iv_status    TYPE char02 OPTIONAL
                                   iv_dest      TYPE rfcdest DEFAULT 'ONIBEX_KDOCS'
                                   is_relations TYPE zonta_relations OPTIONAL
                         CHANGING  cv_uuid      TYPE uuid .

    METHODS: set_data_log IMPORTING iv_DOMAINV TYPE zonde_domain
                                    iv_entity  TYPE zonde_process
                                    iv_dest    TYPE rfcdest
                                    iv_json    TYPE string
                                    iv_uuid    TYPE uuid
                                    iv_zoffset TYPE zonde_oc_num30 OPTIONAL.

    METHODS save_data_log_to_db IMPORTING iv_message     TYPE string OPTIONAL
                                          iv_ret_code    TYPE sy-subrc OPTIONAL
                                          iv_status_code TYPE char2
                                          iv_offset      TYPE zonde_oc_num30 OPTIONAL.

    METHODS get_json IMPORTING iv_xjson TYPE xstring
                     EXPORTING ev_json  TYPE string.

    METHODS set_data2process IMPORTING iv_uuid_hd         TYPE zonta_oc_fetchrp-uuid_rec
                                       iv_uuid_pos        TYPE zonta_oc_fetchrp-uuid_rpos
                                       iv_uuid_pos_status TYPE zonta_oc_fetchrp-status OPTIONAL.

    METHODS clear_data2process.

    METHODS send_data2process IMPORTING iv_process TYPE char01.

  PROTECTED SECTION.
  PRIVATE SECTION.

    ALIASES msg_sts_error FOR zonif_oc_log_msg~co_msg_status_error .

    ALIASES MSG_STS_process FOR zonif_oc_log_msg~co_msg_status_process .

    ALIASES MSG_STS_reprocess FOR zonif_oc_log_msg~co_msg_status_reprocess .

    DATA fetch_hd TYPE zonta_oc_fetch_r .
    DATA fetch_item TYPE zonta_oc_fetchrp .

    DATA uuid_tab TYPE zonif_oc_log_msg~tt_rg_uuid.

    DATA gs_param TYPE zonta_oc_param.

    METHODS compress_message IMPORTING iv_message      TYPE string
                             RETURNING VALUE(rv_msg_x) TYPE xstring .

    METHODS decompress_message IMPORTING iv_msg_x      TYPE xstring
                               RETURNING VALUE(rv_msg) TYPE string .

    METHODS delete_data_log IMPORTING is_log TYPE zonif_oc_log_msg~ty_rg_uuid_process.

    METHODS update_data_log IMPORTING is_log TYPE zonif_oc_log_msg~ty_rg_uuid_process.

ENDCLASS.



CLASS ZONCL_OC_LOG_MSG IMPLEMENTATION.


  METHOD clear_data2process.

    CLEAR uuid_tab.

  ENDMETHOD.


  METHOD compress_message.

    DATA lv_xstr TYPE xstring.

    " Convert to xstring
    CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
      EXPORTING
        text   = iv_message
*       mimetype = space
*       encoding = 'UTF-8'
      IMPORTING
        buffer = lv_xstr
      EXCEPTIONS
        failed = 1
        OTHERS = 2.

    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    " Compress message
    TRY.
        cl_abap_gzip=>compress_binary( EXPORTING raw_in         = lv_xstr
                                       IMPORTING gzip_out       = lv_xstr ).
      CATCH cx_parameter_invalid_range.
      CATCH cx_sy_buffer_overflow.
      CATCH cx_sy_compression_error.

    ENDTRY.

    rv_msg_x = lv_xstr.

  ENDMETHOD.


  METHOD constructor.

    SELECT SINGLE *
       INTO gs_param
       FROM zonta_oc_param
       WHERE name EQ zonif_oc_log_msg~co_param_log2db_name
         AND type EQ zonif_oc_log_msg~co_param_log2db_type.

  ENDMETHOD.


  METHOD decompress_message.

    DATA: lv_str  TYPE string,
          lv_xstr TYPE xstring.

    " Compress message
    TRY.

        cl_abap_gzip=>decompress_binary( EXPORTING gzip_in     = iv_msg_x
                                         IMPORTING raw_out     = lv_xstr ).

      CATCH cx_parameter_invalid_range.
      CATCH cx_sy_buffer_overflow.
      CATCH cx_sy_compression_error.

    ENDTRY.

    " Convert to xstring
    CALL FUNCTION 'ECATT_CONV_XSTRING_TO_STRING'
      EXPORTING
        im_xstring    = lv_xstr
        im_encoding   = 'UTF-8'
      IMPORTING
        ex_string     = lv_str
      EXCEPTIONS
        message_error = 1
        OTHERS        = 2.

    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    rv_msg = lv_str.

  ENDMETHOD.


  METHOD delete_data_log.

    DATA lv_uuid     TYPE zonta_oc_fetch_r-uuid_rec.

    DELETE FROM zonta_oc_fetchrp WHERE uuid_rec  = is_log-uuid_rec
                                   AND uuid_rpos IN is_log-uuid_rpos.

*                COMMIT WORK AND WAIT.
    " If not exist delete header
    SELECT SINGLE uuid_rec FROM zonta_oc_fetchrp INTO lv_uuid WHERE uuid_rec  = is_log-uuid_rec.
    IF sy-subrc NE 0.
      DELETE FROM zonta_oc_fetch_r WHERE uuid_rec  = is_log-uuid_rec.
    ENDIF.

    IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
      COMMIT WORK AND WAIT.
    ENDIF.

  ENDMETHOD.


  METHOD get_json.

    ev_json =  decompress_message( EXPORTING iv_msg_x = iv_xjson ).

  ENDMETHOD.


  METHOD save_data_log_to_db.

    DATA lv_tst TYPE timest.

    IF gs_param-low NE 'X' AND iv_ret_code NE msg_sts_error.
      RETURN.
    ENDIF.

    GET TIME STAMP FIELD lv_tst.

    " Header Data
    IF fetch_hd-status_header IS INITIAL OR fetch_hd-status_header = msg_sts_process.
      fetch_hd-status_header   = iv_status_code.
    ENDIF.
    fetch_hd-creation_datime = lv_tst.
    fetch_hd-creation_user   = sy-uname.

    " Item Data (JSON)
    fetch_item-status    = iv_status_code.
    fetch_item-message   = iv_message.
    fetch_item-ret_code  = iv_ret_code.
    fetch_item-zoffset   = iv_offset.

    " Save Header
    MODIFY zonta_oc_fetch_r FROM fetch_hd.
    " Save Item (JSON)
    MODIFY zonta_oc_fetchrp FROM fetch_item.

    IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
*      COMMIT WORK AND WAIT.
    ENDIF.

  ENDMETHOD.


  METHOD save_header.

    DATA lv_tst TYPE timest.
    DATA ls_fetch_r TYPE zonta_oc_fetch_r.

    GET TIME STAMP FIELD lv_tst.

    IF cv_uuid IS INITIAL.
      TRY.
          cv_uuid = cl_system_uuid=>create_uuid_x16_static( ).
        CATCH cx_uuid_error.
      ENDTRY.
    ENDIF.

    SELECT SINGLE *
    INTO ls_fetch_r
    FROM zonta_oc_fetch_r
    WHERE uuid_rec = cv_uuid.

    IF sy-subrc EQ 0.

      ls_fetch_r-last_change_datetime = lv_tst.
      ls_fetch_r-last_change_user = sy-uname.

    ELSE.

      ls_fetch_r = VALUE zonta_oc_fetch_r( uuid_rec = cv_uuid
      instid          = is_sender-instid
      typeid          = is_sender-typeid
      catid           = is_sender-catid
      event           = iv_event
      domainv         = is_relations-domainv
      entity_name     = is_relations-business_proc
      destination     = iv_dest
      creation_datime = lv_tst
      creation_user   = sy-uname
       ).
    ENDIF.

    MODIFY zonta_oc_fetch_r FROM ls_fetch_r.

  ENDMETHOD.


  METHOD send_data2process.

    DATA ls_logs TYPE zonif_oc_log_msg~ty_rg_uuid.
    DATA ls_log_pos TYPE zonif_oc_log_msg~ty_uuid_pos.
    DATA ls_log_uuid TYPE zonif_oc_log_msg~ty_rg_uuid_process.
    DATA ls_log_uuid_pos TYPE LINE OF zonif_oc_log_msg~ty_rg_uuid_process-uuid_rpos.

    IF uuid_tab IS INITIAL.
      RETURN.
    ENDIF.

    LOOP AT uuid_tab INTO ls_logs.

      CLEAR ls_log_uuid.

      ls_log_uuid-uuid_rec = ls_logs-uuid_rec.
      LOOP AT ls_logs-pos INTO ls_log_pos.
        CLEAR ls_log_uuid_pos.
        IF ls_log_pos-uuid_rpos IS INITIAL.
          CONTINUE.
        ENDIF.
        ls_log_uuid_pos-low    = ls_log_pos-uuid_rpos.
        ls_log_uuid_pos-option = 'EQ'.
        ls_log_uuid_pos-sign   = 'I'.
        APPEND ls_log_uuid_pos TO ls_log_uuid-uuid_rpos.
      ENDLOOP.

      CASE iv_process.

        WHEN 'D'.

          delete_data_log( is_log = ls_log_uuid ).

        WHEN 'U'.

          update_data_log( is_log = ls_log_uuid ).

      ENDCASE.

    ENDLOOP.

  ENDMETHOD.


  METHOD set_data2process.

    FIELD-SYMBOLS: <fs_itab>     TYPE zonif_oc_log_msg~ty_rg_uuid.
    FIELD-SYMBOLS: <fs_itab_pos> TYPE zonif_oc_log_msg~ty_uuid_pos.

    READ TABLE uuid_tab ASSIGNING <fs_itab> WITH KEY uuid_rec = iv_uuid_hd.
    IF sy-subrc NE 0.
      APPEND INITIAL LINE TO uuid_tab ASSIGNING <fs_itab>.
      <fs_itab>-uuid_rec = iv_uuid_hd.
    ENDIF.
    APPEND INITIAL LINE TO <fs_itab>-pos ASSIGNING <fs_itab_pos>.
    <fs_itab_pos>-uuid_rpos = iv_uuid_pos.
    <fs_itab_pos>-status    = iv_uuid_pos_status.

  ENDMETHOD.


  METHOD set_data_log.

    DATA lv_xstr TYPE xstring.

    IF iv_uuid IS INITIAL.
      RETURN.
    ENDIF.

    lv_xstr = compress_message( EXPORTING iv_message = iv_json ).

    " Header Data
    SELECT SINGLE *
    INTO fetch_hd
    FROM zonta_oc_fetch_r
    WHERE uuid_rec = iv_uuid.

    IF sy-subrc NE 0.
      fetch_hd = VALUE zonta_oc_fetch_r( uuid_rec = iv_uuid  domainv = iv_domainv    entity_name = iv_entity  destination = iv_dest ).
    ENDIF.

    " Item Data (JSON)
    TRY.
        fetch_item = VALUE zonta_oc_fetchrp( uuid_rec  = fetch_hd-uuid_rec  uuid_rpos = cl_system_uuid=>create_uuid_x16_static( )
                                             json      = iv_json            json_x = lv_xstr ).
      CATCH cx_uuid_error.
    ENDTRY.

  ENDMETHOD.


  METHOD update_data_log.

    DATA ls_fetch_hd TYPE zonta_oc_fetch_r.
    DATA lt_fetch_item TYPE STANDARD TABLE OF zonta_oc_fetchrp.

    FIELD-SYMBOLS <fs_fetch_item> TYPE zonta_oc_fetchrp.

    " Header Data
    SELECT SINGLE *
    INTO ls_fetch_hd
    FROM zonta_oc_fetch_r
    WHERE uuid_rec = is_log-uuid_rec.

    " Item Data
    SELECT *
    INTO TABLE lt_fetch_item
    FROM zonta_oc_fetchrp
    WHERE uuid_rec  EQ is_log-uuid_rec
      AND uuid_rpos IN is_log-uuid_rpos.

    LOOP AT lt_fetch_item ASSIGNING <fs_fetch_item>.
      <fs_fetch_item>-status = 'R'.
    ENDLOOP.

    ls_fetch_hd-status_header = 'R'.

    GET TIME STAMP FIELD ls_fetch_hd-last_change_datetime .
    ls_fetch_hd-last_change_user = sy-uname.

    UPDATE zonta_oc_fetchrp FROM TABLE lt_fetch_item.
    UPDATE zonta_oc_fetch_r FROM ls_fetch_hd.

    IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
      COMMIT WORK AND WAIT.
    ENDIF.


  ENDMETHOD.
ENDCLASS.
