/// Estado existencial del protagonista: fantasma (muerto) o vivo.
/// El espejo magico del despacho permitira pasar de uno a otro, y con el
/// cambian los objetos visibles y las colisiones.

function estado_fantasma() { return 0; }
function estado_vivo() { return 1; }

function estado_inicializar() {
    if (global.estado_jugador == undefined) {
        global.estado_jugador = estado_fantasma();
    }
}

function estado_actual() {
    estado_inicializar();
    return global.estado_jugador;
}

function estado_alternar() {
    estado_inicializar();
    global.estado_jugador = (global.estado_jugador == estado_fantasma()) ? estado_vivo() : estado_fantasma();
    return global.estado_jugador;
}

function estado_nombre(e) {
    return (e == estado_vivo()) ? "Vivo" : "Fantasmal";
}
