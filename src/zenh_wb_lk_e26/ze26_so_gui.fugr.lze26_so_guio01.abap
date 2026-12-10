*----------------------------------------------------------------------*
***INCLUDE LZE26_SO_GUIO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module E26_SCREEN_MODE OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* ENH_26 - campaign code read-only when the sales order is displayed
* Runs in PBO of subscreen 0100, before the screen is shown
*----------------------------------------------------------------------*
MODULE e26_screen_mode OUTPUT.
  CHECK gv_e26_display = abap_true.
  LOOP AT SCREEN.
    screen-input = 0.          " field shown but not editable
    MODIFY SCREEN.
  ENDLOOP.
ENDMODULE.
