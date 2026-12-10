// Movimiento del fantasma y su interaccion.

spd = 6;                       // velocidad (px/frame)

// Caja de pies del fantasma.
pies_medio_ancho = 24;
pies_alto = 18;

// Franjas de colision (portion de la altura del mueble que actua de base).
banda_bloqueador = 0.6;        // muebles solidos: base alta
banda_pasable = 0.22;          // muebles por los que se pasa por detras: base fina
banda_mesita3 = 0.08;          // minimo para no atascarse entre mesita2 y mesita3

// Paredes de la sala (base de la pared del fondo ~ y=330).
pared_izq = 120;
pared_der = 1440;
pared_arriba = 330;
pared_abajo = 900;

// Interaccion.
radio_interaccion = 150;
tecla_interactuar = ord("E");
interactivo = noone;
panel_objetivo = noone;        // mueble cuyo recuadro de descripcion esta abierto

/// Colision de la caja de pies con la base (huella) de cada mueble.
function _choca_mueble(_fx0, _fy0, _fx1, _fy1) {
    var _i = instance_number(obj_interactuable) - 1;
    while (_i >= 0) {
        var _o = instance_find(obj_interactuable, _i);
        var _h = _o.bbox_bottom - _o.bbox_top;
        var _f;
        if (object_is_ancestor(_o.object_index, obj_bloqueo)) { _f = banda_bloqueador; }
        else if (_o.object_index == mesita3) { _f = banda_mesita3; }
        else { _f = banda_pasable; }
        var _b = max(_h * _f, 8);
        var _t = _o.bbox_bottom - _b;
        if (_fx1 >= _o.bbox_left and _fx0 <= _o.bbox_right and _fy1 >= _t and _fy0 <= _o.bbox_bottom)
            return true;
        _i--;
    }
    return false;
}


/// Nombre real del mueble.
function _nombre(_idx) {
    switch (object_get_name(_idx)) {
        case "Estanteria":        return "Estantería";
        case "Estante_largo":     return "Estante";
        case "Libreplanta":       return "Atril";
        case "Cofre":             return "Cofre";
        case "Sillon":            return "Sillón";
        case "Biblioteca_puzzle": return "Librería";
        case "Escritorio":        return "Escritorio";
        case "Chimenea":          return "Chimenea";
        case "Armadura":          return "Armadura";
        case "Vitrina":           return "Vitrina";
        case "Mesa_reloj":        return "Mesa del reloj";
        case "Mesa_globo":        return "Mesa del globo";
        case "mesita2":           return "Mesa";
        case "mesita3":           return "Mesilla";
        case "Mesita":            return "Mesa";
        default:                  return string_replace(object_get_name(_idx), "_", " ");
    }
}

/// Descripcion breve y logica de cada mueble.
function _descripcion(_idx) {
    switch (object_get_name(_idx)) {
        case "Estanteria":        return "Estantes de madera llenos de tomos encuadernados en piel.";
        case "Estante_largo":     return "Un estante bajo y ancho repleto de libros antiguos.";
        case "Libreplanta":       return "Un atril de madera con un gran libro abierto.";
        case "Cofre":             return "Un cofre de madera reforzado con hierro. Esta cerrado.";
        case "Sillon":            return "Un comodisimo sillon tapizado junto a la chimenea.";
        case "Biblioteca_puzzle": return "Una libreria repleta de volimenes. Parece esconder un secreto.";
        case "Escritorio":        return "Un escritorio lleno de papeles, tinteros y plumas.";
        case "Chimenea":          return "Una chimenea de piedra que desprende un calor acogedor.";
        case "Armadura":          return "Una armadura completa expuesta como adorno del despacho.";
        case "Vitrina":           return "Una vitrina con piezas delicadas tras el cristal.";
        case "Mesa_reloj":        return "Una mesita que sostiene un reloj de sobremesa.";
        case "Mesa_globo":        return "Una mesa con un viejo globo terraqueo girando lentamente.";
        case "mesita2":           return "Una mesita auxiliar con algun libro encima.";
        case "mesita3":           return "Una pequena mesilla junto a la pared.";
        case "Mesita":            return "Una mesita de madera con algun objeto encima.";
        default:                  return "Un objeto del despacho.";
    }
}
