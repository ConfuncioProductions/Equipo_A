"""Construye la sala del despacho en el proyecto GameMaker Despacho_prototipo_v2.

Genera los sprites (kit de Ivan, piezas modulares compuestas y placeholders de
IA), los objetos, los scripts de GML y la sala con su distribucion, tomando como
referencia "Sala OK - muebles inferiores de espaldas.png".

    python3 construir_despacho.py
"""
import os
import shutil
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gm_recursos as gm
import piezas_ivan as piezas

AQUI = os.path.dirname(os.path.abspath(__file__))
SALVA = os.path.normpath(os.path.join(AQUI, ".."))
PROYECTO = os.path.join(SALVA, "Nivel_Despacho", "Despacho_prototipo_v2")
IVAN = os.path.join(SALVA, "Gràfics", "Sprites_Ivan")
ASSETS = os.path.join(SALVA, "Gràfics", "Assets")
V1 = os.path.join(SALVA, "Nivel_Despacho", "Despacho_Prototipo_v1")

# --- Geometria de la sala -----------------------------------------------------
# Suelo con tiles de 16 px: 84 x 48 baldosas = 1344 x 768 px.
# Sala de 672 x 384 (rejilla de 16 px -> 42 x 24 celdas).
ANCHO_SALA, ALTO_SALA = 672, 384
COLS, FILAS = 42, 24
FILA_PARED_SUP = 6                              # filas de piedra de la pared superior
FILA_PARED_INF = 23                            # fila de la pared inferior
COLS_PARED_LAT = 1                             # columnas de piedra de los laterales
HUECO_X0, HUECO_X1 = 19 * 16, 23 * 16          # hueco de la pared inferior
# Zona transitable (dentro de las paredes).
PISO_X0, PISO_X1 = COLS_PARED_LAT * 16, ANCHO_SALA - COLS_PARED_LAT * 16
PISO_Y0 = FILA_PARED_SUP * 16
PISO_Y1 = FILA_PARED_INF * 16


# --- Sprites ------------------------------------------------------------------

def _guardar_sprite(nombre, img, origen=0):
    """Escribe el PNG y el .yy de un sprite en el proyecto."""
    marco = gm.id_hoja()
    capa = gm.id_hoja()
    carpeta = os.path.join(PROYECTO, "sprites", nombre)
    shutil.rmtree(carpeta, ignore_errors=True)
    os.makedirs(os.path.join(carpeta, "layers", marco), exist_ok=True)
    img.save(os.path.join(carpeta, marco + ".png"))
    img.save(os.path.join(carpeta, "layers", marco, capa + ".png"))
    gm.escribir(os.path.join(carpeta, nombre + ".yy"),
                gm.sprite_yy(nombre, img.width, img.height, origen, marco, capa))
    return nombre


def _sprite_ivan(nombre, fichero, origen=0):
    img = Image.open(os.path.join(IVAN, fichero)).convert("RGBA")
    return _guardar_sprite(nombre, img, origen)


def _sprite_ia(nombre, fichero, ancho, alto):
    """Placeholder de IA: recorta la transparencia y lo ajusta al tamano."""
    img = Image.open(os.path.join(ASSETS, fichero)).convert("RGBA")
    caja = img.split()[3].getbbox()
    if caja:
        img = img.crop(caja)
    img = img.resize((ancho, alto), Image.LANCZOS)
    return _guardar_sprite(nombre, img)


def construir_sprites():
    nuevos = []
    # Piezas de Ivan tal cual.
    for nombre, fichero in [
        ("s_ventana", "Ventana.png"),
        ("s_estatua", "Estatua.png"),
        ("s_planta", "Planta.png"),
        ("s_velas", "Velas.png"),
        ("s_velas_altas", "Velas altas.png"),
        ("s_taburete", "Taburete.png"),
        ("s_libro_cerrado", "Libro cerrado.png"),
        ("s_libro_abierto", "Libro abierto.png"),
        ("s_pila_libros", "Pila de libros.png"),
    ]:
        nuevos.append(_sprite_ivan(nombre, fichero))

    # Piezas modulares de Ivan montadas a distintos tamanos.
    nuevos.append(_guardar_sprite("s_libreria_ancha", piezas.libreria(5, 3)))
    nuevos.append(_guardar_sprite("s_escritorio", piezas.mesa(4, 2, patas=False)))
    nuevos.append(_guardar_sprite("s_mesita", piezas.mesa(2, 2, patas=False)))
    nuevos.append(_guardar_sprite("s_alfombra", piezas.alfombra(9, 4)))
    nuevos.append(_guardar_sprite("s_alfombra_larga", piezas.alfombra(2, 4)))

    # Protagonista provisional: el fantasma de la v1. Se copia el recurso tal
    # cual (ya funciona en la v1) en vez de regenerarlo.
    carpeta_v1 = os.path.join(V1, "sprites", "Sprite4")
    carpeta = os.path.join(PROYECTO, "sprites", "Sprite4")
    shutil.rmtree(carpeta, ignore_errors=True)
    shutil.copytree(carpeta_v1, carpeta)
    nuevos.append("Sprite4")

    # Pieza invisible para los muros (alpha 1: no se ve pero colisiona).
    nuevos.append(_guardar_sprite("s_pared", Image.new("RGBA", (16, 16), (0, 0, 0, 1))))

    # Placeholders de IA (muebles que Ivan todavia no ha dibujado).
    for nombre, fichero, ancho, alto in [
        ("s_chimenea", "Llar Antiga Pixelada amb Catifa Roja.png", 110, 78),
        ("s_retrato", "Retrat aristocràtic en marc daurat.png", 54, 50),
        ("s_cuadros", "Retrats familiars amb marcs daurats retro.png", 64, 44),
        ("s_reloj", "Rellotge de peu vintage en pixel art.png", 26, 52),
        ("s_cofre", "Cofre del tresor de fusta pixelat.png", 64, 56),
        ("s_consola", "Aparador de fusta amb plantes pixel art.png", 118, 42),
        ("s_globo", "Globus antic sobre tauleta de fusta.png", 58, 54),
    ]:
        nuevos.append(_sprite_ia(nombre, fichero, ancho, alto))
    return nuevos


# --- Objetos y scripts --------------------------------------------------------

MUEBLES = [
    # (objeto, nombre visible, col x,y,w,h, int x,y,w,h, fantasmal, vivo, prof)
    ("estanteria", "Estanteria", 0, 66, 99, 33, 0, 50, 99, 49, 1, 1, 0),
    ("obj_mueble_libreria_ancha", "Libreria", 0, 66, 165, 33, 0, 50, 165, 49, 1, 1, 0),
    ("obj_mueble_ventana", "Ventana con cortinas", 0, 0, 0, 0, 0, 0, 132, 132, 1, 1, 0),
    ("obj_mueble_estatua", "Estatua", 18, 138, 30, 27, 0, 76, 66, 89, 1, 1, 0),
    ("obj_mueble_planta", "Planta", 16, 44, 34, 22, 0, 16, 66, 50, 1, 1, 0),
    ("obj_mueble_velas", "Velas", 10, 52, 13, 14, 0, 16, 33, 50, 1, 1, 0),
    ("obj_mueble_velas_altas", "Velas altas", 10, 52, 13, 14, 0, 16, 33, 50, 1, 1, 0),
    ("obj_mueble_taburete", "Taburete", 5, 20, 23, 13, 0, 0, 33, 33, 1, 1, 0),
    ("obj_mueble_libro_cerrado", "Libro cerrado", 0, 0, 0, 0, 0, 0, 33, 33, 1, 1, 0),
    ("obj_mueble_libro_abierto", "Libro abierto", 0, 0, 0, 0, 0, 0, 33, 33, 1, 1, 0),
    ("obj_mueble_pila_libros", "Pila de libros", 3, 21, 27, 12, 0, 0, 33, 33, 1, 1, 0),
    ("obj_mueble_escritorio", "Escritorio", 0, 12, 132, 54, 0, 0, 132, 66, 1, 1, 0),
    ("obj_mueble_mesita", "Mesita", 0, 12, 66, 54, 0, 0, 66, 66, 1, 1, 0),
    ("obj_mueble_alfombra", "Alfombra", 0, 0, 0, 0, 0, 0, 297, 132, 1, 1, 0),
    ("obj_mueble_alfombra_larga", "Alfombra larga", 0, 0, 0, 0, 0, 0, 66, 132, 1, 1, 0),
    ("obj_mueble_chimenea", "Chimenea", 6, 58, 98, 20, 0, 0, 110, 78, 1, 1, 0),
    ("obj_mueble_retrato", "Retrato", 0, 0, 0, 0, 0, 0, 54, 50, 1, 1, 0),
    ("obj_mueble_cuadros", "Retratos de la familia", 0, 0, 0, 0, 0, 0, 64, 44, 1, 1, 0),
    ("obj_mueble_reloj", "Reloj de pared", 0, 0, 0, 0, 0, 0, 26, 52, 1, 1, 0),
    ("obj_mueble_cofre", "Cofre", 4, 40, 56, 16, 0, 0, 64, 56, 1, 1, 0),
    ("obj_mueble_consola", "Consola", 4, 28, 110, 14, 0, 0, 118, 42, 1, 1, 0),
    ("obj_mueble_globo", "Mesa del globo", 4, 40, 50, 14, 0, 0, 58, 54, 1, 1, 0),
]

SPRITES_DE = {
    "estanteria": "s_estanteria",
    "obj_mueble_libreria_ancha": "s_libreria_ancha",
    "obj_mueble_ventana": "s_ventana",
    "obj_mueble_estatua": "s_estatua",
    "obj_mueble_planta": "s_planta",
    "obj_mueble_velas": "s_velas",
    "obj_mueble_velas_altas": "s_velas_altas",
    "obj_mueble_taburete": "s_taburete",
    "obj_mueble_libro_cerrado": "s_libro_cerrado",
    "obj_mueble_libro_abierto": "s_libro_abierto",
    "obj_mueble_pila_libros": "s_pila_libros",
    "obj_mueble_escritorio": "s_escritorio",
    "obj_mueble_mesita": "s_mesita",
    "obj_mueble_alfombra": "s_alfombra",
    "obj_mueble_alfombra_larga": "s_alfombra_larga",
    "obj_mueble_chimenea": "s_chimenea",
    "obj_mueble_retrato": "s_retrato",
    "obj_mueble_cuadros": "s_cuadros",
    "obj_mueble_reloj": "s_reloj",
    "obj_mueble_cofre": "s_cofre",
    "obj_mueble_consola": "s_consola",
    "obj_mueble_globo": "s_globo",
}

# Distribucion del mobiliario. Las coordenadas son de la sala (672 x 384) y
# siguen la composicion de "Sala OK - muebles inferiores de espaldas.png".
MOBILIARIO = [
    # (objeto, x, y, escala_x, escala_y)
    ("obj_mueble_ventana", 16, 60, 0.5, 0.5),
    ("obj_mueble_estatua", 79, 76, 0.4, 0.4),
    ("estanteria", 122, 17, 1, 1),                   # la estanteria que ya estaba
    ("obj_mueble_planta", 150, 16, 0.4, 0.4),      # planta encima de la estanteria
    ("obj_mueble_planta", 232, 100, 0.5, 0.5),
    ("obj_mueble_mesita", 268, 82, 1, 1),
    ("obj_mueble_cuadros", 288, 34, 1, 1),
    ("obj_mueble_reloj", 350, 44, 1, 1),
    ("obj_mueble_retrato", 398, 16, 1, 1),
    ("obj_mueble_chimenea", 394, 66, 1, 1),
    ("obj_mueble_globo", 520, 94, 1, 1),
    ("obj_mueble_planta", 610, 140, 0.5, 0.5),
    ("obj_mueble_velas_altas", 620, 180, 0.5, 0.5),
    ("obj_mueble_planta", 17, 190, 0.5, 0.5),
    ("obj_mueble_taburete", 60, 240, 1, 1),
    ("obj_mueble_libro_cerrado", 63, 238, 1, 1),
    ("obj_mueble_alfombra", 174, 170, 1, 1),
    ("obj_mueble_escritorio", 247, 179, 1, 1),
    ("obj_mueble_planta", 523, 230, 0.5, 0.5),
    ("obj_mueble_consola", 107, 292, 1, 1),
    ("obj_mueble_pila_libros", 120, 288, 1, 1),
    ("obj_mueble_cofre", 387, 290, 1, 1),
    ("obj_mueble_mesita", 461, 300, 1, 1),
    ("obj_mueble_velas", 475, 296, 1, 1),
    ("obj_mueble_planta", 540, 313, 0.5, 0.5),
    ("estanteria", 557, 200, 1, 1),
]

GML_CONFIG = '''/// Constantes de configuracion del juego.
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
'''

GML_ESTADO = '''/// Estado existencial del protagonista: fantasma (muerto) o vivo.
/// El espejo magico del despacho permitira pasar de uno a otro, y con el
/// cambian los objetos visibles y las colisiones.

function estado_fantasma() { return 0; }
function estado_vivo() { return 1; }

function estado_inicializar() {
    if (global.estado_jugador == undefined) {
        global.estado_jugador = estado_fantasma();
    }
}

function estado_actual() {
    estado_inicializar();
    return global.estado_jugador;
}

function estado_alternar() {
    estado_inicializar();
    global.estado_jugador = (global.estado_jugador == estado_fantasma()) ? estado_vivo() : estado_fantasma();
    return global.estado_jugador;
}

function estado_nombre(e) {
    return (e == estado_vivo()) ? "Vivo" : "Fantasmal";
}
'''

GML_PROFUNDIDAD = '''/// Orden de dibujo de una vista cenital: lo que esta mas abajo (mayor Y) se
/// dibuja delante. En GameMaker la profundidad menor se dibuja delante, asi que
/// la profundidad de un objeto es la Y negada.
///
/// `extra` permite corregir la profundidad de un objeto que debe quedar
/// delante de otro (por ejemplo, una planta encima de una estanteria).

function profundidad_aplicar(inst, extra) {
    inst.depth = -inst.y + extra;
}
'''

GML_COLISIONES = '''/// Colisiones de la habitacion.
/// Las colisiones se comprueban a mano con rectangulos: asi el equipo puede
/// ajustar el hueco de cada mueble sin tocar las mascaras de los sprites.
/// Un rectangulo es [x, y, ancho, alto] en coordenadas de pantalla.

/// Rectangulo que ocupa un mueble solido (en pixeles del sprite, escalado).
function colision_mueble(inst) {
    return [inst.x + inst.col_x * inst.image_xscale,
            inst.y + inst.col_y * inst.image_yscale,
            inst.col_w * inst.image_xscale,
            inst.col_h * inst.image_yscale];
}

/// Rectangulo de los pies del protagonista (sprite de 32 px con origen centrado).
function colision_pies(inst) {
    return [inst.x - 8 * inst.image_xscale,
            inst.y + 6 * inst.image_yscale,
            16 * inst.image_xscale,
            10 * inst.image_yscale];
}

/// Dos rectangulos se tocan.
function rectangulos_se_tocan(a, b) {
    return (a[0] < b[0] + b[2]) and (b[0] < a[0] + a[2])
        and (a[1] < b[1] + b[3]) and (b[1] < a[1] + a[3]);
}

/// Comprueba si un rectangulo choca con los muros o con el mobiliario solido.
function choca_con_algo(rect) {
    var choca = false;
    with (obj_pared) {
        var r = [x, y, 16 * image_xscale, 16 * image_yscale];
        if (rectangulos_se_tocan(rect, r)) { choca = true; }
    }
    with (obj_mueble_solido) {
        var r2 = [x + col_x * image_xscale, y + col_y * image_yscale,
                  col_w * image_xscale, col_h * image_yscale];
        if (rectangulos_se_tocan(rect, r2)) { choca = true; }
    }
    return choca;
}

/// Mueve al protagonista comprobando las colisiones. Se prueba primero el
/// eje X y despues el Y, de forma que se puede deslizar pegado a los muros.
function mover_con_colisiones(inst, dx, dy) {
    var pies = colision_pies(inst);
    if (dx != 0) {
        var prueba_x = [pies[0] + dx, pies[1], pies[2], pies[3]];
        if (!choca_con_algo(prueba_x)) { inst.x += dx; }
    }
    if (dy != 0) {
        var prueba_y = [pies[0], pies[1] + dy, pies[2], pies[3]];
        if (!choca_con_algo(prueba_y)) { inst.y += dy; }
    }
}
'''

GML_INTERACCION = '''/// Deteccion de la zona de interaccion mas cercana al protagonista.
/// El rectangulo de interaccion se define en pixeles del sprite, por lo que
/// escala con la instancia: una alfombra no bloquea el paso pero si se puede
/// examinar, y un mueble puede tener colision solida y zona de interaccion
/// independientes.

function interaccion_mas_cercana(px, py, rango) {
    var mejor = noone;
    var mejor_dist = rango;
    with (obj_mueble) {
        if (visible and int_w > 0) {
            var ix = x + int_x * image_xscale;
            var iy = y + int_y * image_yscale;
            var dx = max(max(ix - px, 0), px - (ix + int_w * image_xscale));
            var dy = max(max(iy - py, 0), py - (iy + int_h * image_yscale));
            var dist = sqrt(dx * dx + dy * dy);
            if (dist < mejor_dist) {
                mejor_dist = dist;
                mejor = id;
            }
        }
    }
    return mejor;
}
'''


def gml_muebles():
    """Genera scripts/muebles.gml con la tabla de datos de cada mueble."""
    lineas = ['/// Datos de cada mueble del despacho.',
              '/// [nombre visible, colision x,y,w,h, interaccion x,y,w,h,',
              '///  visible en estado fantasmal, visible en estado vivo, correccion de profundidad]',
              '/// La colision solida y la zona de interaccion son independientes:',
              '/// un mueble puede bloquear el paso y ademas poder examinarse.',
              'function mueble_datos(nombre) {',
              '    switch (nombre) {']
    for (obj, nombre, cx, cy, cw, ch, ix, iy, iw, ih, vf, vv, pe) in MUEBLES:
        valores = ', '.join([('"%s"' % nombre)] + [str(v) for v in
                           [cx, cy, cw, ch, ix, iy, iw, ih, vf, vv, pe]])
        lineas.append('        case "%s": return [%s];' % (obj, valores))
    lineas.append('    }')
    lineas.append('    return ["Mueble", 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0];')
    lineas.append('}')
    lineas.append('')
    lineas.append('/// Prepara un mueble: rectangulo de colision solida, zona de interaccion,')
    lineas.append('/// en que estado del protagonista es visible y correccion de profundidad.')
    lineas.append('/// El rectangulo de colision se comprueba a mano (scripts/colisiones.gml),')
    lineas.append('/// de modo que un mueble con huella en el suelo bloquea y uno decorativo no.')
    lineas.append('function mueble_preparar(inst, nombre_obj) {')
    lineas.append('    var d = mueble_datos(nombre_obj);')
    lineas.append('    inst.nombre_mueble = d[0];')
    lineas.append('    inst.col_x = d[1];')
    lineas.append('    inst.col_y = d[2];')
    lineas.append('    inst.col_w = d[3];')
    lineas.append('    inst.col_h = d[4];')
    lineas.append('    inst.int_x = d[5];')
    lineas.append('    inst.int_y = d[6];')
    lineas.append('    inst.int_w = d[7];')
    lineas.append('    inst.int_h = d[8];')
    lineas.append('    inst.visible_fantasma = d[9] == 1;')
    lineas.append('    inst.visible_vivo = d[10] == 1;')
    lineas.append('    inst.profundidad_extra = d[11];')
    lineas.append('    inst.solid = inst.col_w > 0;')
    lineas.append('}')
    return "\n".join(lineas) + "\n"


GML_MUEBLE_CREATE = '''/// Datos del mueble: nombre visible, rectangulo de colision solida, zona de
/// interaccion, en que estado del protagonista es visible y correccion de
/// profundidad. Los datos estan en scripts/muebles.gml para poder tocarlos
/// todos desde un solo sitio.
mueble_preparar(self, object_get_name(object_index));
'''

GML_MUEBLE_STEP = '''/// Si el mueble todavia no tiene datos (por ejemplo, si el evento Create del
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
'''

GML_ESTADO_CREATE = '''/// Estado global del juego. Este objeto es persistente, de modo que el estado
/// del protagonista (fantasmal o vivo) se conserva al cambiar de habitacion.
global.estado_jugador = estado_fantasma();
global.mostrar_zonas = false;
global.mensaje_salida = "";
'''

GML_JUGADOR_CREATE = '''/// El protagonista entra por el hueco de la pared inferior.
interaccion_objetivo = noone;

'''

GML_JUGADOR_STEP = '''/// Movimiento del fantasma con las teclas de direccion y colision con paredes.
var dir_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var dir_y = keyboard_check(vk_down) - keyboard_check(vk_up);
if (dir_x != 0 or dir_y != 0) {
    var vel = cfg_vel_jugador();
    if (estado_actual() == estado_fantasma()) { vel = vel * cfg_vel_fantasma(); }
    if (dir_x != 0 and dir_y != 0) { vel = vel * sqrt(0.5); }
    mover_con_colisiones(self, dir_x * vel, dir_y * vel);
}
profundidad_aplicar(self, 0);

// Mueble examinable mas cercano.
interaccion_objetivo = interaccion_mas_cercana(x, y, cfg_rango_examinar());

// F1 muestra las zonas de colision e interaccion (depuracion).
if (keyboard_check_pressed(cfg_tecla_zonas())) {
    global.mostrar_zonas = !global.mostrar_zonas;
}

// Aqui aparecera el dialogo de examen de cada mueble.
if (interaccion_objetivo != noone and keyboard_check_pressed(cfg_tecla_examinar())) {
    show_debug_message("Examinar: " + interaccion_objetivo.nombre_mueble);
}
'''

GML_JUGADOR_DRAW = '''/// Aviso del mueble que se puede examinar y ayuda de depuracion.
draw_self();   // sin esto, tener evento Draw anula el dibujo del sprite
draw_set_font(-1);
draw_set_halign(1);
draw_set_valign(0);
if (interaccion_objetivo != noone) {
    draw_set_color(c_white);
    draw_text(x, y - 46, "[E] Examinar: " + interaccion_objetivo.nombre_mueble);
}
if (global.mensaje_salida != "") {
    draw_set_color(c_aqua);
    draw_text(x, y + 34, global.mensaje_salida);
}
if (global.mostrar_zonas) {
    with (obj_mueble) {
        draw_set_color(c_yellow);
        draw_rectangle(x + int_x * image_xscale, y + int_y * image_yscale,
            x + (int_x + int_w) * image_xscale, y + (int_y + int_h) * image_yscale, false);
        if (col_w > 0) {
            draw_set_color(c_red);
            draw_rectangle(x + col_x * image_xscale, y + col_y * image_yscale,
                x + (col_x + col_w) * image_xscale, y + (col_y + col_h) * image_yscale, false);
        }
    }
}
'''

GML_SALIDA_STEP = '''/// La salida hacia el salon esta en el hueco de la pared inferior. Cuando el
/// salon exista, aqui se hara el cambio de sala.
global.mensaje_salida = "";
with (obj_jugador) {
    if (x > salida_x0() and x < salida_x1() and y > salida_y0() - 8) {
        global.mensaje_salida = "El salon esta en obras: aqui se entrara al salon.";
    }
}
'''


def construir_objetos():
    """Crea los objetos del proyecto (el padre, sus hijos, jugador, muros...)."""
    objetos = []

    # Padre de todo el mobiliario.
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_mueble", "obj_mueble.yy"),
                gm.objeto_yy("obj_mueble", None, ((0, "Create_0.gml"), (3, "Step_0.gml"))))
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_mueble", "Create_0.gml"), GML_MUEBLE_CREATE)
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_mueble", "Step_0.gml"), GML_MUEBLE_STEP)
    objetos.append("obj_mueble")

    # Padre del mobiliario que bloquea el paso (tiene huella en el suelo).
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_mueble_solido", "obj_mueble_solido.yy"),
                gm.objeto_yy("obj_mueble_solido", None, (), padre="obj_mueble"))
    objetos.append("obj_mueble_solido")

    # Un objeto por mueble, con su sprite y heredando del padre que le toca.
    for (obj, nombre, cx, cy, cw, ch, ix, iy, iw, ih, vf, vv, pe) in MUEBLES:
        sprite = SPRITES_DE[obj]
        padre = "obj_mueble_solido" if cw > 0 else "obj_mueble"
        gm.escribir(os.path.join(PROYECTO, "objects", obj, obj + ".yy"),
                    gm.objeto_yy(obj, sprite, (), padre=padre))
        objetos.append(obj)

    # Protagonista.
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_jugador", "obj_jugador.yy"),
                gm.objeto_yy("obj_jugador", "Sprite4",
                             ((0, "Create_0.gml"), (3, "Step_0.gml"), (8, "Draw_0.gml"))))
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_jugador", "Create_0.gml"), GML_JUGADOR_CREATE)
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_jugador", "Step_0.gml"), GML_JUGADOR_STEP)
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_jugador", "Draw_0.gml"), GML_JUGADOR_DRAW)
    objetos.append("obj_jugador")

    # Gestor del estado global (persistente entre habitaciones).
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_estado", "obj_estado.yy"),
                gm.objeto_yy("obj_estado", None, ((0, "Create_0.gml"),), persistente=True))
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_estado", "Create_0.gml"), GML_ESTADO_CREATE)
    objetos.append("obj_estado")

    # Muros invisibles de la habitacion.
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_pared", "obj_pared.yy"),
                gm.objeto_yy("obj_pared", "s_pared", (), solido=True))
    objetos.append("obj_pared")

    # Salida hacia el salon.
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_salida", "obj_salida.yy"),
                gm.objeto_yy("obj_salida", None, ((3, "Step_0.gml"),)))
    gm.escribir(os.path.join(PROYECTO, "objects", "obj_salida", "Step_0.gml"), GML_SALIDA_STEP)
    objetos.append("obj_salida")
    return objetos


def construir_scripts():
    scripts = {
        "config": GML_CONFIG,
        "estado": GML_ESTADO,
        "profundidad": GML_PROFUNDIDAD,
        "interaccion": GML_INTERACCION,
        "colisiones": GML_COLISIONES,
        "muebles": gml_muebles(),
    }
    for nombre, codigo in scripts.items():
        carpeta = os.path.join(PROYECTO, "scripts", nombre)
        os.makedirs(carpeta, exist_ok=True)
        gm.escribir(os.path.join(carpeta, nombre + ".yy"), gm.script_yy(nombre))
        gm.escribir(os.path.join(carpeta, nombre + ".gml"), codigo)
    return list(scripts)


def construir_carpetas():
    for nombre in ["Objetos", "Sprites", "Tiles", "Scripts"]:
        gm.escribir(os.path.join(PROYECTO, "folders", nombre + ".yy"), gm.carpeta_yy(nombre))


# --- La sala -------------------------------------------------------------------

def datos_suelo():
    """Reparte los tiles del suelo: paredes de piedra y suelo de madera.

    Ojo: en la sala los indices de tile son 0-based (el tile 0 es el primero
    de la primera fila del tileset). Los tiles 2,3 y 6,7 del sheet de Ivan
    forman el bloque de madera de 2x2 baldosas; el 10..15, la piedra de la
    pared y su rodapie.

    La banda superior y los laterales son la pared, y la ultima fila es la
    pared inferior, con el hueco de entrada en el medio.
    """
    datos = []
    for f in range(FILAS):
        for c in range(COLS):
            if f < FILA_PARED_SUP:                      # pared superior
                if f % 2 == 0:
                    t = 11 if (c >= 2 and c % 2 == 0) else 10
                else:
                    t = 15 if (c >= 2 and c % 2 == 0) else 14
            elif f >= FILA_PARED_INF:                   # pared inferior
                if HUECO_X0 <= c * 16 < HUECO_X1:
                    t = 2 if c % 2 else 3
                else:
                    t = 15 if (c >= 2 and c % 2 == 0) else 14
            elif c < COLS_PARED_LAT or c >= COLS - COLS_PARED_LAT:   # paredes laterales
                t = 15 if f % 2 == 0 else 14
            else:                                        # suelo de madera
                if f % 2 == 0:
                    t = 2 if c % 2 else 3
                else:
                    t = 6 if c % 2 else 7
            datos.append(t)
    return datos


def construir_sala():
    instancias = []
    # El gestor de estado se crea el primero.
    instancias.append(gm.instancia("inst_estado", "obj_estado", 0, 0))
    # Muros invisibles: el hueco de la pared inferior queda libre.
    for (nombre, x, y, sx, sy) in [
        ("inst_pared_sup", 0, 0, COLS, FILA_PARED_SUP),
        ("inst_pared_izq", 0, PISO_Y0, COLS_PARED_LAT, (PISO_Y1 - PISO_Y0) // 16),
        ("inst_pared_der", PISO_X1, PISO_Y0, COLS_PARED_LAT, (PISO_Y1 - PISO_Y0) // 16),
        ("inst_pared_inf_izq", 0, PISO_Y1, HUECO_X0 // 16, FILAS - FILA_PARED_INF),
        ("inst_pared_inf_der", HUECO_X1, PISO_Y1, (COLS * 16 - HUECO_X1) // 16, FILAS - FILA_PARED_INF),
    ]:
        instancias.append(gm.instancia(nombre, "obj_pared", x, y, sx, sy))

    # La salida al salon esta en el hueco de la pared inferior.
    instancias.append(gm.instancia("inst_salida", "obj_salida", HUECO_X0, PISO_Y1))
    # El fantasma entra por la puerta.
    instancias.append(gm.instancia("inst_jugador", "obj_jugador", HUECO_X0 + 64, PISO_Y1 - 40, 2, 2))

    # El mobiliario NO se coloca aqui: la habitacion se vacio a proposito y las
    # piezas las vaInterpretando el equipo arrastrandolas desde el explorador.
    # Los datos de colision e interaccion de cada mueble estan en
    # scripts/muebles.gml y se aplican solos al instanciarlos.

    capas = [
        gm.capa_instancias("Escena", 0, instancias),
        gm.capa_tiles("Tiles", 500, datos_suelo(), COLS, FILAS, "ts_suelo"),
        gm.capa_fondo("Background", 600, None, 0xFF201810),
    ]

    # Vista general fija: se ve la sala entera (1344 x 768) escalada a la
    # ventana del juego. Sin codigo de camara: el viewport 0 cubre toda la sala.
    vista = {"hborder": 32, "hport": ALTO_SALA, "hspeed": -1, "hview": ALTO_SALA,
             "inherit": False, "objectId": None, "vborder": 32, "visible": True, "vspeed": -1,
             "wport": ANCHO_SALA, "wview": ANCHO_SALA, "xport": 0, "xview": 0,
             "yport": 0, "yview": 0}

    sala = {
        "$GMRoom": "v1",
        "%Name": "Despacho",
        "creationCodeFile": "",
        "inheritCode": False,
        "inheritCreationOrder": False,
        "inheritLayers": False,
        "instanceCreationOrder": [{"name": i["%Name"], "path": "rooms/Despacho/Despacho.yy"}
                                  for i in instancias],
        "isDnd": False,
        "layers": capas,
        "name": "Despacho",
        "parent": {"name": "Despacho_Prototipo_v2", "path": "Despacho_Prototipo_v2.yyp"},
        "parentRoom": None,
        "physicsSettings": {
            "inheritPhysicsSettings": False,
            "PhysicsWorld": False,
            "PhysicsWorldGravityX": 0.0,
            "PhysicsWorldGravityY": 10.0,
            "PhysicsWorldPixToMetres": 0.1,
        },
        "resourceType": "GMRoom",
        "resourceVersion": "2.0",
        "roomSettings": {
            "Height": ALTO_SALA,
            "inheritRoomSettings": False,
            "persistent": False,
            "Width": ANCHO_SALA,
        },
        "sequenceId": None,
        "views": [dict(vista) for _ in range(8)],
        "viewSettings": {
            "clearDisplayBuffer": True,
            "clearViewBackground": False,
            "enableViews": True,
            "inheritViewSettings": False,
        },
        "volume": 1.0,
    }
    gm.escribir(os.path.join(PROYECTO, "rooms", "Despacho", "Despacho.yy"), gm.gm_json(sala))


def quitar_recursos(nombres):
    """Borra del proyecto los recursos indicados (objetos y sprites)."""
    for nombre in nombres:
        for sub in ("objects", "sprites", "scripts"):
            carpeta = os.path.join(PROYECTO, sub, nombre)
            shutil.rmtree(carpeta, ignore_errors=True)
    ruta = os.path.join(PROYECTO, "Despacho_Prototipo_v2.yyp")
    datos = gm.leer_json(ruta)
    datos["resources"] = [r for r in datos["resources"] if r["id"]["name"] not in nombres]
    gm.escribir(ruta, gm.gm_json(datos))


def actualizar_yyp(sprites, objetos, scripts):
    """Anade los recursos nuevos al fichero del proyecto."""
    ruta = os.path.join(PROYECTO, "Despacho_Prototipo_v2.yyp")
    datos = gm.leer_json(ruta)

    carpetas = {c["name"] for c in datos["Folders"]}
    if "Scripts" not in carpetas:
        datos["Folders"].append({"$GMFolder": "", "%Name": "Scripts",
                                 "folderPath": "folders/Scripts.yy", "name": "Scripts",
                                 "resourceType": "GMFolder", "resourceVersion": "2.0"})
    for carpeta in ["Sprites", "Tiles", "Objects"]:
        if carpeta not in carpetas:
            datos["Folders"].append({"$GMFolder": "", "%Name": carpeta,
                                     "folderPath": "folders/%s.yy" % carpeta, "name": carpeta,
                                     "resourceType": "GMFolder", "resourceVersion": "2.0"})

    existentes = {r["id"]["name"] for r in datos["resources"]}
    nuevos = []
    for nombre in sprites:
        if nombre in existentes:
            continue
        nuevos.append({"id": {"name": nombre, "path": "sprites/%s/%s.yy" % (nombre, nombre)}})
    for nombre in objetos:
        if nombre in existentes:
            continue
        nuevos.append({"id": {"name": nombre, "path": "objects/%s/%s.yy" % (nombre, nombre)}})
    for nombre in scripts:
        if nombre in existentes:
            continue
        nuevos.append({"id": {"name": nombre, "path": "scripts/%s/%s.yy" % (nombre, nombre)}})
    datos["resources"].extend(nuevos)

    datos["%Name"] = "Despacho_Prototipo_v2"
    datos["name"] = "Despacho_Prototipo_v2"
    gm.escribir(ruta, gm.gm_json(datos))


def main():
    print("Quitando la silla...")
    quitar_recursos(["Silla", "s_silla", "obj_camara", "camara"])
    print("Sprites...")
    sprites = construir_sprites()
    print("Objetos...")
    objetos = construir_objetos()
    print("Scripts...")
    scripts = construir_scripts()
    print("Carpetas...")
    construir_carpetas()
    print("Sala...")
    construir_sala()
    print("Proyecto...")
    actualizar_yyp(sprites, objetos, scripts)
    print("Hecho: %d sprites, %d objetos, %d scripts" % (len(sprites), len(objetos), len(scripts)))


if __name__ == "__main__":
    main()
