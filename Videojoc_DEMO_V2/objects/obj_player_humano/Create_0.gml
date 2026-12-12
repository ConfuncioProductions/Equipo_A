ove_speed = 1;
image_speed = 1;
en_dialogo = false;
bloquear_paso_cambio = false;
menu_espejo = false;
direccion_humano = "down";
empujando_sofa = false;
if (variable_global_exists("entrada_x") && global.entrada_x >= 0) {
    x = global.entrada_x;
    y = global.entrada_y;
    global.entrada_x = -1;
    global.entrada_y = -1;
}
global.forma_activa = obj_player_humano;
if (variable_global_exists("libreta_fantasma_abierta")) {
    global.libreta_fantasma_abierta = false;
}
if (!variable_global_exists("inventario")) {
    global.inventario = [];
}
if (!variable_global_exists("tiene_llave")) {
    global.tiene_llave = false;
}
if (!variable_global_exists("nota1_abierta")) {
    global.nota1_abierta = false;
}
if (!variable_global_exists("velas_apagadas_por_fantasma")) {
    global.velas_apagadas_por_fantasma = false;
}
limite_suelo_izquierda = 0;
limite_suelo_derecha = room_width;
limite_suelo_arriba = 0;
limite_suelo_abajo = room_height;