# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: Al Hayy, Salva, Hugo, Borja e Iván.

> Los textos entre [corchetes] los decide el equipo. La tabla de abajo tiene que decir **solo lo que de verdad se ve en main**.

## Qué se promete en la 0.1
Cuatro proyectos de GameMaker independientes, uno por sala de la casa (biblioteca, cocina, despacho y sala principal). En cada uno hay un personaje de prueba con gráficos provisionales que se mueve y choca con el entorno mediante colliders. Es lo que se esperaba de este sprint. Los proyectos no se unen en un único juego ni hay ejecutable (decisión 009).

Todo lo demás (examinar objetos, diálogos, puzles, diario de pistas, guardado, unir las salas y ejecutable) son **extras a futuro**: no se prometen ni tienen fecha.

## La persona de la demo
Gabriel: aficionad@ a los juegos de puzles y misterio con pixel art. Busca un juego pequeño donde la historia se descubra resolviendo puzles. Hoy recorre la casa, sala a sala, para ver cómo se mueve uno por ella.

## El recorrido (lo que se verá en vivo)
1. Gabriel abre el proyecto de la biblioteca en GameMaker y pulsa F5: aparece el personaje de prueba.
2. Se mueve con el teclado por la sala y choca con muebles y paredes sin atravesarlos (colliders).
3. Se repite lo mismo en la cocina, el despacho y la sala principal, cada una desde su proyecto (una por minuto aproximadamente).
4. Se explica en voz alta qué es de prueba y qué queda para más adelante.

En esta versión no hay nada que guardar, así que no hay paso de «cerrar y reabrir».

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1. Moverse por las salas 2D de la casa y chocar con el entorno | ✅ hecho | En los 4 proyectos: personaje de prueba que se mueve y choca con muebles y paredes. Cada sala conserva su propio código. |
| 2. Examinar objetos de la sala y leer su texto | ⏳ pendiente | No se promete en la 0.1. Hay pruebas sueltas: objetos con diálogo en la sala principal y una ventana de pista en la cocina; en el despacho el examen solo escribe en la consola de depuración; en la biblioteca hay objetos con diálogo creados pero sin colocar en la sala. |
| 3. Resolver un puzle para avanzar a otra parte de la casa | ⏳ pendiente | No se promete en la 0.1. Hay pruebas sueltas: un primer puzle con teclado de código en la cocina y una llave con puerta en la sala principal. No hay puzle de la historia que conecte las salas. |

Gráficos provisionales y un personaje de prueba en cada sala. Además, algunas salas incluyen funciones y dinámicas de prueba (introducción, espejo, cambio de forma, estados) hechas para familiarizarse con GameMaker y adaptarlas más adelante; no se prometen. [Antes de la demo, comprobad en cada proyecto qué prototipos funcionan de verdad y cuáles se enseñan; si se enseñan, pasan a la tabla como hechos o simulados.]

## Plan B
Si falla el ordenador de la demo: segundo portátil con el repositorio clonado y GameMaker instalado. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del siguiente sprint, a confirmar por el equipo: unir las cuatro salas en un único juego, porque es lo que permite recorrer la casa de una sala a otra. Después, unificar el movimiento y los nombres entre salas, colocar los objetos ya creados e implementar el guardado de estado del juego.
