CLASS zcl_e11_so_cust_po_check DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS is_over_limit
      IMPORTING iv_kwmeng      TYPE kwmeng
      RETURNING VALUE(rv_over) TYPE abap_bool.
    CLASS-METHODS get_limit_text
      RETURNING VALUE(rv_text) TYPE string.
  PRIVATE SECTION.
    CONSTANTS gc_limit TYPE kwmeng VALUE '1000'.
ENDCLASS.



CLASS ZCL_E11_SO_CUST_PO_CHECK IMPLEMENTATION.


  METHOD get_limit_text.
    rv_text = |{ CONV i( gc_limit ) }|.
  ENDMETHOD.


  METHOD is_over_limit.
    rv_over = xsdbool( iv_kwmeng > gc_limit ).
  ENDMETHOD.
ENDCLASS.
