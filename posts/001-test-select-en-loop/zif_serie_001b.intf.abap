"! Unica puerta a la base de datos para leer alergias
INTERFACE zif_serie_001b PUBLIC.
  TYPES: ty_paciente  TYPE n LENGTH 6,
         tt_pacientes TYPE STANDARD TABLE OF ty_paciente WITH EMPTY KEY,
         BEGIN OF ty_alergia,
           paciente  TYPE ty_paciente,
           sustancia TYPE c LENGTH 20,
         END OF ty_alergia,
         tt_alergias TYPE STANDARD TABLE OF ty_alergia WITH EMPTY KEY.

  METHODS leer
    IMPORTING pacientes       TYPE tt_pacientes
    RETURNING VALUE(alergias) TYPE tt_alergias.
ENDINTERFACE.
