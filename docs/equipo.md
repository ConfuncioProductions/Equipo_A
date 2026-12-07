# Cómo trabajamos — Equipo A
03/11/2026 · actualizado el 05/12/2026

## Roles
- Salva Llácer Ivars · producto: qué se hace y en qué orden; habla con jugadores y recoge las entrevistas
- Iván Gómez Navarro · pixel art: hace en exclusiva los gráficos (sprites, tiles, escenarios); no desarrolla sala
- Borja Albert Bataller · calidad: revisiones; que nada llegue roto a main
- Hugo Signes Sisternes · sistemas de juego: lógica de puzles y de pistas
- Al Hayy Castellá García · lead técnico: arquitectura en GameMaker y fusiones

*(Corrige la versión del 03/11, que tenía intercambiados los roles de Iván y Al Hayy.)*

## Reparto de salas (la casa tiene 4)
| Sala | Responsable | Carpeta |
|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/` |
| Cocina | Borja | `Borja/NIVEL-COCINA/` |
| Despacho | Salva | `Salva/Nivel_Despacho/` |
| Sala principal | Hugo | `Hugo/Equipo_A/` |

Cada responsable programa su sala en su propio proyecto de GameMaker, y los cuatro proyectos son los que se entregan y se presentan. No se unen en un único juego en esta entrega (decisión 009).

## Reglas
- Avisos por Discord (canal #equipo-a); las decisiones, en issues: lo que no está escrito no se decidió.
- Al empezar cada clase, 5 minutos: qué hice, qué haré, qué me bloquea.
- Nadie da por bueno su propio trabajo: lo revisa otra persona (reparto en docs/issues-v0.1.md).
- Nadie escribe en main: cada pieza va en su rama y entra por pull request.
- Los ficheros de cada proyecto de GameMaker (.yyp, .yy) solo los toca su responsable, para no pisarnos.
- Commits con los prefijos de LEYENDA_COMMITS.md (ADD, MOD, CORREC, BARE).
