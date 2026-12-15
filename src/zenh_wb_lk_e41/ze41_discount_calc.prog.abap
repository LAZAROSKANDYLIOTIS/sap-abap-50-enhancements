*&---------------------------------------------------------------------*
*& Report ZE41_DISCOUNT_CALC
*& ENH_41 - discount for an amount and a country through own BAdI
*&         ZBADI_E41_DISCOUNT (filter COUNTRY). Countries without an
*&         implementation use the fallback class (0%).
*&---------------------------------------------------------------------*
REPORT ze41_discount_calc.

PARAMETERS: p_amount TYPE wertv8 DEFAULT '1000.00',
            p_land   TYPE land1  DEFAULT 'GR'.

DATA: lo_badi    TYPE REF TO zbadi_e41_discount,
      lv_percent TYPE prozs.

START-OF-SELECTION.

* pick the implementation for the country (fallback if none)
  GET BADI lo_badi
    FILTERS
      country = p_land.

  CALL BADI lo_badi->get_discount
    EXPORTING
      iv_amount  = p_amount
    IMPORTING
      ev_percent = lv_percent.

  DATA(lv_discount) = p_amount * lv_percent / 100.

  WRITE: / |Country : { p_land }|,
         / |Amount  : { p_amount NUMBER = USER }|,
         / |Percent : { lv_percent NUMBER = USER } %|,
         / |Discount: { lv_discount NUMBER = USER }|.
