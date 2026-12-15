*&---------------------------------------------------------------------*
*& Include          ZXVVFU08
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* ENH_33 - revenue lines get "PRJ <campaign>" as item text
*          campaign = sales order header VBKD-ZZCAMPAIGN (ENH_26)
* ENH_50 - campaign code and FI text through ZCL_E50_CAMPAIGN_LOGIC
*          (one place for the campaign logic, covered by ABAP Unit)
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_e33_camp,
         vbeln      TYPE vbeln_va,
         zzcampaign TYPE vbkd-zzcampaign,
       END OF ty_e33_camp.
DATA lt_e33_camp TYPE HASHED TABLE OF ty_e33_camp WITH UNIQUE KEY vbeln.
DATA lo_e50_logic TYPE REF TO zcl_e50_campaign_logic.

lo_e50_logic = NEW #( ).

LOOP AT xaccit ASSIGNING FIELD-SYMBOL(<ls_e33_it>)
     WHERE ktosl = 'ERL'
       AND aubel IS NOT INITIAL.

* read each order only once
  READ TABLE lt_e33_camp INTO DATA(ls_e33_camp)
       WITH TABLE KEY vbeln = <ls_e33_it>-aubel.
  IF sy-subrc <> 0.
    CLEAR ls_e33_camp.
    ls_e33_camp-vbeln      = <ls_e33_it>-aubel.
    ls_e33_camp-zzcampaign = lo_e50_logic->get_order_campaign( <ls_e33_it>-aubel ).
    INSERT ls_e33_camp INTO TABLE lt_e33_camp.
  ENDIF.

  IF ls_e33_camp-zzcampaign IS NOT INITIAL.
    <ls_e33_it>-sgtxt = lo_e50_logic->build_fi_text( ls_e33_camp-zzcampaign ).
  ENDIF.
ENDLOOP.
