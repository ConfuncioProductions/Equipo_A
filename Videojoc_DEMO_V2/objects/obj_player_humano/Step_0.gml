if (variable_global_exists("juego_en_pausa") && global.juego_en_pausa) {
    exit;
}

// --- EVENTO STEP (obj_player_humano) ---

if (global.forma_activa != obj_player_humano) {
    instance_destroy();
    exit;
}

if (variable_instance_exists(id, "animacion_cambio_forma") && animacion_cambio_forma > 0) {
    animacion_cambio_forma -= 1;
    var _progreso_cambio = 1 - animacion_cambio_forma / 12;
    image_alpha = _progreso_cambio;
    image_yscale = escala_y_cambio_forma * lerp(0.2, 1, _progreso_cambio);
    image_blend = merge_color(make_color_rgb(140, 220, 255), c_white, _progreso_cambio);
    if (animacion_cambio_forma == 0) {
        image_alpha = 1;
        image_yscale = escala_y_cambio_forma;
        image_blend = c_white;
    }
}

var _nota_slot = -1;
if (variable_global_exists("inventario")) {
    for (var _item = 0; _item < array_length(global.inventario); _item++) {
        if (global.inventario[_item] == "Nota 1") {
            _nota_slot = _item;
            break;
        }
    }
}
var _nota_tecla = -1;
if (_nota_slot >= 0 && _nota_slot < 9) {
    _nota_tecla = ord(string(_nota_slot + 1));
}

if (variable_global_exists("nota1_abierta") && global.nota1_abierta) {
    if ((_nota_tecla != -1 && keyboard_check_pressed(_nota_tecla)) || keyboard_check_pressed(ord("Z"))) {
        global.nota1_abierta = false;
        if (_nota_tecla != -1) keyboard_clear(_nota_tecla);
        keyboard_clear(ord("Z"));
    }
    exit;
}

if (_nota_tecla != -1 && keyboard_check_pressed(_nota_tecla)) {
    global.nota1_abierta = true;
}

// Menu de confirmacion del espejo
if (menu_espejo) {
    if (keyboard_check_pressed(ord("Z"))) crear_dialogo_espejo(["Este espejo emana una aura extraña...", "¿Quieres atravesarlo?"], obj_player);
    if (keyboard_check_pressed(ord("X"))) {
        menu_espejo = false;
        en_dialogo = false;
        keyboard_clear(ord("X"));
    }
    exit;
}

// 0. Si está en un diálogo, detiene la animación y sale
if (en_dialogo) {
    image_speed = 0;
    image_index = 0;
    exit;
}

// Evita que el personaje recién creado se mueva en el mismo fotograma del cambio
if (bloquear_paso_cambio) {
    bloquear_paso_cambio = false;
    exit;
}

// Cambiar al fantasma sin avanzar ni un píxel durante este fotograma
if (keyboard_check_pressed(ord("Q"))) {
    var _fantasma = instance_create_layer(x, y, "Instances", obj_player);
    _fantasma.en_dialogo = en_dialogo;
    _fantasma.image_xscale = 1;
    _fantasma.image_yscale = image_yscale;
    _fantasma.animacion_cambio_forma = 12;
    _fantasma.escala_y_cambio_forma = variable_instance_exists(id, "escala_y_cambio_forma")
        ? escala_y_cambio_forma
        : _fantasma.image_yscale;
    _fantasma.image_alpha = 0;
    _fantasma.image_yscale = _fantasma.escala_y_cambio_forma * 0.2;
    _fantasma.image_blend = make_color_rgb(140, 220, 255);
    _fantasma.bloquear_paso_cambio = true;
    if (direccion_humano == "up") _fantasma.direccion_fantasma = 24;
    else if (direccion_humano == "left" || direccion_humano == "up_left" || direccion_humano == "down_left") _fantasma.direccion_fantasma = 8;
    else if (direccion_humano == "right" || direccion_humano == "up_right" || direccion_humano == "down_right") _fantasma.direccion_fantasma = 16;
    else _fantasma.direccion_fantasma = 0;
    instance_destroy();
    exit;
}

// 1. Obtener entradas de teclado (WASD + Flechas)
var _k_left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var _k_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _k_up    = keyboard_check(vk_up)    || keyboard_check(ord("W"));
var _k_down  = keyboard_check(vk_down)  || keyboard_check(ord("S"));

// Dirección de la intención de movimiento (-1, 0, 1)
var _move_x = _k_right - _k_left;
var _move_y = _k_down - _k_up;
var _spd = 1; // Velocidad reducida para el personaje humano

// 2. Control de ANIMACIONES Y ORIENTACIÓN (Basado en las teclas pulsadas)
if (_move_x != 0 || _move_y != 0) {
    image_speed = 1;
    
    // --- DIAGONALES ARRIBA ---
    if (_move_y < 0 && _move_x > 0) {        // Arriba - Derecha
        sprite_index = spr_rogue_up_side;
        image_xscale = -1;
        direccion_humano = "up_right";
    } 
    else if (_move_y < 0 && _move_x < 0) { // Arriba - Izquierda
        sprite_index = spr_rogue_up_side;
        image_xscale = 1;
        direccion_humano = "up_left";
    }
    // --- DIAGONALES ABAJO ---
    else if (_move_y > 0 && _move_x > 0) { // Abajo - Derecha
        sprite_index = spr_rogue_down_side;
        image_xscale = -1;
        direccion_humano = "down_right";
    } 
    else if (_move_y > 0 && _move_x < 0) { // Abajo - Izquierda
        sprite_index = spr_rogue_down_side;
        image_xscale = 1;
        direccion_humano = "down_left";
    }
    // --- CARDINALES (Arriba, Abajo, Izquierda, Derecha) ---
    else if (_move_y < 0) {                // Arriba
        sprite_index = spr_rogue_up;
        image_xscale = 1;
        direccion_humano = "up";
    } 
    else if (_move_y > 0) {                // Abajo
        sprite_index = spr_rogue_down;
        image_xscale = 1;
        direccion_humano = "down";
    } 
    else if (_move_x > 0) {                // Derecha
        sprite_index = spr_rogue_side;
        image_xscale = -1;
        direccion_humano = "right";
    } 
    else if (_move_x < 0) {                // Izquierda
        sprite_index = spr_rogue_side;
        image_xscale = 1;
        direccion_humano = "left";
    }
} else {
    // Al no pulsar ninguna tecla, se detiene manteniendo la última orientación
    image_speed = 0;
    image_index = 0;

    switch (direccion_humano) {
        case "up":
            sprite_index = spr_rogue_up;
            image_xscale = 1;
            break;
        case "down":
            sprite_index = spr_rogue_down;
            image_xscale = 1;
            break;
        case "left":
            sprite_index = spr_rogue_side;
            image_xscale = 1;
            break;
        case "right":
            sprite_index = spr_rogue_side;
            image_xscale = -1;
            break;
        case "up_left":
            sprite_index = spr_rogue_up_side;
            image_xscale = 1;
            break;
        case "up_right":
            sprite_index = spr_rogue_up_side;
            image_xscale = -1;
            break;
        case "down_left":
            sprite_index = spr_rogue_down_side;
            image_xscale = 1;
            break;
        case "down_right":
            sprite_index = spr_rogue_down_side;
            image_xscale = -1;
            break;
    }
}

// 3. Normalizar velocidad para movimiento diagonal uniforme
var _norm_x = _move_x;
var _norm_y = _move_y;

if (_norm_x != 0 && _norm_y != 0) {
    var _dir = point_direction(0, 0, _norm_x, _norm_y);
    _norm_x = lengthdir_x(1, _dir);
    _norm_y = lengthdir_y(1, _dir);
}

var _vx = _norm_x * _spd;
var _vy = _norm_y * _spd;

empujando_sofa = false;
sofa_empujado_x = false;
sofa_empujado_y = false;

// Definir obstáculos
var _targets = [obj_solido];
if (variable_instance_exists(id, "tilemap_paredes") && tilemap_paredes != -1) {
    array_push(_targets, tilemap_paredes);
}

// Solo añadir puertas a los obstáculos si NO estamos justo encima de una (saliendo)
var _puerta_cercana = instance_nearest(x, y, obj_puerta);
if (_puerta_cercana != noone && !_puerta_cercana.puerta_abierta && !place_meeting(x, y, _puerta_cercana)) {
    array_push(_targets, obj_puerta);
}

// 4. Colisión y movimiento HORIZONTAL
if (place_meeting(x + _vx, y, _targets)) {
    if (keyboard_check(ord("Z")) && _vx != 0) {
        var _sofa_x = instance_place(x + _vx, y, obj_solido);
        if (_sofa_x != noone && (_sofa_x.object_index == obj_sofa_up || _sofa_x.object_index == obj_sofa_down)) {
            var _avance_x = _vx;
            with (_sofa_x) {
                other.empujando_sofa = true;
                if (empuje_retraso_x <= 0
                    && !place_meeting(x + _avance_x, y, _targets)
                    && bbox_left + _avance_x >= 0
                    && bbox_right + _avance_x < room_width
                    && bbox_top >= 0
                    && bbox_bottom < room_height) {
                    x += _avance_x;
                    empuje_retraso_x = 3;
                    other.sofa_empujado_x = true;
                    empuje_tiempo = 10;
                    tiempo_polvo += 1;
                    if (tiempo_polvo >= 3) {
                        var _vida_polvo_x = irandom_range(20, 28);
                        particulas_polvo[array_length(particulas_polvo)] = {
                            x: round(x + random_range(4, 28)),
                            y: y + 22,
                            vx: random_range(-0.25, 0.25),
                            vy: random_range(-0.35, -0.15),
                            vida: _vida_polvo_x,
                            vida_max: _vida_polvo_x
                        };
                        tiempo_polvo = 0;
                    }
                    if (object_index == obj_sofa_up && !llave_revelada
                        && point_distance(x, y, posicion_inicial_x, posicion_inicial_y) >= 32) {
                        llave_revelada = true;
                        if (instance_exists(obj_llave)) {
                            var _llave_obj_x = instance_find(obj_llave, 0);
                            _llave_obj_x.descubierta = true;
                        }
                    }
                }
            }
        }
    }
    if (!sofa_empujado_x && place_meeting(x + _vx, y, _targets)) {
        while (_vx != 0 && !place_meeting(x + sign(_vx), y, _targets)) {
            x += sign(_vx);
        }
        _vx = 0;
    }
}
x += _vx;

// 5. Colisión y movimiento VERTICAL
if (place_meeting(x, y + _vy, _targets)) {
    if (keyboard_check(ord("Z")) && _vy != 0) {
        var _sofa_y = instance_place(x, y + _vy, obj_solido);
        if (_sofa_y != noone && (_sofa_y.object_index == obj_sofa_up || _sofa_y.object_index == obj_sofa_down)) {
            var _avance_y = _vy;
            with (_sofa_y) {
                other.empujando_sofa = true;
                if (empuje_retraso_y <= 0
                    && !place_meeting(x, y + _avance_y, _targets)
                    && bbox_left >= 0
                    && bbox_right < room_width
                    && bbox_top + _avance_y >= 0
                    && bbox_bottom + _avance_y < room_height) {
                    y += _avance_y;
                    empuje_retraso_y = 3;
                    other.sofa_empujado_y = true;
                    empuje_tiempo = 10;
                    tiempo_polvo += 1;
                    if (tiempo_polvo >= 3) {
                        var _vida_polvo_y = irandom_range(20, 28);
                        particulas_polvo[array_length(particulas_polvo)] = {
                            x: round(x + random_range(4, 28)),
                            y: y + 22,
                            vx: random_range(-0.25, 0.25),
                            vy: random_range(-0.35, -0.15),
                            vida: _vida_polvo_y,
                            vida_max: _vida_polvo_y
                        };
                        tiempo_polvo = 0;
                    }
                    if (object_index == obj_sofa_up && !llave_revelada
                        && point_distance(x, y, posicion_inicial_x, posicion_inicial_y) >= 32) {
                        llave_revelada = true;
                        if (instance_exists(obj_llave)) {
                            var _llave_obj_y = instance_find(obj_llave, 0);
                            _llave_obj_y.descubierta = true;
                        }
                    }
                }
            }
        }
    }
    if (!sofa_empujado_y && place_meeting(x, y + _vy, _targets)) {
        while (_vy != 0 && !place_meeting(x, y + sign(_vy), _targets)) {
            y += sign(_vy);
        }
        _vy = 0;
    }
}
y += _vy;

// Mantener el dibujo completo dentro de la sala, no solo su máscara de colisión.
var _origen_x = sprite_get_xoffset(sprite_index);
var _origen_y = sprite_get_yoffset(sprite_index);
var _borde_izq = min(-_origen_x * image_xscale, (sprite_get_width(sprite_index) - _origen_x) * image_xscale);
var _borde_der = max(-_origen_x * image_xscale, (sprite_get_width(sprite_index) - _origen_x) * image_xscale);
var _borde_arriba = min(-_origen_y * image_yscale, (sprite_get_height(sprite_index) - _origen_y) * image_yscale);
var _borde_abajo = max(-_origen_y * image_yscale, (sprite_get_height(sprite_index) - _origen_y) * image_yscale);

x = clamp(x, limite_suelo_izquierda - _borde_izq, limite_suelo_derecha - 1 - _borde_der);
y = clamp(y, limite_suelo_arriba - _borde_arriba, limite_suelo_abajo - 1 - _borde_abajo);

// 6. INTERACCIÓN CON OBJETOS (TECLA Z)
var _k_interact = keyboard_check_pressed(ord("Z"));

if (_k_interact) {
    var _dir_x = 0;
    var _dir_y = 0;
    
    if (sprite_index == spr_rogue_up) {
        _dir_x = 0;  _dir_y = -1;
    } 
    else if (sprite_index == spr_rogue_down) {
        _dir_x = 0;  _dir_y = 1;
    } 
    else if (sprite_index == spr_rogue_side) {
        _dir_x = (image_xscale == -1) ? 1 : -1;
        _dir_y = 0;
    } 
    else if (sprite_index == spr_rogue_up_side) {
        _dir_x = (image_xscale == -1) ? 1 : -1;
        _dir_y = -1;
    } 
    else if (sprite_index == spr_rogue_down_side) {
        _dir_x = (image_xscale == -1) ? 1 : -1;
        _dir_y = 1;
    }
    
    var _dist_interaccion = 12;
    var _nota_cercana = noone;
    if (instance_exists(obj_nota1)) {
        var _nota = instance_nearest(x, y, obj_nota1);
        var _distancia_nota = point_distance(x, y, _nota.x + 8, _nota.y + 8);
        var _centro_nota_x = _nota.x + 8;
        var _centro_nota_y = _nota.y + 8;
        if (_distancia_nota <= 52
            && abs(_centro_nota_x - x) <= 32
            && y >= _centro_nota_y - 8) {
            _nota_cercana = _nota;
        }
    }

    var _espejo_cercano = noone;
    if (instance_exists(obj_espejo)) {
        _espejo_cercano = instance_nearest(x, y, obj_espejo);
        if (point_distance(x, y, _espejo_cercano.x, _espejo_cercano.y) > 64) {
            _espejo_cercano = noone;
        }
    }

    if (_nota_cercana != noone) {
        var _ya_tiene_nota = false;
        for (var _item = 0; _item < array_length(global.inventario); _item++) {
            if (global.inventario[_item] == "Nota 1") {
                _ya_tiene_nota = true;
                break;
            }
        }
        if (!_ya_tiene_nota) {
            global.inventario[array_length(global.inventario)] = "Nota 1";
        }
        instance_destroy(_nota_cercana);
        crear_dialogo([
            "Has encontrado la Nota 1 y la has guardado en el inventario.",
            "En el inventario puedes usar objetos pulsando su número.",
            "Pulsa el número de su espacio para leerla. Pulsa ese número o Z para cerrarla."
        ]);
        keyboard_clear(ord("Z"));
    } else if (_espejo_cercano != noone) {
        crear_dialogo_espejo(["Este espejo emana una aura extraña...", "¿Quieres atravesarlo?"], obj_player);
        keyboard_clear(ord("Z"));
    } else {
    var _mueble = instance_place(x + (_dir_x * _dist_interaccion), y + (_dir_y * _dist_interaccion), obj_solido);
    if (!empujando_sofa && _mueble != noone && _mueble.object_index != obj_puerta && variable_instance_exists(_mueble, "texto_dialogo")) {
        if (_mueble.object_index == obj_mesa_salon && global.velas_apagadas_por_fantasma) {
            var _dialogo_mesa = [];
            for (var _linea_mesa = 0; _linea_mesa < array_length(_mueble.texto_dialogo); _linea_mesa++) {
                array_push(_dialogo_mesa, _mueble.texto_dialogo[_linea_mesa]);
            }
            array_push(_dialogo_mesa, "Las velas están misteriosamente apagadas. ¿Qué ha pasado?");
            crear_dialogo(_dialogo_mesa);
        } else {
            crear_dialogo(_mueble.texto_dialogo);
        }
    }
    }
}

// 7. Profundidad (Y-Sorting)
depth = -y;
