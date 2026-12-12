function crear_dialogo(_array_textos) {
    if (!instance_exists(obj_dialogo)) {
        var _inst = instance_create_layer(0, 0, "Instances", obj_dialogo);
        _inst.texto = _array_textos;
        _inst.modo_espejo = false;
        _inst.forma_destino = noone;
        
        // Bloquear el movimiento del personaje activo mientras habla
        if (instance_exists(obj_player_humano)) {
            obj_player_humano.en_dialogo = true;
        }
        if (instance_exists(obj_player)) {
            obj_player.en_dialogo = true;
        }
    }
}

function crear_dialogo_espejo(_array_textos, _forma_destino) {
    if (!instance_exists(obj_dialogo)) {
        var _inst = instance_create_layer(0, 0, "Instances", obj_dialogo);
        _inst.texto = _array_textos;
        _inst.modo_espejo = true;
        _inst.forma_destino = _forma_destino;

        if (instance_exists(obj_player_humano)) {
            obj_player_humano.en_dialogo = true;
            obj_player_humano.menu_espejo = false;
        }
        if (instance_exists(obj_player)) {
            obj_player.en_dialogo = true;
            obj_player.menu_espejo = false;
        }
    }
}