*&---------------------------------------------------------------------*
*& Include          ZXM02U01
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* ENH_27 - PBO: custom fields of the PR item to subscreen SAPLXM02 0111
* The item object (model) always holds the current values, so reading
* it on every PBO does not overwrite the user's input (cf. ENH_21).
*----------------------------------------------------------------------*
DATA ls_e27_data TYPE mereq_item.

CLEAR gs_e27_item.
CHECK im_req_item IS BOUND.

ls_e27_data = im_req_item->get_data( ).
MOVE-CORRESPONDING ls_e27_data TO gs_e27_item.

* Display mode: ME53N (exercise: by transaction code)
gv_e27_display = xsdbool( sy-tcode = 'ME53N' ).
