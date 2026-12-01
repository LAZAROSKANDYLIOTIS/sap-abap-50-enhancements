"Name: \PR:RGGBR000\FO:GET_EXIT_TITLES\SE:END\EI
ENHANCEMENT 0 ZE14_RGGBR000_UE14.
* ENH_14 - register validation exit UE14
* Added after the standard copy loop, so append directly to ETAB
  exits-name  = 'UE14'.
  exits-param = c_exit_param_none.
  exits-title = 'ENH_14 XBLNR starts with INV- + 4 chars'.
  etab = exits.
  APPEND etab.

ENDENHANCEMENT.
