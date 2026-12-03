// 1. Detectar qué personaje está activo en la sala
var _target = noone;

if (instance_exists(obj_player_humano)) {
    _target = obj_player_humano;
} else if (instance_exists(obj_player)) {
    _target = obj_player;
}

// 2. Si hay un objetivo activo, la cámara lo sigue en la cuadrícula de píxeles
if (_target != noone) {
    var _cam = view_camera[0];
    if (_cam != -1) {
        var _cam_w = camera_get_view_width(_cam);
        var _cam_h = camera_get_view_height(_cam);

        // Seguir directamente evita que el suavizado desplace al personaje entre píxeles
        var _new_x = round(_target.x - (_cam_w / 2));
        var _new_y = round(_target.y - (_cam_h / 2));

        // Limitar movimiento dentro de los bordes de la Room
        _new_x = clamp(_new_x, 0, room_width - _cam_w);
        _new_y = clamp(_new_y, 0, room_height - _cam_h);

        // Aplicar posición a la cámara
        camera_set_view_pos(_cam, _new_x, _new_y);
    }
}