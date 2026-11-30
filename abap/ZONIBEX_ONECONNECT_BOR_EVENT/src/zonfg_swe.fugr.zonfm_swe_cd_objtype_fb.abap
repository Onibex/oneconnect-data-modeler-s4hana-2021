FUNCTION ZONFM_SWE_CD_OBJTYPE_FB.
*"--------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(CHANGEDOCUMENT_HEADER) TYPE  CDHDR OPTIONAL
*"  TABLES
*"      CHANGEDOCUMENT_POSITION STRUCTURE  CDPOS OPTIONAL
*"  CHANGING
*"     VALUE(OBJECTTYPE) TYPE  SIBFOTYPE
*"--------------------------------------------------------------------

* This is the template-FB to change the object-type before raising the
* event from a change-document.

* This Template does replace the previous Interface of
* SWE_CD_TEMPLATE_OBJTYPE_FB to be able to handle BOR-References as
* well as References of Business-classes

* Use the interface of this template to implement the exit.

if 1 = 2.


endif.



ENDFUNCTION.
