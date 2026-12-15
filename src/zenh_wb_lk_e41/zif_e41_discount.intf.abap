interface ZIF_E41_DISCOUNT
  public .


  interfaces IF_BADI_INTERFACE .

  methods GET_DISCOUNT
    importing
      !IV_AMOUNT type WERTV8
    exporting
      !EV_PERCENT type PROZS .
endinterface.
