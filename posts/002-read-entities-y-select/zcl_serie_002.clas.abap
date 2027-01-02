CLASS zcl_serie_002 DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    CLASS-METHODS crear_y_mirar RETURNING VALUE(r) TYPE string.
ENDCLASS.

CLASS zcl_serie_002 IMPLEMENTATION.
  METHOD crear_y_mirar.
    MODIFY ENTITIES OF zr_serie_002 ENTITY Cita
      CREATE FIELDS ( Id Sala ) WITH VALUE #(
        ( %cid = 'C' Id = 'C1' Sala = 'S-01' ) ).

    READ ENTITIES OF zr_serie_002 ENTITY Cita
      FIELDS ( Sala ) WITH VALUE #( ( Id = 'C1' ) )
      RESULT DATA(leidas).
    SELECT COUNT(*) FROM zr_serie_002
      WHERE Id = 'C1' INTO @DATA(antes).

    COMMIT ENTITIES.

    SELECT COUNT(*) FROM zr_serie_002
      WHERE Id = 'C1' INTO @DATA(despues).

    r = |READ { lines( leidas ) }, SELECT { antes }, tras el COMMIT { despues }|.
  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    " F9 solo usa la fila C1 de la tabla de la serie
    DELETE FROM zserie_002 WHERE id = 'C1'.
    COMMIT WORK.
    out->write( crear_y_mirar( ) ).
    DELETE FROM zserie_002 WHERE id = 'C1'.
    COMMIT WORK.
  ENDMETHOD.
ENDCLASS.
