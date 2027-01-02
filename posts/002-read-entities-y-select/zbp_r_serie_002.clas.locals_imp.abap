CLASS lhc_cita DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Cita RESULT result.
ENDCLASS.

CLASS lhc_cita IMPLEMENTATION.
  METHOD get_global_authorizations.
    " Ejemplo con datos inventados: aqui no se comprueba ningun permiso. Ver el post 5
  ENDMETHOD.
ENDCLASS.
