FUNCTION-POOL ze25_so_gui.
*----------------------------------------------------------------------*
* ENH_25 - sales order item tab "Handling"
* Global data shared by subscreen 0100 and the PUSH/POP function modules
*----------------------------------------------------------------------*
* Work area bound to the screen field (same name as screen field prefix)
DATA gs_e25_item TYPE vbap.
* X = sales order displayed (VA03) -> field read-only
DATA gv_e25_display TYPE abap_bool.
