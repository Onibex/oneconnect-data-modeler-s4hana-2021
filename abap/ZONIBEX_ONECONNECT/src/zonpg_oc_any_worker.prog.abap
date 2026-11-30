* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONPG_OC_ANY_WORKER
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonpg_oc_any_worker.


INCLUDE zonin_oc_any_worker_top.
INCLUDE zonin_oc_any_worker_f01.


START-OF-SELECTION.

* Create handler
  CREATE OBJECT go_handler.


* Obtain the keys
  IMPORT gt_root_keys
    FROM DATABASE indx(st)
    ID p_payl.

  IF sy-subrc <> 0 OR gt_root_keys IS INITIAL.
    MESSAGE 'No root keys received in worker' TYPE 'E'.
  ENDIF.

* Execute main logic
  PERFORM process_table.
