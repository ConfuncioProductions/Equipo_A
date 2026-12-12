if (intro_fantasma_estado < 2) {
    if (intro_fantasma_estado == 0) {
        draw_set_color(c_white);
        draw_set_alpha(1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_bottom);
        draw_text(
            display_get_gui_width() * 0.5,
            display_get_gui_height() - 24,
            "[Z] Despertar " + string(intro_fantasma_intentos) + "/" + string(intro_fantasma_intentos_objetivo)
        );
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
    exit;
}

var _slot_size = 44;
draw_set_alpha(0.16);
draw_set_color(make_color_rgb(35, 55, 105));
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_set_color(c_white);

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

draw_set_color(c_white);

if (global.forma_activa == obj_player) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    if (!global.libreta_fantasma_abierta) {
        var _icono_escala = 0.15;
        var _icono_x = _gui_w - sprite_get_width(spr_libr_fant) * _icono_escala - 16;
        draw_sprite_ext(spr_libr_fant, 0, _icono_x, 12, _icono_escala, _icono_escala, 0, c_white, 1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_top);
        draw_text(_icono_x + sprite_get_width(spr_libr_fant) * _icono_escala * 0.5, 48, "[C]");
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    } else {
        draw_set_alpha(0.76);
        draw_set_color(c_black);
        draw_rectangle(0, 0, _gui_w, _gui_h, false);
        draw_set_alpha(1);

        var _libro_escala = min((_gui_w * 0.82) / sprite_get_width(spr_libr_fant),
                                (_gui_h * 0.86) / sprite_get_height(spr_libr_fant));
        var _libro_x = (_gui_w - sprite_get_width(spr_libr_fant) * _libro_escala) * 0.5;
        var _libro_y = (_gui_h - sprite_get_height(spr_libr_fant) * _libro_escala) * 0.5;
        draw_sprite_ext(spr_libr_fant, 0, _libro_x, _libro_y, _libro_escala, _libro_escala, 0, c_white, 1);

        var _linea_y = _libro_y + 90 * _libro_escala;
        var _separacion_lineas = max(26, 12 * _libro_escala);
        var _pistas = global.pistas_fantasma;

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_font(global.fuente_libreta_titulo);
        draw_set_color(make_color_rgb(75, 67, 63));
        draw_text(_libro_x + 45 * _libro_escala, _libro_y + 62 * _libro_escala,
                  "PISTAS Y CÓDIGOS");

        draw_set_font(global.fuente_libreta);
        draw_set_color(make_color_rgb(58, 48, 44));
        if (array_length(_pistas) == 0) {
            draw_text(_libro_x + 45 * _libro_escala, _linea_y, "Sin pistas aún");
        } else {
            var _nombres_pista = ["uno", "dos", "tres", "cuatro", "cinco", "seis", "siete",
                                  "ocho", "nueve", "diez", "once", "doce", "trece", "catorce"];
            for (var _i = 0; _i < min(array_length(_pistas), 14); _i++) {
                var _pagina = floor(_i / 7);
                var _fila = _i mod 7;
                var _texto_x = _pagina == 0
                    ? _libro_x + 45 * _libro_escala
                    : _libro_x + 161 * _libro_escala;
                var _texto_y = _linea_y + _fila * _separacion_lineas;
                draw_text(_texto_x, _texto_y,
                          "Pista " + _nombres_pista[_i] + ": " + string(_pistas[_i]));
            }
        }

        draw_set_font(-1);
        draw_set_halign(fa_center);
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(230, 220, 205));
        draw_text(_gui_w * 0.5, _libro_y + sprite_get_height(spr_libr_fant) * _libro_escala + 8, "[C] Cerrar");
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
