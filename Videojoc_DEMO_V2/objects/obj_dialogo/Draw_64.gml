// --- EVENTO DRAW GUI (obj_dialogo) ---
if (array_length(texto) == 0) exit;

var _bx2 = box_x + box_w;
var _by2 = box_y + box_h;

// Caja negra y marco doble de estilo RPG retro
draw_set_alpha(0.96);
draw_set_color(c_black);
draw_rectangle(box_x, box_y, _bx2, _by2, false);
draw_set_alpha(1);
draw_set_color(c_white);
draw_rectangle(box_x, box_y, _bx2, _by2, true);
draw_rectangle(box_x + 6, box_y + 6, _bx2 - 6, _by2 - 6, true);

// Texto grande, monoespaciado y con una sombra sutil
var _str_mostrar = string_copy(texto[pagina], 1, floor(char_actual));
var _text_x = box_x + padding;
var _text_y = box_y + padding;
var _text_w = (box_w - padding * 2) / texto_escala;

if (fuente_dialogo >= 0) {
    draw_set_font(fuente_dialogo);
} else {
    draw_set_font(-1);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(90, 90, 90));
draw_text_ext_transformed(_text_x + 2, _text_y + 2, _str_mostrar, -1, _text_w, texto_escala, texto_escala, 0);
draw_set_color(c_white);
draw_text_ext_transformed(_text_x, _text_y, _str_mostrar, -1, _text_w, texto_escala, texto_escala, 0);

if (modo_espejo && pagina == array_length(texto) - 1 && char_actual >= string_length(texto[pagina])) {
    var _opcion_y = box_y + box_h - padding - 20;
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_set_color(make_color_rgb(255, 220, 120));
    draw_text_transformed(_bx2 - padding, _opcion_y, "[Z] Sí    [X] No", texto_escala, texto_escala, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_alpha(1);
draw_set_color(c_white);