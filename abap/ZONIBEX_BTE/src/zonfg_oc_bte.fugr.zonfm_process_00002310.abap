FUNCTION zonfm_process_00002310.
*"--------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_SKA1) LIKE  SKA1 STRUCTURE  SKA1
*"     VALUE(I_SKB1) LIKE  SKB1 STRUCTURE  SKB1
*"     REFERENCE(MODE) TYPE  CHAR1 OPTIONAL
*"     REFERENCE(IT_XSKAT) TYPE  GLACCOUNT_T_FSKAT OPTIONAL
*"     REFERENCE(IT_XSKAS) TYPE  GLACCOUNT_T_FSKAS OPTIONAL
*"  TABLES
*"      RETURN STRUCTURE  BAPIRET2 OPTIONAL
*"--------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.

  CONSTANTS: c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS',
             c_process TYPE zonta_obj_oc-objtype    VALUE '00002310'.


  SELECT SINGLE *
    INTO @DATA(ls_obj_oc)
    FROM zonta_obj_oc
    WHERE cdobjectcl = @c_btep
      AND objtype    = @c_process.
  IF sy-subrc = 0.
    CALL FUNCTION 'ZONFM_BTE_PROCESS_GL' IN UPDATE TASK
      EXPORTING
        iv_process = c_process
        is_skb1    = i_skb1.

  ENDIF.

ENDFUNCTION.
