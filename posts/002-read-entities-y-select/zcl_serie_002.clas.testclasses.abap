"* La vista y la tabla se sustituyen por dobles: no se graba nada
CLASS ltcl_002 DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    CLASS-DATA doble TYPE REF TO if_cds_test_environment.
    CLASS-METHODS class_setup.
    CLASS-METHODS class_teardown.
    METHODS setup.
    METHODS teardown.
    METHODS datos_de_la_lamina FOR TESTING.
    METHODS update_read_nuevo_select_viejo FOR TESTING.
    METHODS rollback_no_deja_nada FOR TESTING.
    METHODS cita_que_no_existe FOR TESTING.
ENDCLASS.

CLASS ltcl_002 IMPLEMENTATION.
  METHOD class_setup.
    doble = cl_cds_test_environment=>create( i_for_entity = 'ZR_SERIE_002' ).
    doble->enable_double_redirection( ).
  ENDMETHOD.
  METHOD class_teardown.
    doble->destroy( ).
  ENDMETHOD.
  METHOD setup.
    doble->clear_doubles( ).
  ENDMETHOD.
  METHOD teardown.
    ROLLBACK ENTITIES.
  ENDMETHOD.

  METHOD datos_de_la_lamina.
    cl_abap_unit_assert=>assert_equals( act = zcl_serie_002=>crear_y_mirar( ) exp = `READ 1, SELECT 0, tras el COMMIT 1` ).
  ENDMETHOD.

  METHOD update_read_nuevo_select_viejo.
    zcl_serie_002=>crear_y_mirar( ).
    MODIFY ENTITIES OF zr_serie_002 ENTITY Cita
      UPDATE FIELDS ( Sala ) WITH VALUE #( ( Id = 'C1' Sala = 'S-02' ) ).
    READ ENTITIES OF zr_serie_002 ENTITY Cita
      FIELDS ( Sala ) WITH VALUE #( ( Id = 'C1' ) ) RESULT DATA(leidas).
    SELECT SINGLE Sala FROM zr_serie_002 WHERE Id = 'C1' INTO @DATA(sala).
    cl_abap_unit_assert=>assert_equals( act = |{ leidas[ 1 ]-Sala } { sala }| exp = `S-02 S-01` ).
  ENDMETHOD.

  METHOD rollback_no_deja_nada.
    MODIFY ENTITIES OF zr_serie_002 ENTITY Cita
      CREATE FIELDS ( Id Sala ) WITH VALUE #( ( %cid = 'C' Id = 'C1' Sala = 'S-01' ) ).
    ROLLBACK ENTITIES.
    READ ENTITIES OF zr_serie_002 ENTITY Cita
      FIELDS ( Sala ) WITH VALUE #( ( Id = 'C1' ) ) RESULT DATA(leidas).
    SELECT COUNT(*) FROM zr_serie_002 INTO @DATA(filas).
    cl_abap_unit_assert=>assert_equals( act = |{ lines( leidas ) } { filas }| exp = `0 0` ).
  ENDMETHOD.

  METHOD cita_que_no_existe.
    READ ENTITIES OF zr_serie_002 ENTITY Cita
      FIELDS ( Sala ) WITH VALUE #( ( Id = 'NADA' ) ) RESULT DATA(leidas) FAILED DATA(fallo).
    cl_abap_unit_assert=>assert_initial( leidas ).
    cl_abap_unit_assert=>assert_equals( act = fallo-cita[ 1 ]-%fail-cause exp = if_abap_behv=>cause-not_found ).
  ENDMETHOD.
ENDCLASS.
