if (!apagada && global.forma_activa == obj_player) {
    var _centro_x = x + 8;
    var _centro_y = y + 4;
    var _parpadeo = 0.9 + abs(sin(current_time / 90 + x)) * 0.1;
    var _pixel = 3;
    var _radio_x = 40;
    var _radio_arriba = 88;
    var _radio_abajo = 44;
    var _rango_arriba = ceil(_radio_arriba / _pixel);
    var _rango_abajo = ceil(_radio_abajo / _pixel);
    var _centro_pixel_y = round(_centro_y / _pixel) * _pixel;

    gpu_set_blendmode(bm_add);
    for (var _gy = -_rango_arriba; _gy <= _rango_abajo; _gy++) {
        var _glow_y = _centro_pixel_y + _gy * _pixel;
        var _dy = _glow_y + _pixel * 0.5 - _centro_y;
        var _radio_y = _dy < 0 ? _radio_arriba : _radio_abajo;

        if (abs(_dy) < _radio_y) {
            var _altura_normalizada = _dy / _radio_y;
            var _media_ancho = _radio_x * sqrt(1 - _altura_normalizada * _altura_normalizada);
            var _x_izquierda = floor((_centro_x - _media_ancho) / _pixel) * _pixel;
            var _x_derecha = ceil((_centro_x + _media_ancho) / _pixel) * _pixel;
            var _mezcla = clamp(abs(_altura_normalizada), 0, 1);
            var _intensidad = 1 - _mezcla;
            var _rojo = round(lerp(255, 105, _mezcla));
            var _verde = round(lerp(170, 165, _mezcla));
            var _azul = round(lerp(75, 235, _mezcla));

            draw_set_color(make_color_rgb(_rojo, _verde, _azul));
            draw_set_alpha((0.025 + 0.11 * _intensidad * _intensidad) * _parpadeo);
            draw_rectangle(_x_izquierda, _glow_y, _x_derecha, _glow_y + _pixel, false);
        }
    }

    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1);
    draw_set_color(c_white);

}

draw_self();

for (var _i = 0; _i < array_length(particulas_extincion); _i++) {
    var _particula = particulas_extincion[_i];
    draw_set_color(_particula.color);
    draw_set_alpha(0.9 * (_particula.vida / _particula.vida_max));
    var _px = round(_particula.x);
    var _py = round(_particula.y);
    draw_rectangle(_px, _py, _px + 1, _py + 1, false);
}

draw_set_alpha(1);
draw_set_color(c_white);

if (apagada && variable_global_exists("forma_activa") && global.forma_activa == obj_player) {
    var _texto_numero = string(numero_codigo);
    var _progreso = clamp(numero_aparicion / 12, 0, 1);
    var _entrada = 1 - power(1 - _progreso, 3);
    var _pulso = 1 + sin(numero_tiempo * 0.08) * 0.04;
    var _escala_numero = lerp(0.35, 1, _entrada) * _pulso;
    var _flotacion = sin(numero_tiempo * 0.07) * 1.5;
    var _numero_x = round(x + 8);
    var _numero_y = round(y - 22 + _flotacion);
    draw_set_alpha(_entrada);
    draw_set_color(make_color_rgb(155, 160, 165));
    draw_text_transformed(
        _numero_x - string_width(_texto_numero) * _escala_numero * 0.5,
        _numero_y - string_height(_texto_numero) * _escala_numero * 0.5,
        _texto_numero,
        _escala_numero,
        _escala_numero,
        0
    );
    draw_set_alpha(1);
    draw_set_color(c_white);
}
