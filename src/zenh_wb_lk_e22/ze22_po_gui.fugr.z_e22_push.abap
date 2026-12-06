FUNCTION z_e22_push.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IS_DATA) TYPE  ZE22_S_PO_HEADER
*"----------------------------------------------------------------------
* ENH_22 - put the values into the work area bound to subscreen 0100
  ze22_s_po_header = is_data.
ENDFUNCTION.
