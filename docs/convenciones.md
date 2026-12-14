# Convenciones — Equipo A
Actualizado el 12/12/2026.

## En vigor: el juego unido sigue las reglas de la biblioteca (decisión 011)
El juego `Videojoc_DEMO_V2/Casa_EquipoA` usa los nombres, las reglas y los métodos de la biblioteca (`Al_Hayy/Biblioteca_AH`), para que el lead técnico pueda entender y modificar a mano cualquier sala:
- **Nombres:** los de la biblioteca (`obj_jugador`, `obj_colision`, `obj_puerta`, `obj_dialogo`, `obj_control_guardado`, `Estatua`, `Mesa_O`, `Planta_O`, `Estanteria`, `Lampara`, `FontEspMiau`). Los objetos nuevos siguen su estilo: salidas `obj_salida_<destino>` y muebles con sufijo `_O`. Las salas se llaman `Salon`, `Pasillo`, `Cocina`, `Biblioteca` y `Despacho`.
- **Movimiento:** flechas, 2 px por paso, sin normalizar la diagonal.
- **Colisiones:** un evento de colisión por cada obstáculo en `obj_jugador`, con el mismo código en todos (vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y). Las paredes son `obj_colision` con el sprite `collider` escalado.
- **Interacción:** E a menos de 32 px de lo examinable. Los textos no están en el código, sino en `datafiles/textos.json`, con la clave `Sala.Objeto`.
- **Diálogo:** `obj_dialogo`, dibujado según el tamaño de la GUI; se cierra con Enter o espacio.
- **Guardado:** `guardado.json` en la carpeta de datos del juego (ESC guarda y sale; F9 lo borra), como en la biblioteca, ampliado a todas las salas. No se sube al repositorio.
- **Si cambia un nombre:** se actualiza docs/arquitectura.md en el mismo PR.

## Propuesta anterior (no está en vigor)
Propuesta del lead técnico, 01/12/2026 (revisada el 05/12/2026), con prefijos `obj_`, `spr_` y `rm_`. **No se aplicó**: al unir las salas se prefirió conservar los nombres de la biblioteca (decisión 011). Se deja como referencia.

## Nombres de recursos
Minúsculas, con guion bajo y un prefijo de tipo:

| Tipo | Prefijo | Ejemplo |
|---|---|---|
| Objeto | `obj_` | `obj_jugador` |
| Sprite | `spr_` | `spr_jugador_idle` |
| Sala | `rm_` | `rm_biblioteca` |
| Fuente | `fnt_` | `fnt_dialogo` |
| Tileset | `ts_` | `ts_suelo_piedra` |
| Script | `scr_` | `scr_guardar_partida` |
| Sonido | `snd_` | `snd_puerta` |

Lo que es **propio de una sala** añade el código de sala: `bib_` (biblioteca), `coc_` (cocina), `des_` (despacho), `pri_` (principal). Ejemplo: `obj_bib_estatua`, `spr_coc_fogones`. Así dos salas nunca chocan al importarse.

Lo **compartido** no lleva código de sala y vive solo en el proyecto común: `obj_jugador`, `obj_solido`, `obj_interactuable`, `obj_dialogo`, `obj_puerta_sala`, `obj_control`.

## Reglas de comportamiento
- **Controles:** flechas y WASD para mover; E para interactuar; Enter o espacio para cerrar un diálogo.
- **Jugador:** un único `obj_jugador` para todas las salas, 2 px por paso, con la diagonal normalizada. Los personajes de prueba (`Tester` y los de cada sala) se sustituyen por él.
- **Colisiones:** todo lo que bloquea tiene como padre `obj_solido`, y `obj_jugador` resuelve la colisión una sola vez (hoy `Tester` repite el mismo código tres veces, una por obstáculo).
- **Interacción:** lo examinable tiene como padre `obj_interactuable` y una variable `texto`. El jugador interactúa a menos de 32 px con E.
- **Diálogo:** una sola función, `mostrar_dialogo(texto)`. La caja se dibuja según el tamaño de la GUI, sin coordenadas fijas.
- **Puertas entre salas:** `obj_puerta_sala` con una variable `destino` (la sala a la que lleva).
- **Pistas:** `global.pistas` es una lista de textos sin duplicados.
- **Guardado:** `partida.ini` en la carpeta de guardado del juego, sin rutas escritas a mano.

## Si se decide unir y normalizar
Se haría en un proyecto común y sala a sala, probando cada una antes de fusionar. Los cambios de nombres irían en PR separados de los cambios de comportamiento. Sin fecha.
