* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONRE_ONI_DISPLAY_LOG_F01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Form  LOG_SEARCH
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM log_search .

  DATA: ls_param            TYPE bal_s_lfil,
        lt_object           TYPE bal_r_logn,
        ls_object           TYPE bal_s_logn,
        lt_subo             TYPE bal_r_sub,
        ls_subo             TYPE bal_s_sub,
        lt_date             TYPE bal_r_date,
        ls_date             TYPE bal_s_date,
        ls_header           TYPE balhdr,
        l_s_display_profile TYPE bal_s_prof,
        lwa_hea             LIKE LINE OF gt_header,
        lv_conteo           TYPE i,
        lv_total            TYPE i,
        lv_lote             TYPE i.

  CONSTANTS: lc_tam_lote TYPE i VALUE 500.  " headers per batch

  ls_object-sign   = c_i.
  ls_object-option = c_eq.
  ls_object-low    = p_obje.
  APPEND ls_object TO lt_object.

  ls_subo-sign     = c_i.
  ls_subo-option   = c_eq.
  ls_subo-low      = p_subo.
  APPEND ls_subo TO lt_subo.

  lt_date[] = s_date[].

  ls_param-object    = lt_object[].
  ls_param-subobject = lt_subo[].
  ls_param-aldate    = lt_date[].

  CALL FUNCTION 'BAL_DB_SEARCH'
    EXPORTING
      i_s_log_filter     = ls_param
    IMPORTING
      e_t_log_header     = gt_header
    EXCEPTIONS
      log_not_found      = 1
      no_filter_criteria = 2
      OTHERS             = 3.

  IF sy-subrc = 0.

    lv_total = lines( gt_header ).
    lv_lote  = 0.
    CLEAR gt_aux.

    LOOP AT gt_header INTO lwa_hea.
      APPEND lwa_hea TO gt_aux.
      lv_lote = lv_lote + 1.

      " When the batch is full OR it is the last header: process
      IF lv_lote = lc_tam_lote OR sy-tabix = lv_total.
        PERFORM ogr_log.

        " Free the memory of the processed batch
        CALL FUNCTION 'BAL_DB_DELETE'
          EXPORTING
            i_t_log_handle   = gt_log_handle[]
            i_in_update_task = space
          EXCEPTIONS
            log_not_found    = 1
            OTHERS           = 2.

        CLEAR: gt_aux, gt_log_handle, gt_msg_handle, gt_lock.
        lv_lote = 0.
      ENDIF.

    ENDLOOP.

  ENDIF.

****  DATA: ls_param            TYPE bal_s_lfil,
****        lt_object           TYPE bal_r_logn,
****        ls_object           TYPE bal_s_logn,
****        lt_subo             TYPE bal_r_sub,
****        ls_subo             TYPE bal_s_sub,
****        lt_date             TYPE bal_r_date,
****        ls_date             TYPE bal_s_date,
****        ls_header           TYPE balhdr,
****        l_s_display_profile TYPE bal_s_prof,
****        l_s_fcat            TYPE bal_s_fcat,
****        lv_tz               TYPE ttzz-tzone,
****        lv_conteo           TYPE i.
****
****  lv_conteo = 3000.
****
****  ls_object-sign   = c_i.
****  ls_object-option = c_eq.
****  ls_object-low    = p_obje.
****  APPEND ls_object TO lt_object.
****
****  ls_subo-sign     = c_i.
****  ls_subo-option   = c_eq.
****  ls_subo-low      = p_subo.
****  APPEND ls_subo TO lt_subo.
****
****  lt_date[] = s_date[].
****
****  ls_param-object    = lt_object[].
****  ls_param-subobject = lt_subo[].
****  ls_param-aldate    = lt_date[].
****
****  CALL FUNCTION 'BAL_DB_SEARCH'
****    EXPORTING
****      i_s_log_filter     = ls_param
****    IMPORTING
****      e_t_log_header     = gt_header
****    EXCEPTIONS
****      log_not_found      = 1
****      no_filter_criteria = 2
****      OTHERS             = 3.
****  IF sy-subrc = 0.
*****    * Get standard display profile
****    CALL FUNCTION 'BAL_DSP_PROFILE_SINGLE_LOG_GET'
****      IMPORTING
****        e_s_display_profile = l_s_display_profile.
****
****
****    DATA: lwa_hea LIKE LINE OF gt_header.
****    LOOP AT gt_header INTO lwa_hea.
****      APPEND lwa_hea TO gt_aux.
****      PERFORM ogr_log.
****      CLEAR gt_aux.
****    ENDLOOP.
****  ENDIF.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  OGR_LOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->
*  <--
*----------------------------------------------------------------------*

FORM ogr_log.
  DATA: lt_handle  TYPE bal_t_logh,
        lv_msg     TYPE  bal_s_msg,
        lv_txt_msg TYPE  c,
        lv_guid    TYPE balloghndl,
        ls_log_ext TYPE zonst_oc_log_extu,
        ls_log     TYPE zonst_oc_log_ext_alv,
        ls_log_h   TYPE bal_s_log.

  CLEAR: gt_msg_handle,gt_log_handle.

  CALL FUNCTION 'BAL_DB_LOAD'
    EXPORTING
      i_t_log_header     = gt_aux        " batch of headers
    IMPORTING
      e_t_log_handle     = gt_log_handle[]
      e_t_msg_handle     = gt_msg_handle[]
      e_t_locked         = gt_lock[]
    EXCEPTIONS
      no_logs_specified  = 1
      log_not_found      = 2
      log_already_loaded = 3
      OTHERS             = 4.
  IF sy-subrc = 0.

    lt_handle[] = gt_log_handle[].

    DATA: ls_msg LIKE LINE OF gt_msg_handle.
    LOOP AT gt_msg_handle INTO ls_msg.
      CLEAR: ls_log, ls_log_ext.

      CALL FUNCTION 'BAL_LOG_HDR_READ'
        EXPORTING
          i_log_handle  = ls_msg-log_handle
          i_langu       = sy-langu
        IMPORTING
          e_s_log       = ls_log_h
        EXCEPTIONS
          log_not_found = 1
          OTHERS        = 2.

      ls_log-date = ls_log_h-aldate.
      ls_log-time = ls_log_h-altime.
      ls_log-user = ls_log_h-aluser.
      ls_log-code = ls_log_h-altcode.
      ls_log-prog = ls_log_h-alprog.

      CALL FUNCTION 'BAL_LOG_MSG_READ'
        EXPORTING
          i_s_msg_handle = ls_msg
        IMPORTING
          e_s_msg        = lv_msg
          e_txt_msg      = lv_txt_msg.

      ls_log-mestyp  = lv_msg-msgty.
      ls_log-tabname = lv_msg-msgv1.
      ls_log-key     = lv_msg-msgv2.
      ls_log-type    = lv_msg-msgty.
      ls_log-id      = lv_msg-msgid.
      ls_log-number  = lv_msg-msgno.

      ls_log_ext = lv_msg-context-value.
      MOVE-CORRESPONDING ls_log_ext TO ls_log.

      CALL FUNCTION 'FORMAT_MESSAGE'
        EXPORTING
          id        = lv_msg-msgid
          lang      = sy-langu
          no        = lv_msg-msgno
          v1        = lv_msg-msgv1
          v2        = lv_msg-msgv2
          v3        = lv_msg-msgv3
          v4        = lv_msg-msgv4
        IMPORTING
          msg       = ls_log-message
        EXCEPTIONS
          not_found = 1
          OTHERS    = 2.
      IF sy-subrc <> 0.
        CLEAR ls_log-message.
      ENDIF.

      IF NOT ls_log_ext-comments IS INITIAL.
        ls_log-message = ls_log_ext-comments.
      ENDIF.

      CASE ls_log-type.
        WHEN c_s.
          ls_log-icon = c_green.
        WHEN c_w.
          ls_log-icon = c_yellow.
        WHEN c_e.
          ls_log-icon = c_red.
      ENDCASE.

      APPEND ls_log TO gt_log.
      CLEAR ls_log.
    ENDLOOP.

  ENDIF.


****  DATA: lt_handle  TYPE bal_t_logh,
****        lv_msg     TYPE  bal_s_msg,
****        lv_txt_msg TYPE  c,
****        lv_guid    TYPE balloghndl,
****        ls_log_ext TYPE zonst_oc_log_extu,
****        ls_log     TYPE zonst_oc_log_ext_alv,
****        ls_log_h   TYPE bal_s_log.
****
****  CLEAR: gt_msg_handle,gt_log_handle.
****
****  CALL FUNCTION 'BAL_DB_LOAD'
****    EXPORTING
****      i_t_log_header     = gt_aux
****    IMPORTING
****      e_t_log_handle     = gt_log_handle[]
****      e_t_msg_handle     = gt_msg_handle[]
****      e_t_locked         = gt_lock[]
****    EXCEPTIONS
****      no_logs_specified  = 1
****      log_not_found      = 2
****      log_already_loaded = 3
****      OTHERS             = 4.
****  IF sy-subrc = 0.
****
****    lt_handle[] = gt_log_handle[].
****
****    DATA: ls_msg LIKE LINE OF gt_msg_handle.
****    LOOP AT gt_msg_handle INTO ls_msg.
****      CLEAR: ls_log, ls_log_ext.
****
****      CALL FUNCTION 'BAL_LOG_HDR_READ'
****        EXPORTING
****          i_log_handle  = ls_msg-log_handle
****          i_langu       = sy-langu
****        IMPORTING
****          e_s_log       = ls_log_h
****        EXCEPTIONS
****          log_not_found = 1
****          OTHERS        = 2.
****
****      ls_log-date  = ls_log_h-aldate.
****      ls_log-time  = ls_log_h-altime.
****      ls_log-user  = ls_log_h-aluser.
****      ls_log-code  = ls_log_h-altcode.
****      ls_log-prog  = ls_log_h-alprog.
****
****      CALL FUNCTION 'BAL_LOG_MSG_READ'
****        EXPORTING
****          i_s_msg_handle = ls_msg
****        IMPORTING
****          e_s_msg        = lv_msg
****          e_txt_msg      = lv_txt_msg.
****
****      ls_log-mestyp  = lv_msg-msgty.
****      ls_log-tabname = lv_msg-msgv1.
****      ls_log-key     =  lv_msg-msgv2.
****      ls_log-type    = lv_msg-msgty.
****      ls_log-id      = lv_msg-msgid.
****      ls_log-number  = lv_msg-msgno.
****
****
****      ls_log_ext = lv_msg-context-value.
****      MOVE-CORRESPONDING ls_log_ext TO ls_log.
****
****      CALL FUNCTION 'FORMAT_MESSAGE'
****        EXPORTING
****          id        = lv_msg-msgid
****          lang      = sy-langu
****          no        = lv_msg-msgno
****          v1        = lv_msg-msgv1
****          v2        = lv_msg-msgv2
****          v3        = lv_msg-msgv3
****          v4        = lv_msg-msgv4
****        IMPORTING
****          msg       = ls_log-message
****        EXCEPTIONS
****          not_found = 1
****          OTHERS    = 2.
****      IF sy-subrc <> 0.
****        CLEAR ls_log-message.
****      ENDIF.
****
****      IF NOT ls_log_ext-comments IS INITIAL.
****        ls_log-message = ls_log_ext-comments.
****      ENDIF.
****
****      CASE ls_log-type.
****        WHEN c_s.
****          ls_log-icon = c_green.
****        WHEN c_w.
****          ls_log-icon = c_yellow.
****        WHEN c_e.
****          ls_log-icon = c_red.
****      ENDCASE.
****
****      APPEND ls_log TO gt_log.
****      CLEAR ls_log.
****    ENDLOOP.
****
****  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  DISPLAY_ALV
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM display_alv .


  DATA: ob_column       TYPE REF TO cl_salv_column,
        lo_cols         TYPE REF TO cl_salv_columns,
        lr_functions    TYPE REF TO cl_salv_functions,
        lr_aggregations TYPE REF TO cl_salv_aggregations,
        lr_groups       TYPE REF TO cl_salv_sorts,
        lo_columns      TYPE REF TO cl_salv_columns_table,
        lo_column       TYPE REF TO cl_salv_column,
        lo_column_old   TYPE REF TO cl_salv_column,
        lex_message     TYPE REF TO cx_salv_msg,
        lex_not_found   TYPE REF TO cx_salv_not_found,
        gr_layout       TYPE REF TO cl_salv_layout,
        key             TYPE salv_s_layout_key,
        lv_false        TYPE boolean,
        lt_cols         TYPE salv_t_column_ref,
        ls_cols         LIKE LINE OF lt_cols,
        lv_value        TYPE scrtext_l,
        lv_set_value    TYPE scrtext_l,
        lv_text         TYPE scrtext_l,
        lo_col_icon     TYPE REF TO cl_salv_column,
        lo_icon         TYPE REF TO cl_salv_column_table,
        lv_position     TYPE salv_de_function_pos.

  CONSTANTS: c_x TYPE c VALUE 'X'.

  TRY.
      cl_salv_table=>factory( IMPORTING r_salv_table = ob_table
                               CHANGING t_table      = gt_log ).
    CATCH cx_salv_msg.
  ENDTRY.

  IF ob_table IS BOUND.
*    ob_table->set_screen_status( EXPORTING report        = 'SAPLKKBL'
*                                           pfstatus      = 'STANDARD'
*                                           set_functions = ob_table->c_functions_all ).

    ob_table->get_columns( )->set_optimize( ).

    lo_columns = ob_table->get_columns( ).
    lo_columns->set_optimize( ).

    lr_functions = ob_table->get_functions( ).
    lr_functions->set_all( if_salv_c_bool_sap=>true ).

*lr_functions->add_function(
*  name     = 'REFR'
*  text     = 'Refresh'
*  icon     = '@42@'
*  tooltip = 'Ref'
*  position = 3 ).
*    DATA:
*      l_text TYPE string,
*      l_icon TYPE string.
*    TRY.
*        l_text = TEXT-b01.
*        l_icon = icon_delete_row.
*        lr_functions->add_function(
*          name     = 'DELETE_BATCH_ITEM'
*          icon     = l_icon
*          text     = l_text
*          tooltip  = l_text
*          position = if_salv_c_function_position=>right_of_salv_functions ).
*      CATCH cx_salv_wrong_call cx_salv_existing.
*    ENDTRY.



    gr_layout  = ob_table->get_layout( ).
    key-report = sy-repid.
    gr_layout->set_key( key ).
    gr_layout->set_save_restriction( if_salv_c_layout=>restrict_none ).

    lt_cols    = lo_columns->get( ).
    TRY.

        CALL METHOD lo_columns->get_column
          EXPORTING
            columnname = 'ICON'
          RECEIVING
            value      = lo_col_icon.
        lo_icon ?= lo_col_icon.

        CALL METHOD lo_icon->set_icon
          EXPORTING
            value = if_salv_c_bool_sap=>true.

        CALL METHOD lo_icon->set_long_text
          EXPORTING
            value = 'Icon'.

      CATCH cx_salv_not_found .
    ENDTRY.

    DATA: lr_events TYPE REF TO cl_salv_events_table.

    lr_events = ob_table->get_event( ).

    CREATE OBJECT gr_events.

    SET HANDLER gr_events->on_user_command FOR lr_events.

*   Display
    ob_table->display( ).
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*&      Form  GET_SUBOBJECTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_P_SUBO  text
*----------------------------------------------------------------------*
FORM get_subobjects  CHANGING p_subo.

  TYPES: BEGIN OF ty_val,
           domainv TYPE zonde_domain,
         END OF ty_val.

  DATA:
    lt_values TYPE STANDARD TABLE OF ty_val,
    lt_return TYPE STANDARD TABLE OF ddshretval.

  SELECT domainv
    FROM zonta_domains
    INTO TABLE lt_values
    WHERE spras = sy-langu.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  SORT lt_values BY domainv.
  DELETE ADJACENT DUPLICATES FROM lt_values.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'SUBO'
      value_org       = 'S'
    TABLES
      value_tab       = lt_values
      return_tab      = lt_return
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  DATA: ls_return LIKE LINE OF lt_return.
  READ TABLE lt_return INTO ls_return INDEX 1.
  p_subo = ls_return-fieldval.


ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  GET_ENTITY
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_P_entity  text
*----------------------------------------------------------------------*
FORM get_entity  CHANGING p_entity.

  TYPES: BEGIN OF ty_val,
           entity TYPE zonta_obj_oc-business_proc,
         END OF ty_val.

  DATA:
    lt_values TYPE STANDARD TABLE OF ty_val,
    lt_return TYPE STANDARD TABLE OF ddshretval.

  SELECT business_proc AS entity
    FROM zonta_obj_oc
    INTO TABLE lt_values
    WHERE domainv = p_subo.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  SORT lt_values BY entity.
  DELETE ADJACENT DUPLICATES FROM lt_values.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'ENTITY'
      value_org       = 'S'
    TABLES
      value_tab       = lt_values
      return_tab      = lt_return
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  DATA: ls_return LIKE LINE OF lt_return.
  READ TABLE lt_return INTO ls_return INDEX 1.
  p_entity = ls_return-fieldval.


ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  GET_TABNAME
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_S_TABN_LOW  text
*----------------------------------------------------------------------*
FORM get_tabname  CHANGING p_tabname.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form user_command
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_SALV_FUNCTION
*&---------------------------------------------------------------------*
FORM user_command  USING    i_function TYPE salv_de_function.
*
* IF i_function = 'EPAL'.
*    PERFORM unpal_printers.
*  ELSE.
*    PERFORM show_info.
*  ENDIF.
ENDFORM.
