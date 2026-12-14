// 1) Al arrancar el juego: recuperar la partida guardada (solo una vez)
if (!global.partida_cargada) {
    global.partida_cargada = true;

    if (file_exists(archivo_guardado)) {
        var _datos = leer_json(archivo_guardado);

        if (variable_struct_exists(_datos, "pistas")) {
            global.pistas = _datos.pistas;
        }
        if (variable_struct_exists(_datos, "puerta_abierta")) {
            global.puerta_abierta = _datos.puerta_abierta;
        }

        global.spawn_x = _datos.jugador_x;
        global.spawn_y = _datos.jugador_y;

        var _sala_guardada = asset_get_index(_datos.sala);
        if (_sala_guardada != -1 && room != _sala_guardada) {
            room_goto(_sala_guardada);
            exit;
        }
    } else {
        // Partida nueva: texto de bienvenida (sale de datafiles/textos.json)
        crear_dialogo(global.textos.intro);
    }
}

// 2) En cada sala: colocar al jugador donde toca (puerta de entrada o posición guardada)
if (!is_undefined(global.spawn_x) && instance_exists(obj_jugador)) {
    obj_jugador.x = global.spawn_x;
    obj_jugador.y = global.spawn_y;
    global.spawn_x = undefined;
    global.spawn_y = undefined;
}
