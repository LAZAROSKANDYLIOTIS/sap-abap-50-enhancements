interface ZIF_E42_CHECK
  public .


  interfaces IF_BADI_INTERFACE .

  methods CHECK
    importing
      !IS_ENTRY type ZE42_S_ENTRY
    changing
      !CT_MESSAGES type BAPIRET2_T .
endinterface.
