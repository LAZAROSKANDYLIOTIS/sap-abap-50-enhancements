"Name: \PR:SAPMV45A\FO:USEREXIT_SAVE_DOCUMENT_PREPARE\SE:END\EI
ENHANCEMENT 0 ZE50_SO_CAMPAIGN_CHECK.
* ENH_50 - campaign code format check (VA01/VA02 and BAPI)
  READ TABLE xvbkd INTO DATA(ls_e50_vbkd) WITH KEY posnr = '000000'.
  IF sy-subrc = 0
     AND NEW zcl_e50_campaign_logic( )->is_valid_code( ls_e50_vbkd-zzcampaign ) = abap_false.
    MESSAGE e001(zsd_e50) WITH ls_e50_vbkd-zzcampaign.
  ENDIF.
ENDENHANCEMENT.
