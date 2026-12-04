FUNCTION z_e19_bte_00001120.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_BKDF) TYPE  BKDF OPTIONAL
*"  TABLES
*"      T_BKPF STRUCTURE  BKPF
*"      T_BSEG STRUCTURE  BSEG
*"      T_BKPFSUB STRUCTURE  BKPF_SUBST
*"      T_BSEGSUB STRUCTURE  BSEG_SUBST
*"      T_BSEC STRUCTURE  BSEC OPTIONAL
*"  CHANGING
*"     REFERENCE(I_BKDFSUB) TYPE  BKDF_SUBST OPTIONAL
*"----------------------------------------------------------------------


* ENH_19 - BTE 00001120: copy BKPF-XBLNR into XREF1 of every line
* Only T_BSEGSUB / T_BKPFSUB are read back by SAP (T_BSEG is read-only).
* Company code / doc type hardcoded for the exercise (real project: TVARVC)
  READ TABLE t_bkpf INTO DATA(ls_bkpf) INDEX 1.

  IF sy-subrc = 0
     AND ls_bkpf-bukrs = 'MRFL'
     AND ls_bkpf-blart = 'SA'
     AND ls_bkpf-xblnr IS NOT INITIAL.

    LOOP AT t_bsegsub ASSIGNING FIELD-SYMBOL(<ls_bsegsub>).
      <ls_bsegsub>-xref1 = ls_bkpf-xblnr.
    ENDLOOP.

  ENDIF.
ENDFUNCTION.
