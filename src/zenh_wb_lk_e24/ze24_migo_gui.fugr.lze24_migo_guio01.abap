*----------------------------------------------------------------------*
***INCLUDE LZE24_MIGO_GUIO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module E24_SCREEN_MODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE e24_screen_mode OUTPUT.
* ENH_24 - fields read-only when the material document is displayed
  CHECK gv_e24_display = abap_true.
  LOOP AT SCREEN.
    screen-input = 0.
    MODIFY SCREEN.
  ENDLOOP.
ENDMODULE.
