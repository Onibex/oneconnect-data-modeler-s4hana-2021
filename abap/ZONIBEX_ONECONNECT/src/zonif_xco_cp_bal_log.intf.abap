interface ZONIF_XCO_CP_BAL_LOG
  public .
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*
*
*  interfaces IF_XCO_NEWS .
*  interfaces IF_XCO_TEXT .
*  types:
*    BEGIN OF tx_contract,
*      get_lock TYPE if_abap_tx_surface=>ty_weak,
*    END OF tx_contract .
*
*  data HANDLE type SXCO_BAL_LOG_HANDLE read-only .
*  data HEADER type ref to IF_XCO_CP_BAL_LOG_HEADER read-only .
*  data MESSAGES type ref to IF_XCO_CP_BAL_LOG_MESSAGES_FCT read-only .
*  data EXCEPTIONS type ref to IF_XCO_CP_BAL_LOG_EXCEPTIONS_F read-only .
*
*  methods ADD_NEWS
*    importing
*      !IO_NEWS type ref to IF_XCO_NEWS
*      !IO_LEVEL_OF_DETAIL type ref to CL_XCO_BAL_LEVEL_OF_DETAIL optional .
*  methods ADD_TEXT
*    importing
*      !IO_TEXT type ref to IF_XCO_TEXT
*      !IO_LEVEL_OF_DETAIL type ref to CL_XCO_BAL_LEVEL_OF_DETAIL optional .
*  methods ADD_MESSAGE
*    importing
*      !IS_SYMSG type SYMSG
*      !IO_LEVEL_OF_DETAIL type ref to CL_XCO_BAL_LEVEL_OF_DETAIL optional .
*  methods ADD_EXCEPTION
*    importing
*      !IX_EXCEPTION type ref to CX_ROOT
*      !IO_SEVERITY type ref to CL_XCO_MESSAGE_TYPE optional
*      !IO_LEVEL_OF_DETAIL type ref to CL_XCO_BAL_LEVEL_OF_DETAIL optional
*      !IO_DESCENT type ref to IF_XCO_CP_BAL_EXC_DESCENT optional
*      !IT_ADDITIONS type SXCO_T_CP_BAL_EXC_ADDITIONS optional .
*  methods GET_LOCK
*    returning
*      value(RO_LOCK) type ref to IF_XCO_DP_LOCK .
endinterface.
