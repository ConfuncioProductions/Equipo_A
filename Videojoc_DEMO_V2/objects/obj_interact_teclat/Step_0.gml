var pad = 150;
near = point_in_rectangle(obj_player2.x, obj_player2.y, bbox_left - pad, bbox_top - pad, bbox_right + pad, bbox_bottom + pad);
if (near and keyboard_check_pressed(ord("E"))) {
    room_goto(rm_codi);
}
