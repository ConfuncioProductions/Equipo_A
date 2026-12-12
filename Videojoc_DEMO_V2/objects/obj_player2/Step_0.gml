if (variable_global_exists("juego_en_pausa") && global.juego_en_pausa) {
    exit;
}

var hx = (keyboard_check(vk_right) or keyboard_check(ord("D"))) - (keyboard_check(vk_left) or keyboard_check(ord("A")));
var hy = (keyboard_check(vk_down) or keyboard_check(ord("S"))) - (keyboard_check(vk_up) or keyboard_check(ord("W")));
if (hx == 0 and hy == 0) {
    image_speed = 0;
    image_index = 0;
}
else {
    if (hx != 0) {
        if (hx < 0) { sprite_index = spr_player_left; }
        else { sprite_index = spr_player_right; }
    }
    else {
        if (hy < 0) { sprite_index = spr_player_up; }
        else { sprite_index = spr_player_down; }
    }
    image_speed = 0;
    image_index = 0;
    var len = sqrt(hx * hx + hy * hy);
    var nx = hx / len * vel;
    var ny = hy / len * vel;
    if (place_meeting(x, y, obj_prop)) {
        x += nx;
        y += ny;
    }
    else {
        if (place_meeting(x + nx, y, obj_prop)) {
            while (not place_meeting(x + sign(nx), y, obj_prop)) x += sign(nx);
        }
        else x += nx;
        if (place_meeting(x, y + ny, obj_prop)) {
            while (not place_meeting(x, y + sign(ny), obj_prop)) y += sign(ny);
        }
        else y += ny;
    }
    var hw = sprite_get_width(sprite_index) * image_xscale * 0.5;
    var hh = sprite_get_height(sprite_index) * image_yscale * 0.5;
    x = clamp(x, hw, room_width - hw);
    y = clamp(y, hh, room_height - hh);
}
global.player_x = x;
global.player_y = y;
