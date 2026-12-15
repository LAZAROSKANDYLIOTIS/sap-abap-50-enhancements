"Name: \PR:SAPMV45A\FO:USEREXIT_MOVE_FIELD_TO_VBAP\SE:END\EI
ENHANCEMENT 0 ZE38_SO_CUST_PROJECT.
* ENH_38 - customer project from inbound IDoc (stored by EXIT_SAPLVEDA_001)
  TYPES: BEGIN OF ty_e38_prj,
           posex        TYPE vbap-posex,
           cust_project TYPE char10,
         END OF ty_e38_prj.
  DATA lt_e38_prj TYPE STANDARD TABLE OF ty_e38_prj.

  IMPORT e38_prj = lt_e38_prj FROM MEMORY ID 'ZE38_CUST_PRJ'.
  IF sy-subrc = 0 AND vbap-posex IS NOT INITIAL.
    READ TABLE lt_e38_prj INTO DATA(ls_e38_prj)
         WITH KEY posex = vbap-posex.
    IF sy-subrc = 0.
      vbap-zzhandling_note = ls_e38_prj-cust_project.
    ENDIF.
  ENDIF.
ENDENHANCEMENT.
