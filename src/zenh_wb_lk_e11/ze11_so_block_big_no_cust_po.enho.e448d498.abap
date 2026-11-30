"Name: \PR:SAPMV45A\FO:USEREXIT_SAVE_DOCUMENT_PREPARE\SE:END\EI
ENHANCEMENT 0 ZE11_SO_BLOCK_BIG_NO_CUST_PO.
*   ENH_11 - Block big SO without customer PO (LKANDYLIOTIS)
  DATA ls_ze11_vbkd TYPE vbkdvb.

  READ TABLE xvbkd INTO ls_ze11_vbkd WITH KEY posnr = '000000'.
  IF sy-subrc = 0 AND ls_ze11_vbkd-bstkd IS INITIAL.
    LOOP AT xvbap INTO DATA(ls_ze11_vbap) WHERE updkz <> 'D'.
      IF zcl_e11_so_cust_po_check=>is_over_limit( ls_ze11_vbap-kwmeng ) = abap_true.
        MESSAGE e000(zsd_e11) WITH ls_ze11_vbap-posnr zcl_e11_so_cust_po_check=>get_limit_text( )..
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDENHANCEMENT.
