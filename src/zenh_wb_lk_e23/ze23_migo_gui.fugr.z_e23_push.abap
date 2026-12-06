FUNCTION Z_E23_PUSH.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IS_DATA) TYPE  ZE23_S_MIGO_ITEM OPTIONAL
*"     REFERENCE(IV_DISPLAY) TYPE  ABAP_BOOL OPTIONAL
*"----------------------------------------------------------------------

*----------------------------------------------------------------------*
* ENH_23 - put the note of the current MIGO line into the screen
* work area and set display mode for subscreen 0100
*----------------------------------------------------------------------*
  ze23_s_migo_item = is_data.
  gv_e23_display   = iv_display.

ENDFUNCTION.
