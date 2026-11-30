* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA 2021.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Include          ZXAISU05
*&---------------------------------------------------------------------*
*"*"Lokale Schnittstelle:
*"       IMPORTING
*"             VALUE(I_ANLA) LIKE  ANLA STRUCTURE  ANLA
*"             VALUE(I_ANLAX) LIKE  ANLAX STRUCTURE  ANLAX
*"             VALUE(I_ANLV) LIKE  ANLV STRUCTURE  ANLV
*"             VALUE(I_ANLVX) LIKE  ANLVX STRUCTURE  ANLVX
*"             VALUE(I_ANLZ) LIKE  ANLZ STRUCTURE  ANLZ
*"             VALUE(I_ANLZX) LIKE  ANLZX STRUCTURE  ANLZX
*"             VALUE(I_ANLU) LIKE  ANLU STRUCTURE  ANLU
*"             VALUE(I_MODE)
*"             VALUE(I_XCREATESUBNO)
*"       EXPORTING
*"             VALUE(E_ANLU) LIKE  ANLU STRUCTURE  ANLU
*"       TABLES
*"              T_ANLB STRUCTURE  ANLB
*"              T_ANLBX STRUCTURE  ANLBX
*"----------------------------------------------------------------------

* Container-Tabelle.
  DATA:  lt_CONTAINER type table of swcont.

* Object key
  DATA: lv_OBJKEY   type SWEINSTCOU-OBJKEY,
        lv_EVENT_ID type SWEDUMEVID-EVTID.

  CONCATENATE  I_ANLA-BUKRS
               I_ANLA-ANLN1
               I_ANLA-ANLN2  INTO lv_OBJKEY.


CALL FUNCTION 'SWE_EVENT_CREATE' IN UPDATE TASK
  EXPORTING
    objtype                       = 'BUS1022'
    objkey                        = lv_objkey
    EVENT                         = 'created'
*   CREATOR                       = ' '
*   TAKE_WORKITEM_REQUESTER       = ' '
*   START_WITH_DELAY              = ' '
*   START_RECFB_SYNCHRON          = ' '
*   NO_COMMIT_FOR_QUEUE           = ' '
*   DEBUG_FLAG                    = ' '
*   NO_LOGGING                    = ' '
*   IDENT                         =
* IMPORTING
*   EVENT_ID                      =
*   RECEIVER_COUNT                =
 TABLES
   EVENT_CONTAINER               = lt_container
 EXCEPTIONS
   OBJTYPE_NOT_FOUND             = 1
   OTHERS                        = 2
          .
IF sy-subrc <> 0.
* Implement suitable error handling here
ENDIF.
