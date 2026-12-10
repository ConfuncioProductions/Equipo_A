draw_set_colour(c_white);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_colour(make_colour_rgb(51, 51, 42));
draw_rectangle(55, 55, room_width - 55, room_height - 55, false);
var se = 48 / sprite_get_height(spr_boto_esc);
draw_sprite_ext(spr_boto_esc, 0, 120, room_height - 120, se, se, 0, c_white, 1);
draw_set_colour(c_white);
draw_text(170, room_height - 138, "per tornar");
