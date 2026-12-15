class ZCL_E45_ME2N_PROJECT definition
  public
  final
  create public .

*"* public components of class CL_EXM_IM_ME_CHANGE_OUTTAB_CUS
*"* do not include other source files here!!!
public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EX_ME_CHANGE_OUTTAB_CUS .
protected section.
*"* protected components of class CL_EXM_IM_ME_CHANGE_OUTTAB_CUS
*"* do not include other source files here!!!
private section.
*"* private components of class CL_EXM_IM_ME_CHANGE_OUTTAB_CUS
*"* do not include other source files here!!!
ENDCLASS.



CLASS ZCL_E45_ME2N_PROJECT IMPLEMENTATION.


METHOD if_ex_me_change_outtab_cus~fill_outtab.

*   ENH_45 - project code (ENH_21) as extra column in ME2N/ME2L/ME2M
  TYPES: BEGIN OF ty_key,
           ebeln TYPE ebeln,
           ebelp TYPE ebelp,
         END OF ty_key,
         BEGIN OF ty_prj,
           ebeln          TYPE ebeln,
           ebelp          TYPE ebelp,
           zzproject_code TYPE ze21_project_code,
         END OF ty_prj.

  DATA: lt_keys TYPE STANDARD TABLE OF ty_key,
        lt_prj  TYPE HASHED TABLE OF ty_prj WITH UNIQUE KEY ebeln ebelp.

  FIELD-SYMBOLS: <ls_line>  TYPE any,
                 <lv_ebeln> TYPE ebeln,
                 <lv_ebelp> TYPE ebelp,
                 <lv_prj>   TYPE ze21_project_code.

*   only the list structure that got the new field
  CHECK im_struct_name = 'MEREP_OUTTAB_PURCHDOC'.

*   1) collect the PO items of the list
  LOOP AT ch_outtab ASSIGNING <ls_line>.
    ASSIGN COMPONENT 'EBELN' OF STRUCTURE <ls_line> TO <lv_ebeln>.
    ASSIGN COMPONENT 'EBELP' OF STRUCTURE <ls_line> TO <lv_ebelp>.
    CHECK <lv_ebeln> IS ASSIGNED AND <lv_ebelp> IS ASSIGNED.
    APPEND VALUE #( ebeln = <lv_ebeln> ebelp = <lv_ebelp> ) TO lt_keys.
  ENDLOOP.
  CHECK lt_keys IS NOT INITIAL.

*   2) read all project codes with one SELECT
  SELECT ebeln, ebelp, zzproject_code
    FROM ekpo
    FOR ALL ENTRIES IN @lt_keys
    WHERE ebeln = @lt_keys-ebeln
      AND ebelp = @lt_keys-ebelp
    INTO TABLE @lt_prj.

*   3) fill the new column
  LOOP AT ch_outtab ASSIGNING <ls_line>.
    ASSIGN COMPONENT 'EBELN'          OF STRUCTURE <ls_line> TO <lv_ebeln>.
    ASSIGN COMPONENT 'EBELP'          OF STRUCTURE <ls_line> TO <lv_ebelp>.
    ASSIGN COMPONENT 'ZZPROJECT_CODE' OF STRUCTURE <ls_line> TO <lv_prj>.
    CHECK <lv_prj> IS ASSIGNED.
    READ TABLE lt_prj INTO DATA(ls_prj)
         WITH TABLE KEY ebeln = <lv_ebeln> ebelp = <lv_ebelp>.
    IF sy-subrc = 0.
      <lv_prj> = ls_prj-zzproject_code.
    ENDIF.
  ENDLOOP.

ENDMETHOD.
ENDCLASS.
