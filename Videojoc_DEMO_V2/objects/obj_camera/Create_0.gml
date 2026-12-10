uniform_iris_progreso = shader_get_uniform(shd_inicio_iris, "u_progress");
uniform_iris_desenfoque = shader_get_uniform(shd_inicio_iris, "u_blur");
uniform_iris_resolucion = shader_get_uniform(shd_inicio_iris, "u_resolution");
uniform_iris_centro = shader_get_uniform(shd_inicio_iris, "u_center");
application_surface_draw_enable(true);

if (!variable_global_exists("efecto_inicio_visto")) {
    global.efecto_inicio_visto = true;
    global.efecto_inicio_activo = true;
    global.efecto_inicio_tiempo = 0;
    global.efecto_inicio_progreso = 0;
} else if (!variable_global_exists("efecto_inicio_activo")) {
    global.efecto_inicio_activo = false;
    global.efecto_inicio_tiempo = 2.5;
    global.efecto_inicio_progreso = 1;
}

if (!variable_global_exists("efecto_inicio_inicio_ms")) {
    global.efecto_inicio_inicio_ms = current_time;
}