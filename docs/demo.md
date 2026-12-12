# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: Salva, Borja, Hugo, Al Hayy e Iván.

## Qué se promete en la 0.1
Un único juego de GameMaker, `Juego/Casa_EquipoA/Casa_EquipoA.yyp`, con cinco salas conectadas: salón (sala inicial), pasillo, cocina, biblioteca y despacho (decisión 011). El jugador se mueve y choca con el entorno, examina objetos y lee su texto, y resuelve un puzle: reúne cuatro sellos repartidos por las salas y escribe su código en la puerta de la biblioteca para llegar al despacho (decisión 012). La partida se guarda al salir y se recupera al volver a abrir el juego. Se entrega también como ejecutable de Windows generado desde main.

Quedan fuera y no se prometen: el puzle de cubiertos, el teclado de código y la pista de la cocina, las pruebas de la sala principal (introducción, espejo, inventario, cambio de forma) y el menú principal (decisión 013).

## La persona de la demo
Una persona aficionada a los juegos de puzles y misterio en pixel art, como Maika (25 años) y Deisy (19 años), que probaron la versión anterior, de proyectos separados, el 07/12/2026 (registro en docs/entrevistas/prueba-0.1.md y docs/entrevistas/prueba2-0.1.md). Busca un juego pequeño donde la historia se descubra resolviendo puzles. Hoy entra en la casa y llega hasta el despacho.

## El recorrido (lo que se verá en vivo)
1. Salva presenta el problema y el jugador. Al Hayy abre `Juego/Casa_EquipoA/Casa_EquipoA.yyp` en GameMaker 2026.0.0.16 y pulsa F5 (o ejecuta el .exe). Aparece el salón con un cuadro de bienvenida que explica los controles; se cierra con Enter.
2. Con las flechas, el personaje se mueve y choca con la mesa, los asientos, las plantas y las paredes sin atravesarlos.
3. En el salón se acerca a la mesa y pulsa E sobre el libro abierto: primer sello, el 7. El contador de arriba a la izquierda pasa a 1/4.
4. Sale por la puerta de arriba al pasillo. Junto a la planta de la esquina inferior izquierda pulsa E: segundo sello, el 3.
5. Entra por la puerta de arriba a la izquierda (cocina) y pulsa E junto a uno de los taburetes de abajo: tercer sello, el 1.
6. Vuelve al pasillo por la puerta de abajo y entra por la puerta de arriba a la derecha (biblioteca). Pulsa E junto a la estatua: cuarto sello, el 5.
7. En la puerta de arriba, entre las dos lámparas, pulsa E y escribe 7315: la puerta se abre. Entra en el despacho y pulsa E junto al diario abierto del escritorio: aparece el texto de cierre de la 0.1.
8. Pulsa ESC (guarda y cierra) y vuelve a ejecutar: el personaje reaparece en la misma sala y posición, el contador sigue en 4/4 y la puerta sigue abierta. F9 borra la partida y empieza otra.
9. Iván enseña el arte (los sprites son suyos) y se explica en voz alta qué es auxiliar y qué falta, con la tabla de abajo.

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1. Moverse por las salas 2D de la casa y chocar con el entorno | ✅ hecho | Cinco salas conectadas (salón → pasillo → cocina y biblioteca; biblioteca → despacho). Movimiento con flechas, 2 px por paso, y un evento de colisión por cada obstáculo, como en la biblioteca. Los sprites de salas y muebles son de Iván; el personaje y la puerta son auxiliares de Hugo y los muebles de la cocina, auxiliares de Borja. |
| 2. Examinar objetos de la sala y leer su texto | ✅ hecho | Con E a menos de 32 px de un objeto marcado con el aviso E se abre un cuadro con su texto, que sale de `datafiles/textos.json`. Tienen texto los libros, la planta del salón y la del pasillo, las estatuas, las estanterías, el asiento del salón, un taburete de la cocina, la isla y los fogones; el resto (lámparas, mesas y las demás plantas) no tiene texto. |
| 3. Resolver un puzle para avanzar a otra parte de la casa | ✅ hecho, con final simulado | Hay que examinar los cuatro objetos con sello y escribir 7315 en la puerta de la biblioteca (el código está en `datafiles/mundo.json`); si es incorrecto la puerta no abre. El despacho solo tiene un texto de cierre de la 0.1: la historia completa no existe todavía. |

También es real el guardado: `guardado.json` recoge la sala, la posición del personaje, la puerta abierta y lo examinado, y se recupera al reabrir. Es de mentira o provisional: el texto de cierre del despacho, los textos de ambientación y los sprites auxiliares (personaje, puerta y muebles de la cocina). Falta: el ejecutable de Windows, que se genera desde main con el IDE y no está subido todavía; hasta entonces la demo se hace desde GameMaker. Tampoco ha probado todavía esta versión unida alguien de fuera del equipo: las pruebas del 07/12 fueron de la versión anterior.

## Plan B
Si falla el ordenador de la demo: segundo portátil con el repositorio clonado y GameMaker 2026.0.0.16 instalado, o el ejecutable en un USB cuando esté generado. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del siguiente sprint: adaptar a las reglas de la biblioteca el puzle de cubiertos de la cocina (objetos hijos de `obj_examinable`, texto en `textos.json`) y colocarlo como segundo candado antes de la puerta del despacho (decisión 013). Antes, generar el ejecutable desde main y que una persona ajena al equipo juegue la versión unida y quede registrada en docs/entrevistas/.
