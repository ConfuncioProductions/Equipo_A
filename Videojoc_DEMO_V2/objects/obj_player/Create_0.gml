var _entrada_predefinida = variable_global_exists("entrada_x") && global.entrada_x >= 0;
image_xscale = 1;
image_yscale = 1;
en_dialogo = false;
bloquear_paso_cambio = false;
preservar_posicion_cambio = false;
posicion_cambio_x = x;
posicion_cambio_y = y;
menu_espejo = false;
direccion_fantasma = 0;
intro_fantasma_estado = 3;
intro_fantasma_frame = 0;
intro_fantasma_intentos = 0;
intro_fantasma_intentos_objetivo = 4;
intro_fantasma_tembleque = 0;
intro_particulas = [];
intro_fantasma_x = x;
intro_fantasma_y = y;
if (!variable_global_exists("intro_fantasma_visto")) {
    global.intro_fantasma_visto = false;
}
if (variable_global_exists("entrada_x") && global.entrada_x >= 0) {
    x = global.entrada_x;
    y = global.entrada_y;
    global.entrada_x = -1;
    global.entrada_y = -1;
}
intro_fantasma_x = x;
intro_fantasma_y = y;
if (room == Room1 && !global.intro_fantasma_visto && !_entrada_predefinida) {
    intro_fantasma_estado = 0;
    global.intro_fantasma_visto = true;
    global.intro_fantasma_x = x;
    global.intro_fantasma_y = y;
} else if (room == Room1 && global.intro_fantasma_visto) {
    intro_fantasma_estado = 2;
    intro_fantasma_x = global.intro_fantasma_x;
    intro_fantasma_y = global.intro_fantasma_y;
}
global.forma_activa = obj_player;
if (!variable_global_exists("inventario")) {
    global.inventario = [];
}
if (!variable_global_exists("tiene_llave")) {
    global.tiene_llave = false;
}
if (!variable_global_exists("nota1_abierta")) {
    global.nota1_abierta = false;
}
if (!variable_global_exists("pistas_fantasma")) {
    global.pistas_fantasma = [];
}
if (!variable_global_exists("velas_apagadas_por_fantasma")) {
    global.velas_apagadas_por_fantasma = false;
}
if (!variable_global_exists("libreta_fantasma_abierta")) {
    global.libreta_fantasma_abierta = false;
}
if (!variable_global_exists("fuente_libreta")) {
    global.fuente_libreta = font_add("Georgia", 20, false, false, 32, 591);
}
if (!variable_global_exists("fuente_libreta_titulo")) {
    global.fuente_libreta_titulo = font_add("Georgia", 24, true, false, 32, 591);
}
depth = -1000;
limite_suelo_izquierda = 0;
limite_suelo_derecha = room_width;
limite_suelo_arriba = 0;
limite_suelo_abajo = room_height;
