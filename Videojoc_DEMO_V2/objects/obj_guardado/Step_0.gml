if (msg_t > 0) {
    msg_t--;
    if (msg_t == 0) msg = "";
}

if (variable_global_exists("pedir_carga") && global.pedir_carga == true) {
    iniciar_carga();
}

if (carga_estado >= 0) {
    paso_carga();
}

if (carga_estado == 7) {
    if (global.carga_sala_destino == room) {
        room_restart();
    } else {
        room_goto(global.carga_sala_destino);
    }
    msg = "carga: OK, sala cambiada";
    msg_t = 300;
    pausa = false;
    carga_estado = -1;
}

var _bloqueado = instance_exists(obj_codi_window) || instance_exists(obj_menu_principal) || instance_exists(obj_dialogo);
var _pl = noone;
if (instance_exists(obj_player_humano)) _pl = instance_find(obj_player_humano, 0);
else if (instance_exists(obj_player)) _pl = instance_find(obj_player, 0);
else if (instance_exists(obj_player2)) _pl = instance_find(obj_player2, 0);
else if (instance_exists(Tester)) _pl = instance_find(Tester, 0);

if (_pl != noone) {
    if (variable_instance_exists(_pl, "en_dialogo") && _pl.en_dialogo) _bloqueado = true;
    if (variable_instance_exists(_pl, "menu_espejo") && _pl.menu_espejo) _bloqueado = true;
}
if (variable_global_exists("libreta_fantasma_abierta") && global.libreta_fantasma_abierta) _bloqueado = true;

if (!_bloqueado && keyboard_check_pressed(vk_escape)) {
    pausa = !pausa;
    keyboard_clear(vk_escape);
}

global.juego_en_pausa = pausa;

if (pausa) {
    var _opciones = ["Continuar", "Guardar partida", "Cargar partida"];
    if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
        opcion = (opcion + 1) mod array_length(_opciones);
    }
    if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
        opcion = (opcion + array_length(_opciones) - 1) mod array_length(_opciones);
    }
    if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
        if (opcion == 0) {
            pausa = false;
        } else if (opcion == 1) {
            guardar_partida();
        } else if (hay_guardado()) {
            iniciar_carga();
        } else {
            msg = "No hay partida guardada";
            msg_t = 120;
        }
        keyboard_clear(ord("Z"));
        keyboard_clear(vk_enter);
    }
    if (keyboard_check_pressed(ord("X"))) {
        pausa = false;
        keyboard_clear(ord("X"));
    }
}
