# Arquitectura — Equipo A
Actualizado el 05/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento describe lo que hay hoy en el repositorio y, aparte, ideas de futuro sin compromiso.

## 1. Cuatro proyectos, uno por sala
Cada sala es un proyecto de GameMaker independiente, en la carpeta de su responsable, con su propio código y sus propios nombres (decisión 009). No existe un proyecto unido.

| Sala | Responsable | Proyecto | GameMaker | Salas del proyecto |
|---|---|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` | 2026.0.0.16 | `Biblioteca` |
| Cocina | Borja | `Borja/NIVEL-COCINA/nivell_cuina/nivell_cuina.yyp` | 2026.0.0.16 | `rm_cocina`, `rm_puzle1`, `rm_codi`, `rm_pista_modul` |
| Despacho | Salva | `Salva/Nivel_Despacho/Despacho_prototipo_v2/Despacho_Prototipo_v2.yyp` | 2026.0.0.16 | `Despacho` |
| Sala principal | Hugo | `Hugo/Equipo_A/Equipo_A.yyp` | 2024.14.4.222 | `Room1`, `RoomTest` |

### Biblioteca
- **Colocado en la sala:** `Tester` (personaje de prueba), `Mesa_O`, `Planta_O` y `obj_colision` (9 colliders).
- **Movimiento y colliders:** `Tester` se mueve con las flechas a 2 px por paso; tiene un evento de colisión por cada obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`): vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y.
- **Creados sin colocar en la sala:** `Estatua` (con E, a menos de 32 px, abre un `obj_dialogo`), `obj_puerta` (pide un código con `get_string_async`), `obj_dialogo`, `Estanteria` y `Lampara`.
- **Datos:** nada se guarda en disco.

### Cocina
- **Sala `rm_cocina`:** `obj_player` (se mueve con flechas o WASD y choca con `obj_prop`), `obj_taula`, `obj_prestatges`, `obj_modul_vert`, `obj_isla`, `obj_fogons`, `obj_interact_teclat` y `obj_interact_caixo`.
- **Otras salas del proyecto:** `rm_puzle1` (primer puzle, organizar cubiertos en sus huecos: `obj_puzle_manager`, `obj_cutlery`, `obj_slot_*`, `obj_bg_organitzador`, `obj_bg_silueta`), `rm_codi` (teclado de código: `obj_codepad`, `obj_codi_window`) y `rm_pista_modul` (ventana de pista: `obj_hint_window`, `obj_hint_modul`).
- **Datos:** nada se guarda en disco; el progreso del primer puzle vive en una variable global durante la partida.

### Despacho
- **Sala `Despacho`:** `obj_jugador` (movimiento con las flechas y colisión con `obj_pared` y los muebles sólidos), `obj_pared` (5), `obj_mueble_estatua`, `obj_mueble_chimenea`, `estanteria`, `obj_salida` y `obj_estado`.
- **Scripts:** `colisiones`, `interaccion` (detecta el mueble más cercano), `muebles`, `config`, `profundidad` y `estado`.
- **Interacción:** al examinar un mueble solo se escribe su nombre en la consola de depuración; la salida muestra un mensaje de que el salón está en obras. `obj_estado` y el script `estado` son una dinámica de prueba con dos estados del protagonista, hecha para familiarizarse con GameMaker y reutilizable más adelante; no forma parte de lo prometido en la 0.1.
- **En la carpeta `Salva/Nivel_Despacho/`** hay además `Despacho_Prototipo_v1` y una copia de seguridad del 03/12/2026: versiones anteriores del mismo nivel. La vigente es `Despacho_prototipo_v2`.
- Objetos de arte de Iván, creados y sin colocar: obj_ivan_*. Muebles: obj_mueble_* (en la sala están colocados estatua, chimenea y estantería).

### Sala principal
- **Salas `Room1` y `RoomTest`:** `obj_player`, `obj_camera`, `obj_pared_colision`, `obj_pared_superior_colision`, `obj_mesa_salon`, `obj_sofa_*`, velas, `obj_nota1`, `obj_llave`, `obj_puerta` y `obj_espejo`; `obj_puerta` cambia entre `Room1` y `RoomTest`.
- **Scripts y diálogos:** `scr_dialogo`, `obj_dialogo`, inventario y una introducción de despertar.
- **Funciones y dinámicas de prueba:** `obj_player_humano`, `obj_espejo`, la introducción de despertar y el cambio de forma `global.forma_activa` son pruebas para familiarizarse con el entorno de GameMaker, que podrán adaptarse y aplicarse en otras partes del juego más adelante. No forman parte de lo prometido en la 0.1.
- **Datos:** nada se guarda en disco.

*(Los nombres de esta página salen de los proyectos del repositorio a 05/12/2026; si alguien los renombra, se actualiza aquí.)*

## 2. Futuro (extra, sin compromiso ni fecha)
Unir las cuatro salas en un único juego con ejecutable de Windows, y normalizar nombres y movimiento con la propuesta de docs/convenciones.md. Los puzles de la historia, el diario de pistas y el guardado entran en la misma categoría.

Este documento describe solo lo que hay en el repositorio; la parte 2 se reescribirá si algo de esto se llega a construir.
