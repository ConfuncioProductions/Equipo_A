/// Si el mueble todavia no tiene datos (por ejemplo, si el evento Create del
/// padre no llego a ejecutarse) se preparan aqui.
if (is_undefined(nombre_mueble)) {
    mueble_preparar(self, object_get_name(object_index));
}

/// Profundidad (orden de dibujo por la coordenada Y) y visibilidad segun el
/// estado del protagonista: cuando el espejo magico alterne entre fantasma y
/// vivo, los objetos de un estado desapareceran y dejaran de bloquear.
profundidad_aplicar(self, profundidad_extra);
var est = estado_actual();
visible = (est == estado_fantasma()) ? visible_fantasma : visible_vivo;
solid = visible and (col_w > 0);
