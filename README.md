# Equipo A — ficha v2 (actualizada el 9 dic 2026)

> Un juego de resolver puzles en 2D y pixel art para PC, hecho en GameMaker: una persona va resolviendo puzles, se encuentra con distintos misterios y acaba descubriendo la verdad de lo que ha pasado y por qué está en la casa. Estado: versión 0.1 = cuatro proyectos de GameMaker, uno por sala de la casa, cada uno con movimiento y colliders (la biblioteca, además, guarda la partida).

**Equipo:** Salva Llácer Ivars (producto) · Iván Gómez Navarro (pixel art) · Borja Albert Bataller (calidad) · Hugo Signes Sisternes (sistemas de juego) · Al Hayy Castellá García (lead técnico). Detalle y reparto de salas en docs/equipo.md.

## Cómo arrancar la versión 0.1
La 0.1 son cuatro proyectos de GameMaker independientes, uno por sala, cada uno en la carpeta de su responsable (decisión 009). Para probar una sala:

1. Instala GameMaker (la gratuita basta para probar).
2. Clona el repositorio.
3. Abre el `.yyp` de la sala que quieras y pulsa Ejecutar (F5):

| Sala | Proyecto | Versión de GameMaker |
|---|---|---|
| Biblioteca | `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp` | 2026.0.0.16 |
| Cocina | `Borja/NIVEL-COCINA/nivell_cuina/nivell_cuina.yyp` | 2026.0.0.16 |
| Despacho | `Salva/Nivel_Despacho/Despacho_prototipo_v2/Despacho_Prototipo_v2.yyp` | 2026.0.0.16 |
| Sala principal | `Hugo/Equipo_A/Equipo_A.yyp` | 2024.14.4.222 |

Si abres el de la sala principal con GameMaker 2026, el programa lo convertirá a su versión: trabaja sobre una copia o avisa antes de subir cambios.

Controles: flechas del teclado para mover. En la cocina también se acepta WASD. En la biblioteca, ESC guarda la partida y cierra el juego.

No necesita claves ni servidor (ver .env.example).

## El problema

A quien le gustan los juegos de puzles con misterio y estética pixel art le cuesta encontrar uno pequeño y claro, donde la historia se vaya descubriendo al resolver los puzles y no a base de largas explicaciones. Cuando termina los pocos que conoce del género, se queda sin algo que jugar.

Comprobado con jugadores: dos personas ajenas al curso probaron la 0.1 el 07/12/2026 y quedan registradas en docs/entrevistas/prueba-0.1.md (Maika) y docs/entrevistas/prueba2-0.1.md (Deisy). El fichero docs/entrevistas/entrevista.md es una entrevista al propio equipo sobre el proyecto.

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

Un juego para PC, hecho en GameMaker, que transcurre en una casa de **4 salas**: principal, cocina, biblioteca y despacho. El jugador controla a una persona que se mueve por la casa, examina objetos y resuelve puzles; cada misterio que se encuentra la acerca a descubrir la verdad de lo que ha pasado y por qué está allí.

## El MVP (3 funciones como máximo)

1. **Moverse por las salas 2D de la casa y chocar con el entorno.**
2. **Examinar objetos de la sala y leer su texto.**
3. **Resolver un puzle para avanzar a otra parte de la casa.**

**Qué incluye la versión 0.1:** los cuatro proyectos, uno por sala, cada uno con un personaje de prueba, gráficos provisionales, movimiento y colliders: es la función 1. La biblioteca, además, guarda la partida al salir (sala, posición del personaje y estado de la puerta) y la recupera al volver a abrirla (decisión 010). Las funciones 2 y 3 son el objetivo del producto, pero **no se prometen en esta versión**: existen pruebas sueltas en algunas salas (funciones y dinámicas para familiarizarse con GameMaker y adaptarlas más adelante) y no hay un puzle de la historia que las conecte. Estado detallado en docs/demo.md.

**Lo que NO hacemos todavía:** unir las salas en un único juego y generar un ejecutable de Windows (decisión 009).

## Modelo de ingresos

- **Quién paga, por qué y cuánto:** el jugador compra el juego una vez en Steam, porque quiere un misterio en pixel art que descubrir resolviendo puzles. Precio de partida: **9,99 €**, que contrastaremos en las entrevistas.
- **Coste al mes:** servidor 0 € (juego de PC, sin servidor) + dominio 0 € + IA/APIs 0 € + otros 0 € = **0 €/mes**.
- **Costes de pago único:** tarifa de Steam de **100 $** por juego (≈ 100 €; se recupera cuando el juego llega a 1.000 $ de ingresos brutos en Steam) + licencia comercial **GameMaker Pro**, de pago único (**≈ 100 $** según el precio anunciado en 2023; a confirmar en gamemaker.io antes de comprar) = **≈ 200 €** en total. Hasta publicar desarrollamos con la versión gratuita (uso no comercial).
- **Presupuesto:** el equipo dispone de 100 €, que cubren la tarifa de Steam. Para la licencia de GameMaker Pro cada integrante aportará 20 € (5 × 20 € = 100 €) antes de publicar.
- **Lo que deja cada copia, tras la comisión de Steam (30 %):** 9,99 € × 0,70 ≈ **7 €** (sin contar impuestos).
- **Copias para no perder dinero (coste ÷ lo que deja cada una):** 200 € ÷ 7 € ≈ **29 copias**.

## Qué ha cambiado desde la v0

- El juego pasa a ser un **juego de resolver puzles** sin viajes en el tiempo ni cambios de estado (decisión 007 en docs/decisiones.md).
- Recortamos el alcance a **un solo nivel** (la casa, con 4 salas) y **un único final**; La 0.1 promete solo lo que ya funciona.
- Hemos afinado las cuentas: la v0 solo contaba los 100 € de Steam y ahora incluimos la licencia comercial de GameMaker, lo que sube el punto de equilibrio de 15 a 29 copias.
- Del plan de cinco estancias que se contó en la entrevista pasamos a **4 salas** (principal, cocina, biblioteca y despacho), cada una en su propio proyecto. Decisiones 005 y 009.
- Tras las dos pruebas con jugadores del 07/12 (ver «Qué hemos aprendido de las pruebas»), no cambia el alcance ni el modelo de ingresos.

## Qué hemos aprendido de las pruebas (ficha v2)

- **Qué hicieron:** dos personas ajenas al curso (25 y 19 años, aficionadas a los juegos de misterio y de pixel art) recorrieron las cuatro salas de la 0.1 y probaron el movimiento y los colliders de cada una.
- **Qué dijeron:** ambas valoraron el pixel art y las colisiones, y no tuvieron problemas con el movimiento. Se confundieron un poco con el puzle de la cocina, que es de prueba y está incompleto.
- **Predisposición a pagar:** las dos muestran una gran predisposición a pagar por un juego así.
- **Qué cambia por ello:** nada en el alcance, porque la 0.1 solo busca evaluar el movimiento, y nada en el modelo de ingresos. Las pruebas no registran una opinión sobre el precio, así que los 9,99 € siguen siendo un supuesto por contrastar.

## El mayor riesgo

Que unir las cuatro salas en un único juego, cuando toque, cueste más de lo previsto: cada miembro desarrolló la suya con sus propios nombres y su propio código de movimiento, y no todos los proyectos usan la misma versión de GameMaker. En esta entrega se presentan por separado (decisión 009); la unión y la normalización quedan para un sprint posterior y se anotarán en docs/decisiones.md.

