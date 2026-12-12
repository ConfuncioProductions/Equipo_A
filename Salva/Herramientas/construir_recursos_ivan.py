"""Crea sprites y objetos a partir de los graficos de Sprites_Ivan_OK.

- Graficos sueltos y animaciones (Velas, Velas altas): un sprite + un objeto.
- Kits modulares (Mesa, Libreria, Alfombra): objetos tipo tile (32x32, origen
  arriba-izquierda) para poder montar muebles/alfombras de las dimensiones que
  quieras, colocando las piezas (esquinas, laterales, interior) una junto a otra.

Todo va con prefijo s_ivan_ / obj_ivan_ para no pisar recursos existentes.
No pinta nada en la sala: solo crea recursos para que los coloques tu.
"""
import os
import re
import shutil

from PIL import Image

import gm_recursos as gm

SALVA = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PROYECTO = os.path.join(SALVA, "Nivel_Despacho", "Despacho_prototipo_v2")
IVAN = os.path.join(SALVA, "Gràfics", "Sprites_Ivan_OK")
YYP = os.path.join(PROYECTO, "Despacho_Prototipo_v2.yyp")


def _img(nombre_rel):
    return Image.open(os.path.join(IVAN, nombre_rel)).convert("RGBA")


def _sprite_desde_imagenes(nombre, imgs, origen=0, fps=12.0):
    """Crea el sprite `nombre` en el proyecto a partir de una lista de imagenes."""
    ancho, alto = imgs[0].width, imgs[0].height
    capa = gm.id_hoja()
    carpeta = os.path.join(PROYECTO, "sprites", nombre)
    shutil.rmtree(carpeta, ignore_errors=True)
    os.makedirs(carpeta)

    frames, keyframes = [], []
    for i, im in enumerate(imgs):
        fg = gm.id_hoja()
        os.makedirs(os.path.join(carpeta, "layers", fg), exist_ok=True)
        im.save(os.path.join(carpeta, fg + ".png"))
        im.save(os.path.join(carpeta, "layers", fg, capa + ".png"))
        frames.append({"$GMSpriteFrame": "v1", "%Name": fg, "name": fg,
                       "resourceType": "GMSpriteFrame", "resourceVersion": "2.0"})
        keyframes.append({
            "$Keyframe<SpriteFrameKeyframe>": "", "Channels": {
                "0": {"$SpriteFrameKeyframe": "",
                      "Id": {"name": fg, "path": "sprites/%s/%s.yy" % (nombre, nombre)},
                      "resourceType": "SpriteFrameKeyframe", "resourceVersion": "2.0"}},
            "Disabled": False, "id": gm.id_hoja(), "IsCreationKey": False,
            "Key": float(i), "Length": 1.0,
            "resourceType": "Keyframe<SpriteFrameKeyframe>", "resourceVersion": "2.0",
            "Stretch": False})

    yy = gm.gm_json({
        "$GMSprite": "v2", "%Name": nombre, "bboxMode": 0,
        "bbox_bottom": alto - 1, "bbox_left": 0, "bbox_right": ancho - 1, "bbox_top": 0,
        "collisionKind": 1, "collisionTolerance": 0, "DynamicTexturePage": False,
        "edgeFiltering": False, "For3D": False, "frames": frames,
        "gridX": 0, "gridY": 0, "height": alto, "HTile": False,
        "layers": [{"$GMImageLayer": "", "%Name": capa, "blendMode": 0,
                    "displayName": "default", "isLocked": False, "name": capa,
                    "opacity": 100.0, "resourceType": "GMImageLayer",
                    "resourceVersion": "2.0", "visible": True}],
        "name": nombre, "nineSlice": None, "origin": origen,
        "parent": {"name": "Sprites", "path": "folders/Sprites.yy"},
        "preMultiplyAlpha": False, "resourceType": "GMSprite", "resourceVersion": "2.0",
        "sequence": {
            "$GMSequence": "v1", "%Name": nombre, "autoRecord": True,
            "backdropHeight": 768, "backdropImageOpacity": 0.5, "backdropImagePath": "",
            "backdropWidth": 1366, "backdropXOffset": 0.0, "backdropYOffset": 0.0,
            "events": {"$KeyframeStore<MessageEventKeyframe>": "", "Keyframes": [],
                       "resourceType": "KeyframeStore<MessageEventKeyframe>",
                       "resourceVersion": "2.0"},
            "eventStubScript": None, "eventToFunction": {},
            "length": float(len(imgs)), "lockOrigin": False,
            "moments": {"$KeyframeStore<MomentsEventKeyframe>": "", "Keyframes": [],
                        "resourceType": "KeyframeStore<MomentsEventKeyframe>",
                        "resourceVersion": "2.0"},
            "name": nombre, "playback": 1, "playbackSpeed": fps, "playbackSpeedType": 0,
            "resourceType": "GMSequence", "resourceVersion": "2.0", "showBackdrop": True,
            "showBackdropImage": False, "timeUnits": 1,
            "tracks": [{"$GMSpriteFramesTrack": "", "builtinName": 0, "events": [],
                        "inheritsTrackColour": True, "interpolation": 1,
                        "isCreationTrack": False,
                        "keyframes": {"$KeyframeStore<SpriteFrameKeyframe>": "",
                                      "Keyframes": keyframes,
                                      "resourceType": "KeyframeStore<SpriteFrameKeyframe>",
                                      "resourceVersion": "2.0"},
                        "modifiers": [], "name": "frames",
                        "resourceType": "GMSpriteFramesTrack", "resourceVersion": "2.0",
                        "spriteId": None, "trackColour": 0, "tracks": [], "traits": 0}],
            "visibleRange": None, "volume": 1.0, "xorigin": 0, "yorigin": 0},
        "swatchColours": None, "swfPrecision": 0.5,
        "textureGroupId": {"name": "Default", "path": "texturegroups/Default"},
        "type": 0, "VTile": False, "width": ancho})
    gm.escribir(os.path.join(carpeta, nombre + ".yy"), yy)
    return nombre


def _frames_anim(carpeta_rel):
    carp = os.path.join(IVAN, carpeta_rel)
    fichs = [f for f in os.listdir(carp) if re.match(r"Frame \d+\.png$", f)]
    fichs.sort(key=lambda f: int(re.search(r"(\d+)", f).group(1)))
    return [_img(os.path.join(carpeta_rel, f)) for f in fichs]


def _objeto(nombre, sprite):
    carp = os.path.join(PROYECTO, "objects", nombre)
    shutil.rmtree(carp, ignore_errors=True)
    os.makedirs(carp)
    gm.escribir(os.path.join(carp, nombre + ".yy"), gm.objeto_yy(nombre, sprite))
    return nombre


# (sprite, [imagenes])
def crear_recursos():
    sprites, objetos = [], []

    def alta(nombre, imgs):
        sprites.append(_sprite_desde_imagenes(nombre, imgs))
        objetos.append(_objeto("obj_" + nombre[2:] if nombre.startswith("s_") else "obj_" + nombre, nombre))

    # --- Sueltos (un solo fotograma) ---
    sueltos = [
        ("s_ivan_asiento", "Asiento.png"),
        ("s_ivan_cortinas", "Cortinas.png"),
        ("s_ivan_estatua", "Estatua.png"),
        ("s_ivan_libro_abierto", "Libro abierto.png"),
        ("s_ivan_libro_cerrado", "Libro cerrado.png"),
        ("s_ivan_pared_piedra", "Pared piedra.png"),
        ("s_ivan_pared_piedra_conector", "Pared piedra conector.png"),
        ("s_ivan_pila_libros", "Pila de libros.png"),
        ("s_ivan_planta", "Planta.png"),
        ("s_ivan_suelo_madera", "Suelo madera.png"),
        ("s_ivan_taburete", "Taburete.png"),
        ("s_ivan_ventana", "Ventana.png"),
    ]
    for nombre, fich in sueltos:
        alta(nombre, [_img(fich)])

    # --- Animaciones (12 fotogramas) ---
    alta("s_ivan_velas", _frames_anim("Velas"))
    alta("s_ivan_velas_altas", _frames_anim("Velas altas"))

    # --- Kits modulares tipo tile (origen arriba-izquierda, rejilla 32) ---
    kits = [
        # Alfombra (monta el borde girando/refleja las piezas)
        ("s_ivan_alfombra_esquina", "Alfombra/Esquina.png"),
        ("s_ivan_alfombra_interior", "Alfombra/Interior.png"),
        ("s_ivan_alfombra_lateral", "Alfombra/Lateral.png"),
        ("s_ivan_alfombra_marca", "Alfombra/Marca.png"),
        # Mesa
        ("s_ivan_mesa_esquina_superior", "Mesa/Esquina superior.png"),
        ("s_ivan_mesa_esquina_inferior", "Mesa/Esquina inferior.png"),
        ("s_ivan_mesa_interior", "Mesa/Interior.png"),
        ("s_ivan_mesa_lateral", "Mesa/Lateral.png"),
        ("s_ivan_mesa_lateral_inferior", "Mesa/Lateral inferior.png"),
        ("s_ivan_mesa_pata", "Mesa/Pata.png"),
        # Libreria (9-slice con las 4 esquinas y los 4 laterales)
        ("s_ivan_libreria_esquina_sup_izq", "Libreria/Esquina superior izquierda.png"),
        ("s_ivan_libreria_esquina_sup_der", "Libreria/Esquina superior derecha.png"),
        ("s_ivan_libreria_esquina_inf_izq", "Libreria/Esquina inferior izquierda.png"),
        ("s_ivan_libreria_esquina_inf_der", "Libreria/Esquina inferior derecha.png"),
        ("s_ivan_libreria_lateral_superior", "Libreria/Lateral superior.png"),
        ("s_ivan_libreria_lateral_inferior", "Libreria/Lateral inferior.png"),
        ("s_ivan_libreria_lateral_izquierdo", "Libreria/Lateral izquierdo.png"),
        ("s_ivan_libreria_lateral_derecho", "Libreria/Lateral derecho.png"),
        ("s_ivan_libreria_interior", "Libreria/Interior.png"),
    ]
    for nombre, fich in kits:
        alta(nombre, [_img(fich)])

    return sprites, objetos


def _tileset(nombre, sprite, columnas, filas, celda):
    """Crea el .yy de un GMTileSet (rejilla de `columnas` x `filas` celdas)."""
    carpeta = os.path.join(PROYECTO, "tilesets", nombre)
    shutil.rmtree(carpeta, ignore_errors=True)
    os.makedirs(carpeta)
    gm.escribir(os.path.join(carpeta, nombre + ".yy"), gm.gm_json({
        "$GMTileSet": "v1", "%Name": nombre, "autoTileSets": [],
        "macroPageTiles": {"SerialiseHeight": 0, "SerialiseWidth": 0,
                           "TileSerialiseData": []},
        "name": nombre, "out_columns": columnas, "out_tilehborder": 2,
        "out_tilevborder": 2,
        "parent": {"name": "Tiles", "path": "folders/Tiles.yy"},
        "resourceType": "GMTileSet", "resourceVersion": "2.0",
        "spriteId": {"name": sprite, "path": "sprites/%s/%s.yy" % (sprite, sprite)},
        "spriteNoExport": False,
        "textureGroupId": {"name": "Default", "path": "texturegroups/Default"},
        "tileAnimationFrames": [], "tileAnimationSpeed": 15.0,
        "tileHeight": celda, "tilehsep": 0, "tilevsep": 0, "tileWidth": celda,
        "tilexoff": 0, "tileyoff": 0, "tile_count": columnas * filas}))
    return nombre


def _atlas(celdas, columnas, celda=32):
    """Monta una imagen atlas (una fila por cada `filas`) con las celdas dadas."""
    filas = (len(celdas) + columnas - 1) // columnas
    lienzo = Image.new("RGBA", (columnas * celda, filas * celda), (0, 0, 0, 0))
    vacio = Image.new("RGBA", (celda, celda), (0, 0, 0, 0))
    for i, im in enumerate(celdas):
        if im is not None and im.size != (celda, celda):
            im = im.resize((celda, celda), Image.NEAREST)
        im = im or vacio
        lienzo.alpha_composite(im, ((i % columnas) * celda, (i // columnas) * celda))
    return lienzo


def crear_tilesets():
    """Atlas (sprite) + GMTileSet por cada kit modular."""
    fH, fV = Image.FLIP_LEFT_RIGHT, Image.FLIP_TOP_BOTTOM
    sprites, tiles = [], []

    def pieza(rel):
        return _img(rel)

    def variante(rel, trans):
        im = pieza(rel)
        for t in trans:
            im = im.transpose(t)
        return im

    # ---- Alfombra (3x3): 4 esquinas espejadas + 4 laterales + interior ----
    e = pieza("Alfombra/Esquina.png")
    la = pieza("Alfombra/Lateral.png")
    alf = [
        variante("Alfombra/Esquina.png", [Image.FLIP_TOP_BOTTOM]),          # TL
        variante("Alfombra/Lateral.png", [Image.FLIP_TOP_BOTTOM]),                  # sup
        variante("Alfombra/Esquina.png", [Image.FLIP_TOP_BOTTOM, Image.FLIP_LEFT_RIGHT]),  # TR
        variante("Alfombra/Lateral.png", [Image.ROTATE_270]),                        # izq
        pieza("Alfombra/Interior.png"),                                             # centro
        variante("Alfombra/Lateral.png", [Image.ROTATE_90]),                         # der
        e,                                                                           # BL
        la,                                                                          # inf
        variante("Alfombra/Esquina.png", [Image.FLIP_LEFT_RIGHT]),                   # BR
    ]
    sprites.append(_sprite_desde_imagenes("s_ivan_alfombra_tiles", [_atlas(alf, 3)]))
    tiles.append(_tileset("ts_ivan_alfombra", "s_ivan_alfombra_tiles", 3, 3, 32))

    # ---- Mesa (4x2) ----
    es = pieza("Mesa/Esquina superior.png")
    ei = pieza("Mesa/Esquina inferior.png")
    mesa = [
        es,                                   # esquina sup izquierda
        pieza("Mesa/Lateral.png"),            # borde superior
        es.transpose(fH),                     # esquina sup derecha
        pieza("Mesa/Interior.png"),           # interior
        ei,                                   # esquina inf izquierda
        pieza("Mesa/Lateral inferior.png"),   # borde inferior
        ei.transpose(fH),                     # esquina inf derecha
        pieza("Mesa/Pata.png"),               # pata
    ]
    sprites.append(_sprite_desde_imagenes("s_ivan_mesa_tiles", [_atlas(mesa, 4)]))
    tiles.append(_tileset("ts_ivan_mesa", "s_ivan_mesa_tiles", 4, 2, 32))

    # ---- Libreria (3x3) 9-slice ----
    libr = [
        pieza("Libreria/Esquina superior izquierda.png"),
        pieza("Libreria/Lateral superior.png"),
        pieza("Libreria/Esquina superior derecha.png"),
        pieza("Libreria/Lateral izquierdo.png"),
        pieza("Libreria/Interior.png"),
        pieza("Libreria/Lateral derecho.png"),
        pieza("Libreria/Esquina inferior izquierda.png"),
        pieza("Libreria/Lateral inferior.png"),
        pieza("Libreria/Esquina inferior derecha.png"),
    ]
    sprites.append(_sprite_desde_imagenes("s_ivan_libreria_tiles", [_atlas(libr, 3)]))
    tiles.append(_tileset("ts_ivan_libreria", "s_ivan_libreria_tiles", 3, 3, 32))

    return sprites, tiles


def registrar_en_proyecto(sprites, objetos, tilesets):
    datos = gm.leer_json(YYP)
    existentes = {r["id"]["name"] for r in datos["resources"]}
    nuevos = []
    for n in sprites:
        if n not in existentes:
            nuevos.append({"id": {"name": n, "path": "sprites/%s/%s.yy" % (n, n)}})
    for n in objetos:
        if n not in existentes:
            nuevos.append({"id": {"name": n, "path": "objects/%s/%s.yy" % (n, n)}})
    for n in tilesets:
        if n not in existentes:
            nuevos.append({"id": {"name": n, "path": "tilesets/%s/%s.yy" % (n, n)}})
    datos["resources"].extend(nuevos)
    gm.escribir(YYP, gm.gm_json(datos))
    return len(nuevos)


def main():
    sprites, objetos = crear_recursos()
    sprites_ts, tilesets = crear_tilesets()
    sprites = sprites + sprites_ts
    alta_n = registrar_en_proyecto(sprites, objetos, tilesets)
    print("Creados: %d sprites, %d objetos, %d tilesets. Anadidos al proyecto: %d."
          % (len(sprites), len(objetos), len(tilesets), alta_n))


if __name__ == "__main__":
    main()
