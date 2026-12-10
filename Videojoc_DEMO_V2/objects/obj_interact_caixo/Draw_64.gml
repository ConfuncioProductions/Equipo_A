if (near and (not show_hint)) {
    draw_sprite_ext(spr_prompt_pc, 0, 565, 150, 0.07, 0.07, 0, c_white, 1);
}
if (show_hint) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    draw_set_alpha(0.7);
    draw_set_colour(c_black);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1);
    var s = min((gw * 0.85) / sprite_get_width(spr_hint_codi), (gh * 0.7) / sprite_get_height(spr_hint_codi));
    draw_sprite_ext(spr_hint_codi, 0, gw / 2, gh / 2, s, s, 0, c_white, 1);
    var se = 48 / sprite_get_height(spr_boto_esc);
    draw_sprite_ext(spr_boto_esc, 0, 50, gh - 50, se, se, 0, c_white, 1);
    draw_set_halign(fa_center);
    draw_text(gw / 2, gh - 30, "Prem E o ESC per tancar");
    draw_set_halign(fa_left);
}
