# Arquitectura — Equipo A
Actualizado el 12/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento describe lo que hay hoy en el repositorio y, aparte, ideas de futuro sin compromiso. Los nombres salen del editor de GameMaker (listado de `Videojoc_DEMO_V2/Casa_EquipoA` a 12/12/2026, rama `Al_Hayy`).

## 1. El juego unido: `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp` (GameMaker 2026.0.0.16)
Es la versión 0.1 que se enseña en la demo (decisión 011). Su ejecutable de Windows es `Casa_EquipoA.exe`, en la raíz del repositorio (instalador generado con GameMaker 2026.0.0.16 el 12/12/2026; se regenera si cambia el código del juego). Sin scripts: igual que la biblioteca, la lógica está en los eventos de los objetos. Todas las salas miden 672 × 384 px y se ven ampliadas ×2.

### Salas y conexiones
| Sala | Objetos colocados (además de `obj_jugador` y de los `obj_colision` de las paredes) | Salidas |
|---|---|---|
| `Salon` (sala inicial) | `obj_control_guardado`, `Mesa_O`, `LibroA_O`, `Asiento_O`, `Taburete_O` (2), `Lampara` (2), `Planta_O` | `obj_salida_pasillo` → `Pasillo` |
| `Pasillo` | `Lampara` (2), `Planta_O`, `Taburete_O` (2) | `obj_salida_salon` → `Salon`; `obj_salida_cocina` → `Cocina`; `obj_salida_biblioteca` → `Biblioteca` |
| `Cocina` | `Fogones_O`, `Prestatges_O`, `Isla_O`, `MesaCocina_O`, `Taburete_O` (2), `Planta_O`, `Lampara` | `obj_salida_pasillo` → `Pasillo` |
| `Biblioteca` | `Estanteria` (2), `Mesa_O`, `LibroPil_O`, `LibroA_O`, `Libro_O`, `Estatua`, `Planta_O`, `Lampara` (2), `obj_puerta` | `obj_salida_pasillo` → `Pasillo`; `obj_salida_despacho` → `Despacho` (detrás de `obj_puerta`) |
| `Despacho` | `Estatua`, `Estanteria` (2), `Asiento_O`, `Mesa_O`, `LibroA_O`, `LibroPil_O`, `Lampara` (2), `Planta_O`, `Taburete_O` | `obj_salida_biblioteca` → `Biblioteca` |

El orden de las salas en el proyecto es `Salon`, `Pasillo`, `Cocina`, `Biblioteca`, `Despacho`. El destino y el punto de aparición de cada salida están en `datafiles/mundo.json`, con la clave `Sala.objeto_de_salida` (por ejemplo `Salon.obj_salida_pasillo`).

### Objetos (26)
- **Los de la biblioteca, con sus mismos nombres:** `obj_jugador`, `obj_colision`, `obj_puerta` (hija de `obj_colision`), `obj_dialogo` y `obj_control_guardado`.
- **Salidas entre salas:** `obj_salida` (padre) y sus hijos `obj_salida_pasillo`, `obj_salida_salon`, `obj_salida_cocina`, `obj_salida_biblioteca` y `obj_salida_despacho`.
- **Muebles y objetos:** `obj_examinable` (padre) y sus hijos `Mesa_O`, `Planta_O`, `Estatua`, `Estanteria`, `Lampara`, `Asiento_O`, `Taburete_O`, `Fogones_O`, `Isla_O`, `Prestatges_O`, `MesaCocina_O`, `Libro_O`, `LibroA_O` y `LibroPil_O`.

### Cómo funciona (las reglas son las de la biblioteca)
- **Movimiento:** `obj_jugador` se mueve con las flechas a 2 px por paso. Como extras, cambia de sprite según la dirección, se anima solo al caminar, se ordena por altura (`depth = -bbox_bottom`) y se queda quieto mientras hay un cuadro de texto abierto.
- **Colisiones:** `obj_jugador` tiene un evento de colisión por cada obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`, `Estatua`, `Estanteria`, `Lampara`, `Asiento_O`, `Taburete_O`, `Fogones_O`, `Isla_O`, `Prestatges_O`, `MesaCocina_O`), con el mismo código que la biblioteca: vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y. Las paredes son `obj_colision` con el sprite `collider` (invisible) escalado.
- **Salidas:** `obj_jugador` tiene un evento de colisión con `obj_salida`: busca en `mundo.json` el destino de esa salida en la sala actual, guarda el punto de aparición y cambia de sala.
- **Examinar (prueba, no prometida):** `obj_examinable` es el padre de todos los muebles. A menos de 32 px y con E (a menos de 48 px en los libros), abre un `obj_dialogo` con el texto de `textos.json` cuya clave es `Sala.objeto` (por ejemplo `Biblioteca.Estatua`); si no hay clave, no pasa nada. Lo examinado se anota en `global.pistas`.
- **Diálogo:** `obj_dialogo` dibuja la caja según el tamaño de la GUI y se cierra con Enter o espacio.
- **Puerta (prueba con código provisional):** `obj_puerta` (biblioteca) pide el código con `get_string_async` y lo compara con `codigo_correcto`, que toma de `datafiles/mundo.json` (campo `codigo`, hoy `7315`, provisional); si es correcto se destruye y `global.puerta_abierta` pasa a verdadero. Los cuatro sellos (`Salon.LibroA_O`, `Pasillo.Planta_O`, `Cocina.Taburete_O` y `Biblioteca.Estatua`, lista `pistas` de `mundo.json`) solo alimentan el contador «Sellos» de la pantalla y no condicionan la puerta: son una prueba, no un puzle definitivo. Sus textos dan las cifras 7, 3, 1 y 5, que forman el código provisional de la puerta.
- **Guardado:** `obj_control_guardado` es persistente y vive en `Salon`. Escribe `guardado.json` (sala, posición, puerta abierta y pistas) con ESC o al cerrar el juego, y lo recupera una sola vez al arrancar. F9 lo borra. El fichero se crea en la carpeta de datos del juego y no se sube al repositorio.

### Datos (ficheros incluidos del proyecto, en `datafiles/`)
- `textos.json`: el cuadro de bienvenida, los mensajes de la puerta y el texto de cada objeto.
- `mundo.json`: las salidas entre salas (destino y punto de aparición) y la lista `pistas` que cuenta el contador «Sellos» y el campo `codigo` de la puerta (provisional, `7315`).

### Sprites (28)
- **De Iván (16):** `Suelo`, `Pared`, `Pared_COn`, `Ventana`, `Planta`, `EstatuaS`, `Antorcha`, `Libro`, `LibroA`, `LibroPil`, `Taburete`, `Asiento`, `Mesa`, `StantEsc`, `Alfombra` y `AlfombraLarga`. `Mesa`, `StantEsc` y las alfombras están compuestas con las piezas modulares de Iván, a tamaño de baldosa de 32 px.
- **Auxiliares de la sala principal (6, de Hugo):** `Jugador_Abajo`, `Jugador_Arriba`, `Jugador_Izquierda` y `Jugador_Derecha` (personaje) y `PuertaCerrada` y `PuertaAbierta` (puerta).
- **Auxiliares de la cocina (4, de Borja):** `Fogones`, `Isla`, `Prestatges` y `MesaCocina`, reescalados.
- **De la biblioteca (1):** `collider`.
- **Sin uso (1):** `Tempo`, creado en el proyecto y no usado por ningún objeto.
- **Fuente:** `FontEspMiau`, la de la biblioteca.

## 2. Proyectos de origen de cada sala
Cada sala nació en un proyecto de su responsable, con su propio código y sus propios nombres. Siguen en el repositorio como origen del juego unido y no son la demo. Los nombres de esta sección salen del editor de cada proyecto a 09/12/2026.

| Sala | Responsable | Proyecto | GameMaker | Salas del proyecto |
|---|---|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` | 2026.0.0.16 | `Biblioteca` |
| Cocina | Borja | `Borja/NIVEL-COCINA/nivell_cuina/nivell_cuina.yyp` | 2026.0.0.16 | `rm_cocina` y tres salas auxiliares de prueba (`rm_puzle1`, `rm_codi`, `rm_pista_modul`) |
| Despacho | Salva | `Salva/Nivel_Despacho/Despacho_prototipo_v2/Despacho_Prototipo_v2.yyp` | 2026.0.0.16 | `Despacho` |
| Sala principal | Hugo | `Hugo/Equipo_A/Equipo_A.yyp` | 2024.14.4.222 | `Room1`, `RoomTest` |

Antes de este juego hubo una fusión previa de los cuatro proyectos, también llamada `Videojoc_DEMO_V2`: reunía sus salas y recursos sin conexión entre ellas y con los nombres de cada uno. Fue sustituida por el juego unido (decisión 011) y queda en el historial de Git (PR #23); la carpeta `Videojoc_DEMO_V2/` contiene ahora solo `Casa_EquipoA`.

### Biblioteca (sala `Biblioteca`, sin scripts)
- **Objetos del proyecto:** `obj_jugador`, `obj_colision`, `obj_control_guardado`, `Mesa_O`, `Planta_O`, `Estatua`, `obj_puerta`, `obj_dialogo`, `Estanteria` y `Lampara`.
- **Colocado en la sala:** `obj_jugador` (personaje de prueba), `Mesa_O`, `Planta_O`, `obj_colision` (9 colliders) y `obj_control_guardado`.
- **Movimiento y colliders:** `obj_jugador` se mueve con las flechas a 2 px por paso; tiene un evento de colisión por cada obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`): vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y.
- **Guardado (decisión 010):** `obj_control_guardado` escribe `guardado.json` (sala, posición del jugador y estado de la puerta) al cerrar el juego, también al pulsar ESC (guarda y cierra), y lo lee en el evento Room Start para devolver al jugador a su posición. El fichero se crea en la carpeta de datos de la aplicación y no se sube al repositorio.
- **Creados sin colocar en la sala:** `Estatua` (con E, a menos de 32 px, abre un `obj_dialogo`), `obj_puerta` (pide un código con `get_string_async`), `obj_dialogo`, `Estanteria` y `Lampara`.

### Cocina (salas `rm_cocina`, `rm_puzle1`, `rm_codi`, `rm_pista_modul`, sin scripts)
- **Sala `rm_cocina`:** `obj_player` (flechas o WASD; choca con `obj_prop`), `obj_taula`, `obj_prestatges`, `obj_modul_vert`, `obj_isla`, `obj_fogons`, `obj_interact_teclat` y `obj_interact_caixo`.
- **Salas auxiliares de prueba:** `rm_puzle1`, `rm_codi` y `rm_pista_modul`, con sus objetos propios (`obj_puzle_manager`, `obj_codepad`, `obj_hint_window` y otros). No forman parte de lo prometido en la 0.1.
- **Datos:** nada se guarda en disco.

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

## 3. Futuro (extra, sin compromiso ni fecha)
Definir un puzle definitivo, adaptar a las reglas de la biblioteca las pruebas de la cocina y de la sala principal (decisión 013), añadir un menú principal y escribir la historia completa del despacho. El diario de pistas y nuevas salas entran en la misma categoría.

Este documento describe solo lo que hay en el repositorio; la parte 3 se reescribirá si algo de esto se llega a construir.
