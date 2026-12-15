class ZCL_E41_DISCOUNT_DEFAULT definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces ZIF_E41_DISCOUNT .
protected section.
private section.
ENDCLASS.



CLASS ZCL_E41_DISCOUNT_DEFAULT IMPLEMENTATION.


METHOD zif_e41_discount~get_discount.
*   ENH_41 - default for every country without own implementation
  ev_percent = 0.
ENDMETHOD.
ENDCLASS.
