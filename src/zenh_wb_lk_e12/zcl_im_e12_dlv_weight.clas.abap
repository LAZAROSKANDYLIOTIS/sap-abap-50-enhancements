class ZCL_IM_E12_DLV_WEIGHT definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EX_LE_SHP_DELIVERY_PROC .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_E12_DLV_WEIGHT IMPLEMENTATION.


  method IF_EX_LE_SHP_DELIVERY_PROC~CHANGE_DELIVERY_HEADER.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~CHANGE_DELIVERY_ITEM.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~CHANGE_FCODE_ATTRIBUTES.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~CHANGE_FIELD_ATTRIBUTES.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~CHECK_ITEM_DELETION.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~DELIVERY_DELETION.
  endmethod.


  METHOD if_ex_le_shp_delivery_proc~delivery_final_check.

    DATA: ls_finchdel TYPE finchdel.

    " Check only real delivery items:
    " - BRGEW = 0      gross weight missing (the rule we enforce)
    " - LFIMG > 0      item has a delivery quantity (skip text items / zero-qty lines)
    " - UPDKZ <> 'D'   item is not being deleted in this save
    LOOP AT it_xlips INTO DATA(ls_xlips) WHERE brgew = 0 AND updkz <> 'D' AND lfimg > 0.
      " CT_FINCHDEL-VBELN links each error to its delivery.
      " - VL01N: new delivery, no number assigned yet at final check -> VBELN is empty
      "          (only one delivery is checked, so the error belongs to it).
      " - VL02N: existing delivery -> VBELN is filled.
      " - VL10 (collective processing): several deliveries are checked in one call,
      "          so VBELN tells the framework which delivery must not be saved
      "          while the others are created normally.
      " Always take VBELN from the item that fails (ls_xlips-vbeln).
      ls_finchdel-vbeln = ls_xlips-vbeln.
      ls_finchdel-msgty = 'E'.
      ls_finchdel-msgno = '000'.
      ls_finchdel-msgid = 'ZLE_E12'.
      ls_finchdel-msgv1 = ls_xlips-vbeln.
      ls_finchdel-msgv2 = ls_xlips-posnr.

      INSERT ls_finchdel INTO TABLE ct_finchdel.
    ENDLOOP.
  ENDMETHOD.


  method IF_EX_LE_SHP_DELIVERY_PROC~DOCUMENT_NUMBER_PUBLISH.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~FILL_DELIVERY_HEADER.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~FILL_DELIVERY_ITEM.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~INITIALIZE_DELIVERY.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~ITEM_DELETION.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~PUBLISH_DELIVERY_ITEM.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~READ_DELIVERY.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~SAVE_AND_PUBLISH_BEFORE_OUTPUT.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~SAVE_AND_PUBLISH_DOCUMENT.
  endmethod.


  method IF_EX_LE_SHP_DELIVERY_PROC~SAVE_DOCUMENT_PREPARE.
  endmethod.
ENDCLASS.
