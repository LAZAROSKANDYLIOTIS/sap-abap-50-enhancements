*&---------------------------------------------------------------------*
*& Include          ZXSEUU25
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* ENH_28 - Menu Environment -> "Transport history" (+PGE)
*          called by the editor control SAPLLOCAL_EDT1
*----------------------------------------------------------------------*
DATA lv_e28_prog TYPE trobj_name.

GET PARAMETER ID 'RID' FIELD lv_e28_prog.   "program open in SE38

CALL FUNCTION 'Z_E28_SHOW_TR_HISTORY'
  EXPORTING
    iv_obj_name = lv_e28_prog.
