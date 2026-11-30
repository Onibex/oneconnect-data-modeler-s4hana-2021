FUNCTION zonfm_bte_process .
*"----------------------------------------------------------------------
*"*"Update Function Module:
*"
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(IS_PROCESS) TYPE  ZONST_OC_BTE
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.


  CONSTANTS: c_comilla TYPE c VALUE '''',
             c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS'.

  DATA:
    gx_text       TYPE REF TO cx_root,
    lv_text_error TYPE string,
    lv_memory     TYPE c LENGTH 40.


  DATA: go_exec           TYPE REF TO zoncl_fetch_data,
        lt_where_cond_tab TYPE rsds_twhere,
        lt_twhere         TYPE zontt_wtable.

  FIELD-SYMBOLS: <fs_where_cond_tab> TYPE LINE OF rsds_twhere,
                 <fs_where_tab>      TYPE LINE OF rsds_where_tab.

  CONCATENATE is_process-entity is_process-key INTO lv_memory.

  IMPORT lt_where_cond_tab = lt_where_cond_tab
  FROM MEMORY ID lv_memory.

  IF sy-subrc NE 0.
    LOOP AT is_process-twhere INTO DATA(ls_twhere).
      APPEND INITIAL LINE TO lt_where_cond_tab ASSIGNING <fs_where_cond_tab>.
      APPEND INITIAL LINE TO <fs_where_cond_tab>-where_tab ASSIGNING <fs_where_tab>.
      <fs_where_cond_tab>-tablename = ls_twhere-tablename.
      <fs_where_tab>-line = ls_twhere-line.
    ENDLOOP.
  ENDIF.

  IF lines( lt_where_cond_tab ) > 0.
    TRY.
        CREATE OBJECT go_exec.
        CALL METHOD go_exec->get_relation
          EXPORTING
            iv_domainv        = is_process-domainv
            iv_business_proc  = is_process-entity
            iv_kdoc           = is_process-kdoc
            iv_table          = is_process-table
            iv_key_queue      = is_process-key
*           iv_ddic           =
            iv_dest           = is_process-destination
            iv_update         = is_process-update
            iv_delete         = is_process-delete
            iv_alias          = is_process-alias
            iv_fieldname      = is_process-fieldname
            it_endpoints      = is_process-endpoint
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
  ENDIF.

ENDFUNCTION.
