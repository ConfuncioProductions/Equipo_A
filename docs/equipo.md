# Cómo trabajamos — Equipo A
03/11/2026 · actualizado el 02/12/2026

## Roles
- Salva Llácer Ivars · producto: qué se hace y en qué orden; habla con jugadores y recoge las entrevistas
- Iván Gómez Navarro · pixel art: hace en exclusiva los gráficos (sprites, tiles, escenarios); no desarrolla sala
- Borja Albert Bataller · calidad: revisiones; que nada llegue roto a main
- Hugo Signes Sisternes · sistemas de juego: lógica de puzles y de pistas
- Al Hayy Castellá García · lead técnico: arquitectura en GameMaker, unión de las salas y fusiones

*(Corrige la versión del 03/11, que tenía intercambiados los roles de Iván y Al Hayy.)*

## Reparto de salas (la casa tiene 4)
| Sala | Responsable | Carpeta |
|---|---|---|
| Biblioteca | Al Hayy | `Al_Hayy/Biblioteca_AH/` |
| Cocina | Borja [confirmar] | `Borja/` |
| Despacho | Salva [confirmar] | `Salva/` |
| Sala principal | Hugo [confirmar] | `Hugo/` |

Cada responsable programó su sala en su propio proyecto de GameMaker. El lead técnico las unió en el proyecto único del juego, que es el que se entrega y se presenta.

## Reglas
- Avisos por Discord (canal #equipo-a); las decisiones, en issues: lo que no está escrito no se decidió.
- Al empezar cada clase, 5 minutos: qué hice, qué haré, qué me bloquea.
- Nadie da por bueno su propio trabajo: lo revisa otra persona (reparto en docs/issues-v0.1.md).
- Nadie escribe en main: cada pieza va en su rama y entra por pull request.
- Los ficheros del proyecto único de GameMaker (.yyp, .yy) los toca una persona a la vez y se avisa por Discord antes de subir cambios, para no pisarnos.
- Commits con los prefijos de LEYENDA_COMMITS.md (ADD, MOD, CORREC, BARE).
