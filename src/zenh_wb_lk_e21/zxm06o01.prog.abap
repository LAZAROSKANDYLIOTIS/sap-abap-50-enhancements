*----------------------------------------------------------------------*
* ENH_21 - custom fields are display-only in ME23N (activity A)
* Used by subscreens SAPLXM06 0101 (header) and 0111 (item)
*----------------------------------------------------------------------*
MODULE e21_screen_mode OUTPUT.
  CHECK gv_e21_aktyp = 'A'.
  LOOP AT SCREEN.
    IF screen-name CS 'GS_E21_'.     " only our fields, not other users' fields
      screen-input = 0.
      MODIFY SCREEN.
    ENDIF.
  ENDLOOP.
ENDMODULE.
