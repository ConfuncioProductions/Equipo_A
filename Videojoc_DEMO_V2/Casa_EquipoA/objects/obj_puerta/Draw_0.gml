draw_self();

// Aviso [E] cuando el jugador está cerca de la puerta cerrada
if (!abierta && !instance_exists(obj_dialogo) && distance_to_object(obj_jugador) < 32) {
    draw_set_font(FontEspMiau);
    draw_set_halign(fa_center);
    draw_set_color(c_white);
    draw_text((bbox_left + bbox_right) / 2, bbox_top - 14, "[E]");
    draw_set_halign(fa_left);
}
