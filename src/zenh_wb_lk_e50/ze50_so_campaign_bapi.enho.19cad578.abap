"Name: \PR:SAPMV45A\FO:USEREXIT_MOVE_FIELD_TO_VBKD\SE:END\EI
ENHANCEMENT 0 ZE50_SO_CAMPAIGN_BAPI.
* ENH_50 - sandbox workaround: BAPE_VBKD has no VBKDKOZ, so a BAPI caller
*          passes the campaign in ABAP memory ZE50_CAMPAIGN
  IF call_bapi = abap_true AND vbkd-posnr IS INITIAL.
    DATA lv_e50_campaign TYPE ze26_campaign.
    IMPORT e50_campaign = lv_e50_campaign FROM MEMORY ID 'ZE50_CAMPAIGN'.
    IF sy-subrc = 0 AND lv_e50_campaign IS NOT INITIAL.
      vbkd-zzcampaign = lv_e50_campaign.
    ENDIF.
  ENDIF.
ENDENHANCEMENT.
