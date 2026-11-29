"Name: \FU:BAPI_FLIGHT_GETLIST\SE:END\EI
ENHANCEMENT 0 ZE09_FLIGHT_FILTER_AA.
  IF sy-uname = 'LKANDYLIOTI2'. "" Exercise only - in a real scenario keep users/condition in STVARV (TVARVC)
    DELETE flight_list[] WHERE airlineid = 'AA'.
  ENDIF.
ENDENHANCEMENT.
