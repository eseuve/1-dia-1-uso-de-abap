# Post 1: un test que falla si vuelve el SELECT dentro del LOOP

Un test que cuenta cuántas veces se lee. Si alguien cambia la lectura en bloque por una lectura por paciente, los datos siguen saliendo bien, pero el test se pone en rojo.

## Qué hace cada pieza

- `zif_serie_001b.intf.abap`: la interfaz, única puerta para leer las alergias. En un programa real, el SELECT iría en una clase que la implemente.
- `zcl_serie_001b.clas.abap`: la clase que se vigila. `avisos` lee una vez para todos; `avisos_en_bucle` lee una vez por paciente.
- `zcl_serie_001b.clas.locals_imp.abap`: un lector de mentira que cuenta las llamadas. No hay tablas ni base de datos.
- `zcl_serie_001b.clas.testclasses.abap`: las pruebas. `una_sola_lectura` fabrica el doble con `cl_abap_testdouble` y espera una sola llamada.

## Cómo ejecutarlo en Eclipse (ADT)

1. Crea la interfaz y actívala.
2. Crea la clase, pega cada fichero en su pestaña (Global Class, Local Types y Test Classes) y actívala.
3. Ctrl+Shift+F10 lanza las pruebas. F9 ejecuta el ejemplo en la consola.

Para verlo en rojo: en `una_sola_lectura`, cambia `avisos` por `avisos_en_bucle`.

## Resultado

Probado en S/4HANA 2025 (ABAP Cloud) y en ABAP 7.50, con el mismo código: 2 pruebas de 2 en verde en cada uno.

| 50 pacientes | Lecturas | Avisos |
|---|---|---|
| En bloque | 1 | 25 |
| Dentro del LOOP | 50 | 25 |

## Su límite

Solo vigila lo que pasa por la interfaz. Un SELECT escrito por otro lado se le escapa.

Datos inventados.
