FUNCTION zonfm_bte_process_gl .
*"----------------------------------------------------------------------
*"*"Update Function Module:
*"
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IV_PROCESS) TYPE  ZONTA_OBJ_OC-OBJTYPE
*"     VALUE(IS_SKB1) TYPE  SKB1
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.


  CONSTANTS: c_comilla TYPE c VALUE '''',
             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS'.

  DATA: lt_values         TYPE STANDARD TABLE OF swcont,
        lt_params         TYPE STANDARD TABLE OF zonta_oc_param,
        ls_params         LIKE LINE OF lt_params,
        lv_kdoc           TYPE char1,
        lv_table          TYPE char1,
        lv_both           TYPE char1,
        lv_destination    TYPE rfcdest,
        lv_alias          TYPE boolean,
        lt_where_cond_tab TYPE rsds_twhere,
        lt_endpoints      TYPE STANDARD TABLE OF zonta_oc_endp,
        lv_update         TYPE char1,
        lv_delete         TYPE char1,
        lv_fieldname      TYPE boolean,
        lv_key            TYPE string,
        lv_docids         TYPE string,
        lv_docid          TYPE raw16,
        lt_dfies          TYPE STANDARD TABLE OF dfies,
        gx_text           TYPE REF TO cx_root,
        lv_text_error     TYPE string,
        ls_skb1           LIKE is_skb1.

  DATA: go_exec  TYPE REF TO zoncl_fetch_data.

  FIELD-SYMBOLS: <fs_where_cond_tab> TYPE LINE OF rsds_twhere,
                 <fs_where_tab>      TYPE LINE OF rsds_where_tab.

  SELECT name
         low
         INTO CORRESPONDING FIELDS OF TABLE lt_params
         FROM zonta_oc_param.
  IF sy-subrc = 0.

    READ TABLE lt_params WITH KEY name = 'RFC_DESTINATION'
                         INTO ls_params.


**Validate RFC destination
    DATA: lv_message TYPE string,
          ls_rfcdest TYPE rfcdes,
          me2        TYPE REF TO zoncl_oc_table_handler.
    CREATE OBJECT me2.
    SELECT SINGLE *
      INTO ls_rfcdest
      FROM rfcdes
      WHERE rfcdest = ls_params-low
        AND rfctype = 'G'.
    IF sy-subrc NE 0.

      lv_message = |Endpoint: { ls_params-low }| && |does not exist in SM59|.
      me2->append_slg1_log(
       EXPORTING
        iv_tabname    = space
        iv_message_v1 = lv_message
        iv_message_v2 = space
        iv_message_v3 = space
        iv_mestyp     = 'E' ).
      EXIT.
    ENDIF.


    IF ls_params IS INITIAL.
      lv_destination = 'ONIBEX_KDOCS'.
    ELSE.
      lv_destination = ls_params-low.
    ENDIF.
    CLEAR ls_params.

    CLEAR:  lv_kdoc,
            lv_table,
            lv_both.
    READ TABLE lt_params WITH KEY name = 'TRANSMISSION_MEDIUM'
                        INTO ls_params.
    IF sy-subrc EQ 0.
      CASE ls_params-low.
        WHEN 'T'.
          lv_kdoc = abap_false.
          lv_table = abap_true.
        WHEN 'K'.
          lv_kdoc = abap_true.
          lv_table = abap_false.
        WHEN 'B'.
          lv_kdoc = abap_true.
          lv_table = abap_true.
        WHEN OTHERS.
          lv_kdoc = abap_false.
          lv_table = abap_true.
      ENDCASE.
    ENDIF.

    CLEAR ls_params.

    READ TABLE lt_params WITH KEY name = 'USE_ALIAS'
                        INTO ls_params.
    IF sy-subrc EQ 0.
      IF ls_params-low = 'X'.
        lv_alias = ls_params-low.
        CLEAR lv_fieldname.
      ELSE.
        lv_fieldname = 'X'.
        CLEAR lv_alias.
      ENDIF.
    ENDIF.
  ENDIF.


  SELECT *
    INTO TABLE @DATA(lt_obj_oc)
    FROM zonta_obj_oc
    WHERE cdobjectcl = @c_btep
      AND objtype    = @iv_process.
  IF sy-subrc = 0.
    SELECT *
      INTO TABLE @DATA(lt_relations)
      FROM zonta_relations
      FOR ALL ENTRIES IN @lt_obj_oc
      WHERE domainv = @lt_obj_oc-domainv
        AND business_proc = @lt_obj_oc-business_proc.
    SORT lt_relations BY sequence.
  ENDIF.

  ls_skb1 = is_skb1.
  LOOP AT lt_obj_oc INTO DATA(ls_obj_oc).
    READ TABLE lt_relations INTO DATA(ls_relations) WITH KEY domainv = ls_obj_oc-domainv
                                                       business_proc = ls_obj_oc-business_proc.
    APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
    APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
    <fs_where_cond_tab>-tablename = ls_relations-tabname.
    CONCATENATE c_comilla ls_skb1-saknr c_comilla INTO lv_key .
    CONCATENATE '( SAKNR EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.

    APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
    <fs_where_cond_tab>-tablename = ls_relations-tabname.
    CONCATENATE c_comilla ls_skb1-bukrs c_comilla INTO lv_key .
    CONCATENATE ' AND ( BUKRS EQ ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.


    lv_update = abap_true.

    TRY.
        CREATE OBJECT go_exec.
        CALL METHOD go_exec->get_relation
          EXPORTING
            iv_domainv        = ls_obj_oc-domainv
            iv_business_proc  = ls_obj_oc-business_proc
            iv_kdoc           = lv_kdoc
            iv_table          = lv_table
            iv_key_queue      = lv_key
*           iv_ddic           =
            iv_dest           = lv_destination
            iv_update         = lv_update
            iv_delete         = lv_delete
            iv_alias          = lv_alias
            iv_fieldname      = lv_fieldname
            it_endpoints      = lt_endpoints
            it_where_cond_tab = lt_where_cond_tab
          EXCEPTIONS
            not_data_found    = 1
            OTHERS            = 2.
        IF sy-subrc <> 0.
*     Implement suitable error handling here
        ENDIF.

*        FREE go_exec.
      CATCH cx_root INTO gx_text.
        lv_text_error = gx_text->get_text( ).
        go_exec->append_slg1_log(
             iv_tabname    = space
             iv_message_v1 = 'ERROR'
             iv_message_v3 = lv_text_error
             iv_mestyp     = 'W' ).
    ENDTRY.
  ENDLOOP.

ENDFUNCTION.
