var _jugador = noone;
if (variable_global_exists("forma_activa")) {
    if (global.forma_activa == obj_player_humano && instance_exists(obj_player_humano)) {
        _jugador = instance_nearest(x, y, obj_player_humano);
    } else if (global.forma_activa == obj_player && instance_exists(obj_player)) {
        _jugador = instance_nearest(x, y, obj_player);
    }
}

var _tiene_llave = global.tiene_llave;
if (!_tiene_llave && variable_global_exists("inventario")) {
    for (var _item = 0; _item < array_length(global.inventario); _item++) {
        if (global.inventario[_item] == "Llave") {
            _tiene_llave = true;
            break;
        }
    }
}

var _esta_en_la_puerta = _jugador != noone
    && collision_rectangle(
        _jugador.bbox_left - 2,
        _jugador.bbox_top - 2,
        _jugador.bbox_right + 2,
        _jugador.bbox_bottom + 2,
        id,
        false,
        false
    ) != noone;

var _ha_entrado = _jugador != noone
    && collision_rectangle(
        _jugador.bbox_left,
        _jugador.bbox_top,
        _jugador.bbox_right,
        _jugador.bbox_bottom,
        id,
        false,
        false
    ) != noone;

if (global.bloquear_transicion_puerta && !_ha_entrado) {
    global.bloquear_transicion_puerta = false;
}

if (abriendo) {
    image_index = min(image_index + 0.25, image_number - 1);
    if (image_index >= image_number - 1) {
        image_index = image_number - 1;
        abriendo = false;
        puerta_abierta = true;
    }
}

if (puerta_abierta && _ha_entrado && !global.bloquear_transicion_puerta) {
    global.bloquear_transicion_puerta = true;
    if (room == Room1) {
        global.room1_forma = global.forma_activa;
        if (!global.room_cocina_visitada) {
            global.entrada_x = x;
            global.entrada_y = y + 64;
        } else {
            global.entrada_x = -1;
            global.entrada_y = -1;
            global.forma_activa = global.room_cocina_forma;
        }
        guardar_partida();
        room_goto(rm_cocina);
    } else {
        global.room_cocina_forma = global.forma_activa;
        if (!global.room1_visitada) {
            global.entrada_x = x;
            global.entrada_y = y + 64;
        } else {
            global.entrada_x = -1;
            global.entrada_y = -1;
            global.forma_activa = global.room1_forma;
        }
        guardar_partida();
        room_goto(Room1);
    }
    exit;
}

if (_esta_en_la_puerta && !puerta_abierta && !abriendo && keyboard_check_pressed(ord("Z"))) {
    if (room == rm_cocina || _tiene_llave) {
        image_index = 0;
        abriendo = true;
    } else {
        crear_dialogo(["Necesitas la llave para abrir esta puerta."]);
    }
}
