# Arquitectura — Equipo A
Actualizado el 09/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento describe lo que hay hoy en el repositorio y, aparte, ideas de futuro sin compromiso. Los nombres salen del editor de GameMaker (listado de cada proyecto a 09/12/2026).

## 1. Cuatro proyectos, uno por sala
Cada sala es un proyecto de GameMaker independiente, en la carpeta de su responsable, con su propio código y sus propios nombres (decisión 009). No existe un proyecto unido.

| Sala | Responsable | Proyecto | GameMaker | Salas del proyecto |
|---|---|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` | 2026.0.0.16 | `Biblioteca` |
| Cocina | Borja | `Borja/NIVEL-COCINA/nivell_cuina/nivell_cuina.yyp` | 2026.0.0.16 | `rm_cocina`, `rm_puzle1`, `rm_codi`, `rm_pista_modul` |
| Despacho | Salva | `Salva/Nivel_Despacho/Despacho_prototipo_v2/Despacho_Prototipo_v2.yyp` | 2026.0.0.16 | `Despacho` |
| Sala principal | Hugo | `Hugo/Equipo_A/Equipo_A.yyp` | 2024.14.4.222 | `Room1`, `RoomTest` |

### Biblioteca (sala `Biblioteca`, sin scripts)
- **Objetos del proyecto:** `obj_jugador`, `obj_colision`, `obj_control_guardado`, `Mesa_O`, `Planta_O`, `Estatua`, `obj_puerta`, `obj_dialogo`, `Estanteria` y `Lampara`.
- **Colocado en la sala:** `obj_jugador` (personaje de prueba), `Mesa_O`, `Planta_O`, `obj_colision` (9 colliders) y `obj_control_guardado`.
- **Movimiento y colliders:** `obj_jugador` se mueve con las flechas a 2 px por paso; tiene un evento de colisión por cada obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`): vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y.
- **Guardado (decisión 010):** `obj_control_guardado` escribe `guardado.json` (sala, posición del jugador y estado de la puerta) al cerrar el juego, también al pulsar ESC (guarda y cierra), y lo lee en el evento Room Start para devolver al jugador a su posición. El fichero se crea en la carpeta de datos de la aplicación y no se sube al repositorio.
- **Creados sin colocar en la sala:** `Estatua` (con E, a menos de 32 px, abre un `obj_dialogo`), `obj_puerta` (pide un código con `get_string_async`), `obj_dialogo`, `Estanteria` y `Lampara`.

### Cocina (salas `rm_cocina`, `rm_puzle1`, `rm_codi`, `rm_pista_modul`, sin scripts)
- **Sala `rm_cocina`:** `obj_player` (flechas o WASD; choca con `obj_prop`), `obj_taula`, `obj_prestatges`, `obj_modul_vert`, `obj_isla`, `obj_fogons`, `obj_interact_teclat` y `obj_interact_caixo`.
- **Sala `rm_puzle1`** (primer puzle, organizar cubiertos en sus huecos): `obj_puzle_manager`, `obj_cutlery`, `obj_bg_organitzador`, `obj_bg_silueta`, `obj_prop`, los cubiertos `obj_cutl_*` (14) y sus huecos `obj_slot_*` (14).
- **Sala `rm_codi`:** `obj_codepad` y `obj_codi_window` (teclado de código).
- **Sala `rm_pista_modul`:** `obj_hint_window` y `obj_hint_modul` (ventana de pista).
- **Datos:** nada se guarda en disco; el progreso del primer puzle vive en la variable global `global.puzle1_done` durante la partida.

### Despacho (sala `Despacho`)
- **Scripts:** `colisiones`, `interaccion` (detecta el mueble más cercano), `muebles`, `config`, `profundidad` y `estado`.
- **Colocado en la sala:** `obj_jugador` (flechas; colisión con `obj_pared` y los muebles sólidos), `obj_pared` (5), `obj_mueble_estatua`, `obj_mueble_chimenea`, `estanteria`, `obj_salida` y `obj_estado`.
- **Objetos del proyecto:** además de los anteriores, `obj_mueble` y los muebles `obj_mueble_*` (alfombra, cofre, consola, cuadros, escritorio, globo, libros, librería, mesita, pila de libros, planta, reloj, retrato, taburete, velas, ventana, sólido) y los objetos de arte de Iván `obj_ivan_*` (alfombra, asiento, cortinas, estatua, librería, libros, mesa, paredes de piedra, planta, suelo de madera, taburete, velas, ventana). Los que no se han citado como colocados están creados y sin colocar.
- **Interacción:** al examinar un mueble solo se escribe su nombre en la consola de depuración; `obj_salida` muestra un mensaje de que el salón está en obras. `obj_estado` y el script `estado` son una dinámica de prueba con dos estados del protagonista, hecha para familiarizarse con GameMaker y reutilizable más adelante; no forma parte de lo prometido en la 0.1.
- **Datos:** nada se guarda en disco.
- En `Salva/Nivel_Despacho/` hay además `Despacho_Prototipo_v1` y una copia de seguridad del 03/12/2026: versiones anteriores del mismo nivel. La vigente es `Despacho_prototipo_v2`.

### Sala principal (salas `Room1` y `RoomTest`)
- **Objetos del proyecto:** `obj_player`, `obj_player_humano`, `obj_camera`, `obj_solido`, `obj_pared_colision`, `obj_pared_superior_colision`, `obj_mesa_salon`, `obj_sofa_down`, `obj_sofa_up`, `obj_sofa_ver`, `obj_vela_grande`, `obj_vela_pequena`, `obj_libr_fant`, `obj_nota1`, `obj_llave`, `obj_puerta`, `obj_espejo` y `obj_dialogo`.
- **Script:** `scr_dialogo`. `obj_puerta` cambia entre `Room1` y `RoomTest`.
- **Funciones y dinámicas de prueba:** `obj_player_humano`, `obj_espejo`, la introducción de despertar, el inventario y el cambio de forma `global.forma_activa` son pruebas para familiarizarse con el entorno de GameMaker, que podrán adaptarse y aplicarse en otras partes del juego más adelante. No forman parte de lo prometido en la 0.1.
- **Datos:** nada se guarda en disco.

*(Si alguien renombra un objeto o sala, se actualiza esta página en el mismo PR.)*

## 2. Futuro (extra, sin compromiso ni fecha)
Unir las cuatro salas en un único juego con ejecutable de Windows, y normalizar nombres y movimiento con la propuesta de docs/convenciones.md. Los puzles de la historia, el diario de pistas y extender el guardado a las demás salas entran en la misma categoría.

Este documento describe solo lo que hay en el repositorio; la parte 2 se reescribirá si algo de esto se llega a construir.
