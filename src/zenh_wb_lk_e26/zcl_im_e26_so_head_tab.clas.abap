CLASS zcl_im_e26_so_head_tab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

*----------------------------------------------------------------------*
* ENH_26 - sales order header tab "Campaign" (VBKD-ZZCAMPAIGN, header
* business data POSNR 000000). Subscreen SAPLZE26_SO_GUI 0100,
* data via Z_E26_PUSH / Z_E26_POP.
* VBAK not used: VBAK inconsistent in the sandbox (foreign append).
*----------------------------------------------------------------------*
  PUBLIC SECTION.
    INTERFACES if_badi_interface.
    INTERFACES if_ex_sls_head_scr_cus.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_IM_E26_SO_HEAD_TAB IMPLEMENTATION.


  METHOD if_ex_sls_head_scr_cus~activate_tab_page.
*   Register own tab on the header detail (HEAD_* fields)
    APPEND VALUE #( head_program = 'SAPLZE26_SO_GUI'
                    head_dynpro  = '0100'
                    head_caption = 'Campaign' ) TO ct_cus_head_tab.
  ENDMETHOD.


  METHOD if_ex_sls_head_scr_cus~pass_fcode_to_subscreen.
*   No buttons on the tab
  ENDMETHOD.


  METHOD if_ex_sls_head_scr_cus~transfer_data_from_subscreen.
*   Campaign code typed by the user back into the header business data.
*   EV_DATALOSS = X tells VA01/VA02 that the order was changed.
    DATA lv_campaign TYPE ze26_campaign.

    CHECK is_t180-trtyp <> 'A'.              " display: nothing to take
    CHECK cs_vbkd IS SUPPLIED.               " optional parameter

    CALL FUNCTION 'Z_E26_POP'
      IMPORTING
        ev_campaign = lv_campaign.

    IF cs_vbkd-zzcampaign <> lv_campaign.
      cs_vbkd-zzcampaign = lv_campaign.
      ev_dataloss = 'X'.
    ENDIF.
  ENDMETHOD.


  METHOD if_ex_sls_head_scr_cus~transfer_data_to_subscreen.
*   Campaign code of the order header to subscreen 0100;
*   read-only in display (T180-TRTYP = A, VA03)
    DATA lv_display TYPE abap_bool.

    lv_display = xsdbool( is_t180-trtyp = 'A' ).
    CALL FUNCTION 'Z_E26_PUSH'
      EXPORTING
        iv_campaign = is_vbkd-zzcampaign
        iv_display  = lv_display.
  ENDMETHOD.
ENDCLASS.
