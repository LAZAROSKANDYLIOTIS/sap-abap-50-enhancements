class ZCL_IM_E13_GI261_LOG definition
  public
  final
  create public .

public section.

  interfaces IF_EX_MB_DOCUMENT_UPDATE .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_E13_GI261_LOG IMPLEMENTATION.


  METHOD if_ex_mb_document_update~mb_document_update.
    DATA: lt_log TYPE STANDARD TABLE OF ze13_gi_261_log.
    DATA: lv_ts TYPE timestamp.
    GET TIME STAMP FIELD lv_ts.

    LOOP AT xmseg INTO DATA(ls_xmseg) WHERE bwart = '261'.

      APPEND VALUE #( mblnr = ls_xmseg-mblnr
                      mjahr      = ls_xmseg-mjahr
                      zeile      = ls_xmseg-zeile
                      matnr      = ls_xmseg-matnr
                      menge      = ls_xmseg-menge
                      meins      = ls_xmseg-meins
                      aufnr      = ls_xmseg-aufnr
                      created_by = sy-uname
                      created_ts = lv_ts
      ) TO lt_log.
    ENDLOOP.
    IF lt_log IS NOT INITIAL.
      INSERT ze13_gi_261_log FROM TABLE lt_log.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
