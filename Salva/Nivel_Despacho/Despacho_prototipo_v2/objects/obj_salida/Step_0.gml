/// La salida hacia el salon esta en el hueco de la pared inferior. Cuando el
/// salon exista, aqui se hara el cambio de sala.
global.mensaje_salida = "";
with (obj_jugador) {
    if (x > salida_x0() and x < salida_x1() and y > salida_y0() - 8) {
        global.mensaje_salida = "El salon esta en obras: aqui se entrara al salon.";
    }
}
