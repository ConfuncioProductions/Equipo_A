/// Aviso del mueble que se puede examinar y ayuda de depuracion.
draw_self();   // sin esto, tener evento Draw anula el dibujo del sprite
draw_set_font(-1);
draw_set_halign(1);
draw_set_valign(0);
if (interaccion_objetivo != noone) {
    draw_set_color(c_white);
    draw_text(x, y - 46, "[E] Examinar: " + interaccion_objetivo.nombre_mueble);
}
if (global.mensaje_salida != "") {
    draw_set_color(c_aqua);
    draw_text(x, y + 34, global.mensaje_salida);
}
if (global.mostrar_zonas) {
    with (obj_mueble) {
        draw_set_color(c_yellow);
        draw_rectangle(x + int_x * image_xscale, y + int_y * image_yscale,
            x + (int_x + int_w) * image_xscale, y + (int_y + int_h) * image_yscale, false);
        if (col_w > 0) {
            draw_set_color(c_red);
            draw_rectangle(x + col_x * image_xscale, y + col_y * image_yscale,
                x + (col_x + col_w) * image_xscale, y + (col_y + col_h) * image_yscale, false);
        }
    }
}
