if (keyboard_check_pressed(vk_escape)) {
    if (done) {
        global.puzle1_done = true;
    }
    room_goto(rm_cocina);
}
if (not done) {
    var n = instance_number(obj_cutlery);
    var ok = n > 0;
    var i = 0;
    while (i < n and ok) {
        var inst = instance_find(obj_cutlery, i);
        if (inst.placed == false) {
            ok = false;
        }
        i += 1;
    }
    if (ok) {
        done = true;
        timer = 60;
    }
}
else {
    if (timer > 0) {
        timer -= 1;
    }
    if (timer <= 0 and keyboard_check_pressed(vk_enter)) {
        global.puzle1_done = true;
        room_goto(rm_cocina);
    }
}
