* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_OC_FETCH_REPRO
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_oc_fetch_repro.

**********************************************************************
CLASS lcl_event_handler DEFINITION .
  PUBLIC SECTION .

    INTERFACES zonif_oc_log_msg.

    METHODS: set_data CHANGING ct_data_table TYPE ANY TABLE.

    METHODS: set_alv_sender CHANGING cr_alv TYPE REF TO cl_salv_table.

    METHODS: hdl_doblec_click FOR EVENT double_click OF cl_salv_events_table
      IMPORTING column row sender.

    METHODS: hdl_ucmd FOR EVENT added_function OF cl_salv_events_table
      IMPORTING e_salv_function sender.

  PRIVATE SECTION.

    DATA table_ref TYPE REF TO data.
    DATA alv_ref TYPE REF TO cl_salv_table.
    DATA gr_log_msg TYPE REF TO zoncl_oc_log_msg.

ENDCLASS.

CLASS lcl_fetch_process DEFINITION.

  PUBLIC SECTION.

    TYPES: BEGIN OF ty_sel_data,
             creation_datime TYPE RANGE OF zonta_oc_fetch_r-creation_datime,
             instid          TYPE RANGE OF zonta_oc_fetch_r-instid,
             status          TYPE RANGE OF zonta_oc_fetchrp-status,
             typeid          TYPE RANGE OF zonta_oc_fetch_r-typeid,
           END OF tY_SEL_DATA.

    TYPES: BEGIN OF ty_data,
             uuid_rec             TYPE zonta_oc_fetch_r-uuid_rec,
             uuid_rpos            TYPE zonta_oc_fetchrp-uuid_rpos,
             status_header        TYPE zonta_oc_fetch_r-status_header,
             domainv              TYPE zonta_oc_fetch_r-domainv,
             entity_name          TYPE zonta_oc_fetch_r-entity_name,
             instid               TYPE zonta_oc_fetch_r-instid,
             typeid               TYPE zonta_oc_fetch_r-typeid,
             catid                TYPE zonta_oc_fetch_r-catid,
             event                TYPE zonta_oc_fetch_r-event,
             status               TYPE zonta_oc_fetchrp-status,
             creation_datime      TYPE zonta_oc_fetch_r-creation_datime,
             creation_user        TYPE zonta_oc_fetch_r-creation_user,
             last_change_datetime TYPE zonta_oc_fetch_r-last_change_datetime,
             last_change_user     TYPE zonta_oc_fetch_r-last_change_user,
             destination          TYPE zonta_oc_fetch_r-destination,
             json                 TYPE zonta_oc_fetchrp-json,
             json_x               TYPE zonta_oc_fetchrp-json_x,
             icon_json            TYPE icon_d,
           END OF ty_DATA.

    TYPES tt_data TYPE STANDARD TABLE OF ty_data.

    CLASS-METHODS: get_data IMPORTING is_data TYPE ty_sel_data
                            EXPORTING et_data TYPE tt_data.

    CLASS-METHODS: reprocessing EXPORTING es_msg  TYPE bapiret2
                                CHANGING  cs_line TYPE any.

  PRIVATE SECTION.

    CLASS-DATA: gt_data TYPE tt_data.

ENDCLASS.

CLASS lcl_event_handler IMPLEMENTATION .

  METHOD set_data.

    GET REFERENCE OF ct_data_table INTO me->table_ref.

  ENDMETHOD.

  METHOD set_alv_sender.

    alv_ref = cr_alv.

  ENDMETHOD.

  METHOD hdl_doblec_click.

    DATA lv_str TYPE string.

    FIELD-SYMBOLS <tab> TYPE STANDARD TABLE.
    FIELD-SYMBOLS: <fs_line>  TYPE any,
                   <fs_field> TYPE any.

    ASSIGN me->table_ref->* TO <tab>.

    IF gr_log_msg IS NOT BOUND.
      CREATE OBJECT gr_log_msg.
    ENDIF.

    READ TABLE <tab> ASSIGNING <fs_line> INDEX row.
    IF sy-subrc EQ 0.
      IF column = 'ICON_JSON'.
        ASSIGN COMPONENT 'JSON_X' OF STRUCTURE <fs_line> TO <fs_field>.
        IF <fs_field> IS ASSIGNED AND <fs_field> IS NOT INITIAL.
          gr_log_msg->get_json( EXPORTING iv_xjson = <fs_field>
                                IMPORTING ev_json  = lv_str ).
          cl_demo_output=>display_json( json = lv_str ).
        ENDIF.
      ENDIF.
    ENDIF.

  ENDMETHOD.

  METHOD hdl_ucmd.

    DATA lr_sels        TYPE REF TO cl_salv_selections.
    DATA lt_rows        TYPE salv_t_row.
    DATA ls_row         TYPE i.
    DATA lt_delete      TYPE zonif_oc_log_msg~tt_rg_uuid.
    DATA lr_log_msg     TYPE REF TO zoncl_oc_log_msg.
    DATA lt_where TYPE string_table.
    DATA ls_where TYPE string.

    DATA  lv_RFCDEST TYPE rfcdes-rfcdest.

    FIELD-SYMBOLS <fs_delete> TYPE zonif_oc_log_msg~ty_rg_uuid.
    FIELD-SYMBOLS <fs_delete_pos> TYPE zonif_oc_log_msg~ty_uuid_pos.
    FIELD-SYMBOLS <tab>       TYPE STANDARD TABLE.
    FIELD-SYMBOLS <fs_line>   TYPE any.
    FIELD-SYMBOLS <fs_fld_1>  TYPE any.
    FIELD-SYMBOLS <fs_fld_2>  TYPE any.

    ASSIGN me->table_ref->* TO <tab>.

    lr_sels = alv_ref->get_selections( ).
    lt_rows = lr_sels->get_selected_rows(  ).

    IF lt_rows IS INITIAL.
      MESSAGE 'You must select at least one row.' TYPE 'I'.
      RETURN.
    ENDIF.

    IF gr_log_msg IS NOT BOUND.
      CREATE OBJECT gr_log_msg.
    ENDIF.

    DATA(lr_g_log) = NEW zoncl_generic_log(  ).

    DATA(lr_log) = lr_g_log->set_log( EXPORTING iv_subobject   = 'FETCH_LOG'
                                                iv_external_id = SWITCH #( e_salv_function WHEN '&ZREPRO' THEN 'REPROCESS'
                                                                                           WHEN '&ZDELE'  THEN 'DELETE'
                                                                                           ELSE '' ) ).

    CASE e_salv_function.

      WHEN '&ZDELE'.

        LOOP AT lt_rows INTO ls_row.
          READ TABLE <tab> ASSIGNING <fs_line> INDEX ls_row.
          IF sy-subrc = 0.

            ASSIGN COMPONENT 'UUID_REC'  OF STRUCTURE <fs_line> TO <fs_fld_1>.
            IF sy-subrc NE 0.
              CONTINUE.
            ENDIF.

            ASSIGN COMPONENT 'UUID_RPOS' OF STRUCTURE <fs_line> TO <fs_fld_2>.
            IF sy-subrc NE 0.
              CONTINUE.
            ENDIF.

            gr_log_msg->set_data2process( iv_uuid_hd  = <fs_fld_1>  iv_uuid_pos = <fs_fld_2> ).

            CLEAR ls_where.
            ls_where = |( UUID_REC EQ '{ <fs_fld_1> }' AND UUID_RPOS EQ '{ <fs_fld_2> }' )|.
            IF lines( lt_where ) >= 1.
              ls_where = |OR { ls_where }|.
            ENDIF.
            APPEND ls_where TO lt_where.

            ASSIGN COMPONENT 'INSTID' OF STRUCTURE <fs_line> TO <fs_fld_2>.
            IF sy-subrc NE 0.
              CONTINUE.
            ENDIF.

            lr_g_log->add_message( log = lr_log message = |Delete message| ).
            lr_g_log->add_message( log = lr_log message = |Key Repro: "{ <fs_fld_1> }"| ).
            lr_g_log->add_message( log = lr_log message = |Key Object: "{ <fs_fld_2> }"| ).

          ENDIF.

        ENDLOOP.

        gr_log_msg->send_data2process( iv_process = 'D' ).

        gr_log_msg->clear_data2process(  ).

        DELETE <tab> WHERE (lt_where).

        alv_ref->refresh(  ).

      WHEN '&ZREPRO'.

        DATA(lr_json_automatic) = NEW zoncl_oc_table_handler( ).

        DATA: lv_dest     TYPE rfcdest,
              lV_JSON     TYPE string,
              lv_return   TYPE string,
              lv_size     TYPE zonde_oc_num30,
              lv_records  TYPE zonde_oc_num30,
              lv_response TYPE string,
              lv_subrc    TYPE sy-subrc.

        LOOP AT lt_rows INTO ls_row.
          READ TABLE <tab> ASSIGNING <fs_line> INDEX ls_row.
          IF sy-subrc EQ 0.

            lcl_fetch_process=>reprocessing(
*            IMPORTING  es_msg  =
              CHANGING cs_line = <fs_line> ).

            alv_ref->refresh(  ).

            lr_g_log->add_message( log = lr_log message = |Resend message| ).
            ASSIGN COMPONENT 'UUID_REC' OF STRUCTURE <fs_line> TO <fs_fld_1>.
            IF sy-subrc EQ 0.
              lr_g_log->add_message( log = lr_log message = |Key Repro: "{ <fs_fld_1> }"| ).
            ENDIF.

            ASSIGN COMPONENT 'INSTID' OF STRUCTURE <fs_line> TO <fs_fld_1>.
            IF sy-subrc EQ 0.
              lr_g_log->add_message( log = lr_log message = |Key Object: "{ <fs_fld_1> }"| ).
            ENDIF.

          ENDIF.
        ENDLOOP.

      WHEN '&ZCDEST'.

        DATA: lt_field TYPE TABLE OF sval.
        DATA: ls_field TYPE sval.

        APPEND VALUE sval( tabname = 'RFCDISPLAY' fieldname = 'RFCDEST' field_obl = abap_true ) TO lt_field.

        "Call the popup function module
        CALL FUNCTION 'POPUP_GET_VALUES'
          EXPORTING
            popup_title     = 'Destination'
          TABLES
            fields          = lt_field
          EXCEPTIONS
            error_in_fields = 1
            OTHERS          = 2.

        IF sy-subrc = 0.

          LOOP AT lt_rows INTO ls_row.
            READ TABLE <tab> ASSIGNING <fs_line> INDEX ls_row.
            IF sy-subrc EQ 0.

              ASSIGN COMPONENT 'DESTINATION' OF STRUCTURE <fs_line> TO <fs_fld_1>.
              IF sy-subrc EQ 0.
                READ TABLE lt_field INTO ls_field WITH KEY fieldname = 'RFCDEST'.
                IF sy-subrc EQ 0 AND ls_field-value NE ''.
                  SELECT SINGLE rfcdest
                  INTO lv_RFCDEST
                  FROM rfcdes
                  WHERE rfcdest = ls_field-value.
                  IF sy-subrc EQ 0.
                    <fs_fld_1> = ls_field-value.
                  ELSE.
                    MESSAGE |RFC { ls_field-value } is not valid.| TYPE 'I'.
                    RETURN.
                  ENDIF.
                  ASSIGN COMPONENT 'UUID_REC' OF STRUCTURE <fs_line> TO <fs_fld_2>.
                  IF sy-subrc EQ 0.
                    UPDATE zonta_oc_fetch_r SET destination = <fs_fld_1> WHERE uuid_rec = <fs_fld_2>.
                  ENDIF.
                ENDIF.
              ENDIF.
            ENDIF.

          ENDLOOP.

          alv_ref->refresh(  ).

        ELSE.
          MESSAGE 'Popup canceled' TYPE 'I'.
        ENDIF.


    ENDCASE.

  ENDMETHOD.

ENDCLASS.

CLASS lcl_fetch_process IMPLEMENTATION.

  METHOD get_data.

    SELECT a~uuid_rec, b~uuid_rpos, a~status_header, a~domainv,
           a~entity_name, a~instid, a~typeid, a~catid,
           a~event,
           b~status,
           a~creation_datime, a~creation_user,  a~last_change_datetime, a~last_change_user,
           a~destination, b~json, b~json_x, '@IV@'
    INTO TABLE @gt_data
    FROM zonta_oc_fetch_r AS a
      LEFT JOIN zonta_oc_fetchrp AS b
               ON a~uuid_rec = b~uuid_rec
      WHERE a~creation_datime IN @is_data-creation_datime
        AND a~instid IN @is_data-instid
        AND b~status IN @is_data-status
        AND a~typeid IN @is_data-typeid.

    et_data = gt_data.

  ENDMETHOD.

  METHOD reprocessing.

    FIELD-SYMBOLS <fs_fld_1>  TYPE any.
    FIELD-SYMBOLS <fs_fld_2>  TYPE any.

    DATA lr_json_automatic TYPE REF TO zoncl_oc_table_handler.
    DATA lr_log_msg TYPE REF TO zoncl_oc_log_msg.

    DATA: lv_dest     TYPE rfcdest,
          lV_JSON     TYPE string,
          lv_return   TYPE string,
          lv_size     TYPE zonde_oc_num30,
          lv_records  TYPE zonde_oc_num30,
          lv_response TYPE string,
          lv_subrc    TYPE sy-subrc,
          lv_status   TYPE zonta_oc_fetchrp-status.

    CREATE OBJECT lr_json_automatic.
    CREATE OBJECT lr_log_msg.

    ASSIGN COMPONENT 'STATUS' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      IF <fs_fld_1> NE 'E'.
        es_msg-message = 'Status no valid'.
        es_msg-type = 'E'.
        RETURN.
      ENDIF.
    ENDIF.

    ASSIGN COMPONENT 'DESTINATION' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      lv_dest = <fs_fld_1>.
    ENDIF.

    ASSIGN COMPONENT 'JSON_X' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      lr_log_msg->get_json( EXPORTING iv_xjson = <fs_fld_1> IMPORTING ev_json  = lv_json ).
    ENDIF.

    CLEAR lv_subrc.

    lr_json_automatic->send_json_http_con_opencursor( EXPORTING iv_dest     = lv_dest
                                                                iv_json     = lv_json
                                                     IMPORTING  ev_return   = lv_return
                                                                ev_size     = lv_size
                                                                ev_records  = lv_records
                                                                ev_response = lv_response
                                                                ev_subrc    = lv_subrc ).

    ASSIGN COMPONENT 'UUID_REC'  OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc NE 0.
      RETURN.
    ENDIF.

    ASSIGN COMPONENT 'UUID_RPOS' OF STRUCTURE cs_line TO <fs_fld_2>.
    IF sy-subrc NE 0.
      RETURN.
    ENDIF.

    CLEAR lv_status.
    IF lv_subrc EQ 0.
      lv_status = 'R'.
    ELSE.
      lv_status = 'E'.
    ENDIF.

    lr_log_msg->set_data2process( iv_uuid_hd  = <fs_fld_1>  iv_uuid_pos = <fs_fld_2> iv_uuid_pos_status = lv_status ).

    lr_log_msg->send_data2process( iv_process = 'U' ).

    ASSIGN COMPONENT 'LAST_CHANGE_DATETIME' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      GET TIME STAMP FIELD <fs_fld_1>.
    ENDIF.

    ASSIGN COMPONENT 'STATUS' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      <fs_fld_1> = lv_status.
    ENDIF.

    ASSIGN COMPONENT 'STATUS_HEADER' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      <fs_fld_1> = lv_status.
    ENDIF.

    ASSIGN COMPONENT 'LAST_CHANGE_USER' OF STRUCTURE cs_line TO <fs_fld_1>.
    IF sy-subrc EQ 0.
      <fs_fld_1> = sy-uname.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
**********************************************************************

DATA: lv_instid TYPE zonta_oc_fetch_r-instid,
      lv_typeid TYPE zonta_oc_fetch_r-typeid,
      lv_status TYPE zonta_oc_fetchrp-status.

SELECTION-SCREEN BEGIN OF LINE.
  SELECTION-SCREEN COMMENT 1(20) TEXT-p01 FOR FIELD p_date_f.
  SELECTION-SCREEN POSITION 35.
  PARAMETERS: p_date_f   TYPE sy-datum DEFAULT sy-datum OBLIGATORY.
  SELECTION-SCREEN POSITION 46.
  PARAMETERS: p_time_f   TYPE sy-uzeit OBLIGATORY.
SELECTION-SCREEN END OF LINE.

SELECTION-SCREEN BEGIN OF LINE.
  SELECTION-SCREEN COMMENT 1(20) TEXT-p02 FOR FIELD p_date_t.
  SELECTION-SCREEN POSITION 35.
  PARAMETERS: p_date_t   TYPE sy-datum DEFAULT sy-datum OBLIGATORY.
  SELECTION-SCREEN POSITION 46.
  PARAMETERS: p_time_t   TYPE sy-uzeit DEFAULT '235959' OBLIGATORY.
SELECTION-SCREEN END OF LINE.

SELECT-OPTIONS: s_instid FOR lv_instid MATCHCODE OBJECT zonsh_fetch_instid,
                s_typeid FOR lv_typeid MATCHCODE OBJECT zonsh_fetch_typeid,
                s_status FOR lv_status.

START-OF-SELECTION.

  DATA lv_tst TYPE timest.
  DATA rg_tst TYPE RANGE OF timest.
  DATA rs_tst LIKE LINE OF rg_tst.
  DATA lv_tst_str TYPE string.

  CONCATENATE p_date_f p_time_f INTO lv_tst_str.
  rs_tst-low = lv_tst_str.

  CONCATENATE p_date_t p_time_t INTO lv_tst_str.
  rs_tst-high = lv_tst_str.

  rs_tst-sign = 'I'.
  rs_tst-option = 'BT'.
  APPEND rs_tst TO rg_tst.

  DATA gr_event_handler TYPE REF TO lcl_event_handler .

  DATA ls_data TYPE lcl_fetch_process=>ty_sel_data.

  ls_data-creation_datime = rg_tst[].
  ls_data-instid = s_instid[].
  ls_data-status = s_status[].
  ls_data-typeid = s_typeid[].

  DATA lt_ferch_r TYPE lcl_fetch_process=>tt_data.

  lcl_fetch_process=>get_data( EXPORTING is_data = ls_data IMPORTING et_data = lt_ferch_r ).

  IF lt_ferch_r IS INITIAL.
    MESSAGE 'No data found with that selection' TYPE 'I'.
    RETURN.
  ENDIF.

  CASE sy-batch.
    WHEN abap_false.

      DATA lr_alv TYPE REF TO cl_salv_table.
      DATA lr_cols TYPE REF TO cl_salv_columns.
      DATA lr_col TYPE REF TO cl_salv_column.
      DATA lr_events TYPE REF TO cl_salv_events_table.
      DATA lr_selections TYPE REF TO cl_salv_selections.

      TRY.
          cl_salv_table=>factory( IMPORTING r_salv_table  =  lr_alv
                                  CHANGING t_table        = lt_ferch_r ).
        CATCH cx_salv_msg.

      ENDTRY.

      lr_cols = lr_alv->get_columns(  ).

      lr_cols->set_optimize(  ).

      DATA lt_fld_tech TYPE STANDARD TABLE OF lvc_fname.

      APPEND 'MANDT' TO lt_fld_tech.
      APPEND 'UUID_REC' TO lt_fld_tech.
      APPEND 'UUID_RPOS' TO lt_fld_tech.
      APPEND 'JSON' TO lt_fld_tech.
      APPEND 'JSON_X' TO lt_fld_tech.

      LOOP AT lt_fld_tech INTO DATA(ls_fld).

        TRY.

            lr_col = lr_cols->get_column( EXPORTING columnname =  ls_fld ).
            lr_col->set_technical( value = if_salv_c_bool_sap=>true ).
          CATCH cx_salv_not_found.

        ENDTRY.

      ENDLOOP.

      TRY.

          lr_col = lr_cols->get_column( EXPORTING columnname = 'ICON_JSON' ).
          lr_col->set_short_text( value = 'Preview' ).
          lr_col->set_medium_text( value = 'Preview JSON' ).
          lr_col->set_long_text( value = 'Preview JSON' ).
        CATCH cx_salv_not_found.

      ENDTRY.

      lr_events = lr_alv->get_event( ).

      CREATE OBJECT gr_event_handler.

      gr_event_handler->set_data( CHANGING ct_data_table = lt_ferch_r ).
      gr_event_handler->set_alv_sender( CHANGING cr_alv = lr_alv ).

      SET HANDLER gr_event_handler->hdl_doblec_click FOR lr_events.
      SET HANDLER gr_event_handler->hdl_ucmd         FOR lr_events.

      lr_alv->set_screen_status( pfstatus = 'ZLOG_JSON' report = sy-repid set_functions = cl_salv_table=>c_functions_all ).

      lr_selections = lr_alv->get_selections( ).
      lr_selections->set_selection_mode( if_salv_c_selection_mode=>multiple ).

      lr_alv->display(  ).

    WHEN abap_true.

      DATA(lr_g_log) = NEW zoncl_generic_log(  ).

      DATA(lr_log) = lr_g_log->set_log( EXPORTING iv_subobject   = 'FETCH_LOG'
                                                  iv_external_id = 'REPROCESS' ).

*      DATA(lr_json_automatic) = NEW zoncl_oc_table_handler( ).

      DELETE lt_ferch_r WHERE status NE 'E'.

      IF lt_ferch_r IS INITIAL.
        MESSAGE 'No data found.' TYPE 'I'.
        EXIT.
      ENDIF.

      LOOP AT lt_ferch_r ASSIGNING FIELD-SYMBOL(<fs_line>).

        lcl_fetch_process=>reprocessing(
*            IMPORTING  es_msg  =
            CHANGING cs_line = <fs_line> ).

*          IF <fs_line>-status NE 'E'.
*            MESSAGE 'Status no valid' TYPE 'I'.
*            CONTINUE.
*          ENDIF.
*
*          lr_json_automatic->send_json_http_con_opencursor(
*            EXPORTING
*              iv_dest     = <fs_line>-destination
*              iv_json     = <fs_line>-json
**                  IMPORTING
**                    ev_return   =
**                    ev_size     =
**                    ev_records  =
**                    ev_response =
*          ).
*
*          MOVE-CORRESPONDING <fs_line> TO ls_fetch_r.
*          MOVE-CORRESPONDING <fs_line> TO ls_fetch_rp.
*
*          ls_fetch_r-status_header = 'R'.
*          ls_fetch_r-last_change_user = sy-uname.
*          GET TIME STAMP FIELD ls_fetch_r-last_change_datetime.
*          ls_fetch_rp-status = 'R'.
*
*          UPDATE zonta_oc_fetch_r FROM ls_fetch_r.
*          UPDATE zonta_oc_fetchrp FROM ls_fetch_rp.
*          COMMIT WORK AND WAIT.

        lr_g_log->add_message( log = lr_log message = |Resend message| ).
        lr_g_log->add_message( log = lr_log message = |Key Repro: "{ <fs_line>-uuid_rec }"| ).
        lr_g_log->add_message( log = lr_log message = |Key Object: "{ <fs_line>-instid }"| ).

      ENDLOOP.

      COMMIT WORK.

  ENDCASE.
