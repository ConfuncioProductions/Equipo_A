/// Colisiones de la habitacion.
/// Las colisiones se comprueban a mano con rectangulos: asi el equipo puede
/// ajustar el hueco de cada mueble sin tocar las mascaras de los sprites.
/// Un rectangulo es [x, y, ancho, alto] en coordenadas de pantalla.

/// Rectangulo que ocupa un mueble solido (en pixeles del sprite, escalado).
function colision_mueble(inst) {
    return [inst.x + inst.col_x * inst.image_xscale,
            inst.y + inst.col_y * inst.image_yscale,
            inst.col_w * inst.image_xscale,
            inst.col_h * inst.image_yscale];
}

/// Rectangulo de los pies del protagonista (sprite de 32 px con origen centrado).
function colision_pies(inst) {
    return [inst.x - 8 * inst.image_xscale,
            inst.y + 6 * inst.image_yscale,
            16 * inst.image_xscale,
            10 * inst.image_yscale];
}

/// Dos rectangulos se tocan.
function rectangulos_se_tocan(a, b) {
    return (a[0] < b[0] + b[2]) and (b[0] < a[0] + a[2])
        and (a[1] < b[1] + b[3]) and (b[1] < a[1] + a[3]);
}

/// Comprueba si un rectangulo choca con los muros o con el mobiliario solido.
function choca_con_algo(rect) {
    var choca = false;
    with (obj_pared) {
        var r = [x, y, 16 * image_xscale, 16 * image_yscale];
        if (rectangulos_se_tocan(rect, r)) { choca = true; }
    }
    with (obj_mueble_solido) {
        var r2 = [x + col_x * image_xscale, y + col_y * image_yscale,
                  col_w * image_xscale, col_h * image_yscale];
        if (rectangulos_se_tocan(rect, r2)) { choca = true; }
    }
    return choca;
}

/// Mueve al protagonista comprobando las colisiones. Se prueba primero el
/// eje X y despues el Y, de forma que se puede deslizar pegado a los muros.
function mover_con_colisiones(inst, dx, dy) {
    var pies = colision_pies(inst);
    if (dx != 0) {
        var prueba_x = [pies[0] + dx, pies[1], pies[2], pies[3]];
        if (!choca_con_algo(prueba_x)) { inst.x += dx; }
    }
    if (dy != 0) {
        var prueba_y = [pies[0], pies[1] + dy, pies[2], pies[3]];
        if (!choca_con_algo(prueba_y)) { inst.y += dy; }
    }
}
