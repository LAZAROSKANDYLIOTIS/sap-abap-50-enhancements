CLASS zcl_e42_check_runner DEFINITION
  PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
*   runs every active implementation of ZBADI_E42_CHECK
    METHODS run_checks
      IMPORTING is_entry           TYPE ze42_s_entry
      RETURNING VALUE(rt_messages) TYPE bapiret2_t.
ENDCLASS.



CLASS ZCL_E42_CHECK_RUNNER IMPLEMENTATION.


  METHOD run_checks.
    DATA lo_badi TYPE REF TO zbadi_e42_check.

    TRY.
        GET BADI lo_badi.
      CATCH cx_badi_not_implemented.
        RETURN.                      " no checks registered
    ENDTRY.

*   multiple use: every active implementation is called
    CALL BADI lo_badi->check
      EXPORTING
        is_entry    = is_entry
      CHANGING
        ct_messages = rt_messages.
  ENDMETHOD.
ENDCLASS.
