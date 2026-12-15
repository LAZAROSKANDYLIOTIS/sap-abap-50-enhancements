CLASS zcl_e50_campaign_logic DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
*   io_db optional: real DB access by default, test double in unit tests
    METHODS constructor
      IMPORTING io_db TYPE REF TO zif_e50_campaign_db OPTIONAL.

*   empty = valid (no campaign); otherwise 3 letters + 4 digits
    METHODS is_valid_code
      IMPORTING iv_campaign     TYPE ze26_campaign
      RETURNING VALUE(rv_valid) TYPE abap_bool.

*   item text for FI revenue lines: "PRJ <code>", empty if no campaign
    METHODS build_fi_text
      IMPORTING iv_campaign    TYPE ze26_campaign
      RETURNING VALUE(rv_text) TYPE sgtxt.

*   campaign of a sales order
    METHODS get_order_campaign
      IMPORTING iv_vbeln           TYPE vbeln_va
      RETURNING VALUE(rv_campaign) TYPE ze26_campaign.

  PRIVATE SECTION.
    DATA mo_db TYPE REF TO zif_e50_campaign_db.
ENDCLASS.



CLASS ZCL_E50_CAMPAIGN_LOGIC IMPLEMENTATION.


  METHOD build_fi_text.
    CHECK iv_campaign IS NOT INITIAL.
    rv_text = |PRJ { iv_campaign }|.
  ENDMETHOD.


  METHOD constructor.
    mo_db = COND #( WHEN io_db IS BOUND THEN io_db
                    ELSE NEW zcl_e50_campaign_db( ) ).
  ENDMETHOD.


  METHOD get_order_campaign.
    rv_campaign = mo_db->get_order_campaign( iv_vbeln ).
  ENDMETHOD.


  METHOD is_valid_code.
    DATA(lv_code) = condense( val = CONV string( iv_campaign ) ).
    IF lv_code IS INITIAL.
      rv_valid = abap_true.
      RETURN.
    ENDIF.
    rv_valid = xsdbool( matches( val = lv_code regex = `^[A-Z]{3}[0-9]{4}$` ) ).
  ENDMETHOD.
ENDCLASS.
