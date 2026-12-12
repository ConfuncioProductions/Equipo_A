// Movimiento con flechas, colision con caja de pies, paredes y puerta.
var _dx = keyboard_check(vk_right) - keyboard_check(vk_left);
var _dy = keyboard_check(vk_down) - keyboard_check(vk_up);
if (_dx != 0 and _dy != 0) { _dx *= sqrt(0.5); _dy *= sqrt(0.5); }
if (_dx < 0) { sprite_index = Sprite4_1; }
else if (_dx > 0) { sprite_index = Sprite4; }

// --- Colision contra bloqueadores (obj_bloqueo) usando la caja de pies ---
var _B = bbox_bottom;
if (_dx != 0) {
    var _nx = x + _dx * spd;
    if (!collision_rectangle(_nx - pies_medio_ancho, _B - pies_alto, _nx + pies_medio_ancho, _B, obj_bloqueo, false, id)) {
        x = _nx;
    }
}
if (_dy != 0) {
    var _nB = bbox_bottom + _dy * spd;
    if (!collision_rectangle(x - pies_medio_ancho, _nB - pies_alto, x + pies_medio_ancho, _nB, obj_bloqueo, false, id)) {
        y += _dy * spd;
    }
}

// --- Paredes de la habitacion (4 muros solidos) ---
var _off = bbox_bottom - y;   // desplazamiento constante entre y y la base de los pies
x = clamp(x, pared_izq + pies_medio_ancho, pared_der - pies_medio_ancho);
y = min(y, pared_abajo - _off);
y = max(y, pared_arriba - _off + pies_alto);

// --- Interaccion: mueble interactuable mas cercano dentro del radio ---
var _o = instance_nearest(x, y, obj_interactuable);
interactivo = ((_o != noone) and (point_distance(x, y, _o.x, _o.y) <= radio_interaccion)) ? _o : noone;

// Orden por Y (permite quedar por detras de ciertas piezas).
depth = -bbox_bottom;
