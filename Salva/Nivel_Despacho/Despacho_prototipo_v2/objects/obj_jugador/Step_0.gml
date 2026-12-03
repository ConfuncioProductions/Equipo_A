/// Movimiento del fantasma con las teclas de direccion y colision con paredes.
var dir_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var dir_y = keyboard_check(vk_down) - keyboard_check(vk_up);
if (dir_x != 0 or dir_y != 0) {
    var vel = cfg_vel_jugador();
    if (estado_actual() == estado_fantasma()) { vel = vel * cfg_vel_fantasma(); }
    if (dir_x != 0 and dir_y != 0) { vel = vel * sqrt(0.5); }
    mover_con_colisiones(self, dir_x * vel, dir_y * vel);
}
profundidad_aplicar(self, 0);

// Mueble examinable mas cercano.
interaccion_objetivo = interaccion_mas_cercana(x, y, cfg_rango_examinar());

// F1 muestra las zonas de colision e interaccion (depuracion).
if (keyboard_check_pressed(cfg_tecla_zonas())) {
    global.mostrar_zonas = !global.mostrar_zonas;
}

// Aqui aparecera el dialogo de examen de cada mueble.
if (interaccion_objetivo != noone and keyboard_check_pressed(cfg_tecla_examinar())) {
    show_debug_message("Examinar: " + interaccion_objetivo.nombre_mueble);
}
