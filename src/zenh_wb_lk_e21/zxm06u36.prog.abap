*&---------------------------------------------------------------------*
*& Include          ZXM06U36
*&---------------------------------------------------------------------*

* ENH_21 - header custom fields to subscreen 0101 (globals in ZXM06TOP)
* I_TRTYP: H = create, V = change, A = display (fields locked in PBO)
MOVE-CORRESPONDING i_ekko TO gs_e21_ekko.
gv_e21_aktyp = i_trtyp.
