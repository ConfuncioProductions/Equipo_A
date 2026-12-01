# Arquitectura — Equipo A
Actualizado el 01/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento describe lo que hay hoy en el repositorio (comprobado) y, aparte, ideas de futuro sin compromiso.

## 1. Hoy: un proyecto por sala
Cada sala la desarrolla una persona en su carpeta, con sus propios nombres y su propio código. No hay normalización todavía.

| Sala | Responsable | Estado en el repo |
|---|---|---|
| Biblioteca | Al Hayy | Subida: `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` (GameMaker 2026.0.0.16) |
| Cocina | Borja [confirmar] | Solo sprites en `Borja/`; proyecto pendiente de subir |
| Despacho | Salva [confirmar] | Solo gráficos en `Salva/`; proyecto pendiente de subir |
| Sala principal | Hugo [confirmar] | `Hugo/` vacía; pendiente de subir |

### El proyecto de la biblioteca (lo único comprobable hoy)
- **Sala:** `Biblioteca`.
- **Personaje de prueba:** objeto `Tester`. Se mueve con las flechas a 2 px por paso. Tiene un evento de colisión por cada tipo de obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`): vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y.
- **Obstáculos:** `obj_colision` (colliders invisibles para paredes), `Mesa_O` y `Planta_O`.
- **Interacción:** `Estatua`: si `Tester` está a menos de 32 px y se pulsa E, crea un `obj_dialogo` con un texto.
- **Diálogo:** `obj_dialogo`: caja en pantalla con fuente `FontEspMiau`; se cierra con Enter, espacio o E.
- **Puerta con código:** `obj_puerta`: cerca y con E pide un código con `get_string_async`; con `1234` se destruye, con otro código muestra un diálogo.
- **Creados sin código:** `Estanteria`, `Lampara`.
- **Implementado en la sala:** solo lo que está colocado en ella: `Tester`, `Mesa_O`, `Planta_O` y `obj_colision` (movimiento y colliders). `Estatua`, `obj_puerta`, `obj_dialogo`, `Estanteria` y `Lampara` existen como objetos en el proyecto pero no están puestos en la sala, así que se consideran extras, no implementados.
- **Datos:** nada se guarda en disco.

## 2. Futuro (extra, sin compromiso ni fecha)
Si el equipo decide unir las salas, la idea de partida está en docs/convenciones.md: un proyecto común con jugador, sólidos, diálogo y puertas compartidos, y prefijos por sala para evitar choques de nombres. No forma parte de la 0.1 ni hay consenso todavía (decisión 006). Cambio fantasma/vivo, puzles y guardado entran en la misma categoría de extras.

Este documento describe solo lo que hay en el repositorio; la parte 2 se reescribirá si algo de esto se llega a construir.
