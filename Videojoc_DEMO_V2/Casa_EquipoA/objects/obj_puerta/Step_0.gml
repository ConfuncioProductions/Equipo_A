// Si la puerta está cerrada y el jugador está cerca
if (!abierta) {
    var _distancia = distance_to_object(obj_jugador);

    if (_distancia < 32 && keyboard_check_pressed(ord("E"))) {
        // Evitar abrir múltiples ventanas si ya hay una abierta
        if (msg_id == -1 && !instance_exists(obj_dialogo)) {
            msg_id = get_string_async(global.textos.puerta_pregunta, "");
        }
    }
}
