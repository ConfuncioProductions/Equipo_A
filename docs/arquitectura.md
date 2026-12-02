# Arquitectura — Equipo A
Actualizado el 02/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento describe lo que hay en el repositorio y, aparte, ideas de futuro sin compromiso.

## 1. El juego unido
Un único proyecto de GameMaker: `[ruta del proyecto unido].yyp` (GameMaker 2026.0.0.16), con las 4 salas de la casa. Cada sala conserva el código y los nombres de su responsable. El ejecutable de Windows se genera desde este proyecto en main.

| Sala | Responsable | Sala en GameMaker | Objetos |
|---|---|---|---|
| Biblioteca | Al Hayy | `Biblioteca` | ver detalle abajo |
| Cocina | Borja [confirmar] | [nombre de la sala] | [personaje de prueba, colliders y objetos de la sala] |
| Despacho | Salva [confirmar] | [nombre de la sala] | [personaje de prueba, colliders y objetos de la sala] |
| Sala principal | Hugo [confirmar] | [nombre de la sala] | [personaje de prueba, colliders y objetos de la sala] |

Paso entre salas: [cómo se pasa de una sala a otra y qué objeto lo hace].

### La biblioteca (código comprobado en el repositorio)
- **Personaje de prueba:** objeto `Tester`. Se mueve con las flechas a 2 px por paso. Tiene un evento de colisión por cada tipo de obstáculo (`obj_colision`, `Mesa_O`, `Planta_O`): vuelve a la posición anterior y prueba a avanzar solo en X o solo en Y.
- **Obstáculos:** `obj_colision` (colliders invisibles para paredes), `Mesa_O` y `Planta_O`.
- **Interacción:** `Estatua`: si `Tester` está a menos de 32 px y se pulsa E, crea un `obj_dialogo` con un texto.
- **Diálogo:** `obj_dialogo`: caja en pantalla con fuente `FontEspMiau`; se cierra con Enter, espacio o E.
- **Puerta con código:** `obj_puerta`: cerca y con E pide un código con `get_string_async`; con `1234` se destruye, con otro código muestra un diálogo.
- **Creados sin código:** `Estanteria`, `Lampara`.
- **Implementado en la sala:** solo lo que está colocado en ella: `Tester`, `Mesa_O`, `Planta_O` y `obj_colision` (movimiento y colliders). `Estatua`, `obj_puerta`, `obj_dialogo`, `Estanteria` y `Lampara` existen como objetos en el proyecto pero no están puestos en la sala, así que se consideran extras, no implementados.
- **Datos:** nada se guarda en disco.

*(Al unir las salas, los nombres de los objetos de la tabla y de esta lista deben coincidir con los del editor: se revisa antes de entregar.)*

## 2. Futuro (extra, sin compromiso ni fecha)
Normalizar nombres y movimiento entre salas, con la propuesta de docs/convenciones.md. Los puzles, el diario de pistas y el guardado entran en la misma categoría de extras.

Este documento describe solo lo que hay en el repositorio; la parte 2 se reescribirá si algo de esto se llega a construir.
