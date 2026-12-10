if (not placed) {
    if (mouse_check_button_pressed(mb_left) and point_in_rectangle(mouse_x, mouse_y, bbox_left - 15, bbox_top - 15, bbox_right + 15, bbox_bottom + 15)) {
        dragging = true;
        drag_off_x = x - mouse_x;
        drag_off_y = y - mouse_y;
        home_x = x;
        home_y = y;
    }
    if (dragging) {
        x = mouse_x + drag_off_x;
        y = mouse_y + drag_off_y;
        if (mouse_check_button_released(mb_left)) {
            dragging = false;
            if (point_distance(x, y, tgt_x, tgt_y) < 40) {
                x = tgt_x;
                y = tgt_y;
                placed = true;
            }
            else {
                x = home_x;
                y = home_y;
            }
        }
    }
}
