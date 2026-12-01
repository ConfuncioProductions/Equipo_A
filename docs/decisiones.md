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

## 005 · Alcance de la 0.1: lo que ya funciona (01/12/2026)
- Decisión: lo prometido en la 0.1 es lo que hay funcionando hoy: personaje de prueba con movimiento básico, restricciones de movimiento con colliders y gráficos provisionales. Es el máximo que se esperaba en este sprint. Lo que no está colocado en la sala no se considera implementado.
- La casa tiene 4 salas (principal, cocina, biblioteca y despacho), cada una desarrollada por una persona en su propio proyecto de GameMaker. Iván hace solo el pixel art. Pasamos de las cinco estancias de la entrevista a cuatro.
- Extras sin compromiso ni fecha: interacciones con objetos (estatua, diálogo, puerta con código; existen como objetos pero no están colocados en la sala), cambio fantasma/vivo, puzles de la historia, diario de pistas, guardado y unir las salas en un proyecto común. Cada miembro los prueba a su manera y no hay consenso; se incluirán ahora, más adelante o nunca.
- Se simula: el personaje (uno de prueba en cada sala) y los gráficos que aún no están listos.
- Por qué: prometer solo lo que existe evita enseñar el 14 algo que no funciona. Esto sustituye a la 004.

## 006 · Salas en proyectos separados (01/12/2026)
- Decisión: de momento cada sala sigue en el proyecto de su responsable, con su propio código y sus propios nombres. No se normaliza ni se une nada como compromiso del sprint.
- Por qué: no hay consenso sobre cómo unificar el movimiento, los nombres y las interacciones, y hacerlo a la fuerza antes de la demo arriesga lo que ya funciona.
- Si se decide unirlas, la propuesta de reglas está en docs/convenciones.md y se anotará aquí como una decisión nueva.
