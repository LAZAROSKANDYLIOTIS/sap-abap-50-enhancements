CLASS zcl_im_e23_migo_quality DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

*----------------------------------------------------------------------*
* ENH_23 - MIGO item tab "Quality": inspection note per GR item (101),
* stored in ZE23_GR_NOTE, read-only when the document is displayed.
* Subscreen SAPLZE23_MIGO_GUI 0100, data via Z_E23_PUSH / Z_E23_POP.
*----------------------------------------------------------------------*
  PUBLIC SECTION.
    INTERFACES if_badi_interface.
    INTERFACES if_ex_mb_migo_badi.

  PROTECTED SECTION.

  PRIVATE SECTION.
    TYPES: BEGIN OF ty_note,
             line_id   TYPE mb_line_id,        " MIGO line id
             bwart     TYPE bwart,             " movement type of the line
             insp_note TYPE ze23_insp_note,    " note typed by the user
           END OF ty_note,
           tt_note TYPE SORTED TABLE OF ty_note WITH UNIQUE KEY line_id.

    CONSTANTS gc_class_id TYPE migo_class_id VALUE 'ZE23_MIGO_QUALITY'.

    DATA: gt_notes  TYPE tt_note,             " notes of all lines of the document
          gv_action TYPE goaction.            " A01 goods receipt, A04 display ...
ENDCLASS.



CLASS ZCL_IM_E23_MIGO_QUALITY IMPLEMENTATION.


  METHOD if_ex_mb_migo_badi~check_header.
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
*   Register this implementation (needed for PBO_DETAIL / PAI_DETAIL)
    APPEND gc_class_id TO ct_init.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~line_delete.
*   Deleted before posting -> no row in the Z table
    DELETE TABLE gt_notes WITH TABLE KEY line_id = i_line_id.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~line_modify.
*   Keep one row per MIGO line; for a posted document read the stored note
    DATA ls_note TYPE ty_note.

    READ TABLE gt_notes INTO ls_note WITH TABLE KEY line_id = i_line_id.
    IF sy-subrc <> 0.
      ls_note-line_id = i_line_id.
      IF cs_goitem-mblnr IS NOT INITIAL AND cs_goitem-zeile IS NOT INITIAL.
        SELECT SINGLE insp_note FROM ze23_gr_note
          INTO @ls_note-insp_note
          WHERE mblnr = @cs_goitem-mblnr
            AND mjahr = @cs_goitem-mjahr
            AND zeile = @cs_goitem-zeile.
      ENDIF.
    ENDIF.
    ls_note-bwart = cs_goitem-bwart.

    MODIFY TABLE gt_notes FROM ls_note.
    IF sy-subrc <> 0.
      INSERT ls_note INTO TABLE gt_notes.
    ENDIF.

*{ ENH_49 - project code of the PO item (ENH_21) follows the goods:
*          default for the ENH_23 field and for the item text
*          (item text is passed by MIGO to the FI lines BSX/WRX)
    IF cs_goitem-ebeln IS NOT INITIAL AND cs_goitem-ebelp IS NOT INITIAL.

      SELECT SINGLE zzproject_code FROM ekpo
        INTO @DATA(lv_e49_project)
        WHERE ebeln = @cs_goitem-ebeln
          AND ebelp = @cs_goitem-ebelp.

      IF sy-subrc = 0 AND lv_e49_project IS NOT INITIAL.

*       1) default for the ENH_23 field - only if still empty
        READ TABLE gt_notes ASSIGNING FIELD-SYMBOL(<ls_e49_note>)
             WITH KEY line_id = i_line_id.
        IF sy-subrc <> 0.
          APPEND VALUE #( line_id   = i_line_id
                          bwart     = cs_goitem-bwart
                          insp_note = lv_e49_project ) TO gt_notes.
        ELSEIF <ls_e49_note>-insp_note IS INITIAL.
          <ls_e49_note>-insp_note = lv_e49_project.
        ENDIF.

*       2) item text -> FI line items of the goods receipt
        IF cs_goitem-sgtxt IS INITIAL.
          cs_goitem-sgtxt = |PRJ { lv_e49_project }|.
        ENDIF.
      ENDIF.
    ENDIF.
*} ENH_49
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~maa_line_id_adjust.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~mode_set.
*   A01 goods receipt, A03 cancellation, A04 display, A07 goods issue ...
    gv_action = i_action.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pai_detail.
*   Take the note from the screen and store it for this line.
*   Never set E_FORCE_CHANGE = space (could overwrite other implementations)
    DATA ls_screen TYPE ze23_s_migo_item.
    FIELD-SYMBOLS <ls_note> TYPE ty_note.

    CHECK i_line_id <> 0.
    CHECK gv_action <> 'A04'.             " display: nothing to take

    READ TABLE gt_notes ASSIGNING <ls_note> WITH TABLE KEY line_id = i_line_id.
    CHECK sy-subrc = 0 AND <ls_note>-bwart = '101'.

    CALL FUNCTION 'Z_E23_POP'
      IMPORTING
        es_data = ls_screen.

    IF <ls_note>-insp_note <> ls_screen-insp_note.
      <ls_note>-insp_note = ls_screen-insp_note.
      e_force_change = abap_true.
    ENDIF.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pai_header.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pbo_detail.
*   Tab "Quality" only for goods receipt lines (101), e.g. not for 201
    DATA ls_note TYPE ty_note.
    DATA lv_display TYPE abap_bool.

    CHECK i_class_id = gc_class_id.       " obligatory (several implementations)
    CHECK i_line_id <> 0.

    READ TABLE gt_notes INTO ls_note WITH TABLE KEY line_id = i_line_id.
    CHECK sy-subrc = 0 AND ls_note-bwart = '101'.

    e_cprog   = 'SAPLZE23_MIGO_GUI'.
    e_dynnr   = '0100'.
    e_heading = 'Quality'.

    lv_display = xsdbool( gv_action = 'A04' ).
    CALL FUNCTION 'Z_E23_PUSH'
      EXPORTING
        is_data    = VALUE ze23_s_migo_item( insp_note = ls_note-insp_note )
        iv_display = lv_display.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~pbo_header.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~post_document.
*   Final material document number and items are known now.
*   MSEG-LINE_ID links each item to the MIGO line (gt_notes).
*   Written in the update task together with the material document;
*   no COMMIT here (MIGO commits).
    DATA lt_db TYPE STANDARD TABLE OF ze23_gr_note.

    CHECK gv_action = 'A01'.              " goods receipt only

    LOOP AT it_mseg INTO DATA(ls_mseg).
      READ TABLE gt_notes INTO DATA(ls_note)
           WITH TABLE KEY line_id = ls_mseg-line_id.
      CHECK sy-subrc = 0 AND ls_note-insp_note IS NOT INITIAL.

      APPEND VALUE #( mblnr     = is_mkpf-mblnr
                      mjahr     = is_mkpf-mjahr
                      zeile     = ls_mseg-zeile
                      insp_note = ls_note-insp_note
                      ernam     = sy-uname
                      erdat     = sy-datum ) TO lt_db.
    ENDLOOP.

    IF lt_db IS NOT INITIAL.
      INSERT ze23_gr_note FROM TABLE @lt_db.
    ENDIF.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~propose_serialnumbers.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~publish_material_item.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~reset.
*   New document in MIGO: forget all lines
    CLEAR: gt_notes, gv_action.
  ENDMETHOD.


  METHOD if_ex_mb_migo_badi~status_and_header.
  ENDMETHOD.
ENDCLASS.
