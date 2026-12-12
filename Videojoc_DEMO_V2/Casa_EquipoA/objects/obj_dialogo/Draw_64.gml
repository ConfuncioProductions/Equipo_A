// El cuadro se dibuja según el tamaño de la GUI (sin coordenadas fijas)
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _x1 = _gw * 0.06;
var _x2 = _gw * 0.94;
var _y1 = _gh * 0.58;
var _y2 = _gh * 0.97;

// Dibujar un rectángulo semi-transparente de fondo para la caja de texto
draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(_x1, _y1, _x2, _y2, false);

// Dibujar el borde elegante alrededor
draw_set_color(c_maroon);
draw_set_alpha(1);
draw_rectangle(_x1, _y1, _x2, _y2, true);

// Dibujar el texto del diálogo adaptado al ancho de la caja
draw_set_font(FontEspMiau);
draw_set_color(c_white);
draw_text_ext(_x1 + 16, _y1 + 12, texto, 20, (_x2 - _x1) - 32);

// Cómo cerrarlo
draw_set_halign(fa_right);
draw_text(_x2 - 12, _y2 - 22, "[Enter] cerrar");
draw_set_halign(fa_left);
