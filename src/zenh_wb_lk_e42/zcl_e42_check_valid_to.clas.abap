class ZCL_E42_CHECK_VALID_TO definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces ZIF_E42_CHECK .
protected section.
private section.
ENDCLASS.



CLASS ZCL_E42_CHECK_VALID_TO IMPLEMENTATION.


  METHOD zif_e42_check~check.
*   ENH_42 - valid-to must be in the future
    IF is_entry-valid_to <= sy-datum.
      MESSAGE e001(zmm_e42) WITH is_entry-valid_to INTO DATA(lv_msg).
      APPEND VALUE #( type       = sy-msgty
                      id         = sy-msgid
                      number     = sy-msgno
                      message    = lv_msg
                      message_v1 = sy-msgv1 ) TO ct_messages.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
