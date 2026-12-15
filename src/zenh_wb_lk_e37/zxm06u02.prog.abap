*&---------------------------------------------------------------------*
*& Include          ZXM06U02
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* ENH_37 - add Z1E37_PRJ (item project code) under each E1EDP01
*          The exit is called after every segment: react only when
*          the last segment added is an item (E1EDP01).
*----------------------------------------------------------------------*
DATA: ls_e37_last TYPE edidd,
      ls_e37_p01  TYPE e1edp01,
      ls_e37_prj  TYPE z1e37_prj,
      ls_e37_seg  TYPE edidd.

DATA(lv_e37_lines) = lines( int_edidd ).
CHECK lv_e37_lines > 0.

READ TABLE int_edidd INTO ls_e37_last INDEX lv_e37_lines.
CHECK ls_e37_last-segnam = 'E1EDP01'.

* item number of this E1EDP01 -> project code from the PO item
ls_e37_p01 = ls_e37_last-sdata.
READ TABLE xekpo INTO DATA(ls_e37_ekpo)
     WITH KEY ebelp = ls_e37_p01-posex.
CHECK sy-subrc = 0 AND ls_e37_ekpo-zzproject_code IS NOT INITIAL.

ls_e37_prj-project_code = ls_e37_ekpo-zzproject_code.
ls_e37_seg-segnam = 'Z1E37_PRJ'.
ls_e37_seg-sdata  = ls_e37_prj.
APPEND ls_e37_seg TO int_edidd.
