FUNCTION Z_E26_PUSH.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_CAMPAIGN) TYPE  ZE26_CAMPAIGN
*"     REFERENCE(IV_DISPLAY) TYPE  ABAP_BOOL OPTIONAL
*"----------------------------------------------------------------------

*----------------------------------------------------------------------*
* ENH_26 - campaign code of the order into the screen work area,
* display flag for the PBO module of subscreen 0100
*----------------------------------------------------------------------*
  gs_e26_head-zzcampaign = iv_campaign.
  gv_e26_display         = iv_display.

ENDFUNCTION.
