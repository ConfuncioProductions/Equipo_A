/// Constantes de configuracion del juego.
/// Se acceden con funciones para no depender de macros ni del orden de carga.

/// Velocidad del protagonista en pixeles por frame (a 60 fps).
function cfg_vel_jugador() { return 11.0; }

/// Multiplicador de velocidad en estado fantasmal.
function cfg_vel_fantasma() { return 1.0; }

/// Distancia maxima a la que se puede examinar un mueble.
function cfg_rango_examinar() { return 44.0; }

/// Teclas de accion. Ojo: en GameMaker las letras no tienen constante vk_*
/// (solo existen las teclas especiales), asi que se usan con ord() en mayuscula.
function cfg_tecla_examinar() { return ord("E"); }
function cfg_tecla_zonas() { return vk_f1; }

/// Hueco de la pared inferior por el que se entra y se sale del despacho.
function salida_x0() { return 224; }
function salida_x1() { return 288; }
function salida_y0() { return 368; }
