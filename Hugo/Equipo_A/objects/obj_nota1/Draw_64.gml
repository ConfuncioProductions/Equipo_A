if (variable_global_exists("nota1_abierta") && global.nota1_abierta) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();
    var _scale = min((_gui_w * 0.65) / sprite_get_width(spr_nota1a),
                      (_gui_h * 0.78) / sprite_get_height(spr_nota1a));

    draw_set_alpha(0.92);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gui_w, _gui_h, false);
    draw_set_alpha(1);
    draw_sprite_ext(spr_nota1a, 0, _gui_w * 0.5, _gui_h * 0.5,
                    _scale, _scale, 0, c_white, 1);

    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(c_white);
    draw_text(_gui_w * 0.5, _gui_h - 18, "[2] o [Z] Cerrar");
}
