FUNCTION-POOL ze26_so_gui.
*----------------------------------------------------------------------*
* ENH_26 - sales order header tab "Campaign"
* Global data shared by subscreen 0100 and the PUSH/POP function modules
*----------------------------------------------------------------------*
* Work area bound to the screen field (same name as the screen field)
DATA: BEGIN OF gs_e26_head,
        zzcampaign TYPE ze26_campaign,
      END OF gs_e26_head.

* X = sales order displayed (VA03) -> field read-only
DATA gv_e26_display TYPE abap_bool.
