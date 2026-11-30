*---------------------------------------------------------------------*
*    program for:   TABLEFRAME_ZONFG_ONECONNECT
*   generation date: 20.02.2026 at 05:09:06
*   view maintenance generator version: #001407#
*---------------------------------------------------------------------*
FUNCTION TABLEFRAME_ZONFG_ONECONNECT   .

  PERFORM TABLEFRAME TABLES X_HEADER X_NAMTAB DBA_SELLIST DPL_SELLIST
                            EXCL_CUA_FUNCT
                     USING  CORR_NUMBER VIEW_ACTION VIEW_NAME.

ENDFUNCTION.
