"Name: \PR:SAPMV45A\FO:USEREXIT_PRICING_PREPARE_TKOMK\SE:END\EI
ENHANCEMENT 0 ZE31_PRC_SEG_ORDER.
* ENH_31 - customer segment for pricing (sales order)
  SELECT SINGLE segment FROM ze31_cust_seg
    INTO tkomk-zzsegment
    WHERE kunnr = tkomk-kunnr.
  IF sy-subrc <> 0.
    CLEAR tkomk-zzsegment.
  ENDIF.
ENDENHANCEMENT.
