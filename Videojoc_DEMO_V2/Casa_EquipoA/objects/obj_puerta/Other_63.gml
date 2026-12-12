// Verificar que el evento corresponde a nuestra ventana de la puerta
if (async_load[? "id"] == msg_id) {
    // Restablecer el ID del mensaje
    msg_id = -1;

    // Si el usuario pulsó el botón "Aceptar"
    if (async_load[? "status"]) {
        var _texto_ingresado = async_load[? "result"];

        if (_texto_ingresado == codigo_correcto) {
            abierta = true;
            global.puerta_abierta = true;

            var _d = instance_create_depth(x, y, -10000, obj_dialogo);
            _d.texto = global.textos.puerta_correcta;

            // Destruir la puerta para dejar pasar
            instance_destroy();
        } else {
            // Código incorrecto
            var _d = instance_create_depth(x, y, -10000, obj_dialogo);
            _d.texto = global.textos.puerta_incorrecta;
        }
    }
}
