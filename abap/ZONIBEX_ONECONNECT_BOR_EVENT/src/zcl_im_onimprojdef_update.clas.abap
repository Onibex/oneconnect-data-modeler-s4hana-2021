* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
class ZCL_IM_ONIMPROJDEF_UPDATE definition
  public
  final
  create public .

public section.

  interfaces IF_EX_PROJECTDEF_UPDATE .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_ONIMPROJDEF_UPDATE IMPLEMENTATION.


  method IF_EX_PROJECTDEF_UPDATE~AT_SAVE.
  endmethod.


  METHOD if_ex_projectdef_update~before_update.

    DATA ls_proj TYPE proj.

    DATA(lo_bor_event) = NEW zoncl_central_bor_event( ).

    MOVE-CORRESPONDING im_projectdefinition TO ls_proj.

    lo_bor_event->set_proj( is_proj   = ls_proj
                            iv_action = SWITCH #( im_projectdefinition-update_type WHEN 'V' THEN zoncl_central_bor_event=>co_update
                                                                                   WHEN 'H' THEN zoncl_central_bor_event=>co_create ) ).

  ENDMETHOD.
ENDCLASS.
