"Name: \PR:SAPLV60A\FO:USEREXIT_ACCOUNT_PREP_KOMKCV\SE:END\EI
ENHANCEMENT 0 ZE34_ACC_CAMPAIGN.
* ENH_34 - campaign of the sales order for revenue account determination
  CLEAR komkcv-zzcampaign.
  IF vbrp-aubel IS NOT INITIAL.
    SELECT SINGLE zzcampaign FROM vbkd
      INTO @komkcv-zzcampaign
      WHERE vbeln = @vbrp-aubel
        AND posnr = '000000'.
  ENDIF.
ENDENHANCEMENT.
