CLASS zcl_e43_log DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS write IMPORTING iv_text TYPE csequence.
ENDCLASS.



CLASS ZCL_E43_LOG IMPLEMENTATION.


  METHOD write.
    DATA: ls_log    TYPE bal_s_log,
          lv_handle TYPE balloghndl,
          lt_handle TYPE bal_t_logh.

*   only for the developer - the class is used by every user
    CHECK sy-uname = 'LKANDYLIOTI2'.

    ls_log-object    = 'ZE43'.
    ls_log-subobject = 'ZE43_LOG'.
    ls_log-aluser    = sy-uname.
    ls_log-alprog    = sy-repid.

    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING  i_s_log      = ls_log
      IMPORTING  e_log_handle = lv_handle
      EXCEPTIONS OTHERS       = 1.
    CHECK sy-subrc = 0.

    CALL FUNCTION 'BAL_LOG_MSG_ADD_FREE_TEXT'
      EXPORTING  i_log_handle = lv_handle
                 i_msgty      = 'I'
                 i_text       = CONV char200( iv_text )
      EXCEPTIONS OTHERS       = 1.

    INSERT lv_handle INTO TABLE lt_handle.
*   own DB connection with own commit: no COMMIT inside the SAP flow
    CALL FUNCTION 'BAL_DB_SAVE'
      EXPORTING  i_t_log_handle       = lt_handle
                 i_2th_connection     = abap_true
                 i_2th_connect_commit = abap_true
      EXCEPTIONS OTHERS               = 1.
  ENDMETHOD.
ENDCLASS.
