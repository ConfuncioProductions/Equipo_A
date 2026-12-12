var hit = collision_circle(x, y, 220, obj_player2, false, false);
near = (hit != noone);
if (show_hint and (keyboard_check_pressed(ord("E")) or keyboard_check_pressed(vk_escape))) {
    show_hint = false;
}
else if (near and keyboard_check_pressed(ord("E"))) {
    if (global.puzle1_done) {
        show_hint = true;
    }
    else {
        room_goto(rm_puzle1);
    }
}