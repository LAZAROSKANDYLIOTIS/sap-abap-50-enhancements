"Name: \PR:RGGBR000\IC:RGGBR000\SE:END\EI
ENHANCEMENT 0 ZE14_RGGBR000_UE14.

*---------------------------------------------------------------------*
* ENH_14 - XBLNR must start with 'INV-' followed by >= 4 characters
* b_result = b_true  -> check passed
* b_result = b_false -> validation message is raised (defined in GGB0)
*---------------------------------------------------------------------*

FORM ue14 USING b_result.
  DATA lv_suffix TYPE c LENGTH 4.

  b_result = b_false.

* Prefix must be exactly 'INV-'
  CHECK bkpf-xblnr(4) = 'INV-'.

* Positions 5-8 must all be filled (no blanks, e.g. 'INV- 123' or 'INV-12')
  lv_suffix = bkpf-xblnr+4(4).
  CHECK strlen( lv_suffix ) = 4 AND find( val = lv_suffix sub = ` ` ) = -1.

  b_result = b_true.
ENDFORM.

ENDENHANCEMENT.
