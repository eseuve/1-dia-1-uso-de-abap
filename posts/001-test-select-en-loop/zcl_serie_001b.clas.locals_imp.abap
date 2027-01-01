*"* Lector de mentira: una alergia por paciente par y un contador
CLASS lcl_contador DEFINITION FINAL.
  PUBLIC SECTION.
    INTERFACES zif_serie_001b.
    DATA lecturas TYPE i READ-ONLY.
ENDCLASS.

CLASS lcl_contador IMPLEMENTATION.
  METHOD zif_serie_001b~leer.
    lecturas = lecturas + 1.
    LOOP AT pacientes INTO DATA(p).
      IF CONV i( p ) MOD 2 = 0.
        APPEND VALUE #( paciente = p sustancia = 'PENICILINA' ) TO alergias.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
