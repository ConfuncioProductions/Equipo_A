// Verificar que el evento corresponde a nuestra ventana de la puerta
if (async_load[? "id"] == msg_id) {
    // Restablecer el ID del mensaje
    msg_id = -1;
    
    // Si el usuario pulsó el botón "Aceptar"
    if (async_load[? "status"]) {
        var _texto_ingresado = async_load[? "result"];
        
        if (_texto_ingresado == codigo_correcto) {
            abierta = true;
            // Opción A: Destruir la puerta para dejar pasar
            instance_destroy();
            
            // Opción B (alternativa): Cambiar sprite a puerta abierta y desactivar colisión
            // sprite_index = spr_puerta_abierta;
            // solid = false;
        } else {
            // Código incorrecto opcional
            var _d = instance_create_layer(x, y, layer, obj_dialogo);
            _d.texto = "El código es incorrecto. La puerta sigue cerrada.";
        }
    }
}