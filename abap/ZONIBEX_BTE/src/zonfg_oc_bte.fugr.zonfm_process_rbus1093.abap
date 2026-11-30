FUNCTION zonfm_process_rbus1093.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  TABLES
*"      TCURR_INS STRUCTURE  TCURR OPTIONAL
*"      TCURR_UPD STRUCTURE  TCURR OPTIONAL
*"      TCURR_DEL STRUCTURE  TCURR OPTIONAL
*"----------------------------------------------------------------------

* Sample interfcace for P/S Event RBUS1093
* Never change this function, please !!!
* Use as template only !
*
*
*  TCURR_INS:  record inserted, UKURS holds exchange rate
*  TCURR_UPD:  existing record updated, UKURS holds new exchange rate
*  TCURR_DEL:  existing record deleted, UKURS will be initial
*
*  In all three parameters fields FFACT and TFACT  for exchange rate
*  ratios will be empty since these are not used in database table
*  TCURR either, but picked up from TCURF instead
*-----------------------------------------------------------------------


  CONSTANTS: c_comilla TYPE c VALUE '''',
             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS',
             c_process TYPE zonta_obj_oc-objtype    VALUE 'RBUS1093'.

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
        lt_tcurr_ups      TYPE STANDARD TABLE OF tcurr,
        lt_wtable         TYPE zontt_wtable,
        ls_tcurr          TYPE tcurr,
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

**Validar RFC Detination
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

  CLEAR lt_tcurr_ups[].
  APPEND LINES OF tcurr_ins TO lt_tcurr_ups.
  APPEND LINES OF tcurr_upd TO lt_tcurr_ups.

  LOOP AT lt_obj_oc INTO DATA(ls_obj_oc).
* Send updates and inserts
    LOOP AT lt_tcurr_ups INTO ls_tcurr.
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

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'KURST_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-kurst c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'FCURR_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-fcurr c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'TCURR_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-tcurr c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'GDATU_INV'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-gdatu c_comilla INTO lv_key .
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

          IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
            EXPORT lt_where_cond_tab = lt_where_cond_tab
              TO MEMORY ID lv_memory.
            COMMIT WORK .
          ENDIF.

        ENDIF.
      ENDIF.
    ENDLOOP.

* Send deleted items
    LOOP AT tcurr_del INTO ls_tcurr.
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

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'KURST_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-kurst c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'FCURR_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-fcurr c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.

          READ TABLE lt_fields INTO ls_fields WITH KEY rollname = 'TCURR_CURR'.
          IF sy-subrc = 0.
            APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
            APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
            <fs_where_cond_tab>-tablename = ls_relations-tabname.
            CONCATENATE c_comilla ls_tcurr-tcurr c_comilla INTO lv_key .
            CONCATENATE '(' ls_fields-fieldname ' EQ '  lv_key     ')' INTO <fs_where_tab>-line SEPARATED BY space.
            APPEND INITIAL LINE TO lt_wtable ASSIGNING <fs_wtable>.
            <fs_wtable>-tablename = ls_relations-tabname.
            <fs_wtable>-line = <fs_where_tab>-line.
          ENDIF.


          lv_update = abap_false.
          lv_delete = abap_true.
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

          IF cl_system_transaction_state=>get_in_update_task( ) = abap_false.
            EXPORT lt_where_cond_tab = lt_where_cond_tab
                TO MEMORY ID lv_memory.
            COMMIT WORK .
          ENDIF.

        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDLOOP.


ENDFUNCTION.
