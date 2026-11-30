* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_oc_utility DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: BEGIN OF ty_tab_excel,
             Sheet_name     TYPE string,
             supress_header TYPE boolean_flg,
             any_table      TYPE REF TO data,
           END OF tY_TAB_EXCEL.

    TYPES: tt_tab_excel TYPE STANDARD TABLE OF ty_tab_excel.

    CLASS-METHODS: file_f4 IMPORTING iv_w_title  TYPE string DEFAULT 'Select Excel file'
                                     iv_f_filter TYPE string DEFAULT '*.xlsx'
                           EXPORTING ev_message  TYPE bapi_msg
                           CHANGING  cv_file     TYPE localfile.

    CLASS-METHODS: read_excel IMPORTING iv_file    TYPE localfile
                              EXPORTING ev_message TYPE bapi_msg
                              CHANGING  ct_table   TYPE tt_tab_excel.

    CLASS-METHODS: upload_excel IMPORTING iv_file    TYPE localfile
                                EXPORTING ev_message TYPE bapi_msg
                                CHANGING  ct_table   TYPE tt_tab_excel.

    CLASS-METHODS: download_excel IMPORTING iv_file    TYPE localfile
                                            it_table   TYPE tt_tab_excel
                                  EXPORTING ev_message TYPE bapi_msg.

  PROTECTED SECTION.
  PRIVATE SECTION.


ENDCLASS.



CLASS ZONCL_OC_UTILITY IMPLEMENTATION.


  METHOD download_excel.



  ENDMETHOD.


  METHOD file_f4.

    DATA: lv_desktop TYPE string,
          lt_files   TYPE filetable,
          ls_files   TYPE file_table,
          lv_rcode   TYPE int4.

    cl_gui_frontend_services=>file_open_dialog(
      EXPORTING
        window_title            = iv_w_title
*    default_extension       =
*    default_filename        =
    file_filter             = iv_f_filter
*    with_encoding           =
*    initial_directory       =
    multiselection          = abap_false
      CHANGING
        file_table              = lt_files
        rc                      = lv_rcode
*    user_action             =
*    file_encoding           =
      EXCEPTIONS
       file_open_dialog_failed = 1
        cntl_error              = 2
        error_no_gui            = 3
        not_supported_by_gui    = 4
        OTHERS                  = 5
    ).

    IF sy-subrc <> 0.
      MESSAGE i001(00) WITH 'Error while opening file' INTO ev_message.
      RETURN.
    ENDIF.

    READ TABLE lt_files INDEX 1 INTO ls_files.
    IF sy-subrc = 0.
      cv_file = ls_files-filename.
    ELSE.
      MESSAGE i001(00) WITH 'Error while opening file' INTO ev_message.
      RETURN.
    ENDIF.

  ENDMETHOD.


  METHOD read_excel.

    DATA : lv_filename      TYPE string,
           lt_records       TYPE solix_tab,
           lv_headerxstring TYPE xstring,
           lv_filelength    TYPE i.

    FIELD-SYMBOLS: <fs_tab_excel>      TYPE ty_tab_excel,
                   <fs_tab_excel_data> TYPE STANDARD TABLE,
                   <fs_table_target>   TYPE STANDARD TABLE.

    lv_filename = iv_file.
*-- Read the Input File
    CALL FUNCTION 'GUI_UPLOAD'
      EXPORTING
        filename                = lv_filename
        filetype                = 'BIN'
      IMPORTING
        filelength              = lv_filelength
        header                  = lv_headerxstring
      TABLES
        data_tab                = lt_records
      EXCEPTIONS
        file_open_error         = 1
        file_read_error         = 2
        no_batch                = 3
        gui_refuse_filetransfer = 4
        invalid_type            = 5
        no_authority            = 6
        unknown_error           = 7
        bad_data_format         = 8
        header_not_allowed      = 9
        separator_not_allowed   = 10
        header_too_long         = 11
        unknown_dp_error        = 12
        access_denied           = 13
        dp_out_of_memory        = 14
        disk_full               = 15
        dp_timeout              = 16
        OTHERS                  = 17.

    IF sy-subrc IS NOT INITIAL.

      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4  INTO ev_message.

    ENDIF.
*--convert binary data to xstring

    CALL FUNCTION 'SCMS_BINARY_TO_XSTRING'
      EXPORTING
        input_length = lv_filelength
      IMPORTING
        buffer       = lv_headerxstring
      TABLES
        binary_tab   = lt_records
      EXCEPTIONS
        failed       = 1
        OTHERS       = 2.

    IF sy-subrc IS NOT INITIAL.

      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO ev_message.

    ENDIF.

    DATA : lo_excel_ref TYPE REF TO cl_fdt_xl_spreadsheet .

    TRY .

        lo_excel_ref = NEW cl_fdt_xl_spreadsheet( document_name = lv_filename xdocument     = lv_headerxstring ) .
      CATCH cx_fdt_excel_core.
    ENDTRY .

    IF lo_excel_ref IS BOUND.
      " Get List of Worksheets
      lo_excel_ref->if_fdt_doc_spreadsheet~get_worksheet_names( IMPORTING worksheet_names = DATA(lt_worksheets) ).

      IF NOT lt_worksheets IS INITIAL.

        LOOP AT lt_worksheets INTO DATA(ls_worksheets).

          READ TABLE ct_table ASSIGNING <fs_tab_excel> WITH KEY Sheet_name = ls_worksheets.
          IF sy-subrc NE 0.
            CONTINUE.
          ELSE.
            ASSIGN <fs_tab_excel>-any_table->* TO <fs_table_target>.
          ENDIF.

          DATA(lo_data_ref) = lo_excel_ref->if_fdt_doc_spreadsheet~get_itab_from_worksheet( ls_worksheets ).

          ASSIGN lo_data_ref->* TO <fs_tab_excel_data>.

          LOOP AT <fs_tab_excel_data> ASSIGNING FIELD-SYMBOL(<fs_line_s>).

            IF  sy-tabix EQ 1 AND <fs_tab_excel>-supress_header = abap_true.
              CONTINUE.
            ENDIF.

            APPEND INITIAL LINE TO <fs_table_target> ASSIGNING FIELD-SYMBOL(<fs_line_t>).

            DO.

              ASSIGN COMPONENT sy-index OF STRUCTURE <fs_line_s> TO FIELD-SYMBOL(<fs_fld_s>).
              IF sy-subrc EQ 0.
                IF sy-index EQ 1 AND <fs_fld_s> IS INITIAL.
                  EXIT.
                ENDIF.
                ASSIGN COMPONENT sy-index OF STRUCTURE <fs_line_t> TO FIELD-SYMBOL(<fs_fld_t>).
                IF sy-subrc EQ 0.
                  <fs_fld_t> = <fs_fld_s>.
                  IF <fs_fld_t> = ' '.
                    CLEAR <fs_fld_t>.
                  ENDIF.
                ENDIF.
              ELSE.
                EXIT.
              ENDIF.

            ENDDO.

          ENDLOOP.

        ENDLOOP.

      ENDIF.

    ENDIF.


  ENDMETHOD.


  METHOD upload_excel.

    DATA : lv_filename      TYPE string,
           lt_records       TYPE solix_tab,
           lv_headerxstring TYPE xstring,
           lv_filelength    TYPE i.

    FIELD-SYMBOLS: <fs_tab_excel>      TYPE ty_tab_excel,
                   <fs_tab_excel_data> TYPE STANDARD TABLE,
                   <fs_table_target>   TYPE STANDARD TABLE.

    DATA : lo_excel_ref TYPE REF TO cl_fdt_xl_spreadsheet .

    lv_filename = iv_file.
*-- Read the Input File
    CALL FUNCTION 'GUI_UPLOAD'
      EXPORTING
        filename                = lv_filename
        filetype                = 'BIN'
      IMPORTING
        filelength              = lv_filelength
        header                  = lv_headerxstring
      TABLES
        data_tab                = lt_records
      EXCEPTIONS
        file_open_error         = 1
        file_read_error         = 2
        no_batch                = 3
        gui_refuse_filetransfer = 4
        invalid_type            = 5
        no_authority            = 6
        unknown_error           = 7
        bad_data_format         = 8
        header_not_allowed      = 9
        separator_not_allowed   = 10
        header_too_long         = 11
        unknown_dp_error        = 12
        access_denied           = 13
        dp_out_of_memory        = 14
        disk_full               = 15
        dp_timeout              = 16
        OTHERS                  = 17.

    IF sy-subrc IS NOT INITIAL.

      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4  INTO ev_message.

    ENDIF.
*--convert binary data to xstring

    CALL FUNCTION 'SCMS_BINARY_TO_XSTRING'
      EXPORTING
        input_length = lv_filelength
      IMPORTING
        buffer       = lv_headerxstring
      TABLES
        binary_tab   = lt_records
      EXCEPTIONS
        failed       = 1
        OTHERS       = 2.

    IF sy-subrc IS NOT INITIAL.

      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO ev_message.

    ENDIF.

    TRY .
        lo_excel_ref = NEW cl_fdt_xl_spreadsheet( document_name = lv_filename xdocument     = lv_headerxstring ) .
      CATCH cx_fdt_excel_core.
        " error
        RETURN.
    ENDTRY .

    IF lo_excel_ref IS BOUND.
      " Get List of Worksheets
      lo_excel_ref->if_fdt_doc_spreadsheet~get_worksheet_names( IMPORTING worksheet_names = DATA(lt_worksheets) ).

      IF NOT lt_worksheets IS INITIAL.

        LOOP AT lt_worksheets INTO DATA(ls_worksheets).

          READ TABLE ct_table ASSIGNING <fs_tab_excel> WITH KEY Sheet_name = ls_worksheets.
          IF sy-subrc NE 0.
            CONTINUE.
          ELSE.
            ASSIGN <fs_tab_excel>-any_table->* TO <fs_table_target>.
          ENDIF.

          DATA(lo_data_ref) = lo_excel_ref->if_fdt_doc_spreadsheet~get_itab_from_worksheet( ls_worksheets ).

          ASSIGN lo_data_ref->* TO <fs_tab_excel_data>.

          LOOP AT <fs_tab_excel_data> ASSIGNING FIELD-SYMBOL(<fs_line_s>).

            IF sy-tabix EQ 1 AND <fs_tab_excel>-supress_header = abap_true.
              CONTINUE.
            ENDIF.

            APPEND INITIAL LINE TO <fs_table_target> ASSIGNING FIELD-SYMBOL(<fs_line_t>).

            DO.

              ASSIGN COMPONENT sy-index OF STRUCTURE <fs_line_s> TO FIELD-SYMBOL(<fs_fld_s>).
              IF sy-subrc EQ 0.
                IF sy-index EQ 1 AND <fs_fld_s> IS INITIAL.
                  EXIT.
                ENDIF.
                ASSIGN COMPONENT sy-index OF STRUCTURE <fs_line_t> TO FIELD-SYMBOL(<fs_fld_t>).
                IF sy-subrc EQ 0.
                  <fs_fld_t> = <fs_fld_s>.
                  IF <fs_fld_t> = ' '.
                    CLEAR <fs_fld_t>.
                  ENDIF.
                ENDIF.
              ELSE.
                EXIT.
              ENDIF.

            ENDDO.

          ENDLOOP.

        ENDLOOP.

      ENDIF.

    ENDIF.


  ENDMETHOD.
ENDCLASS.
