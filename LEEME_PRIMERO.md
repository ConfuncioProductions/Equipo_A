# Equipo A · Plan hasta la demo (30 nov → 14 dic)

Entrega: domingo 13 dic 23:59 (repo y URL, si la hay). Demo: lunes 14. Lo que no esté en main el domingo, no sale.
Estado revisado el 30/11 con el repositorio público (un solo commit, «Add files via upload»). No he podido ver issues, PRs ni ajustes de GitHub: eso hay que comprobarlo en la web.

## 1. Dónde estáis frente a la rúbrica

| Criterio (peso) | Hoy | Qué lo sube |
|---|---|---|
| Mínimo: repo visible para el profe | ✅ público | — |
| Mínimo: docs/demo.md + README que dice cómo arrancar | ❌ no existen | Este paquete trae docs/demo.md; falta la sección de arranque (apartado 4) |
| Mínimo: un PR de cada persona fusionado en main desde el 30/11 | ❓ no verificable | Ver apartado 3; todo lo del repo se subió directo a main |
| Demo en vivo (25) | ❌ no hay **ningún proyecto de GameMaker** en el repo, solo sprites | Issue 0 (esqueleto) |
| Prometido frente a hecho (10) | 🟡 | docs/demo.md + decisión 004 (incluidos) |
| Base técnica (15) | ❌ sin código | Esqueleto + README de arranque + docs/arquitectura.md |
| Calidad (10) | 🟡 plantilla de PR correcta; main sin proteger (no verificable) | Proteger main (apartado 3) |
| Validación (10) | ❌ docs/entrevistas/entrevista.md es una entrevista **al equipo**, no a jugadores | Prueba con alguien de fuera + plantilla incluida |
| Presentación (10) | ❌ sin preparar | Guion en docs/demo.md; ensayo el jueves 3 |
| Tu parte y defensa (20, individual) | ❓ | Una pieza tuya, con PR revisado, y saber explicarla |

## 2. Lo que hay en este paquete (copiadlo al repo por PR)
- `docs/demo.md`: guion, recorrido de 5 pasos, tabla hecho/simulado/pendiente, plan B y números (salen del README). Rellenad los [corchetes].
- `docs/decisiones.md`: el vuestro con la decisión **004** añadida (la 003 de la plantilla ya la usabais para el presupuesto).
- `docs/arquitectura.md`: propuesta; debe acabar coincidiendo con el código real.
- `docs/issues-v0.1.md`: milestone y 8 issues con «Hecho cuando» y reparto propuesto.
- `docs/entrevistas/prueba-0.1-plantilla.md`: registro de la prueba con cliente.
- `.env.example` y `.gitignore`: el juego no usa claves; el .gitignore es mínimo, cotejadlo con el de GameMaker de github/gitignore.

## 3. Pasos que solo se pueden hacer en GitHub
1. Crear el milestone «v0.1 · demo 14 dic» (13/12) y las issues; añadirlas a un Project (Board).
2. Proteger main: Settings → Branches (o Rulesets) → exigir PR con 1 aprobación. Mejor ahora, que ya hubo una subida directa.
3. Cada persona: issue asignada, rama propia (`git switch -c nombre-pieza`), PR revisado por otra persona y fusionado **antes del 13**. Quien hoy solo tiene una carpeta con `void.txt` o imágenes (Hugo, Al Hayy) necesita sobre todo su PR.
4. Subir primero el esqueleto (issue 0): sin proyecto en el repo no hay demo posible.
5. Usad los prefijos de vuestra LEYENDA_COMMITS.md (ADD/MOD/CORREC/BARE); el último commit no los lleva.

## 4. README: sección que falta (pegadla y completadla)
```
## Cómo arrancar la versión 0.1
1. Instala GameMaker [versión] (la gratuita basta para probar).
2. Clona el repositorio y abre [carpeta]/[nombre].yyp.
3. Pulsa Ejecutar (F5).
Controles: [flechas/WASD] mover · [E] examinar · [tecla] viajar.
Versión jugable sin instalar nada: [enlace].
No necesita claves ni servidor (ver .env.example).
```

## 5. Incoherencias a resolver en el equipo
- **Roles contradictorios:** README y entrevista dicen Iván = diseño/pixel art y Al Hayy = lead técnico; docs/equipo.md dice lo contrario. Fijad uno y actualizad ambos.
- **Alcance:** la entrevista habla de cinco estancias; README y decisión 004, de una sala. Decidid y quitad lo que no vaya a existir o marcadlo como futuro.
- **Prototipo del 17 nov:** el README prometía una sala con dos estados antes del 17/11; no hay rastro. Anotad en decisiones.md si salió o si se simplificó.
- **Ficha v2:** el README sigue siendo la v1 y dice que el número de entrevistas «se actualiza»; hay que actualizarlo con las pruebas reales.
- `Ivan/Sprites/Me voy a suicidar.bbmodel`: nombre poco apropiado para un repo público que verá el profesor; renombradlo (commit `CORREC:`). Si no era una broma, vale la pena hablarlo con Iván.

## 6. Para llegar a «Excelente» (opcional, decidid cuánto compensa)
La rúbrica está pensada para productos web; para un juego, pedid confirmación al profe de cómo la aplica:
- **URL pública con HTTPS:** una versión HTML5 en itch.io lo cumpliría; comprobad si vuestra licencia de GameMaker permite exportar a HTML5. Si no, un ejecutable descargable cubre «alguien de fuera lo puede usar».
- **Prueba automática en GitHub Actions:** en GameMaker es difícil de montar; solo merece la pena si sobra tiempo.
- **Segundo cliente de pago** y ficha v2 con cambios en el modelo de ingresos.

## 7. Calendario
- **Hoy (lun 30):** decisión 004, milestone e issues, rama y primer commit de cada uno, empezar el esqueleto.
- **Jue 3 (sesión 5):** esqueleto en main; se congela el alcance; prueba de pasillo; ensayo cronometrado.
- **7-11 dic (puente, una clase):** cerrar issues, publicar la 0.1, prueba con alguien de fuera y su registro.
- **Sáb 12:** congelar main; ensayar la demo completa con plan B.
- **Dom 13, 23:59:** entrega del repo/URL con docs/demo.md al día.
