# Issues del milestone «v0.1 · demo 14 dic»
Actualizado el 09/12/2026. Sustituye el reparto del 30/11 y las issues del sprint 1 (docs/issues-sprint-1.md), que suponían una sola sala y funciones que no se prometen.

En GitHub: Issues → Milestones → New milestone «v0.1 · demo 14 dic», fecha 13/12/2026. Una issue por fila, con milestone, quien la lleva y quien la revisa (siempre personas distintas). **Cada persona necesita al menos un PR suyo fusionado en main antes del 13.**

Cadena de revisión: a Al Hayy lo revisa Hugo, a Hugo lo revisa Borja, a Borja lo revisa Salva y a Salva lo revisa Al Hayy.

## Lo prometido en la 0.1
Cuatro proyectos de GameMaker, uno por sala, cada uno con personaje de prueba, movimiento y colliders (decisión 009).

| # | Issue | Lleva | Revisa |
|---|---|---|---|
| 1 | Sala Biblioteca (en main, PR #8 y #9) | Al Hayy | Hugo |
| 2 | Sala principal (en main, PR #14) | Hugo | Borja |
| 3 | Sala Cocina (en main, PR #15) | Borja | Salva |
| 4 | Sala Despacho (en main, PR #16) | Salva | Al Hayy |
| 5 | docs/demo.md y README al día con lo que hay en main | todo el equipo | — |

### Issue 1 · Sala Biblioteca
Hecho cuando:
- [x] La sala abre, el personaje de prueba se mueve y choca con el entorno.
- [x] La partida se guarda al salir (ESC o cerrar el juego) y se recupera al reabrir (decisión 010).
- [ ] Revisada por otra persona con comentarios en el PR.

### Issues 2, 3 y 4 · Cada sala
Hecho cuando:
- [x] El proyecto de la sala está en la carpeta de su responsable, con su código y sus nombres.
- [ ] Se abre y arranca con F5, y el personaje se mueve y choca con el entorno.
- [ ] Revisada por otra persona con comentarios en el PR.

### Issue 5 · Documentación al día
Hecho cuando:
- [ ] La tabla «hecho / simulado / pendiente» de docs/demo.md coincide con lo que se ve en main y con el README.
- [ ] docs/arquitectura.md coincide con las salas y objetos de los cuatro proyectos.
- [ ] Se ha ensayado la demo con cronómetro (5 minutos) y habla más de una persona.

## Extras (sin compromiso ni fecha)
Ideas que cada miembro prueba a su manera. No son promesas de este sprint y no cuentan como pendientes incumplidos:
- Interacciones con objetos (`Estatua`, diálogo, `obj_puerta`): existen en el proyecto de la biblioteca pero no están colocadas en la sala.
- Puzles y diario de pistas.
- Unir las 4 salas en un único juego y generar un ejecutable de Windows.
- Normalizar nombres y movimiento entre salas (docs/convenciones.md).
- Sprites definitivos de Iván integrados en las salas.
- Prueba con alguien de fuera del curso y registro en docs/entrevistas/.
