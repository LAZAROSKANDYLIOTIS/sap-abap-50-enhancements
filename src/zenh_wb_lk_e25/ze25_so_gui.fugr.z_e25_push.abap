FUNCTION Z_E25_PUSH.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_NOTE) TYPE  ZE25_HANDLING_NOTE
*"     REFERENCE(IV_DISPLAY) TYPE  ABAP_BOOL OPTIONAL
*"----------------------------------------------------------------------

* ENH_25 - handling note of the current item into the screen work area
  gs_e25_item-zzhandling_note = iv_note.
  gv_e25_display              = iv_display.

ENDFUNCTION.
