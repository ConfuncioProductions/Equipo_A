"""Composicion de las piezas modulares de Ivan (Sprites_Ivan) en sprites de tamano variable.

Libreria / Mesa / Alfombra son "kits" de 9-slice con celda de 33x33:
  - Libreria: pieza superior (viga), interior (libros), laterales y esquinas.
  - Mesa:     esquina superior, esquina inferior, interior, lateral, lateral inferior y pata.
  - Alfombra: esquina, interior, lateral y marca.
"""
import os
from PIL import Image

RAIZ = os.path.join(os.path.dirname(__file__), "..", "Gràfics", "Sprites_Ivan")
CELDA = 33


def _p(nombre):
    return Image.open(os.path.join(RAIZ, nombre)).convert("RGBA")


def _pega(dest, src, x, y, flip_x=False):
    if flip_x:
        src = src.transpose(Image.FLIP_LEFT_RIGHT)
    dest.alpha_composite(src, (int(x), int(y)))


def libreria(ancho, alto):
    """Libreria de `ancho` x `alto` celdas (33 px) con los libros de Ivan."""
    img = Image.new("RGBA", (ancho * CELDA, alto * CELDA), (0, 0, 0, 0))
    sup_i, sup_d = _p("Libreria/Esquina superior izquierda.png"), _p("Libreria/Esquina superior derecha.png")
    inf_i, inf_d = _p("Libreria/Esquina inferior izquierda.png"), _p("Libreria/Esquina inferior derecha.png")
    int_, lat_s, lat_i = _p("Libreria/Interior.png"), _p("Libreria/Lateral superior.png"), _p("Libreria/Lateral inferior.png")
    lat_iz, lat_dr = _p("Libreria/Lateral izquierdo.png"), _p("Libreria/Lateral derecho.png")
    for c in range(ancho):
        _pega(img, sup_i if c == 0 else (sup_d if c == ancho - 1 else lat_s), c * CELDA, 0)
        _pega(img, inf_i if c == 0 else (inf_d if c == ancho - 1 else lat_i), c * CELDA, (alto - 1) * CELDA)
    for f in range(1, alto - 1):
        _pega(img, lat_iz, 0, f * CELDA)
        _pega(img, lat_dr, (ancho - 1) * CELDA, f * CELDA)
        for c in range(1, ancho - 1):
            _pega(img, int_, c * CELDA, f * CELDA)
    return img


def mesa(ancho, alto, patas=True):
    """Mesa de `ancho` x `alto` celdas con el remate y las patas de Ivan."""
    img = Image.new("RGBA", (ancho * CELDA, alto * CELDA), (0, 0, 0, 0))
    es_sup, es_inf = _p("Mesa/Esquina superior.png"), _p("Mesa/Esquina inferior.png")
    inter, lat, lat_inf, pata = _p("Mesa/Interior.png"), _p("Mesa/Lateral.png"), _p("Mesa/Lateral inferior.png"), _p("Mesa/Pata.png")
    for c in range(ancho):
        _pega(img, es_sup if c == 0 else (es_sup.transpose(Image.FLIP_LEFT_RIGHT) if c == ancho - 1 else lat), c * CELDA, 0)
        _pega(img, es_inf if c == 0 else (es_inf.transpose(Image.FLIP_LEFT_RIGHT) if c == ancho - 1 else lat_inf), c * CELDA, (alto - 1) * CELDA)
    for f in range(1, alto - 1):
        for c in range(ancho):
            _pega(img, inter, c * CELDA, f * CELDA)
    if patas and alto > 1:
        _pega(img, pata, 0, (alto - 1) * CELDA)
        _pega(img, pata.transpose(Image.FLIP_LEFT_RIGHT), (ancho - 1) * CELDA, (alto - 1) * CELDA)
    return img


def alfombra(ancho, alto, marca=True):
    """Alfombra de `ancho` x `alto` celdas con el borde y la marca central de Ivan."""
    img = Image.new("RGBA", (ancho * CELDA, alto * CELDA), (0, 0, 0, 0))
    esc, inter, lat = _p("Alfombra/Esquina.png"), _p("Alfombra/Interior.png"), _p("Alfombra/Lateral.png")
    marca = _p("Alfombra/Marca.png")
    lat_t = lat.transpose(Image.FLIP_TOP_BOTTOM)
    esc_t = esc.transpose(Image.FLIP_TOP_BOTTOM)
    for c in range(ancho):
        _pega(img, esc_t if c == 0 else (esc_t.transpose(Image.FLIP_LEFT_RIGHT) if c == ancho - 1 else lat_t), c * CELDA, 0)
        _pega(img, esc if c == 0 else (esc.transpose(Image.FLIP_LEFT_RIGHT) if c == ancho - 1 else lat), c * CELDA, (alto - 1) * CELDA)
    # los laterales van girados 90 grados para que el fleco quede en los bordes verticales
    lat_izq = lat.transpose(Image.ROTATE_270)
    lat_der = lat.transpose(Image.ROTATE_90)
    for f in range(1, alto - 1):
        _pega(img, lat_izq, 0, f * CELDA)
        _pega(img, lat_der, (ancho - 1) * CELDA, f * CELDA)
        for c in range(1, ancho - 1):
            usa_marca = marca and (f == alto // 2 and c == ancho // 2)
            _pega(img, marca if usa_marca else inter, c * CELDA, f * CELDA)
    return img
