* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONPG_BKPF_WORKER
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonpg_journal_worker.

*----------------------------------------------------------------------*
* TYPES
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_r_vbeln,
         sign   TYPE c LENGTH 1,
         option TYPE c LENGTH 2,
         low    TYPE belnr_d,
         high   TYPE belnr_d,
       END OF ty_r_vbeln.

*----------------------------------------------------------------------*
* SELECTION SCREEN
*----------------------------------------------------------------------*
TABLES: bkpf.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE text-b02.
PARAMETERS: p_domain TYPE zonde_domain DEFAULT 'FINANCE',
            p_entity TYPE zonde_process DEFAULT 'JOURNAL_ENTRIES' OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-b01.
SELECT-OPTIONS: s_bukrs FOR bkpf-bukrs,
                s_gjahr FOR bkpf-gjahr,
                s_vbeln FOR bkpf-belnr,
                s_erdat FOR bkpf-budat.
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE text-b03.
PARAMETERS: p_dest  TYPE rfcdest OBLIGATORY DEFAULT 'ONECONNECT2'.
SELECTION-SCREEN END OF BLOCK b3.

SELECTION-SCREEN BEGIN OF BLOCK b4 WITH FRAME TITLE text-b04.
PARAMETERS: p_pkgsz TYPE i DEFAULT 100.
SELECTION-SCREEN END OF BLOCK b4.

*----------------------------------------------------------------------*
* DATA
*----------------------------------------------------------------------*
DATA: go_handler        TYPE REF TO zoncl_oc_any_handler,
      ls_bkpf_rel       TYPE zonta_relations,
      ls_bseg_rel       TYPE zonta_relations,
      lt_all_vbeln      TYPE STANDARD TABLE OF belnr_d,
      lv_vbeln          TYPE belnr_d,
      lt_bkpf           TYPE STANDARD TABLE OF bkpf,   "<-- antes lt_BKPF_all
      lt_bseg           TYPE STANDARD TABLE OF bseg,   "<-- antes lt_BSEG_all
      lt_bseg_add       TYPE STANDARD TABLE OF bseg_add,   "<-- antes lt_BSEG_all
      lt_bsad           TYPE STANDARD TABLE OF bsad,   "<-- antes lt_BSEG_all
      lt_bsak           TYPE STANDARD TABLE OF bsak,   "<-- antes lt_BSEG_all
      lt_bsid           TYPE STANDARD TABLE OF bsid,   "<-- antes lt_BSEG_all
      lt_bsik           TYPE STANDARD TABLE OF bsik,   "<-- antes lt_BSEG_all
      lt_bsas           TYPE STANDARD TABLE OF bsas,   "<-- antes lt_BSEG_all
      lt_r_vbeln        TYPE STANDARD TABLE OF ty_r_vbeln,
      ls_r_vbeln        TYPE ty_r_vbeln,
      lx_root           TYPE REF TO cx_root,
      lv_alias          TYPE boolean,
      lv_total_bkpf     TYPE i,
      lv_total_bseg     TYPE i,
      lv_total_bsid     TYPE i,
      lv_total_bsik     TYPE i,
      lv_total_bsad     TYPE i,
      lv_total_bsak     TYPE i,
      lv_total_bsas     TYPE i,
      lv_total_bseg_add TYPE i,
      lv_errors         TYPE i,
      lv_tot_keys       TYPE i,
      lv_from           TYPE i,
      lv_to             TYPE i,
      lv_msg            TYPE string,
      lv_ts_start       TYPE timestampl,
      lv_ts_end         TYPE timestampl,
      lv_lines          TYPE i,
      lv_elapsed        TYPE p LENGTH 8 DECIMALS 3.

FIELD-SYMBOLS: <fs_table> TYPE STANDARD TABLE.

*----------------------------------------------------------------------*
* F4 VALUE REQUESTS
*----------------------------------------------------------------------*
AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_domain.
  PERFORM f4_domain.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_entity.
  PERFORM f4_entity.

*----------------------------------------------------------------------*
* SELECTION-SCREEN VALIDATIONS
*----------------------------------------------------------------------*
AT SELECTION-SCREEN.
  IF s_vbeln[] IS INITIAL AND s_erdat[] IS INITIAL AND s_gjahr[] IS INITIAL AND s_bukrs[] IS INITIAL.
    MESSAGE 'Enter at least One Parameter .' TYPE 'E'.
  ENDIF.
  IF p_pkgsz < 10 OR p_pkgsz > 50000.
    MESSAGE 'Package size must be between 10 and 50,000.' TYPE 'E'.
  ENDIF.

*----------------------------------------------------------------------*
* MAIN PROCESSING
*----------------------------------------------------------------------*
START-OF-SELECTION.

  GET TIME STAMP FIELD lv_ts_start.

  SELECT SINGLE * FROM zonta_relations INTO ls_bkpf_rel
    WHERE domainv       = p_domain
      AND business_proc = p_entity
      AND tabname       = 'BKPF'.
  IF sy-subrc <> 0.
*    MESSAGE 'No ZONTA_RELATIONS entry found for BKPF.' TYPE 'E'.
  ENDIF.

  SELECT SINGLE * FROM zonta_relations INTO ls_bseg_rel
    WHERE domainv       = p_domain
      AND business_proc = p_entity
      AND tabname       = 'BSEG'.
  IF sy-subrc <> 0.
*    MESSAGE 'No ZONTA_RELATIONS entry found for BSEG.' TYPE 'E'.
  ENDIF.

  CREATE OBJECT go_handler.
*  lv_alias = p_alias.
  CLEAR lv_alias .

  " Phase 1: Collect VBELN keys only (lightweight — cursor closes immediately)
  SELECT belnr FROM bkpf
    INTO TABLE lt_all_vbeln
    WHERE bukrs   IN s_bukrs
      AND gjahr   IN s_gjahr
      AND belnr   IN s_vbeln
      AND budat   IN s_erdat.

  IF lt_all_vbeln IS INITIAL.
    MESSAGE 'No Journal documents found for the given selection.' TYPE 'S'.
    RETURN.
  ENDIF.

  DESCRIBE TABLE lt_all_vbeln LINES lv_tot_keys.
  lv_from = 1.

  " Phase 2: Read, SEND and FREE per chunk — never accumulate
  WHILE lv_from <= lv_tot_keys.

    lv_to = lv_from + p_pkgsz - 1.
    IF lv_to > lv_tot_keys.
      lv_to = lv_tot_keys.
    ENDIF.

    CLEAR lt_r_vbeln.
    LOOP AT lt_all_vbeln INTO lv_vbeln FROM lv_from TO lv_to.
      ls_r_vbeln-sign   = 'I'.
      ls_r_vbeln-option = 'EQ'.
      ls_r_vbeln-low    = lv_vbeln.
      APPEND ls_r_vbeln TO lt_r_vbeln.
    ENDLOOP.

    " INTO TABLE: overwrite each iteration, never accumulate
    SELECT * FROM bkpf
      INTO TABLE lt_bkpf
      WHERE bukrs  IN s_bukrs
        AND gjahr IN s_gjahr
        AND belnr IN lt_r_vbeln.

    SELECT * FROM bseg
      INTO TABLE lt_bseg
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bsid
      INTO TABLE lt_bsid
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bsik
      INTO TABLE lt_bsik
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bsad
      INTO TABLE lt_bsad
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bsak
      INTO TABLE lt_bsak
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bsas
      INTO TABLE lt_bsas
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.

    SELECT * FROM bseg_add
      INTO TABLE lt_bseg_add
      WHERE bukrs IN s_bukrs
      AND gjahr IN s_gjahr
      AND belnr IN lt_r_vbeln.


    DESCRIBE TABLE lt_bkpf LINES lv_lines.
    ADD lv_lines TO lv_total_bkpf.
    DESCRIBE TABLE lt_bseg LINES lv_lines.
    ADD lv_lines TO lv_total_bseg.
    DESCRIBE TABLE lt_bsid LINES lv_lines.
    ADD lv_lines TO lv_total_bsid.
    DESCRIBE TABLE lt_bsik LINES lv_lines.
    ADD lv_lines TO lv_total_bsik.
    DESCRIBE TABLE lt_bsad LINES lv_lines.
    ADD lv_lines TO lv_total_bsad.
    DESCRIBE TABLE lt_bsak LINES lv_lines.
    ADD lv_lines TO lv_total_bsak.
    DESCRIBE TABLE lt_bsas LINES lv_lines.
    ADD lv_lines TO lv_total_bsas.
    DESCRIBE TABLE lt_bseg_add LINES lv_lines.
    ADD lv_lines TO lv_total_bseg_add.


    " Send BKPF chunk immediately
    IF lt_bkpf IS NOT INITIAL.
      ASSIGN lt_bkpf TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BKPF'
              iv_aliastablong         = 'BKPF_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSEG chunk immediately                             "<-- NEW
    IF lt_bseg IS NOT INITIAL.
      ASSIGN lt_bseg TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSEG'
              iv_aliastablong         = 'BSEG_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSEG_ADD chunk immediately                             "<-- NEW
    IF lt_bseg_add IS NOT INITIAL.
      ASSIGN lt_bseg_add TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSEG_ADD'
              iv_aliastablong         = 'BSEG_ADD_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSID chunk immediately                             "<-- NEW
    IF lt_bsid IS NOT INITIAL.
      ASSIGN lt_bsid TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSID'
              iv_aliastablong         = 'BSID_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSIK chunk immediately                             "<-- NEW
    IF lt_bsik IS NOT INITIAL.
      ASSIGN lt_bsik TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSIK'
              iv_aliastablong         = 'BSIK_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSAD chunk immediately                             "<-- NEW
    IF lt_bsad IS NOT INITIAL.
      ASSIGN lt_bsad TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSAD'
              iv_aliastablong         = 'BSAD_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.
    " Send BSAK chunk immediately                             "<-- NEW
    IF lt_bsak IS NOT INITIAL.
      ASSIGN lt_bsak TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSAK'
              iv_aliastablong         = 'BSAK_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.

    " Send BSAS chunk immediately                             "<-- NEW
    IF lt_bsas IS NOT INITIAL.
      ASSIGN lt_bsas TO <fs_table>.
      TRY.
          go_handler->send_json_any_table_ltables(
            EXPORTING
              iv_tabname              = 'BSAS'
              iv_aliastablong         = 'BSAS_1'
              iv_entity_business_proc = 'ANY'
              iv_dest                 = p_dest
              iv_delete               = ''
              iv_update               = 'X'
              iv_alias                = lv_alias
              it_tables_data          = <fs_table> ).
        CATCH cx_root INTO lx_root.
          ADD 1 TO lv_errors.
          lv_msg = lx_root->get_text( ).
          MESSAGE lv_msg TYPE 'W'.
      ENDTRY.
    ENDIF.

    " Free chunk memory before next iteration                 "<-- NEW
    FREE: lt_bkpf, lt_bseg, lt_bsid, lt_bsik, lt_bsad, lt_bsak, lt_bsas, lt_bseg_add, lt_r_vbeln.

    lv_from = lv_to + 1.

  ENDWHILE.

  FREE lt_all_vbeln.

  " Phase 3: REMOVED — send now happens inside the WHILE loop

END-OF-SELECTION.
  GET TIME STAMP FIELD lv_ts_end.
  lv_elapsed = lv_ts_end - lv_ts_start.

*  IF sy-batch = abap_true.
*    MESSAGE |=== JOURNAL WORKER - EXECUTION SUMMARY ===| TYPE 'I'.
*    MESSAGE |BKPF records sent : { lv_total_BKPF }|     TYPE 'I'.
*    MESSAGE |BSEG records sent : { lv_total_BSEG }|     TYPE 'I'.
*    MESSAGE |Errors            : { lv_errors }|         TYPE 'I'.
*  ELSE.
  cl_demo_output=>write_text( '=== JOURNAL WORKER - EXECUTION SUMMARY ===' ).
  cl_demo_output=>write_text( |BKPF records sent : { lv_total_bkpf }| ).
  cl_demo_output=>write_text( |BSEG records sent : { lv_total_bseg }| ).
  cl_demo_output=>write_text( |BSID records sent : { lv_total_bsid }| ).
  cl_demo_output=>write_text( |BSIG records sent : { lv_total_bsik }| ).
  cl_demo_output=>write_text( |BSAD records sent : { lv_total_bsad }| ).
  cl_demo_output=>write_text( |BSAK records sent : { lv_total_bsak }| ).
  cl_demo_output=>write_text( |BSAS records sent : { lv_total_bsas }| ).
  cl_demo_output=>write_text( |BSEG_ADD records sent : { lv_total_bseg_add }| ).
  cl_demo_output=>write_text( |Errors            : { lv_errors }| ).
  cl_demo_output=>display( ).
*  ENDIF.

  lv_msg = |Done: { lv_total_bkpf } BKPF / { lv_total_bseg } BSEG. Errors: { lv_errors }. |.
  MESSAGE lv_msg TYPE 'S'.

*----------------------------------------------------------------------*
* F4 HELPERS
*----------------------------------------------------------------------*
FORM f4_domain.
  TYPES: BEGIN OF ty_domain,
           domainv     TYPE zonde_domain,
           description TYPE zonde_description,
         END OF ty_domain.
  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF ty_domain,
        ls_ret  TYPE ddshretval,
        lv_dynp TYPE help_info-dynprofld.
  SELECT domainv description INTO TABLE lt_data
    FROM zonta_domains WHERE spras = sy-langu.
  lv_dynp = 'P_DOMAIN'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'DOMAINV'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
      value_org   = 'S'
    TABLES
      value_tab   = lt_data
      return_tab  = lt_ret.
  READ TABLE lt_ret INTO ls_ret INDEX 1.
  IF sy-subrc = 0. p_domain = ls_ret-fieldval. ENDIF.
ENDFORM.

FORM f4_entity.
  TYPES: BEGIN OF ty_entity,
           domainv       TYPE zonde_domain,
           business_proc TYPE zonde_process,
         END OF ty_entity.
  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF ty_entity,
        ls_ret  TYPE ddshretval,
        lv_dynp TYPE help_info-dynprofld.
  SELECT domainv business_proc INTO TABLE lt_data
    FROM zonta_obj_oc WHERE domainv = p_domain.
  lv_dynp = 'P_ENTITY'.
  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'BUSINESS_PROC'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
      value_org   = 'S'
    TABLES
      value_tab   = lt_data
      return_tab  = lt_ret.
  READ TABLE lt_ret INTO ls_ret INDEX 1.
  IF sy-subrc = 0. p_entity = ls_ret-fieldval. ENDIF.
ENDFORM.

FORM f4_vbeln.
  DATA: lt_ret  TYPE TABLE OF ddshretval,
        ls_ret  TYPE ddshretval,
        lv_dynp TYPE help_info-dynprofld.
  lv_dynp = 'S_VBELN-LOW'.
  CALL FUNCTION 'F4IF_FIELD_VALUE_REQUEST'
    EXPORTING
      tabname     = 'BKPF'
      fieldname   = 'BELNR'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
    TABLES
      return_tab  = lt_ret.
  READ TABLE lt_ret INTO ls_ret INDEX 1.
  IF sy-subrc = 0. s_vbeln-low = ls_ret-fieldval. ENDIF.
ENDFORM.
