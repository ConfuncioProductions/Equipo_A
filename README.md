# Equipo A — ficha v1 (actualizada el 1 dic 2026)

> Un juego 2D pixel art de investigación, puzles y suspense para PC, hecho en GameMaker: eres un fantasma que no sabe por qué murió y puede viajar al pasado, cuando aún estaba vivo, para descubrirlo. Estado: versión 0.1 = lo que ya funciona (movimiento y colliders) (cuatro salas en proyectos separados, sin unir).

**Equipo:** Salva Llácer Ivars (producto) · Iván Gómez Navarro (pixel art) · Borja Albert Bataller (calidad) · Hugo Signes Sisternes (sistemas de juego) · Al Hayy Castellá García (lead técnico). Detalle y reparto de salas en docs/equipo.md.

## Cómo arrancar la versión 0.1
Hoy hay un proyecto de GameMaker por sala, cada uno en la carpeta de su responsable. Todavía no existe el juego unido.

1. Instala GameMaker (el proyecto de la biblioteca se creó con la versión **2026.0.0.16**; la gratuita basta para probar).
2. Clona el repositorio.
3. Abre el proyecto de la sala que quieras probar y pulsa Ejecutar (F5):
   - Biblioteca: `Al_Hayy/Biblioteca_AH/Biblioteca_AH.yyp`
   - Cocina, despacho y sala principal: pendientes de subir (ver tabla de docs/demo.md).
4. Controles (sala Biblioteca): flechas para mover.

No necesita claves ni servidor (ver .env.example). Unir las salas es una idea de futuro sin fecha: docs/arquitectura.md y docs/convenciones.md.

## El problema

Un jugador aficionado a los juegos indie de misterio y puzles se queda con ganas de investigaciones donde descubrir la verdad dependa de **cuándo** mira y no solo de **dónde** mira. Cuando termina los pocos juegos del género que conoce, le cuesta encontrar uno con una mecánica de tiempo propia, estética pixel art y una historia que le haga sentir curiosidad y tensión.

Comprobado con entrevistas: **todavía no hay entrevistas a jugadores**. El fichero docs/entrevistas/entrevista.md es una entrevista al propio equipo sobre el proyecto. Una prueba con alguien de fuera del curso es un extra sin fecha; si se hace, se registra en docs/entrevistas/.

## Para quién

- **Quién lo usa:** jugadores de PC aficionados a los juegos indie de puzles, misterio y suspense con estética pixel art.
- **Quién paga:** el mismo jugador, comprando el juego una sola vez en Steam.
- **El primer cliente:** jugadores de nuestro entorno (compañeros del ciclo y de clase que juegan a indies de misterio) y comunidades de itch.io y Discord de juegos de puzles y misterio, donde enseñaremos la demo.

## Cómo lo resuelve hoy

El jugador acude a juegos que ya existen y que cubren una parte de lo que busca:

- **Ghost Trick: Phantom Detective:** un fantasma que investiga su propia muerte, muy cercano a nuestra premisa, pero con otra mecánica (manipular objetos para cambiar el destino en los últimos minutos) y sin estética pixel art.
- **Return of the Obra Dinn:** investigación deductiva de muertes con mucha atención al detalle, pero no hay viaje en el tiempo jugable ni un protagonista fantasma.
- **The Last Door:** suspense en pixel art con puzles, pero es una aventura gráfica clásica sin una mecánica propia de presente y pasado.

Ninguno combina las tres cosas a la vez: **protagonista fantasma + pixel art + alternar entre presente y pasado de la misma sala para resolver puzles**. Eso es lo que ofrecemos.

## Nuestra solución

Un juego para PC, hecho en GameMaker, ambientado en una antigua casa familiar. El jugador encarna a un fantasma que investiga su propia muerte: examina pistas, y en forma de fantasma o de vivo (en el pasado) interactúa con distintos elementos para resolver los puzles que lo conectan todo. La casa tiene **4 salas**: principal, cocina, biblioteca y despacho.

## El MVP (3 funciones como máximo)

1. **Explorar y examinar pistas como fantasma:** moverse por las salas 2D, chocar con el entorno y examinar objetos.
2. **Cambiar entre fantasma y vivo (viaje al pasado):** cambiar de estado para ver y hacer cosas que en el otro estado no se pueden.
3. **Un puzle de investigación completo:** combinar pistas para desbloquear un avance de la historia.

**Qué incluye la versión 0.1:** solo lo que ya funciona (movimiento del personaje de prueba y colliders, con gráficos provisionales). Las funciones 2 y 3 son el objetivo del producto, pero **no se prometen en esta versión**: se prueban a futuro, sin fecha. Estado detallado en docs/demo.md.

**Lo que NO hacemos todavía:** varios finales, banda sonora completa, traducción a otros idiomas, mando/gamepad, logros de Steam y publicación en Steam.

## Modelo de ingresos

- **Quién paga, por qué y cuánto:** el jugador compra el juego una vez en Steam, porque quiere una investigación con una mecánica de tiempo propia. Precio de partida: **9,99 €**, que contrastaremos en las entrevistas.
- **Coste al mes:** servidor 0 € (juego de PC, sin servidor) + dominio 0 € + IA/APIs 0 € + otros 0 € = **0 €/mes**.
- **Costes de pago único:** tarifa de Steam de **100 $** por juego (≈ 100 €; se recupera cuando el juego llega a 1.000 $ de ingresos brutos en Steam) + licencia comercial **GameMaker Pro**, de pago único (**≈ 100 $** según el precio anunciado en 2023; a confirmar en gamemaker.io antes de comprar) = **≈ 200 €** en total. Hasta publicar desarrollamos con la versión gratuita (uso no comercial).
- **Presupuesto:** el equipo dispone de 100 €, que cubren la tarifa de Steam. Para la licencia de GameMaker Pro cada integrante aportará 20 € (5 × 20 € = 100 €) antes de publicar.
- **Lo que deja cada copia, tras la comisión de Steam (30 %):** 9,99 € × 0,70 ≈ **7 €** (sin contar impuestos).
- **Copias para no perder dinero (coste ÷ lo que deja cada una):** 200 € ÷ 7 € ≈ **29 copias**.

## Qué ha cambiado desde la v0

- Recortamos el alcance a **un solo nivel** (la casa, con 4 salas) y **un único final**; los finales alternativos quedan para una v2. La 0.1 promete solo lo que ya funciona.
- Hemos afinado las cuentas: la v0 solo contaba los 100 € de Steam y ahora incluimos la licencia comercial de GameMaker, lo que sube el punto de equilibrio de 15 a 29 copias.
- Del plan de cinco estancias que se contó en la entrevista pasamos a **4 salas** (principal, cocina, biblioteca y despacho). Decisión 005 en docs/decisiones.md.
- Las entrevistas con jugadores validarán el precio y la mecánica; lo que digan se anotará aquí en la v2.

## El mayor riesgo

Que la mecánica de **cambiar entre fantasma y vivo** sea demasiado compleja de construir en GameMaker por cinco personas con poco tiempo, y que el juego quede sin su rasgo diferencial. Se planteó un prototipo de una sala con dos estados antes del 17 de noviembre y **no se hizo**: cada sala se desarrolló por separado y hoy no hay mecánica definitiva. Por eso no se promete en la 0.1 (decisión 005); se intentará más adelante y, si no funciona, se simplificará la mecánica y se anotará en docs/decisiones.md.
