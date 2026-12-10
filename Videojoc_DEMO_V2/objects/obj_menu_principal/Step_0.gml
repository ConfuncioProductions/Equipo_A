var _opciones = ["Nueva partida", "Continuar", "Salir"];
if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
    opcion = (opcion + 1) mod array_length(_opciones);
}
if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
    opcion = (opcion + array_length(_opciones) - 1) mod array_length(_opciones);
}
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"))) {
    if (opcion == 0) {
        partida_nueva();
    } else if (opcion == 1) {
        global.pedir_carga = true;
    } else {
        game_end();
    }
    keyboard_clear(vk_enter);
    keyboard_clear(ord("Z"));
}
