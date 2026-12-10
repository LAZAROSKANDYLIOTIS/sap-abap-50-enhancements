*&---------------------------------------------------------------------*
*& Include          ZXM02TOP
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* ZXM02TOP - global data of the purchase requisition customer exit (XM02)
* Shared between subscreen SAPLXM02 0111 and the exits EXIT_SAPLMEREQ_*
*----------------------------------------------------------------------*
* ENH_27 - PR item custom field "Budget code"
DATA: gs_e27_item    TYPE ci_ebandb,   " screen work area (custom fields)
      gv_e27_display TYPE abap_bool.   " X = ME53N / item not changeable
