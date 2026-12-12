draw_self();

// Aviso [E] cuando el jugador está cerca y hay algo que leer
var _clave = room_get_name(room) + "." + object_get_name(object_index);

if (!instance_exists(obj_dialogo)
    && distance_to_object(obj_jugador) < radio_examen
    && variable_struct_exists(global.textos, _clave)) {
    draw_set_font(FontEspMiau);
    draw_set_halign(fa_center);
    draw_set_color(c_white);
    draw_text((bbox_left + bbox_right) / 2, bbox_top - 14, "[E]");
    draw_set_halign(fa_left);
}
