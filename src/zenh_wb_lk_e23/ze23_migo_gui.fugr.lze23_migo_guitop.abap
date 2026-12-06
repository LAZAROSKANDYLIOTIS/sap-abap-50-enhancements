FUNCTION-POOL ze23_migo_gui.
*----------------------------------------------------------------------*
* ENH_23 - MIGO item tab "Quality"
* Global data shared by subscreen 0100 and the PUSH/POP function modules
*----------------------------------------------------------------------*
* Work area bound to the screen fields (same name as the structure)
TABLES ze23_s_migo_item.

* X = document is displayed in MIGO (A04) -> field read-only
DATA gv_e23_display TYPE abap_bool.
