// Dibuja el fantasma (necesario porque hay evento Draw) y el cartel de interaccion.
draw_self();

if (interactivo != noone) {
    // Nombre real del mueble (no el nombre de objeto de GameMaker).
    var _nom;
    switch (object_get_name(interactivo.object_index)) {
        case "Estanteria":       _nom = "Estantería"; break;
        case "Estante_largo":    _nom = "Estante"; break;
        case "Libreplanta":      _nom = "Atril"; break;
        case "Cofre":            _nom = "Cofre"; break;
        case "Sillon":           _nom = "Sillón"; break;
        case "Biblioteca_puzzle":_nom = "Librería"; break;
        case "Escritorio":       _nom = "Escritorio"; break;
        case "Chimenea":         _nom = "Chimenea"; break;
        case "Armadura":         _nom = "Armadura"; break;
        case "Vitrina":          _nom = "Vitrina"; break;
        case "Mesa_reloj":       _nom = "Mesa del reloj"; break;
        case "Mesa_globo":       _nom = "Mesa del globo"; break;
        case "mesita2":          _nom = "Mesa"; break;
        case "mesita3":          _nom = "Mesilla"; break;
        case "Mesita":           _nom = "Mesa"; break;
        default:                 _nom = string_replace(object_get_name(interactivo.object_index), "_", " "); break;
    }

    var _txt = "Pulsa E: Interactuar (" + _nom + ")";
    var _an = string_width(_txt) + 12;
    var _al = string_height(_txt) + 6;
    var _base = y - (sprite_height * image_yscale) / 2 - 6;
    var _x0 = x - _an / 2;
    var _y0 = _base - _al;

    draw_set_alpha(0.8);
    draw_set_color(c_black);
    draw_rectangle(_x0, _y0, _x0 + _an, _y0 + _al, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x, _y0 + _al / 2, _txt);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
