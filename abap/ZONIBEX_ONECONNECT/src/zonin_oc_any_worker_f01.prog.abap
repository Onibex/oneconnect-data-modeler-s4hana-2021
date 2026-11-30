* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*---------------------------------------------------------------------*
* INCLUDE ZONIN_OC_ANY_WORKER_F01
*---------------------------------------------------------------------*

*&---------------------------------------------------------------------*
*& Form process_table
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM process_table.


  DATA: lo_data    TYPE REF TO data.
  DATA: lt_chunk   TYPE STANDARD TABLE OF string,
        lv_count   TYPE i VALUE 0,
        lv_lpakage TYPE zonta_oc_param-low,
        lv_pakage  TYPE i,
        lv_alias   TYPE boolean.

  CREATE DATA lo_data TYPE STANDARD TABLE OF (p_table).
  ASSIGN lo_data->* TO <fs_table>.

  IF gt_root_keys IS INITIAL. "OR p_field IS INITIAL.
    RETURN.
  ENDIF.


  SELECT SINGLE low
    INTO lv_lpakage
    FROM zonta_oc_param
    WHERE name = 'OPEN_CURSOR_OFFSET'.
  IF sy-subrc = 0.
    lv_pakage = lv_lpakage.
  ELSE.
    lv_pakage = 1000.
  ENDIF.

  CLEAR lv_alias.
  SELECT SINGLE low
    INTO lv_alias
    FROM zonta_oc_param
    WHERE name = 'USE_ALIAS'.
  IF sy-subrc = 0.
    lv_alias = abap_true.
  ENDIF.

  LOOP AT gt_root_keys INTO DATA(lv_key).

    APPEND lv_key TO lt_chunk.
    ADD 1 TO lv_count.

    IF lv_count >= lv_pakage.

      PERFORM select_dynamic_where
        USING    p_table
                 p_field
                 lt_chunk
        CHANGING <fs_table>.

      CLEAR: lt_chunk, lv_count.

    ENDIF.

  ENDLOOP.

* Last Chunk
  IF lt_chunk IS NOT INITIAL.

    PERFORM select_dynamic_where
      USING    p_table
               p_field
               lt_chunk
      CHANGING <fs_table>.

  ENDIF.

* Send
  IF <fs_table> IS NOT INITIAL.

    go_handler->send_json_any_table_ltables(
      EXPORTING
        iv_tabname              = p_table
        iv_aliastablong         = p_alias
        iv_entity_business_proc = 'ANY'
        iv_dest                 = p_dest
        iv_delete               = ''
        iv_update               = 'X'
        iv_alias                = lv_alias
        it_tables_data          = <fs_table> ).

  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form select_dynamic_table
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM select_dynamic_where
  USING    iv_table TYPE tabname
           iv_field TYPE fieldname
           it_keys  TYPE ANY TABLE
  CHANGING ct_data  TYPE ANY TABLE.

  DATA: lv_where TYPE string,
        lv_key   TYPE string,
        lv_list  TYPE string,
        lv_lines TYPE i.

* Validation
  DESCRIBE TABLE it_keys LINES lv_lines.
  IF lv_lines = 0.
    RETURN.
  ENDIF.

* Clear duplicates
  SORT it_keys.
  DELETE ADJACENT DUPLICATES FROM it_keys.

*---------------------------------------------------------------------*
* 🔵 MULTIKEY MODE (NO iv_field)
*---------------------------------------------------------------------*
  IF iv_field IS INITIAL.

    LOOP AT it_keys INTO lv_key.

      IF lv_where IS INITIAL.
        lv_where = lv_key.
      ELSE.
        CONCATENATE lv_where 'OR' lv_key INTO lv_where SEPARATED BY space.
      ENDIF.

    ENDLOOP.

*---------------------------------------------------------------------*
* 🟢 SINGLE KEY MODE (IN)
*---------------------------------------------------------------------*
  ELSE.

    LOOP AT it_keys INTO lv_key.

      REPLACE ALL OCCURRENCES OF '''' IN lv_key WITH ''''''.

      IF lv_list IS INITIAL.
        CONCATENATE '''' lv_key '''' INTO lv_list.
      ELSE.
        CONCATENATE lv_list ',''' lv_key '''' INTO lv_list.
      ENDIF.

    ENDLOOP.

    CONCATENATE iv_field 'IN (' lv_list ')' INTO lv_where SEPARATED BY space.

  ENDIF.

*---------------------------------------------------------------------*
* EXECUTE
*---------------------------------------------------------------------*
  TRY.
      SELECT *
        FROM (iv_table)
        APPENDING TABLE ct_data
        WHERE (lv_where).
    CATCH cx_sy_dynamic_osql_semantics INTO DATA(lx_sql).
      MESSAGE lx_sql->get_text( ) TYPE 'E'.
  ENDTRY.

ENDFORM.
