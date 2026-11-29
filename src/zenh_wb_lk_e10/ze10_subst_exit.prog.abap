*&---------------------------------------------------------------------*
*& Include          ZE10_SUBST_EXIT
*&---------------------------------------------------------------------*
* ENH_10 - Expense item text = cost center / period (LKANDYLIOTIS)
FORM ue10.
  IF bseg-sgtxt IS INITIAL AND bseg-kostl IS NOT INITIAL.
    bseg-sgtxt = |{ bseg-kostl ALPHA = OUT } / { bkpf-monat }|.
  ENDIF.
ENDFORM.
