// --- EVENTO STEP (obj_dialogo) ---

// 1. SEGURIDAD: Si no hay texto asignado aún, no hace nada
if (array_length(texto) == 0) exit;

var _key_next = keyboard_check_pressed(ord("Z"));
var _key_finish = keyboard_check_pressed(ord("X"));

// 2. Avanzar caracteres (efecto máquina de escribir)
var _texto_completo = texto[pagina];

if (char_actual < string_length(_texto_completo)) {
    char_actual += velocidad_texto;
    
    // Si presiona la tecla mientras se escribe, completa la frase inmediatamente
    if (_key_next || _key_finish) {
        char_actual = string_length(_texto_completo);
    }
} else {
    if (modo_espejo && _key_finish && pagina == array_length(texto) - 1) {
        if (instance_exists(obj_player_humano)) obj_player_humano.en_dialogo = false;
        if (instance_exists(obj_player)) obj_player.en_dialogo = false;
        keyboard_clear(ord("X"));
        if (fuente_dialogo >= 0) font_delete(fuente_dialogo);
        instance_destroy();
        exit;
    }

    // Si la frase actual ya se terminó de escribir y presiona avanzar
    if (_key_next) {
        pagina++;
        char_actual = 0;
        
        // Si no quedan más páginas por mostrar, cerramos el diálogo
        if (pagina >= array_length(texto)) {
            if (modo_espejo && forma_destino != noone) {
                var _x_actual = x;
                var _y_actual = y;

                if (instance_exists(obj_player_humano)) {
                    _x_actual = obj_player_humano.x;
                    _y_actual = obj_player_humano.y;
                } else if (instance_exists(obj_player)) {
                    _x_actual = obj_player.x;
                    _y_actual = obj_player.y;
                }

                if (forma_destino == obj_player) {
                    var _humano = instance_exists(obj_player_humano) ? obj_player_humano : noone;
                    var _dir_humano = _humano != noone ? _humano.direccion_humano : "down";
                    var _fantasma = instance_create_layer(_x_actual, _y_actual, "capa_fantasma", obj_player);
                    _fantasma.en_dialogo = false;
                    _fantasma.animacion_cambio_forma = 12;
                    _fantasma.escala_y_cambio_forma = _humano != noone
                        && variable_instance_exists(_humano, "escala_y_cambio_forma")
                        ? _humano.escala_y_cambio_forma
                        : _fantasma.image_yscale;
                    _fantasma.image_alpha = 0;
                    _fantasma.image_yscale = _fantasma.escala_y_cambio_forma * 0.2;
                    _fantasma.image_blend = make_color_rgb(140, 220, 255);
                    _fantasma.bloquear_paso_cambio = true;
                    _fantasma.preservar_posicion_cambio = true;
                    _fantasma.posicion_cambio_x = _x_actual;
                    _fantasma.posicion_cambio_y = _y_actual;
                    if (_dir_humano == "up") _fantasma.direccion_fantasma = 24;
                    else if (_dir_humano == "left" || _dir_humano == "up_left" || _dir_humano == "down_left") _fantasma.direccion_fantasma = 8;
                    else if (_dir_humano == "right" || _dir_humano == "up_right" || _dir_humano == "down_right") _fantasma.direccion_fantasma = 16;
                    else _fantasma.direccion_fantasma = 0;
                    if (_humano != noone) instance_destroy(_humano);
                } else if (forma_destino == obj_player_humano) {
                    var _fantasma = instance_exists(obj_player) ? obj_player : noone;
                    var _dir_fantasma = _fantasma != noone ? _fantasma.direccion_fantasma : 0;
                    var _humano = instance_create_layer(_x_actual, _y_actual, "Instances", obj_player_humano);
                    _humano.en_dialogo = false;
                    _humano.animacion_cambio_forma = 12;
                    _humano.escala_y_cambio_forma = _fantasma != noone
                        && variable_instance_exists(_fantasma, "escala_y_cambio_forma")
                        ? _fantasma.escala_y_cambio_forma
                        : _humano.image_yscale;
                    _humano.image_alpha = 0;
                    _humano.image_yscale = _humano.escala_y_cambio_forma * 0.2;
                    _humano.image_blend = make_color_rgb(140, 220, 255);
                    _humano.bloquear_paso_cambio = true;
                    if (_dir_fantasma == 24) _humano.direccion_humano = "up";
                    else if (_dir_fantasma == 8) _humano.direccion_humano = "left";
                    else if (_dir_fantasma == 16) _humano.direccion_humano = "right";
                    else _humano.direccion_humano = "down";
                    if (_fantasma != noone) instance_destroy(_fantasma);
                }
            }

            // Devolver el control al personaje activo
            if (instance_exists(obj_player_humano)) {
                obj_player_humano.en_dialogo = false;
            }
            if (instance_exists(obj_player)) {
                obj_player.en_dialogo = false;
            }
            
            // LIMPIAR LA PULSACIÓN para que el jugador no reabra el diálogo en este mismo frame
            keyboard_clear(ord("Z"));
            
            if (fuente_dialogo >= 0) {
                font_delete(fuente_dialogo);
            }
            instance_destroy();
        }
    }
}