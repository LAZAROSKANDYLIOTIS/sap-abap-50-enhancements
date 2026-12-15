CLASS zcl_e50_campaign_db DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_e50_campaign_db.
ENDCLASS.



CLASS ZCL_E50_CAMPAIGN_DB IMPLEMENTATION.


  METHOD zif_e50_campaign_db~get_order_campaign.
    SELECT SINGLE zzcampaign FROM vbkd
      INTO @rv_campaign
      WHERE vbeln = @iv_vbeln
        AND posnr = '000000'.
  ENDMETHOD.
ENDCLASS.
