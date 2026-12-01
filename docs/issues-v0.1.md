# Issues del milestone «v0.1 · demo 14 dic»
Actualizado el 01/12/2026. Sustituye el reparto del 30/11, que suponía una sola sala.

En GitHub: Issues → Milestones → New milestone «v0.1 · demo 14 dic», fecha 13/12/2026. Una issue por fila, con milestone, quien la lleva y quien la revisa (siempre personas distintas). **Cada persona necesita al menos un PR suyo fusionado en main antes del 13.** Las issues del sprint 1 (docs/issues-sprint-1.md) suponían una sola sala y otro reparto: quedan sustituidas por estas.

Cadena de revisión, para que nadie se revise a sí mismo: a Al Hayy lo revisa Hugo, a Hugo lo revisa Borja, a Borja lo revisa Salva y a Salva lo revisa Al Hayy.

| # | Issue | Lleva | Revisa |
|---|---|---|---|
| 1 | Sala Biblioteca: base jugable (en main; PR #8 y #9) | Al Hayy | Hugo |
| 2 | Subir la sala principal | Hugo | Borja |
| 3 | Subir la sala Cocina | Borja | Salva |
| 4 | Subir la sala Despacho | Salva | Al Hayy |
| 5 | Proyecto común `Juego/` con objetos compartidos | Al Hayy | Hugo |
| 6 | Unir las 4 salas en el proyecto común | Al Hayy + cada responsable | Borja |
| 7 | Prototipo de cambio fantasma/vivo en una sala | Hugo | Al Hayy |
| 8 | Diario de pistas y guardado `partida.ini` | Al Hayy | Borja |
| 9 | Sprites definitivos integrados en las salas | Iván | cada responsable de sala |
| 10 | Prueba con alguien de fuera y registro | Salva | Borja |
| 11 | docs/demo.md al día y ensayo | todo el equipo | — |

[Confirmad que Hugo, Borja y Salva llevan principal, cocina y despacho respectivamente (docs/equipo.md).]

---

## Issue 1 · Sala Biblioteca: base jugable
Hecho cuando:
- [x] La sala abre y el personaje de prueba se mueve y choca con el entorno.
- [ ] `Estatua` y `obj_puerta` están colocados en la sala y se pueden usar.
- [ ] Revisada por otra persona con comentarios en el PR.

## Issues 2, 3 y 4 · Subir cada sala
Como **equipo**, queremos **el proyecto de cada sala en el repositorio** para **poder unirlas y que cualquiera las abra**.

Hecho cuando:
- [ ] El proyecto de GameMaker (`.yyp` y carpetas) está en la carpeta de su responsable.
- [ ] Se abre con la versión de GameMaker del equipo y arranca con F5.
- [ ] El personaje se mueve, choca con el entorno y hay al menos una interacción con E.
- [ ] Entra por un PR revisado por otra persona.

## Issue 5 · Proyecto común
Hecho cuando:
- [ ] `Juego/` contiene `obj_jugador`, `obj_solido`, `obj_interactuable`, `obj_dialogo`, `obj_puerta_sala` y `obj_control`, con los nombres de docs/convenciones.md.
- [ ] La biblioteca funciona dentro de él.
- [ ] docs/arquitectura.md (parte 2) describe lo que hay.

## Issue 6 · Unir las salas
Hecho cuando:
- [ ] Desde la sala principal se llega por puertas a las otras tres y se puede volver.
- [ ] Cada sala funciona igual que en su proyecto original.
- [ ] Ningún nombre propio de una sala choca con otro (prefijos).

## Issue 7 · Prototipo de cambio fantasma/vivo
Hecho cuando:
- [ ] Una tecla cambia `global.forma` en una sala.
- [ ] Cambian el sprite del personaje y los objetos activos (algo visible solo en un estado).
- [ ] Si no llega el 10/12, se anota en docs/decisiones.md y la demo lo dice.

## Issue 8 · Diario de pistas y guardado
Hecho cuando:
- [ ] Examinar un objeto añade su pista a `global.pistas`, sin duplicados.
- [ ] Al cerrar y reabrir el juego, las pistas siguen ahí.
- [ ] Si el fichero no existe o está dañado, el juego arranca con el diario vacío.

## Issue 10 · Prueba con alguien de fuera
Hecho cuando:
- [ ] Al menos una persona de fuera del curso ha jugado la 0.1 sin ayuda.
- [ ] Queda en docs/entrevistas/ qué hizo, dónde se atascó y qué dijo (plantilla: docs/entrevistas/prueba-0.1-plantilla.md).
- [ ] La ficha (README) recoge qué cambia por lo aprendido.

## Issue 11 · docs/demo.md al día y ensayo
Hecho cuando:
- [ ] La tabla «hecho / simulado / pendiente» coincide con lo que se ve en main.
- [ ] Se ha ensayado con cronómetro (5 minutos) y habla más de una persona.
