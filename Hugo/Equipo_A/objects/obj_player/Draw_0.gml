var _frame_intro = intro_fantasma_estado == 1 ? clamp(floor(intro_fantasma_frame), 0, 23) : 24;
var _ancho_intro = sprite_get_width(spr_ghost_intro);
var _alto_intro = sprite_get_height(spr_ghost_intro);
var _x_intro = intro_fantasma_estado == 2 ? intro_fantasma_x : x;
var _y_intro = intro_fantasma_estado == 2 ? intro_fantasma_y : y;
var _temblor_x = 0;
var _temblor_y = 0;

if (intro_fantasma_estado <= 1 && intro_fantasma_tembleque > 0) {
    var _intensidad_temblor = (2 + intro_fantasma_intentos * 0.6) * intro_fantasma_tembleque / 14;
    _temblor_x = round(sin(current_time / 12) * _intensidad_temblor);
    _temblor_y = round(cos(current_time / 10) * _intensidad_temblor * 0.5);
}

if (intro_fantasma_estado == 3) {
    draw_self();
} else {
    draw_sprite(
        spr_ghost_intro, _frame_intro,
        _x_intro - _ancho_intro * 0.5 + _temblor_x,
        _y_intro - _alto_intro * 0.5 + _temblor_y
    );

    if (intro_fantasma_estado == 2) {
        draw_self();
    }
}

for (var _particula_i = 0; _particula_i < array_length(intro_particulas); _particula_i++) {
    var _particula = intro_particulas[_particula_i];
    draw_set_color(_particula.color);
    draw_set_alpha(_particula.vida / _particula.vida_max);
    var _px = round(_particula.x);
    var _py = round(_particula.y);
    draw_rectangle(_px, _py, _px + _particula.tamano, _py + _particula.tamano, false);
}

if (intro_fantasma_estado == 2 && variable_instance_exists(id, "animacion_cambio_forma") && animacion_cambio_forma > 0) {
    var _progreso = 1 - animacion_cambio_forma / 12;
    var _radio = round(4 + _progreso * 10);
    draw_set_alpha(1 - _progreso * 0.3);

    for (var _i = 0; _i < 8; _i++) {
        var _angulo = _i * 45 + current_time / 5;
        var _px = round(x + lengthdir_x(_radio, _angulo));
        var _py = round(y + lengthdir_y(_radio, _angulo));
        draw_set_color(_i mod 2 == 0 ? c_white : make_color_rgb(140, 220, 255));
        var _tam = _i mod 2 == 0 ? 2 : 1;
        draw_rectangle(_px, _py, _px + _tam, _py + _tam, false);
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
