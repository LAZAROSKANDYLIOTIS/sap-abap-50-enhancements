class ZCL_IM_E22_PO_GUI_HEADER definition
  public
  final
  create public .

public section.

  interfaces IF_EX_ME_GUI_PO_CUST .
protected section.
private section.

  constants GC_SUBSCREEN type MEPO_NAME value 'ZE22_HEADER' ##NO_TEXT.
  data GS_DATA_PBO type ZE22_S_PO_HEADER .
ENDCLASS.



CLASS ZCL_IM_E22_PO_GUI_HEADER IMPLEMENTATION.


  method IF_EX_ME_GUI_PO_CUST~EXECUTE.
  endmethod.


METHOD if_ex_me_gui_po_cust~map_dynpro_fields.
* ENH_22 - map screen field to a customer metafield (ME23N locks it)
  FIELD-SYMBOLS <ls_map> LIKE LINE OF ch_mapping.
  LOOP AT ch_mapping ASSIGNING <ls_map>.
    CASE <ls_map>-fieldname.
      WHEN 'ZZCONTRACT_REF'.
       <ls_map>-metafield = mmmfd_cust_07.
    ENDCASE.
  ENDLOOP.
ENDMETHOD.


METHOD if_ex_me_gui_po_cust~subscribe.
* ENH_22 - register own tab on the PO header
  DATA ls_subscriber LIKE LINE OF re_subscribers.

  CHECK im_application = 'PO'.
  CHECK im_element     = 'HEADER'.

  ls_subscriber-name        = gc_subscreen.
  ls_subscriber-program     = 'SAPLZE22_PO_GUI'.
  ls_subscriber-dynpro      = '0100'.
  ls_subscriber-struct_name = 'ZE22_S_PO_HEADER'.
  ls_subscriber-label       = 'Contract data'.
  ls_subscriber-position    = 10.
  ls_subscriber-height      = 5.
  APPEND ls_subscriber TO re_subscribers.
ENDMETHOD.


METHOD if_ex_me_gui_po_cust~transport_from_dynp.
* ENH_22 - read what the user typed; tell ME21N if something changed
  DATA ls_data_pai TYPE ze22_s_po_header.

  CHECK im_name = gc_subscreen.
  CALL FUNCTION 'Z_E22_POP'
    IMPORTING
      es_data = ls_data_pai.

  IF ls_data_pai <> gs_data_pbo.
    gs_data_pbo = ls_data_pai.
    re_changed  = mmpur_yes.
  ENDIF.
ENDMETHOD.


METHOD if_ex_me_gui_po_cust~transport_from_model.
* ENH_22 - read the custom field from the PO header object
  DATA: lo_header TYPE REF TO if_purchase_order_mm,
        ls_header TYPE mepoheader.

  CHECK im_name = gc_subscreen.
  lo_header ?= im_model.
  ls_header = lo_header->get_data( ).
  gs_data_pbo-zzcontract_ref = ls_header-zzcontract_ref.
ENDMETHOD.


METHOD if_ex_me_gui_po_cust~transport_to_dynp.
* ENH_22 - push the values to subscreen 0100
  CHECK im_name = gc_subscreen.
  CALL FUNCTION 'Z_E22_PUSH'
    EXPORTING
      is_data = gs_data_pbo.
ENDMETHOD.


METHOD if_ex_me_gui_po_cust~transport_to_model.
* ENH_22 - write the new value into the PO header object
  DATA: lo_header TYPE REF TO if_purchase_order_mm,
        ls_header TYPE mepoheader.

  CHECK im_name = gc_subscreen.
  lo_header ?= im_model.
  ls_header = lo_header->get_data( ).
  ls_header-zzcontract_ref = gs_data_pbo-zzcontract_ref.
  lo_header->set_data( ls_header ).
ENDMETHOD.
ENDCLASS.
