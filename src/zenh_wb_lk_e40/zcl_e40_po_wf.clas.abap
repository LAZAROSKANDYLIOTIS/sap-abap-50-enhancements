CLASS zcl_e40_po_wf DEFINITION
  PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_workflow.          " makes the class usable in workflow

    EVENTS changed.                  " "this PO was changed"

    DATA ebeln TYPE ebeln READ-ONLY. " PO number = object key

    METHODS constructor IMPORTING iv_ebeln TYPE ebeln.

  PRIVATE SECTION.
    DATA ms_lpor TYPE sibflpor.      " workflow object reference
ENDCLASS.



CLASS ZCL_E40_PO_WF IMPLEMENTATION.


  METHOD bi_object~default_attribute_value.
    result = REF #( ebeln ).
  ENDMETHOD.


  METHOD bi_object~execute_default_method.
  ENDMETHOD.


  METHOD bi_object~release.
  ENDMETHOD.


  METHOD bi_persistent~find_by_lpor.
    " workflow creates the object again from its key
    result = NEW zcl_e40_po_wf( CONV ebeln( lpor-instid ) ).
  ENDMETHOD.


  METHOD bi_persistent~lpor.
    result = ms_lpor.
  ENDMETHOD.


  METHOD bi_persistent~refresh.
  ENDMETHOD.


  METHOD constructor.
    ebeln           = iv_ebeln.
    ms_lpor-catid   = 'CL'.
    ms_lpor-typeid  = 'ZCL_E40_PO_WF'.
    ms_lpor-instid  = iv_ebeln.
  ENDMETHOD.
ENDCLASS.
