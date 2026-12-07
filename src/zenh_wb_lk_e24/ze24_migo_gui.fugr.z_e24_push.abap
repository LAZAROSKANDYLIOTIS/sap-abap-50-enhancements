FUNCTION Z_E24_PUSH.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IS_DATA) TYPE  ZE24_S_MIGO_HEAD
*"     REFERENCE(IV_DISPLAY) TYPE  ABAP_BOOL
*"----------------------------------------------------------------------

* ENH_24 - header values into the screen work area + display mode
  ze24_s_migo_head = is_data.
  gv_e24_display   = iv_display.

ENDFUNCTION.
