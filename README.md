# Equipo A — ficha v2 (actualizada el 12 dic 2026)

> Un juego de resolver puzles en 2D y pixel art para PC, hecho en GameMaker: una persona va resolviendo puzles, se encuentra con distintos misterios y acaba descubriendo la verdad de lo que ha pasado y por qué está en la casa. Estado: versión 0.1 = un único juego de GameMaker con cinco salas conectadas (salón, pasillo, cocina, biblioteca y despacho): el personaje se mueve y choca con el entorno, una puerta responde a un código provisional y la partida se guarda.

**Equipo:** Salva Llácer Ivars (producto) · Iván Gómez Navarro (pixel art) · Borja Albert Bataller (calidad) · Hugo Signes Sisternes (sistemas de juego) · Al Hayy Castellá García (lead técnico). Detalle y reparto de salas en docs/equipo.md.

## Cómo arrancar la versión 0.1
La 0.1 es un único proyecto de GameMaker, `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp` (decisión 011). Hay dos formas de probarla, ambas en Windows.

**Con el ejecutable (sin abrir GameMaker):** descarga `Casa_EquipoA.exe` de la raíz de `main`. Es el instalador que genera GameMaker: ejecútalo, instala el juego y ábrelo. Versión 0.1 («Casa Equipo A - version 0.1»), generado el 12/12/2026 con GameMaker 2026.0.0.16 a partir del proyecto de este repositorio.

**Desde el código:**
1. Instala GameMaker, versión **2026.0.0.16** (la gratuita basta para probar).
2. Clona el repositorio.
3. Abre `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp` y pulsa Ejecutar (F5). La partida empieza en el salón.

**Controles:** flechas para mover · E para examinar (el aviso E aparece junto a lo que tiene texto) · Enter para cerrar un cuadro de texto · ESC guarda y cierra el juego · F9 borra la partida y empieza otra.

**Recorrido:** salón → pasillo → cocina y biblioteca; la biblioteca tiene una segunda salida, con una puerta que responde a un código provisional (7315), al despacho. El paso a paso está en docs/demo.md.

**Datos:** los textos y las salidas entre salas no están en el código sino en `Videojoc_DEMO_V2/Casa_EquipoA/datafiles/` (`textos.json` y `mundo.json`). El código provisional de la puerta (7315) está en `mundo.json` y se deduce de las pistas provisionales repartidas por las salas. La partida se guarda en `guardado.json`, en la carpeta de datos del juego, y no se sube al repositorio. No necesita claves ni servidor (ver .env.example).

**Ejecutable de Windows:** `Casa_EquipoA.exe`, en la raíz de `main`, se genera con GameMaker (menú Build → Create Executable) y se reparte para jugar sin abrir el editor. Si cambia el código del juego, se vuelve a generar y se actualiza aquí la fecha.

### Proyectos de origen de cada sala (referencia, no son la demo)
Cada sala nació en un proyecto de su responsable. Siguen en el repositorio, y el juego unido toma de ellos sus salas y los sprites auxiliares:

| Sala | Proyecto | Versión de GameMaker |
|---|---|---|
| Biblioteca | `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` | 2026.0.0.16 |
| Cocina | `Borja/NIVEL-COCINA/nivell_cuina/nivell_cuina.yyp` | 2026.0.0.16 |
| Despacho | `Salva/Nivel_Despacho/Despacho_prototipo_v2/Despacho_Prototipo_v2.yyp` | 2026.0.0.16 |
| Sala principal | `Hugo/Equipo_A/Equipo_A.yyp` | 2024.14.4.222 |

Los sprites del juego unido son los de Iván (`Ivan/Sprites/`); el personaje y la puerta son auxiliares de la sala principal y los muebles de la cocina, de la cocina.

## El problema

A quien le gustan los juegos de puzles con misterio y estética pixel art le cuesta encontrar uno pequeño y claro, donde la historia se vaya descubriendo al resolver los puzles y no a base de largas explicaciones. Cuando termina los pocos que conoce del género, se queda sin algo que jugar.

Comprobado con jugadores: dos personas ajenas al curso probaron la 0.1 el 07/12/2026 (versión de proyectos separados) y volvieron a probar la versión unida con su ejecutable el 12/12/2026. Los registros están en docs/entrevistas/: prueba-0.1.md y prueba2-0.1.md (07/12), y prueba-unida-1.md (Maika) y prueba-unida-2.md (Deisy) (12/12). El fichero docs/entrevistas/entrevista.md es una entrevista al propio equipo sobre el proyecto.

## Para quién

- **Quién lo usa:** jugadores de PC aficionados a los juegos indie de puzles y misterio con estética pixel art.
- **Quién paga:** el mismo jugador, comprando el juego una sola vez en Steam.
- **El primer cliente:** jugadores de nuestro entorno (compañeros del ciclo y de clase que juegan a indies de misterio y puzles) y comunidades de itch.io y Discord de juegos de puzles y misterio, donde enseñaremos la demo.

## Cómo lo resuelve hoy

El jugador acude a juegos que ya existen y que cubren una parte de lo que busca:

- **Return of the Obra Dinn:** misterio que se resuelve observando y deduciendo, con mucho detalle, pero en otra estética y con un tipo de juego distinto al de recorrer salas resolviendo puzles.
- **The Last Door:** aventura de misterio en pixel art con puzles, pero está pensada como una aventura gráfica clásica por episodios.
- **Machinarium:** puzles con mucha personalidad, pero con arte dibujado a mano, no pixel art.

Ninguno de ellos es un juego pequeño de **puzles encadenados en una sola casa, en pixel art cenital**, donde cada puzle resuelto descubre un poco más de lo que ha pasado. Eso es lo que ofrecemos.

## Nuestra solución

Un juego para PC, hecho en GameMaker, que transcurre en una casa de **4 salas** (principal o salón, cocina, biblioteca y despacho) unidas por un pasillo. El jugador controla a una persona que se mueve por la casa, examina objetos y resuelve puzles; cada misterio que se encuentra la acerca a descubrir la verdad de lo que ha pasado y por qué está allí.

## El MVP (3 funciones como máximo)

1. **Moverse por las salas 2D de la casa y chocar con el entorno.**
2. **Examinar objetos de la sala y leer su texto.**
3. **Resolver un puzle para avanzar a otra parte de la casa.**

**Qué incluye la versión 0.1** (el estado detallado, con lo hecho, lo simulado y lo pendiente, está en docs/demo.md):

1. **Moverse por las salas 2D de la casa y chocar con el entorno:** hecho. Cinco salas conectadas, con el movimiento y las colisiones de la biblioteca, sprites de Iván y, donde faltan, auxiliares de cada sala.
2. **Examinar objetos de la sala y leer su texto:** no se promete en esta versión. Hay una prueba suelta: con E junto a algunos muebles se abre un cuadro con un texto de ambientación provisional (`textos.json`).
3. **Resolver un puzle para avanzar a otra parte de la casa:** no se promete en esta versión. Hay una prueba suelta: la puerta de la biblioteca responde a un código provisional (7315) y da paso al despacho, que solo tiene texto provisional. No hay puzle definitivo.

Además, la partida se guarda al salir (sala, posición, puerta abierta y lo examinado) y se recupera al volver a abrir el juego.

**Fuera de la 0.1** (decisión 013): un puzle definitivo (los sellos y el contador que hay ahora son una prueba), las pantallas de prueba de la cocina, las pruebas de la sala principal (introducción, espejo, inventario, cambio de forma) y un menú principal. Siguen en sus proyectos de origen o como prueba y no se prometen.

## Modelo de ingresos

- **Quién paga, por qué y cuánto:** el jugador compra el juego una vez en Steam, porque quiere un misterio en pixel art que descubrir resolviendo puzles. Precio de partida: **9,99 €**; las dos personas que probaron la versión unida dijeron que lo pagarían cuando el juego esté terminado (ver «Qué hemos aprendido de las pruebas»).
- **Coste al mes:** servidor 0 € (juego de PC, sin servidor) + dominio 0 € + IA/APIs 0 € + otros 0 € = **0 €/mes**.
- **Costes de pago único:** tarifa de Steam de **100 $** por juego (≈ 100 €; se recupera cuando el juego llega a 1.000 $ de ingresos brutos en Steam) + licencia comercial **GameMaker Pro**, de pago único (**≈ 100 $** según el precio anunciado en 2023; a confirmar en gamemaker.io antes de comprar) = **≈ 200 €** en total. Hasta publicar desarrollamos con la versión gratuita (uso no comercial).
- **Presupuesto:** el equipo dispone de 100 €, que cubren la tarifa de Steam. Para la licencia de GameMaker Pro cada integrante aportará 20 € (5 × 20 € = 100 €) antes de publicar.
- **Lo que deja cada copia, tras la comisión de Steam (30 %):** 9,99 € × 0,70 ≈ **7 €** (sin contar impuestos).
- **Copias para no perder dinero (coste ÷ lo que deja cada una):** 200 € ÷ 7 € ≈ **29 copias**.

## Qué ha cambiado desde la v0

- El juego pasa a ser un **juego de resolver puzles** sin viajes en el tiempo ni cambios de estado (decisión 007 en docs/decisiones.md).
- Recortamos el alcance a **un solo nivel** (la casa, con 4 salas y un pasillo) y **un único final**; la 0.1 promete solo lo que se enseña en la demo.
- Hemos afinado las cuentas: la v0 solo contaba los 100 € de Steam y ahora incluimos la licencia comercial de GameMaker, lo que sube el punto de equilibrio de 15 a 29 copias.
- Del plan de cinco estancias que se contó en la entrevista pasamos a **4 salas** (principal, cocina, biblioteca y despacho) más un pasillo que las une, todas en un único juego. Decisiones 005 y 011.
- La 0.1 pasa de cuatro proyectos separados a **un único juego con las salas conectadas**, que promete moverse y chocar por todas ellas y guardar la partida; la puerta con código provisional es una prueba (decisiones 011 y 012). Lo que no entra se anota en la 013.
- Tras las dos pruebas con jugadores del 07/12 (ver «Qué hemos aprendido de las pruebas»), no cambia el alcance ni el modelo de ingresos.

## Qué hemos aprendido de las pruebas (ficha v2)

- **Qué hicieron:** dos personas ajenas al curso (25 y 19 años, aficionadas a los juegos de misterio y de pixel art) probaron primero, el 07/12, las cuatro salas de la versión de proyectos separados (movimiento y colisiones) y, el 12/12, la versión unida con su ejecutable: recorrieron desde el salón hasta el despacho y probaron las colisiones, los cambios de sala y el guardado.
- **Dónde se atascaron:** el 07/12, con la pantalla de prueba de la cocina, que estaba incompleta. El 12/12, las dos tuvieron que preguntar el código para abrir la puerta del despacho, porque las pistas del juego y el código provisional no coincidían. Tras poner el código 7315 de acuerdo con las pistas, volvieron a probarlo y lo dedujeron sin preguntar.
- **Qué dijeron:** el 12/12 valoraron la unión de las salas, los estilos finales de la mayoría de ellas y que el cambio entre salas sea rápido y agradable. En la segunda prueba dijeron que, aunque es un juego de prueba, tiene potencial.
- **Predisposición a pagar:** las dos dijeron que, cuando el juego esté terminado, pagarían 9,99 € por él. Es la primera opinión de precio que recogemos y coincide con nuestro precio de partida; sigue siendo la de dos personas cercanas al equipo.
- **Qué cambia por ello:** en el producto, el código de la puerta pasa a ser 7315 para que case con las pistas (decisión 014), con lo que se puede completar el recorrido sin ayuda. En el modelo de ingresos, el precio de partida de 9,99 € se mantiene y ahora tiene dos respuestas a favor; el punto de equilibrio sigue en ≈ 29 copias. Falta contrastarlo con alguien que no conozca al equipo.

## El mayor riesgo

Que el juego unido falle en manos de alguien que no nos conoce: las dos personas que lo han probado son cercanas al equipo y ya habían visto versiones anteriores, el puzle definitivo está sin definir y las pruebas de la cocina y de la sala principal están sin adaptar a las reglas de la biblioteca. Lo primero que haremos es repetir la prueba con alguien ajeno al equipo y a su entorno cercano; lo anotaremos en docs/decisiones.md y en docs/entrevistas/.
