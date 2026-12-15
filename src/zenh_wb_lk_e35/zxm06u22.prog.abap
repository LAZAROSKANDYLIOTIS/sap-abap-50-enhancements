*&---------------------------------------------------------------------*
*& Include          ZXM06U22
*&---------------------------------------------------------------------*

*----------------------------------------------------------------------*
* ENH_35 - requester department for the PO release strategy
*----------------------------------------------------------------------*
e_cekko = i_cekko.          "keep all standard values

* department of the first item with a requisitioner
LOOP AT it_bekpo INTO DATA(ls_e35_item) WHERE afnam IS NOT INITIAL.
  SELECT SINGLE dept FROM ze35_req_dept
    INTO @e_cekko-zzdept
    WHERE afnam = @ls_e35_item-afnam.
  EXIT.
ENDLOOP.
