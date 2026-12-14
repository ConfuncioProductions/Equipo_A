// Ayuda siempre visible y contador de pistas (las pistas salen de datafiles/mundo.json)
var _total = array_length(global.mundo.pistas);
var _halladas = 0;
for (var _i = 0; _i < _total; _i++) {
    if (array_contains(global.pistas, global.mundo.pistas[_i])) {
        _halladas++;
    }
}

draw_set_font(FontEspMiau);
draw_set_color(c_white);
draw_set_alpha(0.9);
draw_text(6, 4, "Sellos: " + string(_halladas) + "/" + string(_total));
draw_set_halign(fa_right);
draw_text(display_get_gui_width() - 6, 4, "Flechas: mover · E: examinar · ESC: guardar y salir · F9: partida nueva");
draw_set_halign(fa_left);
draw_set_alpha(1);
