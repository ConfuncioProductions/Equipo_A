archivo_guardado = "guardado.json";

function guardar_estado_juego() {
    var _puerta = instance_find(obj_puerta, 0);
    var _puerta_abierta = true;

    if (_puerta != noone && variable_instance_exists(_puerta, "abierta")) {
        _puerta_abierta = _puerta.abierta;
    }

    var _datos = {
        sala: room_get_name(room),
        jugador_x: instance_exists(obj_jugador) ? obj_jugador.x : 0,
        jugador_y: instance_exists(obj_jugador) ? obj_jugador.y : 0,
        puerta_abierta: _puerta_abierta
    };

    var _json = json_stringify(_datos);

    show_debug_message("RUTA GUARDADO: " + working_directory + archivo_guardado);

    var _archivo = file_text_open_write(archivo_guardado);
    file_text_write_string(_archivo, _json);
    file_text_close(_archivo);
}