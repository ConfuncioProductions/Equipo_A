// Entramos en una salida: buscamos su destino en datafiles/mundo.json
// La clave es "Sala.objeto_de_salida" (por ejemplo "Salon.obj_salida_pasillo")
var _clave = room_get_name(room) + "." + object_get_name(other.object_index);

if (variable_struct_exists(global.mundo.salidas, _clave)) {
    var _salida = variable_struct_get(global.mundo.salidas, _clave);
    global.spawn_x = _salida.x;
    global.spawn_y = _salida.y;
    room_goto(asset_get_index(_salida.destino));
}
