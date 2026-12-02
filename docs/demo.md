# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: [Nombre] y [Nombre]

> Los textos entre [corchetes] los decide el equipo. La tabla de abajo tiene que decir **solo lo que de verdad se ve en main**.

## Qué se promete en la 0.1
Un único juego con las 4 salas de la casa (principal, cocina, biblioteca y despacho) unidas y accesibles desde el propio juego, también disponible como ejecutable de Windows. En ellas hay un personaje de prueba con gráficos provisionales que se mueve y choca con el entorno mediante colliders. Es lo que se esperaba de este sprint. Lo que no está colocado en las salas no cuenta como implementado.

El resto (examinar objetos, diálogos, puzles, puerta con código, diario de pistas y guardado) son **extras a futuro**: no se prometen ni tienen fecha.

## La persona de la demo
[Nombre inventado], [edad y oficio]: aficionad@ a los juegos de puzles y misterio con pixel art. Busca un juego pequeño donde la historia se descubra resolviendo puzles. Hoy recorre la casa para ver cómo se mueve uno por ella.

## El recorrido (lo que se verá en vivo)
1. Se abre el ejecutable de la 0.1 (sin abrir GameMaker) y aparece la sala [principal] con el personaje de prueba.
2. Se mueve con las flechas por la sala.
3. Choca con muebles y paredes y no los atraviesa (colliders).
4. [Pasa de una sala a otra por [la zona de paso / puerta que se decida]] y recorre las 4 salas: principal, cocina, biblioteca y despacho.
5. Se explica en voz alta qué es de prueba y qué queda para más adelante.

En esta versión no hay nada que guardar, así que no hay paso de «cerrar y reabrir».

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1. Moverse por las salas 2D de la casa y chocar con el entorno | ✅ hecho | Flechas; colliders con muebles y paredes en las 4 salas, unidas en un único juego. Personaje de prueba. |
| 2. Examinar objetos de la sala y leer su texto | ⏳ pendiente | Hay objetos con texto creados en el proyecto (una estatua con diálogo), pero no están colocados en las salas. |
| 3. Resolver un puzle para avanzar a otra parte de la casa | ⏳ pendiente | Hay una puerta con código de prueba creada en el proyecto, pero no está colocada en ninguna sala. No hay puzle de la historia. |

Gráficos provisionales y un personaje de prueba en cada sala; cada sala conserva el código y los nombres de su responsable.

## Plan B
Si falla [el ordenador de la demo]: [segundo portátil con el repositorio clonado y GameMaker instalado] y [el ejecutable de Windows en un USB]. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del siguiente sprint, a confirmar por el equipo: [colocar en las salas los objetos que ya están creados (estatua, diálogo y puerta con código)], porque son lo que convierte el movimiento en el primer puzle. Después, [unificar el movimiento y los nombres entre salas].
