// Dibujar un rectángulo semi-transparente de fondo para la caja de texto
draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(100, 400, 860, 520, false);

// Dibujar el borde elegante alrededor
draw_set_color(c_maroon);
draw_set_alpha(1);
draw_rectangle(100, 400, 860, 520, true);

// Dibujar el texto del diálogo adaptado al ancho de la caja
draw_set_font(FontEspMiau);

draw_set_color(c_white);
draw_text_ext(120, 420, texto, 24, 720);