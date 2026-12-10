if (instance_exists(obj_player2)) {
    var pad = 130;
    near = (obj_player2.bbox_right > bbox_left - pad and obj_player2.bbox_left < bbox_right + pad and obj_player2.bbox_bottom > bbox_top - pad and obj_player2.bbox_top < bbox_bottom + pad);
}
if (near and keyboard_check_pressed(ord("E"))) {
    room_goto(rm_pista_modul);
}
