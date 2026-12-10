FUNCTION z_e28_show_tr_history.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IV_OBJ_NAME) TYPE  TROBJ_NAME
*"----------------------------------------------------------------------

*"----------------------------------------------------------------------
*" ENH_28 - Popup ALV with all transport requests containing a program
*"----------------------------------------------------------------------
  TYPES: BEGIN OF ty_tr,
           trkorr     TYPE e070-trkorr,
           as4user    TYPE e070-as4user,
           as4date    TYPE e070-as4date,
           as4time    TYPE e070-as4time,
           trstatus   TYPE e070-trstatus,
           trfunction TYPE e070-trfunction,
           as4text    TYPE e07t-as4text,
         END OF ty_tr.

  DATA lt_tr TYPE STANDARD TABLE OF ty_tr.

  IF iv_obj_name IS INITIAL.
    MESSAGE 'Open a program first' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.

* Tasks and requests that contain the program (object or include level)
  SELECT DISTINCT h~trkorr, h~as4user, h~as4date, h~as4time,
                  h~trstatus, h~trfunction, t~as4text
    FROM e071 AS o
    INNER JOIN e070 AS h ON h~trkorr = o~trkorr
    LEFT OUTER JOIN e07t AS t ON t~trkorr = h~trkorr
                             AND t~langu  = @sy-langu
    WHERE o~pgmid    = 'R3TR'
      AND o~object   = 'PROG'
      AND o~obj_name = @iv_obj_name
    ORDER BY h~as4date DESCENDING, h~as4time DESCENDING
    INTO TABLE @lt_tr.

  IF lt_tr IS INITIAL.
    MESSAGE 'No transport requests found' TYPE 'S'.
    RETURN.
  ENDIF.

  TRY.
      cl_salv_table=>factory( IMPORTING r_salv_table = DATA(lo_alv)
                              CHANGING  t_table      = lt_tr ).
      lo_alv->get_functions( )->set_all( abap_true ).
      lo_alv->get_columns( )->set_optimize( abap_true ).
      lo_alv->get_display_settings( )->set_list_header(
        |Transport history of { iv_obj_name }| ).
      lo_alv->set_screen_popup( start_column = 5  end_column = 140
                                start_line   = 3  end_line   = 20 ).
      lo_alv->display( ).
    CATCH cx_salv_msg.
      MESSAGE 'List cannot be displayed' TYPE 'S' DISPLAY LIKE 'E'.
  ENDTRY.

ENDFUNCTION.
