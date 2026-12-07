FUNCTION Z_E25_POP.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     VALUE(EV_NOTE) TYPE  ZE25_HANDLING_NOTE
*"----------------------------------------------------------------------

* ENH_25 - return what the user typed on subscreen 0100
  ev_note = gs_e25_item-zzhandling_note.

ENDFUNCTION.
