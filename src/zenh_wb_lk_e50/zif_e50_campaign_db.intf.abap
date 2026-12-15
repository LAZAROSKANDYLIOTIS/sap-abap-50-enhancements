INTERFACE zif_e50_campaign_db PUBLIC.
* campaign of a sales order (VBKD header row, ENH_26)
  METHODS get_order_campaign
    IMPORTING iv_vbeln           TYPE vbeln_va
    RETURNING VALUE(rv_campaign) TYPE ze26_campaign.
ENDINTERFACE.
