draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(make_color_rgb(170, 205, 235));
draw_text(display_get_width() / 2, 170, "Videojoc DEMO");
var _opciones = ["Nueva partida", "Continuar", "Salir"];
for (var _i = 0; _i < array_length(_opciones); _i++) {
    if (_i == 1 && !hay_guardado()) {
        draw_set_colour(make_color_rgb(70, 74, 80));
        draw_text(display_get_width() / 2, 300 + _i * 46, _opciones[_i] + "   (sin guardado)");
    } else if (_i == opcion) {
        draw_set_colour(c_white);
        draw_text(display_get_width() / 2, 300 + _i * 46, "> " + _opciones[_i] + " <");
    } else {
        draw_set_colour(make_color_rgb(120, 128, 138));
        draw_text(display_get_width() / 2, 300 + _i * 46, _opciones[_i]);
    }
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
