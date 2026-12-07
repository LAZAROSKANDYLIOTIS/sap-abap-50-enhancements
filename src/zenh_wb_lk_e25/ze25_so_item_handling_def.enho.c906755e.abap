"Name: \PR:SAPMV45A\FO:USEREXIT_MOVE_FIELD_TO_VBAP\SE:END\EI
ENHANCEMENT 0 ZE25_SO_ITEM_HANDLING_DEF.

IF vbap-zzhandling_note IS INITIAL
     AND vbap-matkl = '01'
     AND svbap-tabix = 0.                 " new item (not yet in XVBAP)
  vbap-zzhandling_note = 'FRAGILE'.
ENDIF.
ENDENHANCEMENT.
