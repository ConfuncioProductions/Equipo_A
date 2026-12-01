# Cómo trabajamos — Equipo A
03/11/2026 · actualizado el 01/12/2026

## Roles
- Salva Llácer Ivars · producto: qué se hace y en qué orden; habla con jugadores y recoge las entrevistas
- Iván Gómez Navarro · pixel art: hace en exclusiva los gráficos (sprites, tiles, escenarios); no desarrolla sala
- Borja Albert Bataller · calidad: revisiones; que nada llegue roto a main
- Hugo Signes Sisternes · sistemas de juego: lógica de pistas, puzles y estados fantasma/vivo
- Al Hayy Castellá García · lead técnico: arquitectura en GameMaker, unión de las salas y fusiones

*(Corrige la versión del 03/11, que tenía intercambiados los roles de Iván y Al Hayy.)*

## Reparto de salas (la casa tiene 4)
| Sala | Responsable | Carpeta |
|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/` |
| Cocina | Borja [confirmar] | `Borja/` |
| Despacho | Salva [confirmar] | `Salva/` |
| Sala principal | Hugo [confirmar] | `Hugo/` |

Cada responsable programa su sala en su propio proyecto de GameMaker. Cuando estén listas, el lead técnico las une en un proyecto común siguiendo docs/convenciones.md.

## Reglas
- Avisos por Discord (canal #equipo-a); las decisiones, en issues: lo que no está escrito no se decidió.
- Al empezar cada clase, 5 minutos: qué hice, qué haré, qué me bloquea.
- Nadie da por bueno su propio trabajo: lo revisa otra persona (reparto en docs/issues-v0.1.md).
- Nadie escribe en main: cada pieza va en su rama y entra por pull request.
- Los ficheros del proyecto de GameMaker (.yyp, .yy) los toca una persona a la vez y se avisa por Discord antes de subir cambios, para no pisarnos. Mientras cada sala viva en su propio proyecto, esto solo afecta a la carpeta de cada uno.
- Commits con los prefijos de LEYENDA_COMMITS.md (ADD, MOD, CORREC, BARE).
