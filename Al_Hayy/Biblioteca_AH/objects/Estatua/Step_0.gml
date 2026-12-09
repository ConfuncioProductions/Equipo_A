// Mide la distancia desde el borde de la caja de colisión del objeto hasta el jugador
var _distancia = distance_to_object(obj_jugador);

// Si el jugador está a menos de 32 píxeles de cualquier borde del objeto
if (_distancia < 32) {
    if (keyboard_check_pressed(ord("E"))) {
        // Comprobar que no haya otro diálogo abierto
        if (!instance_exists(obj_dialogo)) {
            var _d = instance_create_layer(x, y, layer, obj_dialogo);
            _d.texto = "Has encontrado un tomo antiguo. Sus páginas están escritas en un idioma olvidado.";
        }
    }
}