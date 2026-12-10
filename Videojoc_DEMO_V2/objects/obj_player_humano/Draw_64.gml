var _slot_size = 44;
var _slot_gap = 4;
var _slot_count = 9;
var _bar_w = _slot_count * _slot_size + (_slot_count - 1) * _slot_gap + 12;
var _bar_x = (display_get_gui_width() - _bar_w) * 0.5;
var _bar_y = display_get_gui_height() - _slot_size - 24;
draw_set_alpha(0.9);
draw_set_color(make_color_rgb(25, 25, 30));
draw_rectangle(_bar_x, _bar_y, _bar_x + _bar_w, _bar_y + _slot_size + 12, false);
draw_set_alpha(1);

for (var _slot = 0; _slot < _slot_count; _slot++) {
    var _x = _bar_x + 6 + _slot * (_slot_size + _slot_gap);
    var _y = _bar_y + 6;

    draw_set_color(_slot == 0 ? make_color_rgb(255, 220, 100) : make_color_rgb(100, 100, 110));
    draw_rectangle(_x, _y, _x + _slot_size, _y + _slot_size, true);
    draw_set_color(make_color_rgb(45, 45, 55));
    draw_rectangle(_x + 3, _y + 3, _x + _slot_size - 3, _y + _slot_size - 3, false);

    if (_slot < array_length(global.inventario)) {
        var _nombre_item = global.inventario[_slot];
        if (_nombre_item == "Llave") {
            draw_sprite_ext(spr_llave, 0, _x + _slot_size * 0.5, _y + _slot_size * 0.5, 2, 2, 0, make_color_rgb(255, 214, 92), 1);
        } else if (_nombre_item == "Nota 1") {
            draw_sprite_ext(spr_nota1, 0, _x + _slot_size * 0.5, _y + _slot_size * 0.5, 2.2, 2.2, 0, c_white, 1);
        }
        draw_set_color(c_white);
        draw_text(_x + 31, _y + 25, string(_slot + 1));
    }
}

if (variable_global_exists("nota1_abierta") && global.nota1_abierta) {
    var _nota_gui_w = display_get_gui_width();
    var _nota_gui_h = display_get_gui_height();
    var _nota_scale = min((_nota_gui_w * 0.65) / sprite_get_width(spr_nota1a),
                          (_nota_gui_h * 0.78) / sprite_get_height(spr_nota1a));
    var _nota_x = _nota_gui_w * 0.5 - (sprite_get_width(spr_nota1a) * _nota_scale * 0.5);
    var _nota_y = _nota_gui_h * 0.5 - (sprite_get_height(spr_nota1a) * _nota_scale * 0.5);

    draw_set_alpha(0.92);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _nota_gui_w, _nota_gui_h, false);
    draw_set_alpha(1);
    draw_sprite_ext(spr_nota1a, 0, _nota_x, _nota_y,
                    _nota_scale, _nota_scale, 0, c_white, 1);

    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(c_white);
    var _nota_numero = "";
    for (var _item = 0; _item < array_length(global.inventario); _item++) {
        if (global.inventario[_item] == "Nota 1") {
            _nota_numero = string(_item + 1);
            break;
        }
    }
    draw_text(_nota_gui_w * 0.5, _nota_gui_h - 18, "[" + _nota_numero + "] o [Z] Cerrar");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_color(c_white);
