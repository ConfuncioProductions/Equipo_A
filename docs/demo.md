# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: Salva, Borja, Hugo, Al Hayy e Iván.

## Qué se promete en la 0.1
Un único juego de GameMaker, `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp`, con cinco salas conectadas: salón (sala inicial), pasillo, cocina, biblioteca y despacho (decisión 011). El personaje se mueve por las salas y choca con el entorno mediante colliders; una puerta de la biblioteca responde a un código provisional (1234) y da paso al despacho; la partida se guarda al salir y se recupera al volver a abrir el juego (decisión 012). Gráficos de Iván y, donde faltan, auxiliares. Se entrega también como ejecutable de Windows, `Casa_EquipoA.exe`, en la raíz de main.

Quedan fuera y no se prometen: un puzle definitivo (los sellos y el contador que se ven en pantalla son una prueba), examinar objetos y leer su texto, las pantallas de prueba de la cocina, las pruebas de la sala principal (introducción, espejo, inventario, cambio de forma) y el menú principal (decisión 013).

## La persona de la demo
Una persona aficionada a los juegos de puzles y misterio en pixel art, como Maika (25 años) y Deisy (19 años), que probaron la versión anterior, de proyectos separados, el 07/12/2026 (registro en docs/entrevistas/prueba-0.1.md y docs/entrevistas/prueba2-0.1.md). Busca un juego pequeño donde la historia se descubra resolviendo puzles. Hoy entra en la casa y llega hasta el despacho.

## El recorrido (lo que se verá en vivo)
1. Salva presenta el problema y el jugador. Al Hayy abre `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp` en GameMaker 2026.0.0.16 y pulsa F5 (o instala y abre `Casa_EquipoA.exe`). Aparece el salón con un cuadro de bienvenida provisional; se cierra con Enter.
2. Con las flechas, el personaje se mueve por el salón y choca con la mesa, los asientos, las plantas y las paredes sin atravesarlos.
3. Sale por la puerta de arriba al pasillo y entra por la de arriba a la izquierda (cocina): se comprueban las colisiones con la isla, los fogones y los taburetes. Vuelve al pasillo por la puerta de abajo.
4. Entra por la puerta de arriba a la derecha (biblioteca): colisiones con estanterías, mesa y estatua.
5. En la puerta de arriba, entre las dos lámparas, pulsa E y escribe 1234 (código provisional): la puerta se abre. Con otro código responde que es incorrecto. Entra en el despacho y comprueba sus colisiones.
6. Pulsa ESC (guarda y cierra) y vuelve a ejecutar: el personaje reaparece en la misma sala y posición y la puerta sigue abierta. F9 borra la partida y empieza otra.
7. Iván enseña el arte (los sprites son suyos) y se explica en voz alta qué es auxiliar y qué falta, con la tabla de abajo.

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1. Moverse por las salas 2D de la casa y chocar con el entorno | ✅ hecho | Cinco salas conectadas (salón → pasillo → cocina y biblioteca; biblioteca → despacho). Movimiento con flechas, 2 px por paso, y un evento de colisión por cada obstáculo, como en la biblioteca. Los sprites de salas y muebles son de Iván; el personaje y la puerta son auxiliares de Hugo y los muebles de la cocina, auxiliares de Borja. |
| 2. Examinar objetos de la sala y leer su texto | ⏳ pendiente | No se promete en la 0.1. Hay una prueba suelta: con E junto a algunos muebles se abre un cuadro con un texto de ambientación provisional (`datafiles/textos.json`). |
| 3. Resolver un puzle para avanzar a otra parte de la casa | ⏳ pendiente | No se promete en la 0.1. Hay una prueba suelta: la puerta de la biblioteca responde al código provisional 1234 y da paso al despacho, que solo tiene texto provisional. Los cuatro sellos y su contador son una prueba y no hay puzle definitivo. |

También es real el guardado: `guardado.json` recoge la sala, la posición del personaje, la puerta abierta y lo examinado, y se recupera al reabrir. Es de mentira o provisional: el código de la puerta, los textos, el contador de sellos y los sprites auxiliares (personaje, puerta y muebles de la cocina). Falta: un puzle definitivo y la historia. Tampoco ha probado todavía esta versión unida alguien de fuera del equipo: las pruebas del 07/12 fueron de la versión anterior.

## Plan B
Si falla el ordenador de la demo: segundo portátil con el repositorio clonado y GameMaker 2026.0.0.16 instalado, y `Casa_EquipoA.exe` en un USB para instalarlo en cualquier Windows. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del siguiente sprint: que una persona ajena al equipo juegue el ejecutable de la versión unida y quede registrada en docs/entrevistas/. Después, leer el código de la puerta de `datafiles/mundo.json` en lugar de tenerlo escrito en `obj_puerta`.
