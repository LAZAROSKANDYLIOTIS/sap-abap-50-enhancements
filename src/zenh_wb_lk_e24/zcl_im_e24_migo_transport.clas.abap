CLASS zcl_im_e24_migo_transport DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

*----------------------------------------------------------------------*
* ENH_24 - MIGO header tab "Transport" (carrier, truck plate) for goods
* receipt against PO; truck plate mandatory; stored per material document
* in ZE24_GR_TRANSP; read-only in display.
* Scope limited to plant MRF1 (shared system; real project: TVARVC).
*----------------------------------------------------------------------*
  PUBLIC SECTION.
    INTERFACES if_badi_interface.
    INTERFACES if_ex_mb_migo_badi.

  PROTECTED SECTION.

  PRIVATE SECTION.
    CONSTANTS: gc_class_id TYPE migo_class_id VALUE 'ZE24_MIGO_TRANSPORT',
               gc_werks    TYPE werks_d       VALUE 'MRF1'.

    DATA: gs_head     TYPE ze24_s_migo_head,  " values of the current document
          gv_action   TYPE goaction,          " A01 GR, A03 cancel, A04 display
          gv_refdoc   TYPE refdoc,            " R01 purchase order
          gv_relevant TYPE abap_bool.         " document has a line in plant MRF1

    METHODS is_gr_for_po
      RETURNING VALUE(rv_yes) TYPE abap_bool.
ENDCLASS.



CLASS ZCL_IM_E24_MIGO_TRANSPORT IMPLEMENTATION.


  METHOD if_ex_mb_migo_badi~check_header.
*   Truck plate mandatory for GR against PO (plant in scope).
*   An E message in ET_BAPIRET2 prevents posting.
    CHECK is_gr_for_po( ) = abap_true.
    IF gs_head-truck_plate IS INITIAL.
      APPEND VALUE #( type   = 'E'
                      id     = 'ZMM_E24'
                      number = '000' ) TO et_bapiret2.
    ENDIF.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~check_item.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~hold_data_delete.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~hold_data_load.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~hold_data_save.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~init.
    APPEND gc_class_id TO ct_init.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~line_delete.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~line_modify.
*   Only used to know whether the document concerns the plant in scope
    IF cs_goitem-werks = gc_werks.
      gv_relevant = abap_true.
    ENDIF.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~maa_line_id_adjust.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~mode_set.
    gv_action = i_action.
    gv_refdoc = i_refdoc.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pai_detail.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pai_header.
*   Take the values typed on the header tab
    CHECK gv_action <> 'A04'.
    CALL FUNCTION 'Z_E24_POP'
      IMPORTING
        es_data = gs_head.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pbo_detail.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pbo_header.
*   Header tab "Transport" for GR against PO and in display
    DATA lv_display TYPE abap_bool.

    CHECK i_class_id = gc_class_id.               " obligatory
    CHECK is_gr_for_po( ) = abap_true OR gv_action = 'A04'.

    e_cprog   = 'SAPLZE24_MIGO_GUI'.
    e_dynnr   = '0100'.
    e_heading = 'Transport'.

    lv_display = xsdbool( gv_action = 'A04' ).
    CALL FUNCTION 'Z_E24_PUSH'
      EXPORTING
        is_data    = gs_head
        iv_display = lv_display.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~post_document.
*   One row per material document. Cancellation (A03): nothing is done,
*   the row of the original GR stays (the truck really delivered).
*   No COMMIT here (MIGO commits).
    CHECK is_gr_for_po( ) = abap_true.
    DATA(ls_db) = VALUE ze24_gr_transp( mblnr       = is_mkpf-mblnr
                                        mjahr       = is_mkpf-mjahr
                                        carrier     = gs_head-carrier
                                        truck_plate = gs_head-truck_plate
                                        ernam       = sy-uname
                                        erdat       = sy-datum ).
    INSERT ze24_gr_transp FROM @ls_db.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~propose_serialnumbers.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~publish_material_item.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~reset.
    CLEAR: gs_head, gv_action, gv_refdoc, gv_relevant.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~status_and_header.
*   Display of a posted document: read the stored transport data
    CHECK gv_action = 'A04' AND is_gohead-mblnr IS NOT INITIAL.
    SELECT SINGLE carrier, truck_plate FROM ze24_gr_transp
      WHERE mblnr = @is_gohead-mblnr
        AND mjahr = @is_gohead-mjahr
      INTO CORRESPONDING FIELDS OF @gs_head.
  ENDMETHOD.


  METHOD is_gr_for_po.
*   Goods receipt against a purchase order, for the plant in scope
    rv_yes = xsdbool( gv_action = 'A01' AND gv_refdoc = 'R01'
                      AND gv_relevant = abap_true ).
  ENDMETHOD.
ENDCLASS.
