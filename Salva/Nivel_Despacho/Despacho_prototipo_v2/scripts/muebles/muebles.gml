/// Datos de cada mueble del despacho.
/// [nombre visible, colision x,y,w,h, interaccion x,y,w,h,
///  visible en estado fantasmal, visible en estado vivo, correccion de profundidad]
/// La colision solida y la zona de interaccion son independientes:
/// un mueble puede bloquear el paso y ademas poder examinarse.
function mueble_datos(nombre) {
    switch (nombre) {
        case "estanteria": return ["Estanteria", 0, 66, 99, 33, 0, 50, 99, 49, 1, 1, 0];
        case "obj_mueble_libreria_ancha": return ["Libreria", 0, 66, 165, 33, 0, 50, 165, 49, 1, 1, 0];
        case "obj_mueble_ventana": return ["Ventana con cortinas", 0, 0, 0, 0, 0, 0, 132, 132, 1, 1, 0];
        case "obj_mueble_estatua": return ["Estatua", 18, 138, 30, 27, 0, 76, 66, 89, 1, 1, 0];
        case "obj_mueble_planta": return ["Planta", 16, 44, 34, 22, 0, 16, 66, 50, 1, 1, 0];
        case "obj_mueble_velas": return ["Velas", 10, 52, 13, 14, 0, 16, 33, 50, 1, 1, 0];
        case "obj_mueble_velas_altas": return ["Velas altas", 10, 52, 13, 14, 0, 16, 33, 50, 1, 1, 0];
        case "obj_mueble_taburete": return ["Taburete", 5, 20, 23, 13, 0, 0, 33, 33, 1, 1, 0];
        case "obj_mueble_libro_cerrado": return ["Libro cerrado", 0, 0, 0, 0, 0, 0, 33, 33, 1, 1, 0];
        case "obj_mueble_libro_abierto": return ["Libro abierto", 0, 0, 0, 0, 0, 0, 33, 33, 1, 1, 0];
        case "obj_mueble_pila_libros": return ["Pila de libros", 3, 21, 27, 12, 0, 0, 33, 33, 1, 1, 0];
        case "obj_mueble_escritorio": return ["Escritorio", 0, 12, 132, 54, 0, 0, 132, 66, 1, 1, 0];
        case "obj_mueble_mesita": return ["Mesita", 0, 12, 66, 54, 0, 0, 66, 66, 1, 1, 0];
        case "obj_mueble_alfombra": return ["Alfombra", 0, 0, 0, 0, 0, 0, 297, 132, 1, 1, 0];
        case "obj_mueble_alfombra_larga": return ["Alfombra larga", 0, 0, 0, 0, 0, 0, 66, 132, 1, 1, 0];
        case "obj_mueble_chimenea": return ["Chimenea", 6, 58, 98, 20, 0, 0, 110, 78, 1, 1, 0];
        case "obj_mueble_retrato": return ["Retrato", 0, 0, 0, 0, 0, 0, 54, 50, 1, 1, 0];
        case "obj_mueble_cuadros": return ["Retratos de la familia", 0, 0, 0, 0, 0, 0, 64, 44, 1, 1, 0];
        case "obj_mueble_reloj": return ["Reloj de pared", 0, 0, 0, 0, 0, 0, 26, 52, 1, 1, 0];
        case "obj_mueble_cofre": return ["Cofre", 4, 40, 56, 16, 0, 0, 64, 56, 1, 1, 0];
        case "obj_mueble_consola": return ["Consola", 4, 28, 110, 14, 0, 0, 118, 42, 1, 1, 0];
        case "obj_mueble_globo": return ["Mesa del globo", 4, 40, 50, 14, 0, 0, 58, 54, 1, 1, 0];
    }
    return ["Mueble", 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0];
}

/// Prepara un mueble: rectangulo de colision solida, zona de interaccion,
/// en que estado del protagonista es visible y correccion de profundidad.
/// El rectangulo de colision se comprueba a mano (scripts/colisiones.gml),
/// de modo que un mueble con huella en el suelo bloquea y uno decorativo no.
function mueble_preparar(inst, nombre_obj) {
    var d = mueble_datos(nombre_obj);
    inst.nombre_mueble = d[0];
    inst.col_x = d[1];
    inst.col_y = d[2];
    inst.col_w = d[3];
    inst.col_h = d[4];
    inst.int_x = d[5];
    inst.int_y = d[6];
    inst.int_w = d[7];
    inst.int_h = d[8];
    inst.visible_fantasma = d[9] == 1;
    inst.visible_vivo = d[10] == 1;
    inst.profundidad_extra = d[11];
    inst.solid = inst.col_w > 0;
}
