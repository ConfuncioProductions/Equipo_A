# Issues del milestone «v0.1 · demo 14 dic»
Actualizado el 01/12/2026. Sustituye el reparto del 30/11 y las issues del sprint 1 (docs/issues-sprint-1.md), que suponían una sola sala y funciones que no se prometen.

En GitHub: Issues → Milestones → New milestone «v0.1 · demo 14 dic», fecha 13/12/2026. Una issue por fila, con milestone, quien la lleva y quien la revisa (siempre personas distintas). **Cada persona necesita al menos un PR suyo fusionado en main antes del 13.**

Cadena de revisión: a Al Hayy lo revisa Hugo, a Hugo lo revisa Borja, a Borja lo revisa Salva y a Salva lo revisa Al Hayy.

## Lo prometido en la 0.1
Cada sala con lo que ya funciona: personaje de prueba, movimiento y colliders.

| # | Issue | Lleva | Revisa |
|---|---|---|---|
| 1 | Sala Biblioteca: base jugable (en main, PR #8 y #9) | Al Hayy | Hugo |
| 2 | Subir la sala principal tal como está | Hugo | Borja |
| 3 | Subir la sala Cocina tal como está | Borja | Salva |
| 4 | Subir la sala Despacho tal como está | Salva | Al Hayy |
| 5 | docs/demo.md al día con lo que hay en main | todo el equipo | — |

[Confirmad quién lleva qué sala (docs/equipo.md).]

### Issue 1 · Sala Biblioteca
Hecho cuando:
- [x] La sala abre, el personaje de prueba se mueve y choca con el entorno.
- [ ] Revisada por otra persona con comentarios en el PR.

### Issues 2, 3 y 4 · Subir cada sala
Hecho cuando:
- [ ] El proyecto de GameMaker (.yyp y carpetas) está en la carpeta de su responsable, tal como está, con su código y sus nombres.
- [ ] Se abre y arranca con F5, y el personaje se mueve y choca con el entorno.
- [ ] Entra por un PR revisado por otra persona.

### Issue 5 · docs/demo.md al día
Hecho cuando:
- [ ] La tabla «hecho / simulado / pendiente» coincide con lo que se ve en main.
- [ ] Se ha ensayado la demo con cronómetro (5 minutos) y habla más de una persona.

## Extras (sin compromiso ni fecha)
Ideas que cada miembro prueba a su manera. No son promesas de este sprint y no cuentan como pendientes incumplidos:
- Interacciones con objetos (`Estatua`, diálogo, `obj_puerta`): existen en el proyecto de la biblioteca pero no están colocadas en la sala.
- Cambio fantasma/vivo.
- Puzle de investigación y diario de pistas.
- Guardado de partida.
- Unir las salas en un proyecto común (docs/convenciones.md).
- Sprites definitivos de Iván integrados en las salas.
- Prueba con alguien de fuera del curso y registro en docs/entrevistas/.
