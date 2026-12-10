var _pad = 80;
var _jugador = noone;
if (instance_exists(Tester)) {
    _jugador = instance_nearest(x, y, Tester);
} else if (instance_exists(obj_player2)) {
    _jugador = instance_nearest(x, y, obj_player2);
} else if (instance_exists(obj_player)) {
    _jugador = instance_nearest(x, y, obj_player);
}

near = _jugador != noone && point_distance(x, y, _jugador.x, _jugador.y) <= _pad;

if (near && keyboard_check_pressed(ord("E"))) {
    guardar_partida();
    room_goto(oficina);
}
