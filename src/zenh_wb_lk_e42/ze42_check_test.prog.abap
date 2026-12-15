*&---------------------------------------------------------------------*
*& Report ZE42_CHECK_TEST
*& ENH_42 - run all registered checks for one entry and list messages
*&---------------------------------------------------------------------*
REPORT ze42_check_test.

PARAMETERS: p_lifnr TYPE lifnr,
            p_valto TYPE datbi DEFAULT sy-datum.

START-OF-SELECTION.
  DATA lv_lifnr TYPE lifnr.
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING input  = p_lifnr
    IMPORTING output = lv_lifnr.

  DATA(lt_messages) = NEW zcl_e42_check_runner( )->run_checks(
                        VALUE #( lifnr = lv_lifnr valid_to = p_valto ) ).

  IF lt_messages IS INITIAL.
    WRITE: / 'All checks passed' COLOR COL_POSITIVE.
  ELSE.
    LOOP AT lt_messages INTO DATA(ls_msg).
      WRITE: / ls_msg-type, ls_msg-message.
    ENDLOOP.
  ENDIF.
