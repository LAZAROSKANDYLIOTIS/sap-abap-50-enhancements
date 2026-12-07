CLASS zcl_im_e25_so_item_tab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

*----------------------------------------------------------------------*
* ENH_25 - sales order item tab "Handling" (VBAP-ZZHANDLING_NOTE)
* Subscreen SAPLZE25_SO_GUI 0100, data via Z_E25_PUSH / Z_E25_POP.
* Classic way would be screen SAPMV45A 8459 (modification, access key).
*----------------------------------------------------------------------*
  PUBLIC SECTION.
    INTERFACES if_badi_interface.
    INTERFACES if_ex_sls_item_scr_cus.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_IM_E25_SO_ITEM_TAB IMPLEMENTATION.


  METHOD if_ex_sls_item_scr_cus~activate_tab_page.
*   Register own tab on the item detail: one row in CT_CUS_ITEM_TAB
*   (ITEM_* fields = item detail; HEAD_* header, OVER_* overview)
    APPEND VALUE #( item_program = 'SAPLZE25_SO_GUI'
                    item_dynpro  = '0100'
                    item_caption = 'Handling' ) TO ct_cus_item_tab.
  ENDMETHOD.


  METHOD if_ex_sls_item_scr_cus~pass_fcode_to_subscreen.
*   No buttons on the tab
  ENDMETHOD.


  METHOD if_ex_sls_item_scr_cus~transfer_data_from_subscreen.
*   Note typed by the user back into the order item
    DATA lv_note TYPE ze25_handling_note.

    CALL FUNCTION 'Z_E25_POP'
      IMPORTING
        ev_note = lv_note.
    cs_vbap-zzhandling_note = lv_note.        " check the parameter name
  ENDMETHOD.


  METHOD if_ex_sls_item_scr_cus~transfer_data_to_subscreen.
*   Handling note of the current item to subscreen 0100;
*   read-only in display (T180-TRTYP = A, VA03)
    DATA lv_display TYPE abap_bool.

    lv_display = xsdbool( is_t180-trtyp = 'A' ).
    CALL FUNCTION 'Z_E25_PUSH'
      EXPORTING
        iv_note    = is_vbap-zzhandling_note
        iv_display = lv_display.
  ENDMETHOD.
ENDCLASS.
