# Decisiones del equipo
Una decisión por bloque, con fecha. No se borran: si cambiamos de idea, se añade otra.

## 001 · Por qué esta idea (19/10/2026)
- Decisión: juego 2D pixel art de investigación, puzles y suspense donde el protagonista es un fantasma que investiga su muerte y viaja al pasado. Descartada: un juego de plataformas de acción 2D.
- Por qué: con solo 100 € de presupuesto y cinco personas, un juego de investigación necesita pocos escenarios y poca animación, mientras que las plataformas piden mucho arte animado y ajuste fino. Además, un juego de PC no necesita servidor ni cobros recurrentes, y la mecánica de presente y pasado es nuestro rasgo diferencial frente a los juegos del género que conocemos.

## 002 · El stack (03/11/2026)
- Producto de tipo juego, equipo de 5.
- Decisión: GameMaker (lenguaje GML) para el juego en PC + Git/GitHub para el trabajo en equipo + publicación en Steam.
- Por qué: es lo más aburrido que funciona para un juego 2D pixel art en PC; Iván lo conoce y puede guiar al resto, y se desarrolla gratis hasta el momento de publicar.
- Descartado: Unity, por ser demasiado pesado para un juego 2D con poco tiempo; y Godot, que es gratuito y buena opción, pero nadie del equipo lo domina. Godot queda como plan B si la licencia comercial de GameMaker fuera un problema.
- Nos obliga a aprender: GML a fondo y trabajar con GameMaker en Git sin pisarnos los ficheros del proyecto; lo aprende todo el equipo, con Iván como referencia, y Hugo se especializa en el sistema de estados presente/pasado.
- Lo que NO se construye todavía: más de un escenario, varios finales, gamepad, logros de Steam y la publicación en Steam.

## 003 · Presupuesto y licencia (03/11/2026)
- Decisión: la tarifa de Steam (100 $) sale del presupuesto del equipo (100 €); la licencia comercial de GameMaker Pro (≈ 100 $, a confirmar) se cubre con 20 € por integrante antes de publicar.
- Por qué: hasta publicar basta la versión gratuita (uso no comercial), así que el gasto se retrasa hasta tener un juego que merezca la pena.

## 004 · Lo que entra en la 0.1 (30/11/2026) — sustituida por la 005 (01/12/2026)
- Entra: 4 salas con funciones básicas de movimiento del sujeto de prueba, interacción con objetos, físicas básicas y restricciones con el entorno.
- Se simula: arte provisional en algunas salas por no contar con los sprites definitivos.
- Se queda fuera: varios finales y banda sonora.
- Las salas se mantienen en proyectos separados. Todavía no se aunan en el proyecto final.
- Lo revisamos el jueves 3 de diciembre: lo que no esté en marcha, se recorta.
- Nota del 01/12: la versión inicial de esta decisión decía «la 0.1 es una sala»; era un error y se corrigió. El alcance detallado está en la 005.

## 005 · Alcance real de la 0.1: 4 salas (01/12/2026)
- Decisión: la casa tiene 4 salas (principal, cocina, biblioteca y despacho), cada una desarrollada por una persona en su propio proyecto de GameMaker. Iván hace solo el pixel art. Pasamos de las cinco estancias de la entrevista (salón, cocina, sala de juegos, biblioteca y oficina) a cuatro.
- Entra en la 0.1: movimiento básico del personaje de prueba, colisiones con el entorno (colliders), interacciones básicas con objetos y gráficos provisionales.
- Se simula: el personaje (uno de prueba en cada sala) y los gráficos que aún no están listos.
- Se queda fuera de la 0.1 si no llega: mecánica definitiva de cambio fantasma/vivo, puzle completo de la historia, final, sala de juegos, banda sonora.
- Por qué: es lo que hay construido y lo que se puede unir y enseñar en dos semanas; las cinco estancias exigían más arte y más código del que cabe.

## 006 · Cómo se unen las salas (01/12/2026)
- Decisión: el lead técnico crea un proyecto común en `Juego/` con los objetos compartidos (jugador, sólidos, diálogo, puertas, estado y guardado). Cada persona exporta su sala como paquete local de GameMaker y el lead la importa, o la adapta ella misma siguiendo docs/convenciones.md.
- Por qué: cada miembro ha usado sus propios nombres y su propio código de movimiento; unir sin reglas obliga a deshacer choques de nombres en los .yyp. Quien adapta su sala ya sabe cómo funciona.
- Mientras tanto, cada sala sigue en su carpeta. Fecha objetivo: proyecto común creado y con la biblioteca dentro el jueves 3/12; el resto de salas, en cuanto se suban y antes del sábado 12/12.

## 007 · Cambio fantasma/vivo y plan si no llega (01/12/2026)
- Decisión: prototipo mínimo en una sola sala (una variable de estado que cambia sprites y objetos activos) antes del 10/12.
- Si no llega: la demo del 14 muestra exploración e interacción, y se dice en voz alta que el cambio de estado y el puzle de la historia están pendientes. El prototipo del 17 de noviembre que se prometió en el README no se hizo.
