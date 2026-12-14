// Mide la distancia desde el borde de la caja de colisión del objeto hasta el jugador
var _distancia = distance_to_object(obj_jugador);

// Si el jugador está cerca del objeto y pulsa E
if (_distancia < radio_examen && keyboard_check_pressed(ord("E"))) {
    // Comprobar que no haya otro diálogo abierto
    if (!instance_exists(obj_dialogo)) {
        // El texto sale de datafiles/textos.json con la clave "Sala.objeto"
        var _clave = room_get_name(room) + "." + object_get_name(object_index);

        if (variable_struct_exists(global.textos, _clave)) {
            var _d = instance_create_depth(x, y, -10000, obj_dialogo);
            _d.texto = variable_struct_get(global.textos, _clave);

            // Anotamos lo examinado: se guarda con la partida
            if (!array_contains(global.pistas, _clave)) {
                array_push(global.pistas, _clave);
            }
        }
    }
}
