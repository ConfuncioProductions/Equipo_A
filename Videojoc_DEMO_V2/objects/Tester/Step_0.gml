if (variable_global_exists("juego_en_pausa") && global.juego_en_pausa) {
    exit;
}

// Definimos la velocidad de movimiento
var _spd = 2;

// Comprobamos las teclas presionadas
var _move_right = keyboard_check(vk_right);
var _move_left  = keyboard_check(vk_left);
var _move_down  = keyboard_check(vk_down);
var _move_up    = keyboard_check(vk_up);

// Calculamos la dirección del movimiento
var _haxis = _move_right - _move_left;
var _vaxis = _move_down - _move_up;

// Aplicamos el movimiento a las coordenadas x e y
x += _haxis * _spd;
y += _vaxis * _spd;