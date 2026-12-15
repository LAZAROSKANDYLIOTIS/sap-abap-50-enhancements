*"* test double: replaces the database access
CLASS ltd_campaign_db DEFINITION FOR TESTING.
  PUBLIC SECTION.
    INTERFACES zif_e50_campaign_db.
    DATA mv_campaign TYPE ze26_campaign.
ENDCLASS.

CLASS ltd_campaign_db IMPLEMENTATION.
  METHOD zif_e50_campaign_db~get_order_campaign.
    rv_campaign = mv_campaign.          " no SELECT
  ENDMETHOD.
ENDCLASS.


CLASS ltc_campaign_logic DEFINITION FOR TESTING
  RISK LEVEL HARMLESS DURATION SHORT.
  PRIVATE SECTION.
    DATA: mo_cut TYPE REF TO zcl_e50_campaign_logic,   " class under test
          mo_db  TYPE REF TO ltd_campaign_db.
    METHODS setup.
    METHODS valid_code_is_accepted      FOR TESTING.
    METHODS invalid_code_is_rejected    FOR TESTING.
    METHODS empty_code_is_accepted      FOR TESTING.
    METHODS boundary_length             FOR TESTING.
    METHODS fi_text_is_built            FOR TESTING.
    METHODS campaign_read_via_double    FOR TESTING.
ENDCLASS.


CLASS ltc_campaign_logic IMPLEMENTATION.

  METHOD setup.
    mo_db  = NEW ltd_campaign_db( ).
    mo_cut = NEW zcl_e50_campaign_logic( io_db = mo_db ).
  ENDMETHOD.

  METHOD valid_code_is_accepted.
    cl_abap_unit_assert=>assert_true( mo_cut->is_valid_code( 'XMS2026' ) ).
  ENDMETHOD.

  METHOD invalid_code_is_rejected.
    cl_abap_unit_assert=>assert_false( mo_cut->is_valid_code( '12XMAS' ) ).
  ENDMETHOD.

  METHOD empty_code_is_accepted.
    cl_abap_unit_assert=>assert_true( mo_cut->is_valid_code( '' ) ).
  ENDMETHOD.

  METHOD boundary_length.
*   exactly 3 letters + 4 digits ok, one digit less or more not
    cl_abap_unit_assert=>assert_true(  mo_cut->is_valid_code( 'ABC1234' ) ).
    cl_abap_unit_assert=>assert_false( mo_cut->is_valid_code( 'ABC123' ) ).
    cl_abap_unit_assert=>assert_false( mo_cut->is_valid_code( 'ABC12345' ) ).
  ENDMETHOD.

  METHOD fi_text_is_built.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->build_fi_text( 'XMS2026' )
                                        exp = 'PRJ XMS2026' ).
    cl_abap_unit_assert=>assert_initial( mo_cut->build_fi_text( '' ) ).
  ENDMETHOD.

  METHOD campaign_read_via_double.
    mo_db->mv_campaign = 'XMS2026'.
    cl_abap_unit_assert=>assert_equals( act = mo_cut->get_order_campaign( '0000004380' )
                                        exp = 'XMS2026' ).
  ENDMETHOD.

ENDCLASS.
