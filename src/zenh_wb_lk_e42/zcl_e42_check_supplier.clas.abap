class ZCL_E42_CHECK_SUPPLIER definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces ZIF_E42_CHECK .
protected section.
private section.
ENDCLASS.



CLASS ZCL_E42_CHECK_SUPPLIER IMPLEMENTATION.


  METHOD zif_e42_check~check.
*   ENH_42 - supplier must not be blocked (central posting or purchasing block)
    SELECT SINGLE sperr, sperm FROM lfa1
      INTO @DATA(ls_lfa1)
      WHERE lifnr = @is_entry-lifnr.

    IF sy-subrc = 0 AND ( ls_lfa1-sperr = abap_true OR ls_lfa1-sperm = abap_true ).
      MESSAGE e002(zmm_e42) WITH is_entry-lifnr INTO DATA(lv_msg).
      APPEND VALUE #( type       = sy-msgty
                      id         = sy-msgid
                      number     = sy-msgno
                      message    = lv_msg
                      message_v1 = sy-msgv1 ) TO ct_messages.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
