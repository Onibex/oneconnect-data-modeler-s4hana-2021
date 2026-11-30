*---------------------------------------------------------------------*
*    program for:   TABLEFRAME_ZFG_OC_OTY_STR
*   generation date: 02.02.2026 at 23:33:53
*   view maintenance generator version: #001407#
*---------------------------------------------------------------------*
FUNCTION TABLEFRAME_ZFG_OC_OTY_STR     .

  PERFORM TABLEFRAME TABLES X_HEADER X_NAMTAB DBA_SELLIST DPL_SELLIST
                            EXCL_CUA_FUNCT
                     USING  CORR_NUMBER VIEW_ACTION VIEW_NAME.

ENDFUNCTION.
