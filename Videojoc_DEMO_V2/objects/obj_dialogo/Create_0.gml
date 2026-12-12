// --- EVENTO CREATE (obj_dialogo) ---
texto = [];
pagina = 0;
char_actual = 0;
velocidad_texto = 0.5;
modo_espejo = false;
forma_destino = noone;

// Obtener dimensiones de la pantalla GUI
gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

// Cuadro amplio, centrado y adaptable al tamaño de la interfaz
box_w = gui_w * 0.94;
box_h = min(gui_h * 0.42, 360);
box_x = (gui_w - box_w) * 0.5;
box_y = gui_h - box_h - max(16, gui_h * 0.025);

padding = max(20, gui_w * 0.04);
texto_escala = clamp(gui_h / 500, 1, 1.8);

// Fuente con glifos para los caracteres del español y Latin Extended
fuente_dialogo = font_add("Arial", 18, true, false, 32, 591);
if (fuente_dialogo < 0) {
    show_debug_message("No se pudo cargar Arial para el diálogo; se usará la fuente predeterminada.");
}