# Post 2: READ ENTITIES y SELECT antes del COMMIT

Creas una cita con EML y, antes del `COMMIT ENTITIES`, la buscas de dos maneras. `READ ENTITIES` mira en el buffer de RAP y la encuentra. El `SELECT` va a la base de datos, donde todavía no hay nada.

## Qué hace cada pieza

- `zserie_002.tabl.astabl`: la tabla de citas, con un identificador y una sala.
- `zr_serie_002.ddls.asddls`: la vista CDS raíz.
- `zr_serie_002.bdef.asbdef`: el comportamiento RAP, managed.
- `zbp_r_serie_002.clas.abap` y `zbp_r_serie_002.clas.locals_imp.abap`: la clase de comportamiento. No comprueba permisos: es un ejemplo.
- `zcl_serie_002.clas.abap`: el código de la lámina, en `crear_y_mirar`.
- `zcl_serie_002.clas.testclasses.abap`: las pruebas. Usan dobles, así que no graban nada en la tabla.

## Cómo ejecutarlo en Eclipse (ADT)

1. Crea y activa la tabla y la vista.
2. Crea el comportamiento y su clase, pega cada fichero en su pestaña (Global Class y Local Types) y activa los dos juntos.
3. Crea `zcl_serie_002`, pega cada fichero en su pestaña (Global Class y Test Classes) y actívala.
4. Ctrl+Shift+F10 lanza las pruebas. F9 ejecuta el ejemplo en la consola: graba la cita C1 en `zserie_002` y la borra al acabar.

## Resultado

Probado en S/4HANA 2025 (ABAP Cloud): 4 pruebas de 4 en verde.

| Cita recién creada | Citas encontradas |
|---|---|
| READ ENTITIES, antes del COMMIT | 1 |
| SELECT, antes del COMMIT | 0 |
| SELECT, después del COMMIT | 1 |

| Cita grabada en la S-01 que pasa a la S-02, sin COMMIT | Sala |
|---|---|
| READ ENTITIES | S-02 |
| SELECT | S-01 |

## Su límite

Si la cita no está en el buffer, `READ ENTITIES` también la busca en la base de datos.

Datos inventados.
