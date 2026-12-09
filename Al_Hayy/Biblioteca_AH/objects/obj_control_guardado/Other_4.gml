if (file_exists(archivo_guardado)) {
    var _archivo = file_text_open_read(archivo_guardado);
    var _json = "";
    while (!file_text_eof(_archivo)) {
        _json += file_text_read_string(_archivo);
        file_text_readln(_archivo);
    }
    file_text_close(_archivo);

    var _datos = json_parse(_json);
    var _sala_guardada = asset_get_index(_datos.sala);

    if (_sala_guardada != -1 && room != _sala_guardada) {
        room_goto(_sala_guardada);
        exit;
    }

    if (instance_exists(obj_jugador)) {
        obj_jugador.x = _datos.jugador_x;
        obj_jugador.y = _datos.jugador_y;
    }

    var _puerta = instance_find(obj_puerta, 0);
    if (_puerta != noone) {
        _puerta.abierta = _datos.puerta_abierta;
        if (_puerta.abierta) {
            instance_destroy(_puerta);
        }
    }
}