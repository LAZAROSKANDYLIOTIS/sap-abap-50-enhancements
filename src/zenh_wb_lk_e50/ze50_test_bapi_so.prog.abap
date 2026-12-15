*&---------------------------------------------------------------------*
*& Report ZE50_TEST_BAPI_SO
*&---------------------------------------------------------------------*
*& ENH_50 - sales order with campaign code created by
*& BAPI_SALESORDER_CREATEFROMDAT2 (test 2 of the chain).
*& Sandbox workaround: BAPE_VBKD has no internal structure VBKDKOZ, so the
*& BAPI cannot move the campaign to VBKD. The campaign is passed through
*& ABAP memory ZE50_CAMPAIGN and set in USEREXIT_MOVE_FIELD_TO_VBKD
*& (enhancement ZE50_SO_CAMPAIGN_BAPI) when CALL_BAPI is set.
*&---------------------------------------------------------------------*
REPORT ze50_test_bapi_so.

PARAMETERS: p_auart TYPE auart       DEFAULT 'TA',
            p_vkorg TYPE vkorg       DEFAULT 'ZOPE',
            p_vtweg TYPE vtweg,
            p_spart TYPE spart,
            p_kunnr TYPE kunnr       DEFAULT '100008',
            p_matnr TYPE matnr       DEFAULT '3036',
            p_werks TYPE werks_d,
            p_qty   TYPE kwmeng      DEFAULT '1',
            p_camp  TYPE ze26_campaign  DEFAULT 'XMS2026', " campaign code
            p_test  AS CHECKBOX      DEFAULT abap_true.  " BAPI test run

START-OF-SELECTION.

  DATA: ls_header     TYPE bapisdhd1,
        ls_header_x   TYPE bapisdhd1x,
        lt_partners   TYPE STANDARD TABLE OF bapiparnr,
        lt_items      TYPE STANDARD TABLE OF bapisditm,
        lt_items_x    TYPE STANDARD TABLE OF bapisditmx,
        lt_schedules  TYPE STANDARD TABLE OF bapischdl,
        lt_schedule_x TYPE STANDARD TABLE OF bapischdlx,
        lt_return     TYPE STANDARD TABLE OF bapiret2,
        lv_vbeln      TYPE vbeln_va,
        lv_kunnr      TYPE kunnr,
        lv_matnr      TYPE matnr.

  " internal formats (leading zeros)
  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING input  = p_kunnr
    IMPORTING output = lv_kunnr.

  CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
    EXPORTING  input  = p_matnr
    IMPORTING  output = lv_matnr
    EXCEPTIONS OTHERS = 1.
  IF sy-subrc <> 0.
    lv_matnr = p_matnr.
  ENDIF.

  " header
  ls_header = VALUE #( doc_type   = p_auart
                       sales_org  = p_vkorg
                       distr_chan = p_vtweg
                       division   = p_spart
                       req_date_h = sy-datum ).
  ls_header_x = VALUE #( updateflag = 'I'
                         doc_type   = abap_true
                         sales_org  = abap_true
                         distr_chan = abap_true
                         division   = abap_true
                         req_date_h = abap_true ).

  " sold-to party
  lt_partners = VALUE #( ( partn_role = 'AG' partn_numb = lv_kunnr ) ).

  " one item
  lt_items   = VALUE #( ( itm_number = '000010' material = lv_matnr plant = p_werks ) ).
  lt_items_x = VALUE #( ( itm_number = '000010' updateflag = 'I'
                          material = abap_true plant = abap_true ) ).

  " quantity in the schedule line
  lt_schedules  = VALUE #( ( itm_number = '000010' sched_line = '0001' req_qty = p_qty ) ).
  lt_schedule_x = VALUE #( ( itm_number = '000010' sched_line = '0001' updateflag = 'I'
                             req_qty = abap_true ) ).

  " campaign for USEREXIT_MOVE_FIELD_TO_VBKD (sandbox workaround)
  EXPORT e50_campaign = p_camp TO MEMORY ID 'ZE50_CAMPAIGN'.

  CALL FUNCTION 'BAPI_SALESORDER_CREATEFROMDAT2'
    EXPORTING
      order_header_in     = ls_header
      order_header_inx    = ls_header_x
      testrun             = p_test
    IMPORTING
      salesdocument       = lv_vbeln
    TABLES
      return              = lt_return
      order_items_in      = lt_items
      order_items_inx     = lt_items_x
      order_partners      = lt_partners
      order_schedules_in  = lt_schedules
      order_schedules_inx = lt_schedule_x.

  FREE MEMORY ID 'ZE50_CAMPAIGN'.

  " commit or roll back
  IF line_exists( lt_return[ type = 'E' ] ) OR line_exists( lt_return[ type = 'A' ] ).
    CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
    WRITE: / 'Result: ERROR - no order created' COLOR COL_NEGATIVE.
  ELSEIF p_test = abap_true.
    CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
    WRITE: / 'Result: test run OK - nothing saved' COLOR COL_TOTAL.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING wait = abap_true.
    WRITE: / 'Result: order created:' COLOR COL_POSITIVE, lv_vbeln.

    " read back the stored value
    SELECT SINGLE zzcampaign FROM vbkd
      INTO @DATA(lv_camp_db)
      WHERE vbeln = @lv_vbeln
        AND posnr = '000000'.
    WRITE: / 'VBKD-ZZCAMPAIGN (header):', lv_camp_db.
  ENDIF.

  ULINE.
  WRITE: / 'Type', 6 'ID', 28 'No.', 34 'Message'.
  ULINE.
  LOOP AT lt_return INTO DATA(ls_return).
    WRITE: / ls_return-type, 6 ls_return-id, 28 ls_return-number, 34 ls_return-message.
  ENDLOOP.
