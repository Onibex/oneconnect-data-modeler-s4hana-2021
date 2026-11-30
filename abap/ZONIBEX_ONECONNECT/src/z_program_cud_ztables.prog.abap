* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report Z_PROGRAM_CUD_ZTABLES
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_program_cud_ztables.

*----------------------------------------------------------------------*
* CONSTANT
*----------------------------------------------------------------------*
DATA: gc_aliastab_header TYPE zonta_oc_col_all-tabname VALUE 'HEADER',
      gc_aliastab_items  TYPE zonta_oc_col_all-tabname VALUE 'ITEMS',
      gc_tabname_hd      TYPE zonta_oc_col_all-tabname VALUE 'ZONTA_SO_H',
      gc_tabname_items   TYPE zonta_oc_col_all-tabname VALUE 'ZONTA_SO_ITEM',
      gc_entity          TYPE zonta_obj_oc-business_proc VALUE 'ANY_ZTABLE_AUTOMATIC'.
*----------------------------------------------------------------------*
* TYPES
*----------------------------------------------------------------------*

*----------------------------------------------------------------------*
* INTERNAL TABLES AND STRUCTURES
*----------------------------------------------------------------------*
DATA: gt_data_hd   TYPE TABLE OF zonta_so_h,
      gt_data_item TYPE TABLE OF zonta_so_item,
      gs_data_hd   TYPE zonta_so_h,
      gs_data_item TYPE zonta_so_item.

DATA: gv_items TYPE zonta_so_item-item_id.
*----------------------------------------------------------------------*
* PARAMETERS AND SELECT-OPTIONS
*----------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  PARAMETERS: p_id TYPE zonta_so_h-sales_order_id.
SELECTION-SCREEN END OF BLOCK b1.

SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME TITLE TEXT-002.
  PARAMETERS: p_cre RADIOBUTTON GROUP g1 DEFAULT 'X',
              p_mod RADIOBUTTON GROUP g1,
              p_del RADIOBUTTON GROUP g1,
              p_all RADIOBUTTON GROUP g1.
SELECTION-SCREEN END OF BLOCK b2.

SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME TITLE TEXT-003.
  PARAMETERS: p_desc TYPE zonta_so_h-customer_id,
              p_val  TYPE zonta_so_item-product_id,
              p_est  TYPE zonta_so_item-quantity.

  SELECT-OPTIONS s_items FOR gv_items.
SELECTION-SCREEN END OF BLOCK b3.


*----------------------------------------------------------------------*
* EVENTS
*----------------------------------------------------------------------*
INITIALIZATION.
*  " Titles for the selection screen
*  TEXT-001 = 'Input Parameters'.
*  TEXT-002 = 'Operation'.
*  TEXT-003 = 'Data to Create/Modify'.

AT SELECTION-SCREEN.
  " Field Validation
  IF p_id IS INITIAL.
    MESSAGE 'The ID field cannot be empty.' TYPE 'E'.
  ENDIF.

AT SELECTION-SCREEN OUTPUT.
  " Show or hide fields by radio button
  LOOP AT SCREEN.
    IF screen-name = 'P_DESC' OR screen-name = 'P_VAL' OR screen-name = 'P_EST'.
      " If it is to modify or create, the fields are visible and mandatory
      IF p_mod EQ 'X' OR p_cre EQ 'X'.
        screen-input = 1.
        screen-active = 1.
      ELSEIF p_del EQ 'X'.
        " If it is clear, the fields are invisible
        screen-input = 0.
        screen-active = 0.
      ENDIF.
      MODIFY SCREEN.
    ELSEIF screen-name = 'S_ITEMS'.
      IF p_mod EQ 'X' OR p_cre EQ 'X'.
        screen-input = 0.
        screen-active = 0.
      ELSEIF p_del EQ 'X' .
        " If it is clear, the fields are invisible
        screen-input = 1.
        screen-active = 1.
      ENDIF.
    ENDIF.
  ENDLOOP.

START-OF-SELECTION.
  PERFORM processing_data.

*----------------------------------------------------------------------*
* SUBROUTINES
*----------------------------------------------------------------------*
FORM processing_data.

  IF p_cre EQ 'X'.
    PERFORM create_data.
  ELSEIF p_mod EQ 'X'.
    PERFORM change_data.
  ELSEIF p_del EQ 'X'.
    PERFORM delete_data.
  ELSEIF p_all EQ 'X'.
    PERFORM send_all_data.
  ENDIF.

ENDFORM.

FORM create_data.

  CLEAR: gt_data_hd[], gt_data_item[].

  " Check if the record already exists
  DATA(lv_exist) = abap_false.
  SELECT SINGLE @abap_true FROM zonta_so_h INTO @lv_exist WHERE sales_order_id = @p_id.

*  IF lv_exist = abap_true.
*    MESSAGE 'The registry already exists. Cannot be created.' TYPE 'E'.
*    RETURN.
*  ENDIF.

  " Fill structures to insert
  DATA: ls_a TYPE zonta_so_h,
        ls_b TYPE zonta_so_item.

  ls_a-client = sy-mandt.
  ls_a-sales_order_id = p_id.
  ls_a-customer_id = p_desc.
  ls_a-net_amount = '12'.
  ls_a-currency_code = 'USD'.

  " Create an instant system class
  " Get the generated UUID
  ls_a-draftadministrativedatauuid  = cl_system_uuid=>create_uuid_x16_static( ).

  " Get the current long timestamp
  GET TIME STAMP FIELD ls_a-draftentitycreationdatetime.

  ls_a-draftentitylastchangedatetime = ls_a-draftentitycreationdatetime.
  ls_a-draftentityoperationcode = 'C'."Created
  APPEND ls_a TO gt_data_hd.

  DO 3 TIMES.

    ls_b-client = sy-mandt.
    ls_b-sales_order_id = p_id.
    ls_b-item_id += 10.
    ls_b-product_id = p_val.
    ls_b-quantity = p_est.
    ls_b-order_quantity_unit = 'FT'.
    ls_b-currency_code = 'USD'..
    ls_b-base_unit = 'FT'.
    ls_b-unit_price = '10'.

    " Create an instant system class
    " Get the generated UUID
    ls_b-draftadministrativedatauuid = cl_system_uuid=>create_uuid_x16_static( ).

    " Get the current long timestamp
    GET TIME STAMP FIELD ls_b-draftentitycreationdatetime.

    ls_b-draftentitylastchangedatetime = ls_b-draftentitycreationdatetime.
    ls_b-draftentityoperationcode = 'C'."Created

    APPEND ls_b TO gt_data_item.
  ENDDO.

  " Insert in the first table
*  INSERT zonta_so_h FROM ls_a.
  modify zonta_so_h FROM ls_a.
  IF sy-subrc NE 0.
    MESSAGE 'Error when inserting in zonta_so_h' TYPE 'E'.
    ROLLBACK WORK.
    RETURN.
  ENDIF.

  " Insert in second table
  INSERT zonta_so_item FROM ls_b.
  IF sy-subrc NE 0.
    MESSAGE 'Error when inserting in zonta_so_item' TYPE 'E'.
    ROLLBACK WORK.
    RETURN.
  ENDIF.

  COMMIT WORK AND WAIT.
  MESSAGE 'Data successfully created.' TYPE 'S'.

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_hd
    iv_aliastab             = gc_aliastab_header               " Table Alias
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_hd
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_items
    iv_aliastab             = gc_aliastab_items                  " Table Alias
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_item
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).
ENDFORM.

FORM change_data.
  "  Check if the record already exists
  DATA(lv_exist) = abap_false.
  SELECT SINGLE @abap_true FROM zonta_so_h INTO @lv_exist WHERE sales_order_id = @p_id.

  IF lv_exist = abap_false.
    MESSAGE 'The record does not exist. It cannot be modified.' TYPE 'E'.
    RETURN.
  ENDIF.

  " Update the first table
  UPDATE zonta_so_h SET customer_id = @p_desc WHERE sales_order_id = @p_id.
  IF sy-subrc NE 0.
    MESSAGE 'Error while updating zonta_so_h' TYPE 'E'.
    ROLLBACK WORK.
    RETURN.
  ENDIF.

  " Update the second table
  UPDATE zonta_so_item SET product_id = @p_val, quantity = @p_est WHERE sales_order_id = @p_id.
  IF sy-subrc NE 0.
    MESSAGE 'Error while updating zonta_so_item' TYPE 'E'.
    ROLLBACK WORK.
    RETURN.
  ENDIF.

  COMMIT WORK AND WAIT.
  MESSAGE 'Data successfully modified.' TYPE 'S'.

  CLEAR: gt_data_hd[], gt_data_item[].
  SELECT * FROM zonta_so_h
     INTO TABLE  @gt_data_hd
    WHERE sales_order_id = @p_id.

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_hd
    iv_aliastab             = gc_aliastab_header             " Table Alias
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_hd
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).

  SELECT * FROM zonta_so_item
     INTO TABLE  @gt_data_item
    WHERE sales_order_id = @p_id
      AND item_id IN @s_items.

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_items
    iv_aliastab             = gc_aliastab_items            " Table Alias
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_item
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).
ENDFORM.

FORM delete_data.

  CLEAR: gt_data_hd[], gt_data_item[].
  SELECT * FROM zonta_so_h
     INTO TABLE  @gt_data_hd
    WHERE sales_order_id = @p_id.

  SELECT * FROM zonta_so_item
 INTO TABLE  @gt_data_item
WHERE sales_order_id = @p_id
     AND item_id IN @s_items.

  " Check if the record already exists
  DATA(lv_exist) = abap_false.
  SELECT SINGLE @abap_true FROM zonta_so_h INTO @lv_exist WHERE sales_order_id = @p_id.

  IF lv_exist = abap_false.
    MESSAGE 'The record does not exist. Cannot be deleted.' TYPE 'E'.
    RETURN.
  ENDIF.

  " Delete from the second table (always delete the one with the foreign key first)
  DELETE FROM zonta_so_item WHERE sales_order_id = @p_id.
  IF sy-subrc NE 0.
    MESSAGE 'Error while deleting from zonta_so_item' TYPE 'E'.
    ROLLBACK WORK.
    RETURN.
  ENDIF.

  IF s_items IS INITIAL.
    " Delete from the first table
    DELETE FROM zonta_so_h WHERE  sales_order_id = @p_id.
    IF sy-subrc NE 0.
      MESSAGE 'Error while deleting from zonta_so_h' TYPE 'E'.
      ROLLBACK WORK.
      RETURN.
    ENDIF.
  ENDIF.

  COMMIT WORK AND WAIT.
  MESSAGE 'Data successfully deleted.' TYPE 'S'.

  IF s_items IS INITIAL.
    NEW zoncl_fetch_data( )->send_json_any_internal_table(
      iv_tabname              = gc_tabname_hd
      iv_aliastab             = gc_aliastab_header
      iv_update               = abap_false
      iv_delete               = abap_true
      it_tables_data          = gt_data_hd
      iv_alias                = abap_false
      iv_fieldname            = abap_true
      iv_entity_business_proc = gc_entity
*   iv_bothnames   =
    ).
  ENDIF.

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_items
    iv_aliastab             = gc_aliastab_items                " Table Alias
    iv_update               = abap_false
    iv_delete               = abap_true
    it_tables_data          = gt_data_item
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).
ENDFORM.
*&---------------------------------------------------------------------*
*& Form send_all_data
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM send_all_data .

  CLEAR: gt_data_hd[], gt_data_item[].
  SELECT * FROM zonta_so_h
     INTO TABLE  @gt_data_hd.
*    WHERE sales_order_id = @p_id.

  SELECT * FROM zonta_so_item
 INTO TABLE  @gt_data_item.
*WHERE sales_order_id = @p_id.

  IF gt_data_hd[] IS INITIAL.
    MESSAGE 'No data to send.' TYPE 'E'.
    RETURN.
  ENDIF.

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_hd
    iv_aliastab             = gc_aliastab_header
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_hd
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).

  NEW zoncl_fetch_data( )->send_json_any_internal_table(
    iv_tabname              = gc_tabname_items
    iv_aliastab             = gc_aliastab_items                " Table Alias
    iv_update               = abap_true
    iv_delete               = abap_false
    it_tables_data          = gt_data_item
    iv_alias                = abap_false
    iv_fieldname            = abap_true
    iv_entity_business_proc = gc_entity
*   iv_bothnames   =
  ).
ENDFORM.
