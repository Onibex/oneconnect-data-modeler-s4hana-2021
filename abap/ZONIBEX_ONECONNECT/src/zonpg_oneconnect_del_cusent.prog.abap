* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONPG_ONECONNECT_DELALL
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonpg_oneconnect_del_cusent.


TABLES: zonta_obj_oc.

PARAMETERS:
  p_dom TYPE zonta_obj_oc-domainv,
  p_ent TYPE zonta_obj_oc-business_proc.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_dom.
  PERFORM f4_domain.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_ent.
  PERFORM f4_entity.


START-OF-SELECTION.
  DATA: go_json      TYPE REF TO zoncl_fetch_data,
        gt_entities  TYPE STANDARD TABLE OF zonta_obj_oc,
        gt_relations TYPE STANDARD TABLE OF zonta_relations,
        gt_others    TYPE STANDARD TABLE OF zonta_relations,
        gt_ddic      TYPE STANDARD TABLE OF zonta_oc_ddic,
        gt_col_all   TYPE STANDARD TABLE OF zonta_oc_col_all,
        ls_entity    TYPE zonta_obj_oc,
        gx_text      TYPE REF TO cx_root,
        lv_answer    TYPE c,
        lv_lines     TYPE i,
        lv_text      TYPE string.


  SELECT *
    INTO TABLE gt_entities
    FROM zonta_obj_oc
   WHERE domainv = p_dom
     AND business_proc = p_ent.


  IF lines( gt_entities ) > 0.
    SELECT *
      INTO TABLE gt_relations
      FROM zonta_relations
      FOR ALL ENTRIES IN gt_entities
      WHERE domainv = gt_entities-domainv
        AND business_proc = gt_entities-business_proc.

    SELECT *
      INTO TABLE gt_ddic
      FROM zonta_oc_ddic
      FOR ALL ENTRIES IN gt_entities
      WHERE domainv = gt_entities-domainv
        AND business_proc = gt_entities-business_proc.

    IF lines( gt_relations ) > 0.
      SELECT *
        INTO TABLE gt_col_all
        FROM zonta_oc_col_all
        FOR ALL ENTRIES IN gt_relations
        WHERE tabname = gt_relations-tabname
          AND alias_tabname = gt_relations-alias_tabname.

      SELECT *
        INTO TABLE gt_others
        FROM zonta_relations
        FOR ALL ENTRIES IN gt_relations
        WHERE domainv NE p_dom
         AND business_proc NE p_ent
         AND tabname = gt_relations-tabname
         AND alias_tabname = gt_relations-alias_tabname.

      DESCRIBE TABLE gt_others LINES lv_lines.
    ENDIF.
  ENDIF.

  IF lv_lines > 0.
    lv_text = TEXT-t02.
  ELSE.
    lv_text = TEXT-t01.
  ENDIF.

  CALL FUNCTION 'POPUP_TO_CONFIRM'
    EXPORTING
      text_question  = lv_text
    IMPORTING
      answer         = lv_answer
    EXCEPTIONS
      text_not_found = 1
      OTHERS         = 2.
  IF sy-subrc <> 0.
  ENDIF.

  IF lv_answer = '1' AND lv_lines > 0.

    DELETE zonta_relations FROM TABLE gt_relations .
    DELETE zonta_oc_ddic   FROM TABLE gt_ddic .
    DELETE zonta_oc_col_all FROM TABLE gt_col_all.

    COMMIT WORK.
    MESSAGE s038(zon_cl_oc) WITH lv_lines.

  ENDIF.


*&---------------------------------------------------------------------*
*& Form send_error_to_screen
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM send_error_to_screen.

  DATA: lo_out        TYPE REF TO if_demo_output,
        lv_text_error TYPE string,
        it_log_ext    TYPE STANDARD TABLE OF zonst_oc_log_ext,
        gx_text       TYPE REF TO cx_root.


  lo_out = cl_demo_output=>new( ).
  lo_out->begin_section( 'ONE CONNECT EXECUTION LOG' ).

  lo_out->write_data( zonta_obj_oc-business_proc ).

  lo_out->write_data( gx_text->get_text( ) ).
  lo_out->write_data( gx_text->get_longtext( ) ).

  lo_out->display( ).

  lv_text_error = gx_text->get_text( ).

ENDFORM.


*-----------------------------------------------------------*
*& Form f4_domain
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM f4_domain.
  TYPES: BEGIN OF st_domain,
           domainv     TYPE zonde_domain,
           description TYPE zonde_description,
         END OF st_domain.

  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF st_domain,
        ls_data TYPE st_domain,
        ls_ret  TYPE ddshretval,
        lv_dynp TYPE help_info-dynprofld.

  SELECT domainv description
    INTO TABLE lt_data
    FROM zonta_domains
     WHERE spras = sy-langu.

  lv_dynp = 'P_DOMAIN'.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'DOMAIN'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
      value_org   = 'S'
    TABLES
      value_tab   = lt_data
      return_tab  = lt_ret.

  READ TABLE lt_ret INTO ls_ret INDEX 1.
  p_dom = ls_ret-fieldval.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form f4_entity
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM f4_entity.

  TYPES: BEGIN OF st_entity,
           domainv TYPE zonde_domain,
           entity  TYPE zonde_process,
         END OF st_entity.

  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF st_entity,
        ls_data TYPE st_entity,
        lv_dynp TYPE help_info-dynprofld,
        ls_ret  TYPE ddshretval.

  SELECT domainv business_proc AS entity
    INTO TABLE lt_data
    FROM zonta_obj_oc
     WHERE domainv = p_dom.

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
  p_ent = ls_ret-fieldval.

ENDFORM.
