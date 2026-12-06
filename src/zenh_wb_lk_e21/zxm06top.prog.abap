*----------------------------------------------------------------------*
* ZXM06TOP - global data of the purchasing customer exit (XM06)
* Shared between the subscreens SAPLXM06 0101/0111 and the exits
*----------------------------------------------------------------------*
* ENH_21 - PO custom fields: screen work areas + activity
DATA: gs_e21_ekko  TYPE ci_ekkodb,   " header custom fields (screen 0101)
      gs_e21_ekpo  TYPE ci_ekpodb,   " item custom fields (screen 0111)
      gv_e21_aktyp TYPE aktyp.       " A = display, V = change, H = create
DATA: gv_e21_ebeln TYPE ebeln,        " item currently shown on subscreen 0111
      gv_e21_ebelp TYPE ebelp.
