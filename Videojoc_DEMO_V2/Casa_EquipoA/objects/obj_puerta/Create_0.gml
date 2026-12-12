abierta = false;
codigo_correcto = "1234" //global.mundo.codigo; // El código sale de datafiles/mundo.json
msg_id = -1; // ID para controlar la ventana de diálogo

// Si la partida guardada ya tenía la puerta abierta, no existe
if (global.puerta_abierta) {
    abierta = true;
    instance_destroy();
}
