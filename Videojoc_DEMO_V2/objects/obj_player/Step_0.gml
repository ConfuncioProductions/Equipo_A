if (variable_global_exists("juego_en_pausa") && global.juego_en_pausa) {
    exit;
}

if (global.forma_activa != obj_player) {
    instance_destroy();
    exit;
}

if (intro_fantasma_estado < 2) {
    image_speed = 0;
    if (intro_fantasma_tembleque > 0) {
        intro_fantasma_tembleque -= 1;
    }

    if (intro_fantasma_estado == 0 && keyboard_check_pressed(ord("Z"))) {
        intro_fantasma_intentos += 1;
        intro_fantasma_tembleque = 14;
        keyboard_clear(ord("Z"));
        if (intro_fantasma_intentos >= intro_fantasma_intentos_objetivo) {
            intro_fantasma_estado = 1;
            intro_fantasma_frame = 0;
        }
    } else if (intro_fantasma_estado == 1) {
        intro_fantasma_frame += 0.2;
        if (intro_fantasma_frame >= 24) {
            intro_fantasma_estado = 2;
            image_index = 0;

            for (var _intro_particula_spawn = 0; _intro_particula_spawn < 16; _intro_particula_spawn++) {
                var _angulo_particula = _intro_particula_spawn * 22.5 + random_range(-8, 8);
                var _velocidad_particula = random_range(0.7, 1.8);
                var _vida_particula = irandom_range(18, 30);
                intro_particulas[array_length(intro_particulas)] = {
                    x: intro_fantasma_x + random_range(-40, 40),
                    y: intro_fantasma_y + random_range(-60, 30),
                    vx: lengthdir_x(_velocidad_particula, _angulo_particula),
                    vy: lengthdir_y(_velocidad_particula, _angulo_particula) - 0.25,
                    vida: _vida_particula,
                    vida_max: _vida_particula,
                    tamano: choose(1, 2),
                    color: choose(make_color_rgb(210, 242, 255), make_color_rgb(145, 207, 240), c_white)
                };
            }
        }
    }
    exit;
}

for (var _particula_i = array_length(intro_particulas) - 1; _particula_i >= 0; _particula_i--) {
    var _particula = intro_particulas[_particula_i];
    _particula.x += _particula.vx;
    _particula.y += _particula.vy;
    _particula.vx *= 0.96;
    _particula.vy -= 0.01;
    _particula.vida -= 1;

    if (_particula.vida <= 0) {
        array_delete(intro_particulas, _particula_i, 1);
    } else {
        intro_particulas[_particula_i] = _particula;
    }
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

// Menu de confirmacion del espejo
if (menu_espejo) {
    if (keyboard_check_pressed(ord("Z"))) crear_dialogo_espejo(["Este espejo emana una aura extraña...", "¿Quieres volver a la vida?"], obj_player_humano);
    if (keyboard_check_pressed(ord("X"))) {
        menu_espejo = false;
        en_dialogo = false;
        keyboard_clear(ord("X"));
    }
    exit;
}

// Si el personaje está en un diálogo, no procesa movimiento ni animaciones de caminar
if (en_dialogo) {
    image_speed = 0;
    image_index = 0;
    exit; // Sale del Step Event aquí mismo
}

if (keyboard_check_pressed(ord("C"))) {
    global.libreta_fantasma_abierta = !global.libreta_fantasma_abierta;
    keyboard_clear(ord("C"));
    image_speed = 0;
    image_index = 0;
    exit;
}
if (global.libreta_fantasma_abierta) {
    image_speed = 0;
    image_index = 0;
    exit;
}

// Evita que el personaje recién creado se mueva en el mismo fotograma del cambio
if (bloquear_paso_cambio) {
    bloquear_paso_cambio = false;
    exit;
}

if (preservar_posicion_cambio) {
    x = posicion_cambio_x;
    y = posicion_cambio_y;
    preservar_posicion_cambio = false;
}

// Cambiar al humano sin avanzar ni un píxel durante este fotograma
if (keyboard_check_pressed(ord("Q"))) {
    var _humano = instance_create_layer(x, y, "Instances", obj_player_humano);
    _humano.en_dialogo = en_dialogo;
    _humano.image_xscale = image_xscale;
    _humano.image_yscale = image_yscale;
    _humano.animacion_cambio_forma = 12;
    _humano.escala_y_cambio_forma = variable_instance_exists(id, "escala_y_cambio_forma")
        ? escala_y_cambio_forma
        : _humano.image_yscale;
    _humano.image_alpha = 0;
    _humano.image_yscale = _humano.escala_y_cambio_forma * 0.2;
    _humano.image_blend = make_color_rgb(140, 220, 255);
    _humano.bloquear_paso_cambio = true;
    if (direccion_fantasma == 24) _humano.direccion_humano = "up";
    else if (direccion_fantasma == 8) _humano.direccion_humano = "left";
    else if (direccion_fantasma == 16) _humano.direccion_humano = "right";
    else _humano.direccion_humano = "down";
    instance_destroy();
    exit;
}

// 1. Detectar teclado
var _left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var _right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _up    = keyboard_check(vk_up)    || keyboard_check(ord("W"));
var _down  = keyboard_check(vk_down)  || keyboard_check(ord("S"));

// 2. Movimiento
var _spd = 1; // El fantasma se mueve más lento y flotando
var _move_x = (_right - _left) * _spd;
var _move_y = (_down - _up) * _spd;

// Definir obstáculos (el fantasma colisiona con paredes laterales y superiores)
var _targets = [obj_pared_colision, obj_pared_superior_colision];
var _puerta_cercana = instance_nearest(x, y, obj_puerta);
if (_puerta_cercana != noone && !_puerta_cercana.puerta_abierta && !place_meeting(x, y, _puerta_cercana)) {
    array_push(_targets, obj_puerta);
}

if (_move_x != 0 && !place_meeting(x + _move_x, y, _targets)) {
    x += _move_x;
}
if (_move_y != 0 && !place_meeting(x, y + _move_y, _targets)) {
    y += _move_y;
}

if (_move_x != 0 || _move_y != 0) {
    with (obj_vela_pequena) {
        if (!apagada && place_meeting(x, y, obj_player)) {
            apagada = true;
            global.velas_apagadas_por_fantasma = true;
            image_index = 4;
            image_speed = 0;
            if (array_length(global.pistas_fantasma) == 0) {
                global.pistas_fantasma[0] = string(numero_codigo);
            } else {
                global.pistas_fantasma[0] += string(numero_codigo);
            }

            for (var _particula_i = 0; _particula_i < 10; _particula_i++) {
                var _vida_particula = irandom_range(18, 26);
                particulas_extincion[array_length(particulas_extincion)] = {
                    x: round(x + 7 + random_range(-2, 2)),
                    y: round(y + 2 + random_range(-1, 1)),
                    vx: random_range(-0.3, 0.3),
                    vy: random_range(-0.55, -0.2),
                    vida: _vida_particula,
                    vida_max: _vida_particula,
                    color: choose(make_color_rgb(215, 210, 195), make_color_rgb(165, 155, 140), make_color_rgb(235, 175, 85))
                };
            }
        }
    }

    with (obj_vela_grande) {
        if (!apagada && place_meeting(x, y, obj_player)) {
            apagada = true;
            global.velas_apagadas_por_fantasma = true;
            image_index = 4;
            image_speed = 0;
            if (array_length(global.pistas_fantasma) == 0) {
                global.pistas_fantasma[0] = string(numero_codigo);
            } else {
                global.pistas_fantasma[0] += string(numero_codigo);
            }

            for (var _particula_j = 0; _particula_j < 10; _particula_j++) {
                var _vida_particula_grande = irandom_range(18, 26);
                particulas_extincion[array_length(particulas_extincion)] = {
                    x: round(x + 7 + random_range(-2, 2)),
                    y: round(y + 2 + random_range(-1, 1)),
                    vx: random_range(-0.3, 0.3),
                    vy: random_range(-0.55, -0.2),
                    vida: _vida_particula_grande,
                    vida_max: _vida_particula_grande,
                    color: choose(make_color_rgb(215, 210, 195), make_color_rgb(165, 155, 140), make_color_rgb(235, 175, 85))
                };
            }
        }
    }
}

// 3. Control de Animación por Filas del Spritesheet
sprite_index = spr_ghost; // Asegura que usa este sprite
image_xscale = 1;

var _start_frame = 0; // Por defecto, fila de frente (abajo)

if (_move_x < 0) {
    _start_frame = 8;  // Fila que corresponde al movimiento hacia la izquierda
    direccion_fantasma = 8;
} else if (_move_x > 0) {
    _start_frame = 16; // Fila que corresponde al movimiento hacia la derecha
    direccion_fantasma = 16;
} else if (_move_y < 0) {
    _start_frame = 24; // Fila de espalda / arriba (frames 24-31)
    direccion_fantasma = 24;
} else if (_move_y > 0) {
    _start_frame = 0;  // Fila de frente / abajo (frames 0-7)
    direccion_fantasma = 0;
} else {
    // Quieto: conserva exactamente la última fila/dirección.
    _start_frame = direccion_fantasma;
    image_speed = 0;
    image_index = direccion_fantasma;
}

// 4. Limitar la animación para que solo reproduzca su respectiva fila (8 frames)
// Esto hace que el fotograma actual vuelva al inicio de su fila cuando se pasa del frame 7 de esa sección.
if (image_index < _start_frame || image_index >= _start_frame + 8) {
    image_index = _start_frame;
}

// Conserva la animación al moverse y la detiene al quedar quieto.
if (_move_x != 0 || _move_y != 0) {
    image_speed = 0.15;
}

// Mantener el dibujo completo dentro de la sala, no solo su máscara de colisión.
var _origen_x = sprite_get_xoffset(sprite_index);
var _origen_y = sprite_get_yoffset(sprite_index);
var _borde_izq = min(-_origen_x * image_xscale, (sprite_get_width(sprite_index) - _origen_x) * image_xscale);
var _borde_der = max(-_origen_x * image_xscale, (sprite_get_width(sprite_index) - _origen_x) * image_xscale);
var _borde_arriba = min(-_origen_y * image_yscale, (sprite_get_height(sprite_index) - _origen_y) * image_yscale);
var _borde_abajo = max(-_origen_y * image_yscale, (sprite_get_height(sprite_index) - _origen_y) * image_yscale);

x = clamp(x, limite_suelo_izquierda - _borde_izq, limite_suelo_derecha - 1 - _borde_der);
y = clamp(y, limite_suelo_arriba - _borde_arriba, limite_suelo_abajo - 1 - _borde_abajo);

// Interacción con objetos cercanos
if (keyboard_check_pressed(ord("Z"))) {
    if (!instance_exists(obj_dialogo) && instance_exists(obj_espejo)) {
        var _espejo_cercano = instance_nearest(x, y, obj_espejo);
        if (point_distance(x, y, _espejo_cercano.x, _espejo_cercano.y) <= 64) {
            crear_dialogo_espejo(["Este espejo emana una aura extraña...", "¿Quieres volver a la vida?"], obj_player_humano);
            keyboard_clear(ord("Z"));
        }
    }
}
