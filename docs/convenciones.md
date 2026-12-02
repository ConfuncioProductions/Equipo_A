# Convenciones del proyecto unido — Equipo A (propuesta para un sprint posterior)
Propuesta del lead técnico, 01/12/2026 (revisada el 02/12/2026). **No es una norma vigente de la 0.1**: las 4 salas están unidas en un único juego, pero cada una conserva su propio código y sus propios nombres (decisión 008). Si el equipo decide normalizarlos, esta es la base y se anotará en docs/decisiones.md.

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

## Si se decide normalizar
Se haría sala a sala, probando cada una antes de fusionar. Los cambios de nombres irían en PR separados de los cambios de comportamiento. Sin fecha.
