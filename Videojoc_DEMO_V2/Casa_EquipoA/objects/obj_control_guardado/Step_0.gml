if (keyboard_check_pressed(vk_escape)) {
    guardar_estado_juego();
    game_end();
}

// F9: empezar una partida nueva (borra el guardado)
if (keyboard_check_pressed(vk_f9)) {
    if (file_exists(archivo_guardado)) {
        file_delete(archivo_guardado);
    }
    no_guardar = true;
    game_restart();
}
