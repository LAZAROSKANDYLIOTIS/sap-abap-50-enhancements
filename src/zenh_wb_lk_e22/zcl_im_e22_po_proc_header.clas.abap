class ZCL_IM_E22_PO_PROC_HEADER definition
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



CLASS ZCL_IM_E22_PO_PROC_HEADER IMPLEMENTATION.


METHOD if_ex_me_process_po_cust~check .
ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~CHECK


METHOD if_ex_me_process_po_cust~close .


ENDMETHOD.                    "IF_EX_ME_PROCESS_PO_CUST~CLOSE


METHOD if_ex_me_process_po_cust~fieldselection_header.
* ENH_22 - field status of our customer metafield on the PO header.
* Customer metafields have no field selection in customizing; without this
* they are hidden in change mode and ME21N hides the whole tab.
  FIELD-SYMBOLS <ls_fs> LIKE LINE OF ch_fieldselection.

  READ TABLE ch_fieldselection ASSIGNING <ls_fs>
       WITH TABLE KEY metafield = mmmfd_cust_07.
  IF sy-subrc <> 0.
    INSERT VALUE #( metafield = mmmfd_cust_07 ) INTO TABLE ch_fieldselection
           ASSIGNING <ls_fs>.
  ENDIF.

* '.' = optional input when the PO can be changed, '*' = display only
  IF im_header->is_changeable( ) = abap_true.
    <ls_fs>-fieldstatus = '.'.
  ELSE.
    <ls_fs>-fieldstatus = '*'.
  ENDIF.
ENDMETHOD.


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


METHOD if_ex_me_process_po_cust~post .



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
