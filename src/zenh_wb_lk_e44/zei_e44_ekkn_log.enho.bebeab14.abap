"Name: \PR:SAPFM06L\EX:FM06LFEK_EKKN_KONTIERUNG_01\EI
ENHANCEMENT 0 ZEI_E44_EKKN_LOG.
  " ENH_44 - log + original SAP code of section FM06LFEK_EKKN_KONTIERUNG_01
  zcl_e43_log=>write( |ENH_44 EKKN_KONTIERUNG: PO { ekkn-ebeln } item { ekkn-ebelp }| ).

  IF T160L-SOKNT NE SPACE.
    IF EKKN-MENGE NE EKPO-MENGE.
      WRITE: /  SY-VLINE,
              7 TEXT-007,
                EKKN-ZEKKN,
             28 EKKN-MENGE UNIT EKPO-MEINS,
             46 EKPO-MEINS,
             81 SY-VLINE.
    ENDIF.
    CASE EKMKZ.
      WHEN '1'.
        WRITE: /  SY-VLINE,
                7 TEXT-K01,
                  EKKN-KOSTL,
               81 SY-VLINE.
      WHEN '2'.
        WRITE: /  SY-VLINE,
                7 TEXT-K02,
                  EKKN-PS_PSP_PNR,
               81 SY-VLINE.
      WHEN '3'.
        WRITE: /  SY-VLINE,
                7 TEXT-K03,
                  EKKN-AUFNR,
               81 SY-VLINE.
      WHEN '4'.
        WRITE: /  SY-VLINE,
                7 TEXT-K04,
                  EKKN-ANLN1,
                  EKKN-ANLN2,
               81 SY-VLINE.
      WHEN '5'.
        WRITE: /  SY-VLINE,
                7 TEXT-K05,
                  EKKN-VBELN,
                  EKKN-VBELP,
               81 SY-VLINE.
      WHEN '6'.
        CLEAR HVORNR.
        IF NOT EKKN-AUFPL IS INITIAL.
          CALL FUNCTION 'READ_NETWORK_NPLNR_VORNR'
            EXPORTING
              APLZL     = EKKN-APLZL
              AUFPL     = EKKN-AUFPL
            IMPORTING
              NPLNR     = EKKN-NPLNR
              VORNR     = HVORNR
            EXCEPTIONS
              NOT_FOUND = 1.
        ENDIF.
        WRITE: /  SY-VLINE,
                7 TEXT-K06,
                  EKKN-NPLNR,
                  HVORNR,
               81 SY-VLINE.
      WHEN '7'.
        WRITE: /  SY-VLINE.
        READ TABLE T_IMKEYS WITH KEY IMKEY = EKKN-IMKEY.
        IF SY-SUBRC EQ 0.
          POSITION 7.
          CALL FUNCTION 'REMD_GET_TEXT_FOR_OBJECT'
            EXPORTING
              I_OBJNR     = T_IMKEYS-OBJNR
              TEXT_WANTED = 'X'
            IMPORTING
              E_TEXT      = L_TEXT.
          WRITE: L_TEXT.
        ENDIF.
        WRITE:   81 SY-VLINE.
    ENDCASE.
  ENDIF.
ENDENHANCEMENT.
