# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: Salva, Borja, Hugo, Al Hayy e Iván.

## Qué se promete en la 0.1
Cuatro proyectos de GameMaker independientes, uno por sala de la casa (biblioteca, cocina, despacho y sala principal). En cada uno hay un personaje de prueba con gráficos provisionales que se mueve y choca con el entorno mediante colliders. La biblioteca, además, guarda la partida al salir (sala, posición del personaje y estado de la puerta) y la recupera al volver a abrirla (decisión 010). Los proyectos no se unen en un único juego ni hay ejecutable (decisión 009).

Todo lo demás (examinar objetos, diálogos, puzles, diario de pistas, guardado en las demás salas, unir las salas y ejecutable) son **extras a futuro**: no se prometen ni tienen fecha.

## La persona de la demo
Una persona aficionada a los juegos de puzles y misterio en pixel art, como Maika (25 años) y Deisy (19 años), que probaron la versión actual el 07/12/2026 (registro en docs/entrevistas/prueba-0.1.md y docs/entrevistas/prueba2-0.1.md). Busca un juego pequeño donde la historia se descubra resolviendo puzles. Hoy se asoma a la casa para ver cómo se mueve uno por cada sala.

## El recorrido (lo que se verá en vivo)
1. Salva presenta el problema y el jugador. Al Hayy abre el proyecto de la biblioteca en GameMaker y pulsa F5: aparece el personaje de prueba.
2. Se mueve con las flechas y choca con mesas, plantas y paredes sin atravesarlos (colliders).
3. Se pulsa ESC (guarda y cierra) y se vuelve a ejecutar: el personaje reaparece donde estaba.
4. Borja (cocina), Salva (despacho) y Hugo (sala principal) repiten el movimiento y los colliders en su proyecto (unos 30 segundos por sala).
5. Iván enseña el arte provisional y se explica en voz alta qué es de prueba y qué queda para más adelante.

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1. Moverse por las salas 2D de la casa y chocar con el entorno | ✅ hecho | En los 4 proyectos: personaje de prueba que se mueve y choca con muebles y paredes. Cada sala conserva su propio código. La biblioteca además guarda y recupera la partida. |
| 2. Examinar objetos de la sala y leer su texto | ⏳ pendiente | No se promete en la 0.1. Hay pruebas sueltas: objetos con diálogo en la sala principal y una ventana de pista en la cocina; en el despacho el examen solo escribe en la consola de depuración; en la biblioteca hay objetos con diálogo creados pero sin colocar en la sala. |
| 3. Resolver un puzle para avanzar a otra parte de la casa | ⏳ pendiente | No se promete en la 0.1. Hay pruebas sueltas: un primer puzle con teclado de código en la cocina y una llave con puerta en la sala principal. No hay puzle de la historia que conecte las salas. |

Gráficos provisionales y un personaje de prueba en cada sala. Además, algunas salas incluyen funciones y dinámicas de prueba (introducción, espejo, cambio de forma, estados) hechas para familiarizarse con GameMaker y adaptarlas más adelante; no se prometen.

## Plan B
Si falla el ordenador de la demo: segundo portátil con el repositorio clonado y GameMaker instalado. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del siguiente sprint: colocar en la sala de la biblioteca los objetos ya creados (estatua con diálogo y puerta con código), porque convierten el movimiento en el primer puzle. Después, unir las cuatro salas en un único juego y unificar movimiento y nombres entre salas.
