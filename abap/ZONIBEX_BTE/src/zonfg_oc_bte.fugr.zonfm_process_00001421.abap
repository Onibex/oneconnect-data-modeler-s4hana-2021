FUNCTION zonfm_process_00001421.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_LFA1) LIKE  LFA1 STRUCTURE  LFA1 OPTIONAL
*"     VALUE(I_LFA1_OLD) LIKE  LFA1 STRUCTURE  LFA1 OPTIONAL
*"     VALUE(I_LFB1) LIKE  LFB1 STRUCTURE  LFB1 OPTIONAL
*"     VALUE(I_LFB1_OLD) LIKE  LFB1 STRUCTURE  LFB1 OPTIONAL
*"     VALUE(I_LFM1) LIKE  LFM1 STRUCTURE  LFM1 OPTIONAL
*"     VALUE(I_LFM1_OLD) LIKE  LFM1 STRUCTURE  LFM1 OPTIONAL
*"     VALUE(UPD_LFA1) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFAS) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFAT) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFB1) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFB5) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFBK) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFBK_IBAN) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFBW) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFEI) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFLR) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFM1) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFM2) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_LFZA) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_WYT1) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_WYT1T) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(UPD_WYT3) LIKE  CDPOS-CHNGIND OPTIONAL
*"     VALUE(I_ADD_ON_DATA) LIKE  VEND_ADD_ON_DATA STRUCTURE
*"        VEND_ADD_ON_DATA OPTIONAL
*"  TABLES
*"      T_XLFAS STRUCTURE  FLFAS OPTIONAL
*"      T_YLFAS STRUCTURE  FLFAS OPTIONAL
*"      T_XLFAT STRUCTURE  FLFAT OPTIONAL
*"      T_YLFAT STRUCTURE  FLFAT OPTIONAL
*"      T_XLFB5 STRUCTURE  FLFB5 OPTIONAL
*"      T_YLFB5 STRUCTURE  FLFB5 OPTIONAL
*"      T_XLFBK STRUCTURE  FLFBK OPTIONAL
*"      T_YLFBK STRUCTURE  FLFBK OPTIONAL
*"      T_XLFBK_IBAN STRUCTURE  FLFBK_IBAN OPTIONAL
*"      T_YLFBK_IBAN STRUCTURE  FLFBK_IBAN OPTIONAL
*"      T_XLFBW STRUCTURE  FLFBW OPTIONAL
*"      T_YLFBW STRUCTURE  FLFBW OPTIONAL
*"      T_XLFEI STRUCTURE  FLFEI OPTIONAL
*"      T_YLFEI STRUCTURE  FLFEI OPTIONAL
*"      T_XLFLR STRUCTURE  FLFLR OPTIONAL
*"      T_YLFLR STRUCTURE  FLFLR OPTIONAL
*"      T_XLFM2 STRUCTURE  FLFM2 OPTIONAL
*"      T_YLFM2 STRUCTURE  FLFM2 OPTIONAL
*"      T_XLFZA STRUCTURE  FLFZA OPTIONAL
*"      T_YLFZA STRUCTURE  FLFZA OPTIONAL
*"      T_XWYT1 STRUCTURE  FWYT1 OPTIONAL
*"      T_YWYT1 STRUCTURE  FWYT1 OPTIONAL
*"      T_XWYT1T STRUCTURE  FWYT1T OPTIONAL
*"      T_YWYT1T STRUCTURE  FWYT1T OPTIONAL
*"      T_XWYT3 STRUCTURE  FWYT3 OPTIONAL
*"      T_YWYT3 STRUCTURE  FWYT3 OPTIONAL
*"      T_UPD_TXT STRUCTURE  FLIFTXT OPTIONAL
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.

  CONSTANTS: c_comilla TYPE c VALUE '''',
             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS',
             c_process TYPE zonta_obj_oc-objtype    VALUE '00001421'.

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
        lt_wtable         TYPE zontt_wtable,
        lv_update         TYPE char1,
        lv_delete         TYPE char1,
        lv_fieldname      TYPE boolean,
        lv_key            TYPE string,
        lv_docids         TYPE string,
        lv_docid          TYPE raw16,
        lt_dfies          TYPE STANDARD TABLE OF dfies,
        ls_process        TYPE zonst_oc_bte,
        gx_text           TYPE REF TO cx_root,
        lv_text_error     TYPE string,
        lt_fields         TYPE STANDARD TABLE OF dd03p,
        ls_fields         TYPE dd03p,
        lt_process        TYPE zontt_oc_bte,
        lv_memory         TYPE c LENGTH 40.


  DATA: go_exec  TYPE REF TO zoncl_fetch_data.

  FIELD-SYMBOLS: <fs_where_cond_tab> TYPE LINE OF  rsds_twhere,
                 <fs_where_tab>      TYPE LINE OF rsds_where_tab,
                 <fs_wtable>         TYPE LINE OF zontt_wtable.

  CLEAR lt_wtable[].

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
      AND objtype    = @c_process.
  IF sy-subrc = 0.
    SELECT *
      INTO TABLE @DATA(lt_relations)
      FROM zonta_relations
      FOR ALL ENTRIES IN @lt_obj_oc
      WHERE domainv = @lt_obj_oc-domainv
        AND business_proc = @lt_obj_oc-business_proc.
    SORT lt_relations BY sequence.
  ENDIF.

  LOOP AT lt_obj_oc INTO DATA(ls_obj_oc).
    REFRESH lt_where_cond_tab.

    READ TABLE lt_relations INTO DATA(ls_relations) WITH KEY domainv = ls_obj_oc-domainv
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

        READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'LIFNR'.
        IF sy-subrc = 0.
          APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
          APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
          <fs_where_cond_tab>-tablename = ls_relations-tabname.
          CONCATENATE c_comilla i_lfa1-lifnr c_comilla INTO lv_key .
          CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
          APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
          <fs_wtable>-tablename = ls_relations-tabname.
          <fs_wtable>-line = <fs_where_tab>-line.
        ENDIF.

        lv_update = abap_true.
        ls_process-domainv        = ls_obj_oc-domainv.
        ls_process-entity         = ls_obj_oc-business_proc.
        ls_process-kdoc           = lv_kdoc.
        ls_process-table          = lv_table.
        ls_process-key            = lv_key.
        ls_process-destination    = lv_destination.
        ls_process-update         = lv_update.
        ls_process-delete         = lv_delete.
        ls_process-alias          = lv_alias.
        ls_process-fieldname      = lv_fieldname.
        ls_process-endpoint       = lt_endpoints.
        ls_process-twhere         = lt_wtable.

        CONCATENATE ls_obj_oc-business_proc lv_key INTO lv_memory.

        EXPORT lt_where_cond_tab = lt_where_cond_tab
         TO MEMORY ID lv_memory.

        CALL FUNCTION 'ZONFM_BTE_PROCESS' IN UPDATE TASK
          EXPORTING
            is_process = ls_process.

      ENDIF.
    ENDIF.
  ENDLOOP.


ENDFUNCTION.
