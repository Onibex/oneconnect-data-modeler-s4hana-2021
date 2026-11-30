FUNCTION zonfm_bte_process_acctdoc.
*"----------------------------------------------------------------------
*"*"Update Function Module:
*"
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IV_PROCESS) TYPE  ZONTA_OBJ_OC-OBJTYPE
*"  TABLES
*"      T_BKPF STRUCTURE  BKPF
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
  CONSTANTS: c_comilla TYPE c VALUE '''',
             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS'.

  TYPES: BEGIN OF ty_delete_key,
           bukrs   TYPE bukrs,
           belnr   TYPE belnr_d,
           gjahr   TYPE gjahr,
           tabname TYPE tabname,   " 'BSIK' o 'BSID'
         END OF ty_delete_key.

  DATA: lt_values         TYPE STANDARD TABLE OF swcont,
        lt_params         TYPE STANDARD TABLE OF zonta_oc_param,
        lt_obj_oc         TYPE STANDARD TABLE OF zonta_obj_oc,
        lt_relations      TYPE STANDARD TABLE OF zonta_relations,
        ls_params         LIKE LINE OF lt_params,
        ls_obj_oc         TYPE zonta_obj_oc,
        ls_relations      TYPE zonta_relations,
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
        ls_bsak           TYPE bsak,
        ls_bsad           TYPE bsad,
        ls_bsik           TYPE bsik,
        ls_bkpf           LIKE LINE OF t_bkpf,
        ls_bkpf2          LIKE LINE OF t_bkpf,
        lt_fields         TYPE STANDARD TABLE OF dd03p,
        ls_fields         TYPE dd03p.

  DATA: lt_delete_keys    TYPE STANDARD TABLE OF ty_delete_key,
        ls_delete_key     TYPE ty_delete_key,
        lt_where_cond_del TYPE rsds_twhere.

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
    INTO TABLE lt_obj_oc
    FROM zonta_obj_oc
    WHERE cdobjectcl = c_btep
      AND objtype    = iv_process.
  IF sy-subrc = 0.
    SELECT *
      INTO TABLE lt_relations
      FROM zonta_relations
      FOR ALL ENTRIES IN lt_obj_oc
      WHERE domainv       = lt_obj_oc-domainv
        AND business_proc = lt_obj_oc-business_proc.
    SORT lt_relations BY sequence.
  ENDIF.

****select the clearing document and add it to T_BKPF so that the entity sends it in the
****secondary table of cleared items (BSIK or BSAK)
  LOOP AT t_bkpf INTO ls_bkpf.
    IF ls_bkpf-blart = 'KZ' OR ls_bkpf-blart = 'DZ'.
      CASE ls_bkpf-blart.
        WHEN  'KZ'.
          SELECT *
            INTO CORRESPONDING FIELDS OF ls_bsak
            FROM bsak
            WHERE bukrs = ls_bkpf-bukrs
              AND augbl = ls_bkpf-belnr
              AND gjahr = ls_bkpf-gjahr.
            IF ls_bsak-augbl NE ls_bsak-belnr.
              SELECT * INTO CORRESPONDING FIELDS OF ls_bkpf2
                FROM bkpf
                WHERE bukrs = ls_bsak-bukrs
                  AND belnr = ls_bsak-belnr
                  AND gjahr = ls_bsak-gjahr.
                APPEND ls_bkpf2 TO t_bkpf.
              ENDSELECT.

*             the item is no longer open -> simulate deletion in BSIK
              CLEAR ls_delete_key.
              ls_delete_key-bukrs   = ls_bsak-bukrs.
              ls_delete_key-belnr   = ls_bsak-belnr.
              ls_delete_key-gjahr   = ls_bsak-gjahr.
              ls_delete_key-tabname = 'BSIK'.
              APPEND ls_delete_key TO lt_delete_keys.
            ENDIF.
          ENDSELECT.
        WHEN  'DZ'.
          SELECT *
            INTO CORRESPONDING FIELDS OF ls_bsad
            FROM bsad
            WHERE bukrs = ls_bkpf-bukrs
              AND augbl = ls_bkpf-belnr "clearing document
              AND gjahr = ls_bkpf-gjahr.
            IF ls_bsad-augbl NE ls_bsad-belnr.
              SELECT * INTO CORRESPONDING FIELDS OF ls_bkpf2
                FROM bkpf
                WHERE bukrs = ls_bsad-bukrs      "<-- CORREGIDO: antes ls_bsak-bukrs
                  AND belnr = ls_bsad-belnr      "<-- CORREGIDO: antes ls_bsak-belnr
                  AND gjahr = ls_bsad-gjahr.     "<-- CORREGIDO: antes ls_bsak-gjahr
                APPEND ls_bkpf2 TO t_bkpf.
              ENDSELECT.

*             the item is no longer open -> simulate deletion in BSID
              CLEAR ls_delete_key.
              ls_delete_key-bukrs   = ls_bsad-bukrs.
              ls_delete_key-belnr   = ls_bsad-belnr.
              ls_delete_key-gjahr   = ls_bsad-gjahr.
              ls_delete_key-tabname = 'BSID'.
              APPEND ls_delete_key TO lt_delete_keys.
            ENDIF.
          ENDSELECT.
      ENDCASE.
    ENDIF.
  ENDLOOP.


  LOOP AT t_bkpf INTO ls_bkpf.
    LOOP AT lt_obj_oc INTO ls_obj_oc.
      REFRESH lt_where_cond_tab.

      READ TABLE lt_relations INTO ls_relations WITH KEY domainv = ls_obj_oc-domainv
                                                         business_proc = ls_obj_oc-business_proc.
      IF sy-subrc = 0.

        CALL FUNCTION 'DDIF_TABL_GET'
          EXPORTING
            name          = ls_relations-tabname
          TABLES
            dd03p_tab     = lt_fields
          EXCEPTIONS
            illegal_input = 1
            OTHERS        = 2.
        IF sy-subrc = 0.
          DELETE lt_fields WHERE keyflag IS INITIAL.
          DELETE lt_fields WHERE fieldname = 'MANDT'.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'BELNR_D'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_bkpf-belnr c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'GJAHR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_bkpf-gjahr c_comilla INTO lv_key .
            CONCATENATE ' AND (' ls_fields-fieldname ' EQ ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'BUKRS'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_bkpf-bukrs c_comilla INTO lv_key .
            CONCATENATE ' AND (' ls_fields-fieldname ' EQ ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.
          ENDIF.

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
*                 iv_ddic           =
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

              FREE go_exec.
            CATCH cx_root INTO gx_text.
              lv_text_error = gx_text->get_text( ).
              go_exec->append_slg1_log(
                   iv_tabname    = space
                   iv_message_v1 = 'ERROR'
                   iv_message_v3 = lv_text_error
                   iv_mestyp     = 'W' ).
          ENDTRY.
        ENDIF.
      ENDIF.


* Send DELETE
      READ TABLE lt_delete_keys INTO ls_delete_key
      WITH KEY bukrs = ls_bkpf-bukrs
               belnr = ls_bkpf-belnr
               gjahr = ls_bkpf-gjahr.
      IF sy-subrc = 0.
        REFRESH lt_where_cond_del.
        APPEND INITIAL LINE TO lt_where_cond_del ASSIGNING <fs_where_cond_tab>.
        <fs_where_cond_tab>-tablename = ls_delete_key-tabname.

        APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
        CONCATENATE c_comilla ls_delete_key-belnr c_comilla INTO lv_key.
        CONCATENATE '(' 'BELNR' 'EQ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.

        APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
        CONCATENATE c_comilla ls_delete_key-gjahr c_comilla INTO lv_key.
        CONCATENATE 'AND (' 'GJAHR' 'EQ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.

        APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
        CONCATENATE c_comilla ls_delete_key-bukrs c_comilla INTO lv_key.
        CONCATENATE 'AND (' 'BUKRS' 'EQ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.

        TRY.
            CREATE OBJECT go_exec.
            CALL METHOD go_exec->get_relation
              EXPORTING
                iv_domainv        = ls_obj_oc-domainv
                iv_business_proc  = ls_obj_oc-business_proc
                iv_kdoc           = lv_kdoc
                iv_table          = lv_table
                iv_key_queue      = lv_key
                iv_dest           = lv_destination
                iv_update         = space            " NOT an update
                iv_delete         = abap_true         " IS a deletion
                iv_alias          = lv_alias
                iv_fieldname      = lv_fieldname
                it_endpoints      = lt_endpoints
                it_where_cond_tab = lt_where_cond_del
              EXCEPTIONS
                not_data_found    = 1
                OTHERS            = 2.
            IF sy-subrc <> 0.
*     Implement suitable error handling here
            ENDIF.
            FREE go_exec.
          CATCH cx_root INTO gx_text.
            lv_text_error = gx_text->get_text( ).
            go_exec->append_slg1_log(
                 iv_tabname    = ls_delete_key-tabname
                 iv_message_v1 = 'ERROR BORRADO'
                 iv_message_v3 = lv_text_error
                 iv_mestyp     = 'W' ).
        ENDTRY.
      ENDIF.
    ENDLOOP.
  ENDLOOP.

ENDFUNCTION.
****FUNCTION zonfm_bte_process_acctdoc.
*****"----------------------------------------------------------------------
*****"*"Update Function Module:
*****"
*****"*"Local Interface:
*****"  IMPORTING
*****"     VALUE(IV_PROCESS) TYPE  ZONTA_OBJ_OC-OBJTYPE
*****"  TABLES
*****"      T_BKPF STRUCTURE  BKPF
*****"----------------------------------------------------------------------
****
****
****  CONSTANTS: c_comilla TYPE c VALUE '''',
****             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS',
****             c_bte_ext type bal_s_log-extnumber vALUE 'BTE_EVENT'.
****
****  DATA: lt_values         TYPE STANDARD TABLE OF swcont,
****        lt_params         TYPE STANDARD TABLE OF zonta_oc_param,
****        ls_params         LIKE LINE OF lt_params,
****        lv_kdoc           TYPE char1,
****        lv_table          TYPE char1,
****        lv_both           TYPE char1,
****        lv_destination    TYPE rfcdest,
****        lv_alias          TYPE boolean,
****        lt_where_cond_tab TYPE rsds_twhere,
****        lt_endpoints      TYPE STANDARD TABLE OF zonta_oc_endp,
****        lv_update         TYPE char1,
****        lv_delete         TYPE char1,
****        lv_fieldname      TYPE boolean,
****        lv_key            TYPE string,
****        lv_docids         TYPE string,
****        lv_docid          TYPE raw16,
****        lt_dfies          TYPE STANDARD TABLE OF dfies,
****        gx_text           TYPE REF TO cx_root,
****        lv_text_error     TYPE string,
****        ls_bkpf           LIKE LINE OF t_bkpf,
****        lt_fields         TYPE STANDARD TABLE OF dd03p,
****        ls_fields         TYPE dd03p.
****
****
****  DATA: go_exec  TYPE REF TO zoncl_fetch_data.
****
****  FIELD-SYMBOLS: <fs_where_cond_tab> TYPE LINE OF rsds_twhere,
****                 <fs_where_tab>      TYPE LINE OF rsds_where_tab.
****
****  CREATE OBJECT go_exec.
****
****  SELECT name
****         low
****         INTO CORRESPONDING FIELDS OF TABLE lt_params
****         FROM zonta_oc_param.
****
****  IF sy-subrc = 0.
****
****    READ TABLE lt_params WITH KEY name = 'RFC_DESTINATION'
****                         INTO ls_params.
****
******Validate RFC destination
****    DATA: lv_message TYPE string,
****          ls_rfcdest TYPE rfcdes,
****          me2        TYPE REf TO ZONCL_OC_TABLE_HANDLER.
****    CREATE OBJECT ME2.
****    SELECT SINGLE *
****      INTO ls_rfcdest
****      FROM rfcdes
****      WHERE rfcdest = ls_params-low
****        AND rfctype = 'G'.
****    IF sy-subrc NE 0.
****
****      lv_message = |Endpoint: { ls_params-low }| && |does not exist in SM59|.
****      me2->append_slg1_log(
****       EXPORTING
****        iv_tabname    = space
****        iv_message_v1 = lv_message
****        iv_message_v2 = space
****        iv_message_v3 = space
****        iv_mestyp     = 'E' ).
****      exit.
****    endif.
****
****
****    IF ls_params IS INITIAL.
****      lv_destination = 'ONIBEX_KDOCS'.
****    ELSE.
****      lv_destination = ls_params-low.
****    ENDIF.
****
****    CLEAR ls_params.
****
****    CLEAR:  lv_kdoc,
****            lv_table,
****            lv_both.
****
****    READ TABLE lt_params WITH KEY name = 'TRANSMISSION_MEDIUM'
****                        INTO ls_params.
****    IF sy-subrc EQ 0.
****      CASE ls_params-low.
****        WHEN 'T'.
****          lv_kdoc = abap_false.
****          lv_table = abap_true.
****        WHEN 'K'.
****          lv_kdoc = abap_true.
****          lv_table = abap_false.
****        WHEN 'B'.
****          lv_kdoc = abap_true.
****          lv_table = abap_true.
****        WHEN OTHERS.
****          lv_kdoc = abap_false.
****          lv_table = abap_true.
****      ENDCASE.
****    ENDIF.
****
****    CLEAR ls_params.
****
****    READ TABLE lt_params WITH KEY name = 'USE_ALIAS'
****                        INTO ls_params.
****    IF sy-subrc EQ 0.
****      IF ls_params-low = 'X'.
****        lv_alias = ls_params-low.
****        CLEAR lv_fieldname.
****      ELSE.
****        lv_fieldname = 'X'.
****        CLEAR lv_alias.
****      ENDIF.
****    ENDIF.
****
****  ENDIF.
****
****  SELECT *
****    INTO TABLE @DATA(lt_obj_oc)
****    FROM zonta_obj_oc
****    WHERE cdobjectcl = @c_btep
****      AND objtype    = @iv_process.
****
****  IF sy-subrc = 0.
****
****    SELECT *
****      INTO TABLE @DATA(lt_relations)
****      FROM zonta_relations
****      FOR ALL ENTRIES IN @lt_obj_oc
****      WHERE domainv = @lt_obj_oc-domainv
****        AND business_proc = @lt_obj_oc-business_proc.
****
****    SORT lt_relations BY sequence.
****
****  ENDIF.
****
****  LOOP AT t_bkpf INTO ls_bkpf.
****
****    LOOP AT lt_obj_oc INTO DATA(ls_obj_oc).
****
*****      CALL METHOD go_exec->set_process_log EXPORTING i_text1 = 'BTE : GET ENTITIES' i_text2 = '1' i_text3 = CONV msgv4( ls_obj_oc-business_proc ) i_process = c_bte_ext.
****
****      REFRESH lt_where_cond_tab.
****
****      READ TABLE lt_relations INTO DATA(ls_relations) WITH KEY domainv = ls_obj_oc-domainv
****                                                         business_proc = ls_obj_oc-business_proc.
****      IF sy-subrc NE 0.
****        CONTINUE.
****      ENDIF.
****
****      CLEAR lt_fields.
****
****      CALL FUNCTION 'DDIF_TABL_GET'
****        EXPORTING
****          name          = ls_relations-tabname
****        TABLES
****          dd03p_tab     = lt_fields
****        EXCEPTIONS
****          illegal_input = 1
****          OTHERS        = 2.
****
****      IF sy-subrc = 0 AND lt_fields IS NOT INITIAL.
****        DELETE lt_fields WHERE keyflag IS INITIAL.
****        DELETE lt_fields WHERE fieldname = 'MANDT'.
****
****        READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'BELNR_D'.
****        IF sy-subrc = 0.
****          APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
****          APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
****          <fs_where_cond_tab>-tablename = ls_relations-tabname.
****          CONCATENATE c_comilla ls_bkpf-belnr c_comilla INTO lv_key .
****          CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
****        ENDIF.
****
****        READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'GJAHR'.
****        IF sy-subrc = 0.
****          APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
****          <fs_where_cond_tab>-tablename = ls_relations-tabname.
****          CONCATENATE c_comilla ls_bkpf-gjahr c_comilla INTO lv_key .
****          CONCATENATE ' AND (' ls_fields-fieldname ' EQ ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.
****        ENDIF.
****
****        READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'BUKRS'.
****        IF sy-subrc = 0.
****          APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
****          <fs_where_cond_tab>-tablename = ls_relations-tabname.
****          CONCATENATE c_comilla ls_bkpf-bukrs c_comilla INTO lv_key .
****          CONCATENATE ' AND (' ls_fields-fieldname ' EQ ' lv_key ')' INTO <fs_where_tab>-line SEPARATED BY space.
****        ENDIF.
****
****      ELSE.
****
****        DATA: lt_primary_key_elements TYPE stringtab,
****              ls_primary_key_element  LIKE LINE OF lt_primary_key_elements,
****              lv_id                   TYPE if_sadl_entity=>ty_entity_id.
****
****        TRY.
****            " 1. Get primary key information using SADL
****            lv_id = ls_relations-tabname.
****            DATA(lo_sadl_entity) = cl_sadl_entity_factory=>get_instance( )->get_entity( iv_id   = lv_id
****                                                                                        iv_type = cl_sadl_entity_factory=>co_type-cds ).
****
****            lo_sadl_entity->get_primary_key_elements( IMPORTING et_primary_key_elements = lt_primary_key_elements ).
****
****            " Store primary key names in a hashed table for quick lookup
****            LOOP AT lt_primary_key_elements INTO ls_primary_key_element.
****
****              CLEAR lv_key.
****
****              AT FIRST.
****                APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
****              ENDAT.
****
****              APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
****              <fs_where_cond_tab>-tablename = ls_relations-tabname.
****
****              DATA(lv_fname) = SWITCH #( ls_primary_key_element WHEN 'COMPANYCODE' THEN 'BUKRS'
****                                                                WHEN 'FISCALYEAR'  THEN 'BELNR'
****                                                                WHEN 'ACCOUNTINGDOCUMENT' THEN 'GJAHR' ).
****
****              ASSIGN COMPONENT lv_fname OF STRUCTURE ls_bkpf TO FIELD-SYMBOL(<fs_field_o>).
****              IF sy-subrc EQ 0.
****                CONCATENATE c_comilla <fs_field_o> c_comilla INTO lv_key .
****              ENDIF.
****              CONCATENATE '(' ls_primary_key_element ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
****              IF lines( <fs_where_cond_tab>-where_tab ) > 1.
****                <fs_where_tab>-line  = |AND { <fs_where_tab>-line }|.
****              ENDIF.
****
****            ENDLOOP.
****
****          CATCH cx_root.
****
****        ENDTRY.
****
****      ENDIF.
****
****      lv_update = abap_true.
****      DATA: lv_lm3 TYPE symsgv,
****            lv_lm4 TYPE symsgv.
****
****      LOOP AT lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
****
****        lv_lm3 = <fs_where_cond_tab>-tablename.
****        LOOP AT <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
****          CONCATENATE lv_lm4 <fs_where_tab>-line INTO lv_lm4 SEPARATED BY ','.
****        ENDLOOP.
****
*****        CALL METHOD go_exec->set_process_log( EXPORTING i_text1   = 'BTE : WHERE_TAB' i_text2   = '1'
*****                                                        i_text3   = lv_lm3                  i_text4   = lv_lm4
*****                                                        i_process = c_bte_ext ).
****
****      ENDLOOP.
****
****      TRY.
*****          CREATE OBJECT go_exec.
****          CALL METHOD go_exec->get_relation
****            EXPORTING
****              iv_domainv        = ls_obj_oc-domainv
****              iv_business_proc  = ls_obj_oc-business_proc
****              iv_kdoc           = lv_kdoc
****              iv_table          = lv_table
****              iv_key_queue      = lv_key
*****             iv_ddic           =
****              iv_dest           = lv_destination
****              iv_update         = lv_update
****              iv_delete         = lv_delete
****              iv_alias          = lv_alias
****              iv_fieldname      = lv_fieldname
****              it_endpoints      = lt_endpoints
****              it_where_cond_tab = lt_where_cond_tab
****            EXCEPTIONS
****              not_data_found    = 1
****              OTHERS            = 2.
****          IF sy-subrc <> 0.
*****     Implement suitable error handling here
****          ENDIF.
****
*****          FREE go_exec.
****        CATCH cx_root INTO gx_text.
****          lv_text_error = gx_text->get_text( ).
****          go_exec->append_slg1_log(
****               iv_tabname    = space
****               iv_message_v1 = 'ERROR'
****               iv_message_v3 = lv_text_error
****               iv_mestyp     = 'W' ).
****      ENDTRY.
*****        ENDIF.
*****    ENDIF.
****    ENDLOOP.
****  ENDLOOP.
****
****
*****    DATA(ls_msg) = VALUE bal_s_msg(
*****                     msgid = 'ZON_CL_OC'
*****                     msgty = 'I'
*****                     msgno = '017'
*****                     msgv1 = 'BTE execuion'
*****                   ).
*****    CALL FUNCTION 'BAL_LOG_MSG_ADD'
*****      EXPORTING
*****        i_log_handle = ip_application_log
*****        i_s_msg      = ls_msg.
*****    RETURN. " graceful exit -> action stays green/yellow
****
****ENDFUNCTION.
