"! Serie "1 dia, 1 uso de ABAP" - post 1
"! Un test que falla si alguien vuelve a leer dentro del LOOP
CLASS zcl_serie_001b DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    METHODS constructor
      IMPORTING lector TYPE REF TO zif_serie_001b OPTIONAL.

    "! Una sola lectura para toda la planta
    METHODS avisos
      IMPORTING pacientes     TYPE zif_serie_001b=>tt_pacientes
      RETURNING VALUE(avisos) TYPE zif_serie_001b=>tt_alergias.

    "! El mismo resultado, con una lectura por paciente
    METHODS avisos_en_bucle
      IMPORTING pacientes     TYPE zif_serie_001b=>tt_pacientes
      RETURNING VALUE(avisos) TYPE zif_serie_001b=>tt_alergias.

    "! Ejecuta las dos formas con 50 pacientes inventados
    CLASS-METHODS demo
      RETURNING VALUE(salida) TYPE string_table.

  PRIVATE SECTION.
    DATA lector TYPE REF TO zif_serie_001b.
ENDCLASS.


CLASS zcl_serie_001b IMPLEMENTATION.
  METHOD constructor.
    me->lector = lector.
  ENDMETHOD.

  METHOD avisos.
    avisos = lector->leer( pacientes ).
  ENDMETHOD.

  METHOD avisos_en_bucle.
    LOOP AT pacientes INTO DATA(paciente).
      APPEND LINES OF lector->leer( VALUE #( ( paciente ) ) ) TO avisos.
    ENDLOOP.
  ENDMETHOD.

  METHOD demo.
    " Datos inventados: 50 pacientes. El lector local solo cuenta las llamadas.
    DATA(planta) = VALUE zif_serie_001b=>tt_pacientes( FOR i = 1 UNTIL i > 50 ( CONV #( i ) ) ).

    DATA(una) = NEW lcl_contador( ).
    DATA(en_bloque) = NEW zcl_serie_001b( una )->avisos( planta ).

    DATA(muchas) = NEW lcl_contador( ).
    DATA(en_bucle) = NEW zcl_serie_001b( muchas )->avisos_en_bucle( planta ).

    salida = VALUE #(
      ( |avisos:          { lines( en_bloque ) } avisos, { una->lecturas } lectura| )
      ( |avisos_en_bucle: { lines( en_bucle ) } avisos, { muchas->lecturas } lecturas| ) ).
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    LOOP AT demo( ) INTO DATA(linea).
      out->write( linea ).
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
