class ZCL_E41_DISCOUNT_GR definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces ZIF_E41_DISCOUNT .
protected section.
private section.
ENDCLASS.



CLASS ZCL_E41_DISCOUNT_GR IMPLEMENTATION.


METHOD zif_e41_discount~get_discount.
*   ENH_41 - Greece 10%
  ev_percent = 10.
ENDMETHOD.
ENDCLASS.
