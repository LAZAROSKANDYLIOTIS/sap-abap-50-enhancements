CLASS lcl_zei_e43_method_log DEFINITION DEFERRED.
CLASS cl_po_header_handle_mm DEFINITION LOCAL FRIENDS lcl_zei_e43_method_log.
CLASS lcl_zei_e43_method_log DEFINITION.
  PUBLIC SECTION.
    CLASS-DATA obj TYPE REF TO lcl_zei_e43_method_log.      "#EC NEEDED
    DATA core_object TYPE REF TO cl_po_header_handle_mm .   "#EC NEEDED
 INTERFACES: IPR_ZEI_E43_METHOD_LOG, IPO_ZEI_E43_METHOD_LOG.
    METHODS:
      constructor IMPORTING core_object
                              TYPE REF TO cl_po_header_handle_mm OPTIONAL.
ENDCLASS.
CLASS lcl_zei_e43_method_log IMPLEMENTATION.
  METHOD constructor.
    me->core_object = core_object.
  ENDMETHOD.

  METHOD ipr_zei_e43_method_log~po_check.
*"------------------------------------------------------------------------*
*" Declaration of PRE-method, do not insert any comments here please!
*"
*"methods PO_CHECK
*"  importing
*"    !IM_UNCOMPLETE type MMPUR_BOOL optional
*"    !IM_UNCOMPLETETYPE type MEMORYTYPE optional
*"    !IM_INACTIVE_DOC type ABAP_BOOL optional
*"  preferred parameter IM_UNCOMPLETE
*"  exceptions
*"    CANCELLED.
*"------------------------------------------------------------------------*

    zcl_e43_log=>write(
      |PRE  CL_PO_HEADER_HANDLE_MM->PO_CHECK: | &&
      |UNCOMPLETE = { im_uncomplete }, | &&
      |UNCOMPLETETYPE = { im_uncompletetype }, | &&
      |INACTIVE_DOC = { im_inactive_doc }| ).

  ENDMETHOD.
  METHOD ipo_zei_e43_method_log~po_check.
*"------------------------------------------------------------------------*
*" Declaration of POST-method, do not insert any comments here please!
*"
*"methods PO_CHECK
*"  importing
*"    !IM_UNCOMPLETE type MMPUR_BOOL optional
*"    !IM_UNCOMPLETETYPE type MEMORYTYPE optional
*"    !IM_INACTIVE_DOC type ABAP_BOOL
*"  changing
*"    value(RET_SEVERITY) type I
*"  exceptions
*"    CANCELLED . "#EC CI_VALPAR
*"------------------------------------------------------------------------*
    zcl_e43_log=>write(
      |POST CL_PO_HEADER_HANDLE_MM->PO_CHECK: | &&
      |PO = { core_object->po_number }, | &&
      |SEVERITY = { ret_severity }| ).
  ENDMETHOD.
ENDCLASS.
