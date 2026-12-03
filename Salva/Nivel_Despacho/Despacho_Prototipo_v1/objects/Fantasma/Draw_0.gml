// Dibuja al fantasma, el prompt de interaccion y el recuadro de descripcion.
draw_self();

if (panel_objetivo != noone) {
    // Recuadro de descripcion fijo, abajo-centro.
    var _w = 560;
    var _pad = 16;
    var _titulo = _nombre(panel_objetivo.object_index);
    var _desc = _descripcion(panel_objetivo.object_index);
    var _th = string_height_ext(_desc, _pad, _w - _pad * 2);
    var _h = string_height(_titulo) + _th + _pad * 3 + 10;
    var _px = (room_width - _w) / 2;
    var _py = room_height - _h - 24;

    draw_set_alpha(0.86);
    draw_set_color(c_black);
    draw_rectangle(_px, _py, _px + _w, _py + _h, false);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_yellow);
    draw_text(_px + _pad, _py + _pad, _titulo);
    draw_set_color(c_white);
    draw_text_ext(_px + _pad, _py + _pad * 2 + string_height(_titulo), _desc, _pad, _w - _pad * 2);
    draw_set_color(c_gray);
    draw_set_halign(fa_right);
    draw_text(_px + _w - _pad, _py + _h - 24, "[E] cerrar");
    draw_set_halign(fa_left);
} else if (interactivo != noone) {
    // Prompt flotante justo encima del fantasma.
    var _txt = "Pulsa E: Interactuar (" + _nombre(interactivo.object_index) + ")";
    var _an = string_width(_txt) + 12;
    var _al = string_height(_txt) + 6;
    var _base = y - (sprite_height * image_yscale) / 2 - 6;
    var _x0 = x - _an / 2;
    var _y0 = _base - _al;
    draw_set_alpha(0.8);
    draw_set_color(c_black);
    draw_rectangle(_x0, _y0, _x0 + _an, _y0 + _al, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x, _y0 + _al / 2, _txt);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
