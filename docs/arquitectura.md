# Arquitectura — Equipo A
Actualizado el 01/12/2026

Juego de PC en GameMaker (GML). No hay servidor ni base de datos. Este documento tiene **dos partes**: lo que hay hoy en el repositorio (comprobado) y lo que será el proyecto unido (propuesta, aún no existe).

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
- **Nota:** en la sala `Biblioteca`, tal como está subida, solo hay colocadas instancias de `Tester`, `Mesa_O`, `Planta_O` y `obj_colision`. `Estatua`, `obj_puerta`, `Estanteria` y `Lampara` existen como objetos pero no están puestos en la sala.
- **Datos:** nada se guarda en disco.

## 2. Propuesta: proyecto común (por crear)
Pendiente de crear por el lead técnico en `Juego/`, con las reglas de docs/convenciones.md (decisión 006).

- **Salas:** `rm_principal`, `rm_cocina`, `rm_biblioteca`, `rm_despacho`, conectadas por `obj_puerta_sala`.
- **Objetos compartidos:** `obj_jugador`, `obj_solido` (padre de todo lo que bloquea), `obj_interactuable` (padre de lo que se examina con E), `obj_dialogo`, `obj_control`.
- **Estado global:** `global.forma` (`"fantasma"` o `"vivo"`; sin efecto hasta que exista la mecánica), `global.pistas` (lista de pistas conseguidas).
- **Guardado:** fichero local `partida.ini` (`ini_open`); se escribe al conseguir una pista y se lee al arrancar.
- **Unión de las salas:** cada persona exporta su sala como paquete local de GameMaker y se importa en `Juego/`, o la adapta ella misma. Para evitar choques de nombres, todo lo propio de una sala lleva su prefijo (`bib_`, `coc_`, `des_`, `pri_`).

Cuando exista `Juego/`, este documento se vuelve a revisar para que describa solo lo que hay.
