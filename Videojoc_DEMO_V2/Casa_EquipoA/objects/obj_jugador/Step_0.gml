// Mientras hay un cuadro de texto abierto el jugador no se mueve
if (instance_exists(obj_dialogo)) {
    image_speed = 0;
    exit;
}

// Definimos la velocidad de movimiento
var _spd = 2;

// Comprobamos las teclas presionadas
var _move_right = keyboard_check(vk_right);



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


// Sprite según la dirección y animación solo mientras camina
if (_haxis > 0)      sprite_index = Jugador_Derecha;
else if (_haxis < 0) sprite_index = Jugador_Izquierda;
else if (_vaxis > 0) sprite_index = Jugador_Abajo;
else if (_vaxis < 0) sprite_index = Jugador_Arriba;

if (_haxis != 0 || _vaxis != 0) {
    image_speed = 1;
} else {
    image_speed = 0;
    image_index = 0;
}

// Los objetos más abajo en la sala se dibujan delante
depth = -bbox_bottom;