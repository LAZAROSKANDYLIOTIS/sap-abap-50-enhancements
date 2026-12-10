*&---------------------------------------------------------------------*
*& Include          ZXM02U03
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* ENH_27 - PAI: budget code typed on subscreen 0111 back into the
* PR item object; EX_CHANGED = X tells ME51N/ME52N the item changed
*----------------------------------------------------------------------*
DATA ls_e27_data TYPE mereq_item.

CHECK im_req_item IS BOUND.
CHECK gv_e27_display = abap_false.

ls_e27_data = im_req_item->get_data( ).
IF ls_e27_data-zzbudget_code <> gs_e27_item-zzbudget_code.
  ls_e27_data-zzbudget_code = gs_e27_item-zzbudget_code.
  im_req_item->set_data( ls_e27_data ).
  ex_changed = 'X'.
ENDIF.
