# Decisiones del equipo
Una decisión por bloque, con fecha. No se borran: si cambiamos de idea, se añade otra.

## 001 · Por qué esta idea (19/10/2026) — parte sustituida por la 007 (02/12/2026)
- Decisión: juego 2D pixel art de investigación, puzles y suspense donde el protagonista es un fantasma que investiga su muerte y viaja al pasado. Descartada: un juego de plataformas de acción 2D.
- Nota del 02/12: el fantasma y el viaje al pasado quedan sustituidos por la decisión 007. Se mantiene el motivo de elegir un juego de puzles frente a uno de plataformas.
- Por qué: con solo 100 € de presupuesto y cinco personas, un juego de investigación necesita pocos escenarios y poca animación, mientras que las plataformas piden mucho arte animado y ajuste fino. Además, un juego de PC no necesita servidor ni cobros recurrentes, y la mecánica de presente y pasado es nuestro rasgo diferencial frente a los juegos del género que conocemos.

## 002 · El stack (03/11/2026)
- Producto de tipo juego, equipo de 5.
- Decisión: GameMaker (lenguaje GML) para el juego en PC + Git/GitHub para el trabajo en equipo + publicación en Steam.
- Por qué: es lo más aburrido que funciona para un juego 2D pixel art en PC; Hugo lo conoce y puede guiar al resto, y se desarrolla gratis hasta el momento de publicar.
- Descartado: Unity, por ser demasiado pesado para un juego 2D con poco tiempo; y Godot, que es gratuito y buena opción, pero nadie del equipo lo domina. Godot queda como plan B si la licencia comercial de GameMaker fuera un problema.
- Nos obliga a aprender: GML a fondo y trabajar con GameMaker en Git sin pisarnos los ficheros del proyecto; lo aprende todo el equipo, con Hugo como referencia, a demás Hugo se especializa en el sistema de estados presente/pasado (sustituido por la 007: ya no hay estados presente/pasado).

*(Corrección del 08/12: donde decía Iván debía decir Hugo. Era una errata)*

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

## 005 · Alcance de la 0.1: lo que ya funciona (01/12/2026) — en parte sustituida por la 012 (12/12/2026)
- Decisión: lo prometido en la 0.1 es lo que hay funcionando hoy: personaje de prueba con movimiento básico, restricciones de movimiento con colliders y gráficos provisionales. Es el máximo que se esperaba en este sprint. Lo que no está colocado en la sala no se considera implementado.
- La casa tiene 4 salas (principal, cocina, biblioteca y despacho), cada una desarrollada por una persona en su propio proyecto de GameMaker. Iván hace solo el pixel art. Pasamos de las cinco estancias de la entrevista a cuatro.
- Extras sin compromiso ni fecha: interacciones con objetos (estatua, diálogo, puerta con código; existen como objetos pero no están colocados en la sala), cambio fantasma/vivo (descartado el 02/12: decisión 007), puzles de la historia y guardado. Unir las salas en un proyecto común dejó de ser un extra (decisión 008) y volvió a serlo con la 009. Cada miembro los prueba a su manera y no hay consenso; se incluirán ahora, más adelante o nunca. (El guardado de la biblioteca ya está implementado: decisión 010.)
- Se simula: el personaje (uno de prueba en cada sala) y los gráficos que aún no están listos.
- Por qué: prometer solo lo que existe evita enseñar el 14 algo que no funciona. Esto sustituye a la 004.

## 006 · Salas en proyectos separados (01/12/2026) — sustituida por la 008 (02/12/2026)
- Decisión: de momento cada sala sigue en el proyecto de su responsable, con su propio código y sus propios nombres. No se normaliza ni se une nada como compromiso del sprint.
- Por qué: no hay consenso sobre cómo unificar el movimiento, los nombres y las interacciones, y hacerlo a la fuerza antes de la demo arriesga lo que ya funciona.
- Si se decide unirlas, la propuesta de reglas está en docs/convenciones.md y se anotará aquí como una decisión nueva.

## 007 · Concepto: juego de resolver puzles (02/12/2026)
- Sustituye a: la parte de la 001 que hacía del protagonista un fantasma que viaja al pasado, a la mención de estados presente/pasado de la 002 y al cambio fantasma/vivo como extra de la 005.
- Decisión: el juego es un juego de resolver puzles en 2D y pixel art. Una persona va resolviendo puzles, se encuentra con distintos misterios y, al final, descubre la verdad de lo que ha pasado y por qué está en la casa. No hay viajes en el tiempo ni cambios de estado.
- Por qué: la mecánica de cambio de estado no existe en el proyecto y no hay consenso sobre cómo construirla; el equipo prefiere centrar el juego en los puzles y en una historia que se descubre al resolverlos.
- Qué cambia en la documentación: README (ficha), docs/demo.md, docs/entrevistas/entrevista.md, docs/equipo.md y docs/convenciones.md.
- Qué no cambia: GameMaker, las 4 salas, el presupuesto y el alcance de la 0.1 (decisión 005).

## 008 · La 0.1 es un único juego con las 4 salas unidas y ejecutable (02/12/2026) — sustituida por la 009 (05/12/2026)
- Sustituye a: la 006 (salas en proyectos separados, sin unir) y a la parte de la 005 que dejaba la unión de las salas como extra.
- Decisión: la 0.1 se presenta como un único juego de GameMaker con las 4 salas (principal, cocina, biblioteca y despacho) unidas y accesibles desde el juego, y se entrega también como ejecutable de Windows generado desde main, con versión y fecha en el README. El contenido sigue siendo el de la 005: personaje de prueba, movimiento, colliders y gráficos provisionales.
- Por qué: el juego se promete con 4 salas, así que todas deben poder recorrerse desde el propio juego, y el ejecutable permite probarlo sin abrir GameMaker.
- No cambia: cada sala conserva el código y los nombres de su responsable; normalizarlos (docs/convenciones.md) queda para un sprint posterior. Las interacciones con objetos, los puzles y el guardado siguen siendo extras sin fecha.

## 009 · La 0.1 son 4 proyectos separados, sin unir ni ejecutable (05/12/2026) — sustituida por la 011 (12/12/2026)
- Sustituye a: la 008 (un único juego con las 4 salas unidas y ejecutable de Windows).
- Decisión: la 0.1 se presenta como cuatro proyectos de GameMaker independientes, uno por sala (principal, cocina, biblioteca y despacho), cada uno en la carpeta de su responsable. Unir las salas en un único juego y generar un ejecutable de Windows dejan de prometerse en este sprint y pasan a extras sin fecha.
- Por qué: el profesor indicó en clase el 04/12 que la demo puede enseñarse con los proyectos separados; no hace falta unirlos en un único ejecutable para esta entrega.
- No cambia: el contenido prometido de la 0.1 sigue siendo el de la 005 (personaje de prueba, movimiento, colliders y gráficos provisionales en cada sala). Cada sala conserva su código y sus nombres.
- Lo siguiente: cuando se decida unirlas, se anotará como una decisión nueva (propuesta de reglas en docs/convenciones.md).

## 010 · El guardado de la biblioteca entra en la 0.1 (09/12/2026) — en parte sustituida por la 012 (12/12/2026)
- Sustituye a: la parte de la 005 y de la 009 que dejaba el guardado como extra.
- Decisión: la sala de la biblioteca guarda la partida al salir (con ESC o al cerrar el juego): sala, posición del personaje y estado de la puerta, en el fichero `guardado.json`, y la recupera al volver a abrirla. Solo la biblioteca guarda; las demás salas no guardan nada y no lo prometen.
- Por qué: está implementado en el proyecto de la biblioteca y permite comprobar en la demo que el progreso sigue ahí tras cerrar y reabrir.
- No cambia: el resto de la 005 y la 009. La estatua y la puerta con código siguen sin colocarse en la sala, así que el estado de la puerta se guarda pero todavía no tiene efecto visible.

## 011 · La 0.1 es un único juego con las salas conectadas (12/12/2026)
- Sustituye a: la 009 (cuatro proyectos separados, sin unir ni ejecutable).
- Decisión: la 0.1 se presenta como un único proyecto de GameMaker, `Videojoc_DEMO_V2/Casa_EquipoA/Casa_EquipoA.yyp`, con cinco salas conectadas: `Salon` (sala inicial) lleva a `Pasillo`; el pasillo lleva a `Cocina` y a `Biblioteca`; la biblioteca tiene una segunda salida, con puerta de código, que lleva a `Despacho`. El pasillo es una sala nueva que sirve de unión; la casa sigue siendo la de 4 salas principales. También se entrega un ejecutable de Windows, `Casa_EquipoA.exe`, generado con GameMaker 2026.0.0.16 el 12/12/2026 y subido a la raíz de main, con su versión y su fecha en el README.
- Reglas del juego unido: movimiento, colisiones, nombres y métodos son los de la biblioteca (`obj_jugador`, `obj_colision`, un evento de colisión por cada obstáculo, `obj_dialogo`, `obj_puerta`, `obj_control_guardado`), para que el lead técnico pueda modificarlo a mano. Los sprites son los de Iván; donde Iván no tiene pieza se usan los auxiliares de cada sala (personaje y puerta de Hugo, muebles de cocina de Borja).
- Por qué: el juego se promete con sus salas y todas deben poder recorrerse desde el propio juego; con una sola base de código y los nombres de la biblioteca, la unificación que proponían la 006 y docs/convenciones.md queda resuelta.
- No cambia: los proyectos de cada sala siguen en la carpeta de su responsable como origen. La fusión previa de los cuatro proyectos (`Videojoc_DEMO_V2` del PR #23, sin conexión entre salas) queda sustituida por este juego, que ocupa la misma carpeta, y se conserva solo en el historial de Git.

## 012 · La 0.1 promete moverse por las salas, el guardado y una puerta con código provisional (12/12/2026) — en parte sustituida por la 014 (12/12/2026)
- Sustituye a: la parte de la 005 y de la 009 que dejaba el guardado y las puertas fuera de la 0.1, y la parte de la 010 que limitaba el guardado a la biblioteca.
- Decisión: la 0.1 promete la función 1 del MVP: moverse y chocar con el entorno por las cinco salas. Además, `guardado.json` guarda en todo el juego la sala, la posición, la puerta abierta y lo examinado, y se recupera al reabrir; y la puerta de la biblioteca responde a un código provisional (1234) y da paso al despacho. Examinar objetos con E (textos de `datafiles/textos.json`) y los cuatro sellos con su contador existen como pruebas y no se prometen; el puzle definitivo no está decidido.
- Por qué: es lo que funciona hoy y se puede enseñar en vivo; los textos y el puzle se rehacerán cuando haya consenso sobre ellos.
- No cambia: el concepto de la 007 (juego de resolver puzles, sin fantasma ni cambios de estado) ni el presupuesto.

## 013 · Qué se deja fuera al unir las salas (12/12/2026)
- Decisión: quedan fuera de la 0.1 y no se prometen: un puzle definitivo (los sellos y su contador son una prueba); examinar objetos y leer su texto; las pantallas de prueba de la cocina (Borja); la introducción de despertar, el espejo, el inventario, el cambio de forma y la llave con puerta de la sala principal (Hugo); la dinámica de dos estados del despacho (Salva); y un menú principal.
- Por qué: usan nombres y código distintos de los de la biblioteca o aún no están decididos, y cada uno necesita adaptarse sala a sala; la 0.1 se centra en un recorrido comprobable de punta a punta.
- Dónde siguen: en los proyectos de origen de cada sala, descritos en docs/arquitectura.md.
- Primer paso del siguiente sprint: que una persona ajena al equipo y a su entorno cercano juegue el ejecutable y quede registrada en docs/entrevistas/.


## 014 · El código de la puerta pasa a ser 7315 y el precio se contrasta (12/12/2026)
- Sustituye a: la parte de la 012 que fijaba el código provisional de la puerta en 1234.
- Decisión: el código de la puerta de la biblioteca (`datafiles/mundo.json`) pasa a ser 7315, el que forman las pistas repartidas por las salas. Sigue siendo provisional y no se promete como puzle (decisión 013).
- Por qué: en la prueba unida del 12/12 las dos personas tuvieron que preguntar el código, porque las pistas daban 7-3-1-5 y la puerta aceptaba 1234. Con el código alineado volvieron a probarlo y lo dedujeron sin preguntar. En esa segunda prueba dijeron también que pagarían 9,99 € por el juego terminado.
- No cambia: el alcance de la 0.1 (decisiones 012 y 013), el precio de partida de 9,99 € ni el punto de equilibrio de ≈ 29 copias.
- Lo siguiente: repetir la prueba con alguien ajeno al equipo y a su entorno cercano.
