if (msg_t > 0) {
    var _gw2 = display_get_gui_width();
    var _gh2 = display_get_gui_height();
    draw_set_alpha(0.5);
    draw_set_colour(c_black);
    draw_rectangle(_gw2 / 2 - 380, _gh2 * 0.58, _gw2 / 2 + 380, _gh2 * 0.58 + 44, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(make_color_rgb(240, 220, 130));
    draw_text(_gw2 / 2, _gh2 * 0.58 + 22, msg);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
if (!pausa) exit;
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
draw_set_alpha(0.6);
draw_set_colour(c_black);
draw_rectangle(0, 0, _gw, _gh, false);
draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(make_color_rgb(150, 190, 220));
draw_text(_gw / 2, _gh * 0.30, "PAUSA");
var _opciones = ["Continuar", "Guardar partida", "Cargar partida"];
for (var _i = 0; _i < array_length(_opciones); _i++) {
    if (_i == opcion) {
        draw_set_colour(c_white);
        draw_text(_gw / 2, _gh * 0.42 + _i * 34, "> " + _opciones[_i] + " <");
    } else {
        draw_set_colour(make_color_rgb(120, 128, 138));
        draw_text(_gw / 2, _gh * 0.42 + _i * 34, _opciones[_i]);
    }
}
draw_set_colour(make_color_rgb(90, 96, 104));
draw_text(_gw / 2, _gh * 0.85, "W/S: mover   Z: aceptar   X/ESC: cerrar");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
