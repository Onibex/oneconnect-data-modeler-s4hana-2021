* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_json_validator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    CLASS-METHODS validate_message
      IMPORTING
        iv_json_string   TYPE string
      EXPORTING
        ev_is_valid      TYPE abap_bool
        ev_error_message TYPE string
      RAISING
        cx_root.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZONCL_JSON_VALIDATOR IMPLEMENTATION.


  METHOD validate_message.



*  ZONTT_METADATA_FIELDS,  ZONS_FIELD_METADATA.
*
*      ZONTT_TABLE_METADATA
*ZONS_PROPERTIES
*ZONS_BODY
*ZONS_ONECONNECT

    TYPES: BEGIN OF ty_body,
             table TYPE string,
             data  TYPE REF TO data,
           END OF ty_body,

           BEGIN OF ty_oneconnect,
             properties TYPE zons_properties,
             metadata   TYPE zontt_table_metadata,
             body       TYPE ty_body,
           END OF ty_oneconnect,

           BEGIN OF ty_oneconnects,
             oneconnect TYPE ty_oneconnect,
           END OF ty_oneconnects.

    DATA: ls_oneconnect_msg TYPE zons_oneconnect_root.
*    DATA: ls_oneconnect_msg TYPE ty_oneconnects.
    DATA: lo_metadata_descript TYPE REF TO cl_abap_structdescr.
    DATA: lt_metadata_fields TYPE HASHED TABLE OF string WITH UNIQUE KEY table_line.
    DATA: lv_body_table_name TYPE string.
    DATA: lr_body_data       TYPE REF TO data.
    DATA: lo_body_descr      TYPE REF TO cl_abap_structdescr.
    DATA: lt_body_fields     TYPE HASHED TABLE OF string WITH UNIQUE KEY table_line.

    FIELD-SYMBOLS: <ls_data> TYPE data.

    ev_is_valid = abap_true.
    ev_error_message = ''.

*    DATA(lr_data) = /ui2/cl_json=>generate(
*      EXPORTING
*        json = iv_json_string
*    ).

    /ui2/cl_json=>deserialize(
      EXPORTING
        json         = iv_json_string
        pretty_name  = zoncl_ui2_cl_json=>pretty_mode-camel_case
        assoc_arrays = abap_true
      CHANGING
        data         = ls_oneconnect_msg
    ).


*    /ui2/cl_json=>deserialize(
*      EXPORTING
*        json         = ls_oneconnect_msg-oneconnect-body-data
*        pretty_name  = zoncl_ui2_cl_json=>pretty_mode-camel_case
*        assoc_arrays = abap_true
*      CHANGING
*        data         = ls_oneconnect_msg
*    ).
    READ TABLE ls_oneconnect_msg-oneconnect-metadata ASSIGNING FIELD-SYMBOL(<fs_metadata_entry>)
      WITH KEY table = ls_oneconnect_msg-oneconnect-body-table.

    IF sy-subrc <> 0.
      ev_is_valid = abap_false.
      ev_error_message = |La tabla '{ ls_oneconnect_msg-oneconnect-body-table }' del body no se encuentra en el metadata.|.
      RETURN.
    ENDIF.


    LOOP AT <fs_metadata_entry>-metadata INTO DATA(ls_field_metadata).
      INSERT ls_field_metadata-fieldname INTO TABLE lt_metadata_fields.
    ENDLOOP.

*    " 4. Iterate over each data row of the body to validate it
*    LOOP AT ls_oneconnect_msg-oneconnect-body-data INTO DATA(lv_json_row_string).
*      " For each row (JSON string), deserialize it dynamically
*      TRY.
*          /ui2/cl_json=>deserialize(
*            EXPORTING
*              json = lv_json_row_string
*            CHANGING
*              data = lr_body_data
*          ).
*        CATCH cx_root INTO DATA(lx_json).
*          ev_is_valid = abap_false.
*          ev_error_message = |Error deserializing a body row: { lx_json->get_text( ) }|.
*          RETURN.
*      ENDTRY.

    " Assign the data reference to a field symbol
*    ASSIGN ls_oneconnect_msg-oneconnect-body-data->* TO <ls_data>.

    lo_body_descr ?= cl_abap_structdescr=>describe_by_data_ref( <ls_data> ).


    CLEAR lt_body_fields.
    LOOP AT lo_body_descr->get_components( ) INTO DATA(ls_component).
      INSERT ls_component-name INTO TABLE lt_body_fields.
    ENDLOOP.


    LOOP AT lt_metadata_fields INTO DATA(lv_fieldname_meta).
      READ TABLE lt_body_fields TRANSPORTING NO FIELDS WITH KEY table_line = lv_fieldname_meta.
      IF sy-subrc <> 0.
        ev_is_valid = abap_false.
        ev_error_message = |Campo '{ lv_fieldname_meta }' del metadata no se encuentra en la fila del body.|.
        RETURN.
      ENDIF.
    ENDLOOP.

    LOOP AT lt_body_fields INTO DATA(lv_fieldname_body).
      READ TABLE lt_metadata_fields TRANSPORTING NO FIELDS WITH KEY table_line = lv_fieldname_body.
      IF sy-subrc <> 0.
        ev_is_valid = abap_false.
        ev_error_message = |Campo extra '{ lv_fieldname_body }' en la fila del body que no está en el metadata.|.
        RETURN.
      ENDIF.
    ENDLOOP.


*    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
