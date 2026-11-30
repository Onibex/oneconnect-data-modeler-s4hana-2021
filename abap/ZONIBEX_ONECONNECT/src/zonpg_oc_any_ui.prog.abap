* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONPG_OC_ANY_UI
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonpg_oc_any_ui.


INCLUDE zonin_oc_any_entity_top.
INCLUDE zonin_oc_any_entity_f01.



AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_domain.
  PERFORM f4_domain.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_entity.
  PERFORM f4_entity.

START-OF-SELECTION.

  DATA lv_payloadid TYPE char32.

  PERFORM init.
  PERFORM get_driver_table.
  PERFORM get_free_selections.

  IF lines( gt_field_ranges ) > 0.


    CALL FUNCTION 'GUID_CREATE'
      IMPORTING
        ev_guid_32 = lv_payloadid.

    EXPORT gt_field_ranges gv_where
      TO DATABASE indx(st)
      ID lv_payloadid.

* Send executor program in background
    PERFORM launch_executor_job USING lv_payloadid.

  ENDIF.
