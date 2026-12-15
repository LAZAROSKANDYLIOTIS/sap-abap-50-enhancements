*&---------------------------------------------------------------------*
*& Report ZE48_TEST_BAPI_PO
*&---------------------------------------------------------------------*
*& ENH_48 - Contract reference (header) and project code (item) of
*& ENH_21 passed to BAPI_PO_CREATE1 in EXTENSIONIN
*& (BAPI_TE_MEPOHEADER/X and BAPI_TE_MEPOITEM/X).
*& Test 1: values filled -> EKKO-ZZCONTRACT_REF / EKPO-ZZPROJECT_CODE
*& Test 2: values empty  -> PO created, fields empty
*&---------------------------------------------------------------------*
REPORT ze48_test_bapi_po.

PARAMETERS: p_bsart TYPE esart     DEFAULT 'NB',
            p_bukrs TYPE bukrs     DEFAULT 'MRFL',
            p_ekorg TYPE ekorg,
            p_ekgrp TYPE bkgrp,
            p_lifnr TYPE elifn,
            p_matnr TYPE matnr,
            p_werks TYPE ewerk,
            p_menge TYPE bstmg     DEFAULT '1',
            p_netpr TYPE bprei     DEFAULT '10',
            p_contr TYPE ekko-zzcontract_ref,   " empty = test 2
            p_proj  TYPE ekpo-zzproject_code,   " empty = test 2
            p_test  AS CHECKBOX    DEFAULT abap_true.

START-OF-SELECTION.

  DATA: ls_header    TYPE bapimepoheader,
        ls_headerx   TYPE bapimepoheaderx,
        lt_items     TYPE STANDARD TABLE OF bapimepoitem,
        lt_itemsx    TYPE STANDARD TABLE OF bapimepoitemx,
        lt_extension TYPE STANDARD TABLE OF bapiparex,
        lt_return    TYPE STANDARD TABLE OF bapiret2,
        ls_te_head   TYPE bapi_te_mepoheader,
        ls_te_headx  TYPE bapi_te_mepoheaderx,
        ls_te_item   TYPE bapi_te_mepoitem,
        ls_te_itemx  TYPE bapi_te_mepoitemx,
        ls_extension TYPE bapiparex,
        lv_ebeln     TYPE ebeln,
        lv_lifnr     TYPE elifn,
        lv_matnr     TYPE matnr.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = p_lifnr
    IMPORTING
      output = lv_lifnr.

  CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
    EXPORTING
      input  = p_matnr
    IMPORTING
      output = lv_matnr
    EXCEPTIONS
      OTHERS = 1.
  IF sy-subrc <> 0.
    lv_matnr = p_matnr.
  ENDIF.

  " header
  ls_header  = VALUE #( doc_type  = p_bsart  comp_code = p_bukrs
                        purch_org = p_ekorg  pur_group = p_ekgrp
                        vendor    = lv_lifnr ).
  ls_headerx = VALUE #( doc_type  = abap_true  comp_code = abap_true
                        purch_org = abap_true  pur_group = abap_true
                        vendor    = abap_true ).

  " one item
  lt_items  = VALUE #( ( po_item = '00010' material = lv_matnr plant = p_werks
                         quantity = p_menge net_price = p_netpr ) ).
  lt_itemsx = VALUE #( ( po_item = '00010' po_itemx = abap_true
                         material = abap_true plant = abap_true
                         quantity = abap_true net_price = abap_true ) ).

  " extension: header custom field
  IF p_contr IS NOT INITIAL.
    ls_te_head-zzcontract_ref  = p_contr.
    ls_te_headx-zzcontract_ref = abap_true.
    ls_extension-structure = 'BAPI_TE_MEPOHEADER'.
    cl_abap_container_utilities=>fill_container_c(
      EXPORTING im_value     = ls_te_head
      IMPORTING ex_container = ls_extension-valuepart1 ).
    APPEND ls_extension TO lt_extension.
    CLEAR ls_extension.
    ls_extension-structure = 'BAPI_TE_MEPOHEADERX'.
    cl_abap_container_utilities=>fill_container_c(
      EXPORTING im_value     = ls_te_headx
      IMPORTING ex_container = ls_extension-valuepart1 ).
    APPEND ls_extension TO lt_extension.
    CLEAR ls_extension.
  ENDIF.

  " extension: item custom field (key PO_ITEM)
  IF p_proj IS NOT INITIAL.
    ls_te_item-po_item         = '00010'.
    ls_te_item-zzproject_code  = p_proj.
    ls_te_itemx-po_item        = '00010'.
    ls_te_itemx-zzproject_code = abap_true.
    ls_extension-structure = 'BAPI_TE_MEPOITEM'.
    cl_abap_container_utilities=>fill_container_c(
      EXPORTING im_value     = ls_te_item
      IMPORTING ex_container = ls_extension-valuepart1 ).
    APPEND ls_extension TO lt_extension.
    CLEAR ls_extension.
    ls_extension-structure = 'BAPI_TE_MEPOITEMX'.
    cl_abap_container_utilities=>fill_container_c(
      EXPORTING im_value     = ls_te_itemx
      IMPORTING ex_container = ls_extension-valuepart1 ).
    APPEND ls_extension TO lt_extension.
  ENDIF.

  CALL FUNCTION 'BAPI_PO_CREATE1'
    EXPORTING
      poheader         = ls_header
      poheaderx        = ls_headerx
      testrun          = p_test
    IMPORTING
      exppurchaseorder = lv_ebeln
    TABLES
      return           = lt_return
      poitem           = lt_items
      poitemx          = lt_itemsx
      extensionin      = lt_extension.

  IF line_exists( lt_return[ type = 'E' ] ) OR line_exists( lt_return[ type = 'A' ] ).
    CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
    WRITE: / 'Result: ERROR - no PO created' COLOR COL_NEGATIVE.
  ELSEIF p_test = abap_true.
    CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
    WRITE: / 'Result: test run OK - nothing saved' COLOR COL_TOTAL.
  ELSE.
    CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
      EXPORTING
        wait = abap_true.
    WRITE: / 'Result: PO created:' COLOR COL_POSITIVE, lv_ebeln.

    SELECT SINGLE zzcontract_ref FROM ekko INTO @DATA(lv_contr_db)
      WHERE ebeln = @lv_ebeln.
    SELECT SINGLE zzproject_code FROM ekpo INTO @DATA(lv_proj_db)
      WHERE ebeln = @lv_ebeln AND ebelp = '00010'.
    WRITE: / 'EKKO-ZZCONTRACT_REF:', lv_contr_db,
           / 'EKPO-ZZPROJECT_CODE:', lv_proj_db.
  ENDIF.

  ULINE.
  LOOP AT lt_return INTO DATA(ls_return).
    WRITE: / ls_return-type, ls_return-id, ls_return-number, ls_return-message.
  ENDLOOP.
