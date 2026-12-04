"Name: \PR:SAPMV45A\EX:BELEG_SICHERN_42\EI
ENHANCEMENT 0 ZE20_SO_SAVE_SLG1.
* ENH_20 - Application log (SLG1) on sales order save
* Point BELEG_SICHERN_42: save phase DO_SAVE, after the point-of-no-return
* and number assignment (VBAK-VBELN is final), before COMMIT WORK, for
* create and change. In a real project USEREXIT_SAVE_DOCUMENT (right
* below) would be used; the exercise asks for an explicit point.
  DATA: ls_e20_log    TYPE bal_s_log,
        lv_e20_handle TYPE balloghndl,
        lt_e20_handle TYPE bal_t_logh,
        ls_e20_msg    TYPE bal_s_msg.

  ls_e20_log-object    = 'ZE20'.
  ls_e20_log-subobject = 'ZE20_SO'.
  ls_e20_log-extnumber = vbak-vbeln.
  ls_e20_log-aluser    = sy-uname.
  ls_e20_log-alprog    = sy-repid.

  CALL FUNCTION 'BAL_LOG_CREATE'
    EXPORTING
      i_s_log      = ls_e20_log
    IMPORTING
      e_log_handle = lv_e20_handle
    EXCEPTIONS
      OTHERS       = 1.

  IF sy-subrc = 0.
    ls_e20_msg-msgty = 'S'.
    ls_e20_msg-msgid = 'ZLE_E20'.
    ls_e20_msg-msgno = '000'.
    ls_e20_msg-msgv1 = vbak-vbeln.
    ls_e20_msg-msgv2 = sy-uname.

    CALL FUNCTION 'BAL_LOG_MSG_ADD'
      EXPORTING
        i_log_handle = lv_e20_handle
        i_s_msg      = ls_e20_msg
      EXCEPTIONS
        OTHERS       = 1.

*   Written with the document; no COMMIT here (standard commits below)
    INSERT lv_e20_handle INTO TABLE lt_e20_handle.
    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING
        i_in_update_task = abap_true
        i_t_log_handle   = lt_e20_handle
      EXCEPTIONS
        OTHERS           = 1.
  ENDIF.
ENDENHANCEMENT.
