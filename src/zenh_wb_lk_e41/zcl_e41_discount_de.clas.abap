class ZCL_E41_DISCOUNT_DE definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces ZIF_E41_DISCOUNT .
protected section.
private section.
ENDCLASS.



CLASS ZCL_E41_DISCOUNT_DE IMPLEMENTATION.


  METHOD zif_e41_discount~get_discount.
    ev_percent = 5.
  ENDMETHOD.
ENDCLASS.
