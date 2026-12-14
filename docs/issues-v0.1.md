# Issues del milestone «v0.1 · demo 14 dic»
Actualizado el 12/12/2026. Sustituye el reparto del 30/11 y las issues del sprint 1 (docs/issues-sprint-1.md), que suponían una sola sala y funciones que no se prometen.

En GitHub: Issues → Milestones → New milestone «v0.1 · demo 14 dic», fecha 13/12/2026. Una issue por fila, con milestone, quien la lleva y quien la revisa (siempre personas distintas). **Cada persona necesita al menos un PR suyo fusionado en main antes del 13.**

Cadena de revisión: a Al Hayy lo revisa Hugo, a Hugo lo revisa Borja, a Borja lo revisa Salva y a Salva lo revisa Al Hayy.

## Lo prometido en la 0.1
Un único juego, `Videojoc_DEMO_V2/Casa_EquipoA`, con cinco salas conectadas, movimiento y colisiones en todas ellas, una puerta con código provisional, guardado de la partida y ejecutable de Windows (decisiones 011 y 012). Lo que queda fuera está en la decisión 013.

| # | Issue | Lleva | Revisa |
|---|---|---|---|
| 1 | Juego unido: salas conectadas, movimiento, colisiones, puerta provisional y guardado | Al Hayy | Hugo |
| 2 | Salón y personaje auxiliar integrados en el juego unido | Hugo | Borja |
| 3 | Cocina y muebles auxiliares integrados en el juego unido | Borja | Salva |
| 4 | Despacho integrado en el juego unido | Salva | Al Hayy |
| 5 | docs/demo.md y README al día con lo que hay en main | todo el equipo | — |
| 6 | Ejecutable de Windows generado desde main y probado | Al Hayy | Hugo |

### Issue 1 · Juego unido
Hecho cuando:
- [x] Las cinco salas están conectadas y se recorren desde el propio juego.
- [x] El personaje se mueve y choca con el entorno en todas las salas.
- [x] La puerta de la biblioteca responde al código provisional 7315 y la partida se guarda y se recupera (`guardado.json`).
- [ ] Revisada por otra persona con comentarios en el PR.

### Issues 2, 3 y 4 · Cada sala en el juego unido
Hecho cuando:
- [x] La sala está en el juego unido, con los sprites de Iván o, donde faltan, los auxiliares de su responsable.
- [ ] Otra persona recorre la sala en el juego y confirma que se entra, se sale y se examina.
- [ ] Revisada por otra persona con comentarios en el PR.

### Issue 5 · Documentación al día
Hecho cuando:
- [ ] La tabla «hecho / simulado / pendiente» de docs/demo.md coincide con lo que se ve en main y con el README.
- [ ] docs/arquitectura.md coincide con las salas y objetos de `Videojoc_DEMO_V2/Casa_EquipoA`.
- [ ] Se ha ensayado la demo con cronómetro (5 minutos) y habla más de una persona.

### Issue 6 · Ejecutable
Hecho cuando:
- [x] `Casa_EquipoA.exe` está en la raíz de main, con su versión y su fecha en el README.
- [x] Se ha jugado de principio a fin con el ejecutable (docs/entrevistas/prueba-unida-1.md y prueba-unida-2.md).
- [ ] Otra persona reproduce el recorrido sobre el commit fusionado y lo anota en el PR.

## Extras (sin compromiso ni fecha)
Ideas que cada miembro prueba a su manera. No son promesas de este sprint y no cuentan como pendientes incumplidos:
- Un puzle definitivo, y examinar objetos y leer su texto como función completa.
- Las pantallas de prueba de la cocina adaptadas a las reglas de la biblioteca (decisión 013).
- Las pruebas de la sala principal (introducción, espejo, inventario, cambio de forma) adaptadas al juego unido.
- Menú principal.
- Historia completa del despacho y diario de pistas.
- Repetir la prueba del juego unido con alguien de fuera del curso con alguien que no conozca al equipo ni haya visto versiones anteriores.
