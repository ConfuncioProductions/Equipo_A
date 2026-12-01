# Arquitectura de la 0.1 — Equipo A

> **Propuesta de partida.** La rúbrica pide que este documento coincida con el código: en cuanto exista el esqueleto, el lead técnico lo corrige para que diga exactamente lo que hay en el proyecto de GameMaker.

Juego de PC en GameMaker (GML). No hay servidor ni base de datos: lo que se guarda va a un fichero local.

## Piezas
| Pieza | Qué hace |
|---|---|
| `rm_sala` | La única sala de la 0.1. Una variable global `tiempo` vale `PRESENTE` o `PASADO` y decide qué se dibuja y qué se puede examinar. |
| `obj_fantasma` | El jugador: se mueve con el teclado y no sale de los límites de la sala. |
| `obj_pista` | Objeto examinable. Tiene descripción y en qué tiempo existe (presente, pasado o ambos). |
| `obj_punto_viaje` | Al pulsar la tecla de viajar cambia `tiempo` y mantiene la posición del fantasma. |
| `obj_diario` | Lista de pistas conseguidas, sin duplicados. Se guarda y se carga desde un fichero local (por ejemplo con `ini_open`). |
| `obj_objeto_clave` | Pide las pistas necesarias (una del presente y una del pasado) y desbloquea el avance. |
| `obj_control` | Arranque: carga el diario, pone `tiempo = PRESENTE` y gestiona el mensaje de cierre. |

## Flujo de la demo
Entrar → examinar pista del presente → viajar al pasado → examinar pista del pasado → volver → usar objeto clave → cierre. El diario se guarda al conseguir cada pista.

## Datos
- Fichero local del diario: [nombre y ruta, a completar].
- Sin claves ni servicios externos (ver `.env.example`).

## Trabajo en Git
Los ficheros `.yyp` y `.yy` los toca una persona a la vez (ver docs/equipo.md).
