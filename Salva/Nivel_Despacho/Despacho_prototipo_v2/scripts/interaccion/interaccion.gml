/// Deteccion de la zona de interaccion mas cercana al protagonista.
/// El rectangulo de interaccion se define en pixeles del sprite, por lo que
/// escala con la instancia: una alfombra no bloquea el paso pero si se puede
/// examinar, y un mueble puede tener colision solida y zona de interaccion
/// independientes.

function interaccion_mas_cercana(px, py, rango) {
    var mejor = noone;
    var mejor_dist = rango;
    with (obj_mueble) {
        if (visible and int_w > 0) {
            var ix = x + int_x * image_xscale;
            var iy = y + int_y * image_yscale;
            var dx = max(max(ix - px, 0), px - (ix + int_w * image_xscale));
            var dy = max(max(iy - py, 0), py - (iy + int_h * image_yscale));
            var dist = sqrt(dx * dx + dy * dy);
            if (dist < mejor_dist) {
                mejor_dist = dist;
                mejor = id;
            }
        }
    }
    return mejor;
}
