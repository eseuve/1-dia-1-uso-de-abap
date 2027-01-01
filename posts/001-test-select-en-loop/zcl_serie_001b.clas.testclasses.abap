CLASS ltcl_lecturas DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    DATA planta TYPE zif_serie_001b=>tt_pacientes.
    METHODS setup.
    METHODS una_sola_lectura FOR TESTING.
    METHODS mismos_avisos_y_lecturas FOR TESTING.
ENDCLASS.

CLASS ltcl_lecturas IMPLEMENTATION.
  METHOD setup.
    planta = VALUE #( FOR i = 1 UNTIL i > 50 ( CONV #( i ) ) ).
  ENDMETHOD.

  METHOD una_sola_lectura.
    " Para verlo en rojo: cambia avisos por avisos_en_bucle
    DATA lector TYPE REF TO zif_serie_001b.
    lector ?= cl_abap_testdouble=>create( 'ZIF_SERIE_001B' ).

    cl_abap_testdouble=>configure_call( lector
      )->ignore_all_parameters(
      )->and_expect( )->is_called_times( 1 ).
    lector->leer( VALUE #( ) ).

    NEW zcl_serie_001b( lector )->avisos( planta ).

    cl_abap_testdouble=>verify_expectations( lector ).
  ENDMETHOD.

  METHOD mismos_avisos_y_lecturas.
    DATA(una) = NEW lcl_contador( ).
    DATA(muchas) = NEW lcl_contador( ).
    DATA(a) = NEW zcl_serie_001b( una )->avisos( planta ).
    DATA(b) = NEW zcl_serie_001b( muchas )->avisos_en_bucle( planta ).
    cl_abap_unit_assert=>assert_equals( exp = a act = b ).
    cl_abap_unit_assert=>assert_equals( exp = 25 act = lines( a ) ).
    cl_abap_unit_assert=>assert_equals( exp = 1 act = una->lecturas ).
    cl_abap_unit_assert=>assert_equals( exp = 50 act = muchas->lecturas ).
  ENDMETHOD.
ENDCLASS.
