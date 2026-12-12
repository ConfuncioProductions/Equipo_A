/// Orden de dibujo de una vista cenital: lo que esta mas abajo (mayor Y) se
/// dibuja delante. En GameMaker la profundidad menor se dibuja delante, asi que
/// la profundidad de un objeto es la Y negada.
///
/// `extra` permite corregir la profundidad de un objeto que debe quedar
/// delante de otro (por ejemplo, una planta encima de una estanteria).

function profundidad_aplicar(inst, extra) {
    inst.depth = -inst.y + extra;
}
