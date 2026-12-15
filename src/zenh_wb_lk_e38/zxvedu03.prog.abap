*&---------------------------------------------------------------------*
*& Include          ZXVEDU03
*&---------------------------------------------------------------------*
*----------------------------------------------------------------------*
* ENH_38 - customer project from segment Z1E38_CPRJ (inbound ORDERS)
*          Called for every segment of the IDoc.
*          E1EDP01  -> remember the customer item number (POSEX)
*          Z1E38_CPRJ -> check value, store POSEX + value in ABAP memory
*          The order is created later with VA01 (call transaction);
*          USEREXIT_MOVE_FIELD_TO_VBAP (ENH_25) picks the value up.
*----------------------------------------------------------------------*
TYPES: BEGIN OF ty_e38_prj,
         posex        TYPE vbap-posex,
         cust_project TYPE char10,
       END OF ty_e38_prj.
DATA: lt_e38_prj   TYPE STANDARD TABLE OF ty_e38_prj,
      ls_e38_p01   TYPE e1edp01,
      ls_e38_seg   TYPE z1e38_cprj,
      lv_e38_posex TYPE vbap-posex.

CASE segment-segnam.

  WHEN 'E1EDP01'.
*   new item: remember its customer item number
    ls_e38_p01   = segment-sdata.
    lv_e38_posex = ls_e38_p01-posex.
    EXPORT e38_posex = lv_e38_posex TO MEMORY ID 'ZE38_POSEX'.

  WHEN 'Z1E38_CPRJ'.
    ls_e38_seg = segment-sdata.

*   test 3: invalid value -> IDoc status 51
    IF ls_e38_seg-cust_project(3) <> 'PRJ'.
      MESSAGE e001(zsd_e38) WITH ls_e38_seg-cust_project RAISING user_error.
    ENDIF.

*   item this segment belongs to
    IMPORT e38_posex = lv_e38_posex FROM MEMORY ID 'ZE38_POSEX'.

*   add to the list for USEREXIT_MOVE_FIELD_TO_VBAP
    IMPORT e38_prj = lt_e38_prj FROM MEMORY ID 'ZE38_CUST_PRJ'.
    APPEND VALUE #( posex        = lv_e38_posex
                    cust_project = ls_e38_seg-cust_project ) TO lt_e38_prj.
    EXPORT e38_prj = lt_e38_prj TO MEMORY ID 'ZE38_CUST_PRJ'.

  WHEN 'E1EDK01'.
*   new IDoc: forget the values of a previous one
    FREE MEMORY ID 'ZE38_CUST_PRJ'.
    FREE MEMORY ID 'ZE38_POSEX'.
ENDCASE.
