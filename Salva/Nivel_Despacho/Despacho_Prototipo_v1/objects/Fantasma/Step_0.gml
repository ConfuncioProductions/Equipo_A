// Movimiento con flechas; colision por huella (base) + oclusion por Y.

var _dx = keyboard_check(vk_right) - keyboard_check(vk_left);
var _dy = keyboard_check(vk_down) - keyboard_check(vk_up);
if (_dx != 0 and _dy != 0) { _dx *= sqrt(0.5); _dy *= sqrt(0.5); }
if (_dx < 0) { sprite_index = Sprite4_1; }
else if (_dx > 0) { sprite_index = Sprite4; }

// Colision con la huella (base) de los muebles: no se atraviesan por ningun lado.
var _B = bbox_bottom;
if (_dx != 0) {
    var _nx = x + _dx * spd;
    if (!_choca_mueble(_nx - pies_medio_ancho, _B - pies_alto, _nx + pies_medio_ancho, _B)) {
        x = _nx;
    }
}
if (_dy != 0) {
    var _nB = bbox_bottom + _dy * spd;
    if (!_choca_mueble(x - pies_medio_ancho, _nB - pies_alto, x + pies_medio_ancho, _nB)) {
        y += _dy * spd;
    }
}

// Paredes de la habitacion (4 muros solidos).
var _off = bbox_bottom - y;
x = clamp(x, pared_izq + pies_medio_ancho, pared_der - pies_medio_ancho);
y = min(y, pared_abajo - _off);
y = max(y, pared_arriba - _off + pies_alto);

// Mueble interactuable mas cercano dentro del radio.
var _o = instance_nearest(x, y, obj_interactuable);
interactivo = ((_o != noone) and (point_distance(x, y, _o.x, _o.y) <= radio_interaccion)) ? _o : noone;

// Panel de descripcion.
if (panel_objetivo != noone) {
    if (!instance_exists(panel_objetivo) or point_distance(x, y, panel_objetivo.x, panel_objetivo.y) > radio_interaccion) {
        panel_objetivo = noone;   // se alejo -> se cierra
    }
}
if (keyboard_check_pressed(tecla_interactuar)) {
    if (interactivo != noone) {
        panel_objetivo = interactivo;                 // abre o cambia de recuadro
    } else {
        panel_objetivo = noone;                        // sin objetivo -> cierra
    }
}

// Orden por Y: oclusion (delante/detras segun posicion).
depth = -bbox_bottom;
