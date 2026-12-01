class ZCL_IM_E15_AC_DOC_XREF3 definition
  public
  final
  create public .

public section.

  interfaces IF_EX_AC_DOCUMENT .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IM_E15_AC_DOC_XREF3 IMPLEMENTATION.


  method IF_EX_AC_DOCUMENT~CHANGE_AFTER_CHECK.
  endmethod.


METHOD if_ex_ac_document~change_initial.

*---------------------------------------------------------------------*
* ENH_15 - copy invoice reference (XBLNR) into Reference key 3 (XREF3)
* Only for MIRO documents: AWTYP 'RMRP' = logistics invoice verification
* im_document is read-only. ex_document-item is matched to
* im_document-item by position, so one line per item, same order.
*---------------------------------------------------------------------*
  DATA ls_item_sub LIKE LINE OF ex_document-item.

  CHECK im_document-header-awtyp = 'RMRP'.

  LOOP AT im_document-item INTO DATA(ls_item).
    CLEAR ls_item_sub.
    MOVE-CORRESPONDING ls_item TO ls_item_sub.   " keep current values
    ls_item_sub-xref3 = ls_item-xblnr.
    APPEND ls_item_sub TO ex_document-item.
  ENDLOOP.
ENDMETHOD.


  method IF_EX_AC_DOCUMENT~IS_ACCTIT_RELEVANT.
  endmethod.


  method IF_EX_AC_DOCUMENT~IS_COMPRESSION_REQUIRED.
  endmethod.


  method IF_EX_AC_DOCUMENT~IS_SUPPRESSED_ACCT.
  endmethod.
ENDCLASS.
