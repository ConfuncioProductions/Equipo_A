# Demo de la versión 0.1 — Equipo A
14/12/2026 · 5 minutos · Presentan: [Nombre] y [Nombre]

> Los textos entre [corchetes] los decide el equipo. Antes del domingo 13 a las 23:59, la tabla de abajo tiene que decir **solo lo que de verdad se ve en main**.

## La persona de la demo
[Nombre inventado, el de vuestras entrevistas], [edad y oficio]: aficionad@ a los juegos indie de misterio y puzles con pixel art. Se ha terminado los pocos juegos del género que conoce y busca uno donde descubrir la verdad dependa de **cuándo** mira, no solo de dónde.

## El recorrido (lo que se verá en vivo)
La 0.1 es una casa de 4 salas con un personaje de prueba. Se enseña el recorrido que haya en main el 13:

1. Arranca el juego en la sala [principal / la primera que esté unida] y el personaje se mueve con las flechas.
2. Choca con muebles y paredes y no los atraviesa (colliders).
3. Se acerca a un objeto, pulsa E y sale su texto.
4. Pasa a [la biblioteca] y repite: se mueve, choca, examina. En la biblioteca, la puerta pide un código.
5. [Si está hecho] Pasa a la cocina y al despacho por sus puertas.

**Si las salas no están unidas el 13:** se abre cada sala desde su proyecto, una tras otra, y se dice en voz alta. Eso puntúa menos que el recorrido continuo, pero es honesto y funciona.

**Estado de lo que se verá hoy (1/12):** solo la biblioteca está subida. Cocina, despacho y sala principal están hechas según sus responsables y pendientes de subir.

## Qué es real y qué no
| Función del MVP | Estado | Cómo |
|---|---|---|
| 1a. Moverse y chocar con el entorno | ✅ hecho en la biblioteca (verificado en el repo); en las otras salas, pendiente de subir | Flechas; colliders con muebles y paredes. Personaje de prueba. |
| 1b. Examinar objetos | 🟡 simulado | Pulsar E muestra un texto. Los objetos de la biblioteca están creados, pero [hay que colocarlos en la sala]. No hay diario de pistas ni nada se guarda. |
| 2. Cambio fantasma/vivo | ⏳ pendiente | Sin mecánica definitiva; prototipo mínimo previsto antes del 10/12 (decisión 007). |
| 3. Puzle de investigación completo | 🟡 simulado | La puerta de la biblioteca pide un código fijo (1234) como puzle de prueba. No es el puzle de la historia. |

Gráficos: provisionales (los definitivos de Iván aún no están todos integrados). Personaje: uno de prueba por sala.

## Plan B
Si falla [el ordenador de la demo]: [segundo portátil con el repositorio clonado y GameMaker instalado]. Un vídeo solo sirve de respaldo y se dice como tal; no sustituye a la demo en vivo.

## Los números
- Coste al mes: 0 € (juego de PC, sin servidor).
- Costes de pago único: ≈ 200 € (Steam 100 $ + GameMaker Pro ≈ 100 $).
- Precio de partida 9,99 € → ≈ 7 € por copia tras la comisión de Steam (30 %).
- Copias para no perder dinero: ≈ 29.

## Lo siguiente
Primer paso del próximo sprint: unir las salas en un proyecto común con las mismas reglas (docs/convenciones.md), y construir el cambio fantasma/vivo sobre ese proyecto único.
