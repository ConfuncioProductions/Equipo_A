// Este control es persistente: solo debe existir uno aunque se vuelva a entrar en la sala inicial
if (instance_number(obj_control_guardado) > 1) {
    instance_destroy();
    exit;
}

archivo_guardado = "guardado.json";
no_guardar = false;

// Lee un .json (de datafiles o de la carpeta de guardado) y lo devuelve como struct
function leer_json(_nombre) {
    var _archivo = file_text_open_read(_nombre);
    var _json = "";
    while (!file_text_eof(_archivo)) {
        _json += file_text_read_string(_archivo);
        file_text_readln(_archivo);
    }
    file_text_close(_archivo);
    return json_parse(_json);
}

// Abre un cuadro de texto
function crear_dialogo(_texto) {
    var _d = instance_create_depth(0, 0, -10000, obj_dialogo);
    _d.texto = _texto;
}

function guardar_estado_juego() {
    var _datos = {
        sala: room_get_name(room),
        jugador_x: instance_exists(obj_jugador) ? obj_jugador.x : 0,
        jugador_y: instance_exists(obj_jugador) ? obj_jugador.y : 0,
        puerta_abierta: global.puerta_abierta,
        pistas: global.pistas
    };

    var _json = json_stringify(_datos);

    show_debug_message("RUTA GUARDADO: " + working_directory + archivo_guardado);

    var _archivo = file_text_open_write(archivo_guardado);
    file_text_write_string(_archivo, _json);
    file_text_close(_archivo);
}

// Los datos del juego salen de ficheros del proyecto (datafiles), no de valores escritos aquí
global.textos = leer_json("textos.json");
global.mundo = leer_json("mundo.json");

global.pistas = [];
global.puerta_abierta = false;
global.partida_cargada = false;
global.spawn_x = undefined;
global.spawn_y = undefined;

// La GUI (cuadros de texto) se dibuja con el tamaño de la sala
display_set_gui_size(672, 384);
