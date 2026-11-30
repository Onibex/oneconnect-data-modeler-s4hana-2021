interface ZONIF_CODE
  public .
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.


  class-methods SEND_DATA
    importing
      !IV_DATA type ZONTA_OBJ_OC
      !IV_ENTITY type ZONDE_PROCESS
      !IV_DEST type RFCDEST
      !IV_WHERE type ZONDE_WHERE optional .
  class-methods SET_WHERE_CODE
    importing
      !IT_FIELDCAT type SLIS_T_FIELDCAT_ALV
    returning
      value(R_WHERE) type RSDS_WHERE_TAB .
endinterface.
