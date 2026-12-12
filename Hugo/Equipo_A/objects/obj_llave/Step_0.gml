if (!descubierta) exit;

var _jugador = noone;
if (variable_global_exists("forma_activa")) {
    if (global.forma_activa == obj_player_humano && instance_exists(obj_player_humano)) {
        _jugador = instance_nearest(x, y, obj_player_humano);
    } else if (global.forma_activa == obj_player && instance_exists(obj_player)) {
        _jugador = instance_nearest(x, y, obj_player);
    }
}

if (_jugador != noone
    && point_distance(x, y, _jugador.x, _jugador.y) <= 24
    && keyboard_check_pressed(ord("Z"))) {
    if (!variable_global_exists("inventario")) {
        global.inventario = [];
    }

    var _ya_tiene_llave = global.tiene_llave;
    if (!_ya_tiene_llave) {
        for (var _item = 0; _item < array_length(global.inventario); _item++) {
            if (global.inventario[_item] == "Llave") {
                _ya_tiene_llave = true;
                break;
            }
        }
    }

    if (!_ya_tiene_llave) {
        global.inventario[array_length(global.inventario)] = "Llave";
    }
    global.tiene_llave = true;
    instance_destroy();
    crear_dialogo(["Has recogido una llave y la has guardado en el inventario."]);
}
