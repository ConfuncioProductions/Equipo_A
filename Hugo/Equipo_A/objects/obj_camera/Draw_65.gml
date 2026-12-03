if (!surface_exists(application_surface)) {
    exit;
}

if (global.efecto_inicio_activo) {
    if (current_time < global.efecto_inicio_inicio_ms) {
        global.efecto_inicio_inicio_ms = current_time;
    }

    global.efecto_inicio_tiempo = (current_time - global.efecto_inicio_inicio_ms) / 1000;
    global.efecto_inicio_progreso = clamp(global.efecto_inicio_tiempo / 2.5, 0, 1);
    if (global.efecto_inicio_progreso >= 1) {
        global.efecto_inicio_activo = false;
    }
}

if (!global.efecto_inicio_activo) {
    exit;
}

var _ancho_superficie = surface_get_width(application_surface);
var _alto_superficie = surface_get_height(application_surface);
var _ancho_gui = display_get_gui_width();
var _alto_gui = display_get_gui_height();

var _centro_x = 0.5;
var _centro_y = 0.5;
var _objetivo = noone;

if (instance_exists(obj_player_humano)) {
    _objetivo = instance_find(obj_player_humano, 0);
} else if (instance_exists(obj_player)) {
    _objetivo = instance_find(obj_player, 0);
}

var _camara = view_camera[0];
if (_objetivo != noone && _camara != -1) {
    var _ancho_vista = camera_get_view_width(_camara);
    var _alto_vista = camera_get_view_height(_camara);
    if (_ancho_vista > 0 && _alto_vista > 0) {
        _centro_x = clamp((_objetivo.x - camera_get_view_x(_camara)) / _ancho_vista, 0, 1);
        _centro_y = clamp((_objetivo.y - camera_get_view_y(_camara)) / _alto_vista, 0, 1);
    }
}

shader_set(shd_inicio_iris);
shader_set_uniform_f(uniform_iris_progreso, global.efecto_inicio_progreso);
shader_set_uniform_f(uniform_iris_desenfoque, (1 - global.efecto_inicio_progreso) * 4.5);
shader_set_uniform_f(uniform_iris_resolucion, _ancho_superficie, _alto_superficie);
shader_set_uniform_f(uniform_iris_centro, _centro_x, _centro_y);
draw_surface_stretched(application_surface, 0, 0, _ancho_gui, _alto_gui);
shader_reset();
