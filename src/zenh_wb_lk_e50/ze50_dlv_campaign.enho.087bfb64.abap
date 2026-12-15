"Name: \PR:SAPMV50A\FO:USEREXIT_MOVE_FIELD_TO_LIKP\SE:END\EI
ENHANCEMENT 0 ZE50_DLV_CAMPAIGN.
* ENH_50 - campaign of the sales order to the delivery header
  IF cvbak-vbeln IS NOT INITIAL.
    likp-zzcampaign = NEW zcl_e50_campaign_logic( )->get_order_campaign( cvbak-vbeln ).
  ENDIF.
ENDENHANCEMENT.
