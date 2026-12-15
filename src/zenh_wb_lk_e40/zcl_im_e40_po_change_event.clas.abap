class ZCL_IM_E40_PO_CHANGE_EVENT definition
  public
  final
  create public .

*"* public components of class CL_EXM_IM_ME_PROCESS_PO_CUST
*"* do not include other source files here!!!
public section.
  type-pools MMMFD .

  interfaces IF_EX_ME_PROCESS_PO_CUST .
protected section.
*"* protected components of class CL_EXM_IM_ME_PROCESS_PO_CUST
*"* do not include other source files here!!!
private section.
*"* private components of class CL_EXM_IM_ME_PROCESS_PO_CUST
*"* do not include other source files here!!!
ENDCLASS.



CLASS ZCL_IM_E40_PO_CHANGE_EVENT IMPLEMENTATION.


METHOD if_ex_me_process_po_cust~check .
ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~CHECK


METHOD if_ex_me_process_po_cust~close .


ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~CLOSE


method IF_EX_ME_PROCESS_PO_CUST~FIELDSELECTION_HEADER .
endmethod.


method IF_EX_ME_PROCESS_PO_CUST~FIELDSELECTION_HEADER_REFKEYS .
endmethod.


METHOD if_ex_me_process_po_cust~fieldselection_item .



ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~FIELDSELECTION_ITEM


method IF_EX_ME_PROCESS_PO_CUST~FIELDSELECTION_ITEM_REFKEYS .
endmethod.


METHOD if_ex_me_process_po_cust~initialize .



ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~INITIALIZE


METHOD if_ex_me_process_po_cust~open .


ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~OPEN


  METHOD if_ex_me_process_po_cust~post.
*{ ENH_40 - workflow event ZCL_E40_PO_WF-CHANGED when an existing PO is saved
    CHECK im_ebeln IS NOT INITIAL.

*   existing PO? A new one is not yet in EKKO at this point
    SELECT SINGLE ebeln FROM ekko
      INTO @DATA(lv_e40_ebeln)
      WHERE ebeln = @im_ebeln.
    CHECK sy-subrc = 0.                       " create -> no event

*   raised only when the update task runs (= PO really saved)
    TRY.
        cl_swf_evt_event=>raise_in_update_task(
          im_objcateg = cl_swf_evt_event=>mc_objcateg_cl
          im_objtype  = 'ZCL_E40_PO_WF'
          im_event    = 'CHANGED'
          im_objkey   = CONV sibfinstid( im_ebeln ) ).
      CATCH cx_swf_evt_invalid_objtype cx_swf_evt_invalid_event.
*       event not raised - no impact on the PO save
    ENDTRY.
*} ENH_40

ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~POST


method IF_EX_ME_PROCESS_PO_CUST~PROCESS_ACCOUNT .
* nothing to do
endmethod.


method IF_EX_ME_PROCESS_PO_CUST~PROCESS_HEADER .
* nothing to do
endmethod.


METHOD if_ex_me_process_po_cust~process_item .


ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~PROCESS_ITEM


method IF_EX_ME_PROCESS_PO_CUST~PROCESS_SCHEDULE .
* nothing to do
endmethod.
ENDCLASS.
