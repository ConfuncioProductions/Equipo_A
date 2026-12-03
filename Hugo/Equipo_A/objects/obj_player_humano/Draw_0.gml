draw_self();

if (variable_instance_exists(id, "animacion_cambio_forma") && animacion_cambio_forma > 0) {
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
