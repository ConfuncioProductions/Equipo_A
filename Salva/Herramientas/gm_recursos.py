"""Ayudas para escribir los ficheros de recursos (.yy) de GameMaker.

GameMaker guarda cada recurso en un .yy (un JSON con comas finales) mas los
ficheros de imagen o de codigo .gml. Estas funciones escriben esos ficheros
con el mismo formato que usa el IDE, para poder crear recursos desde un
script sin depender de la interfaz.
"""
import json
import os
import uuid


def quitar_comas(texto):
    """Quita las comas finales que escribe GameMaker (JSON con comas finales)."""
    salida = []
    i = 0
    n = len(texto)
    en_cadena = False
    escapado = False
    while i < n:
        ch = texto[i]
        if en_cadena:
            salida.append(ch)
            if escapado:
                escapado = False
            elif ch == "\\":
                escapado = True
            elif ch == '"':
                en_cadena = False
            i += 1
            continue
        if ch == '"':
            en_cadena = True
            salida.append(ch)
            i += 1
            continue
        if ch == ",":
            j = i + 1
            while j < n and texto[j] in " \t\r\n":
                j += 1
            if j >= n or texto[j] in "}]":
                i += 1
                continue
        salida.append(ch)
        i += 1
    return "".join(salida)


def leer_json(ruta):
    """Lee un .yy de GameMaker (JSON con comas finales)."""
    with open(ruta, encoding="utf-8") as f:
        return json.loads(quitar_comas(f.read()))


def gm_json(datos):
    """Serializa un diccionario con el formato que escribe GameMaker."""
    txt = json.dumps(datos, indent=2, ensure_ascii=False)
    # GameMaker añade coma al final de cada objeto y array (menos en la ultima linea)
    lineas = txt.split("\n")
    salida = []
    for i, linea in enumerate(lineas):
        if linea.rstrip().endswith(("}", "]")) and i < len(lineas) - 1:
            linea = linea.rstrip() + ","
        salida.append(linea)
    return "\n".join(salida) + "\n"


def escribir(ruta, contenido):
    os.makedirs(os.path.dirname(ruta), exist_ok=True)
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write(contenido)


def id_hoja():
    """Nombre unico para un frame o una capa de imagen de un sprite."""
    return str(uuid.uuid4())


def sprite_yy(nombre, ancho, alto, origen=0, marco=None, capa=None, clave=None,
             carpeta="Sprites"):
    """Devuelve el contenido del .yy de un sprite."""
    marco = marco or id_hoja()
    capa = capa or id_hoja()
    clave = clave or id_hoja()
    xo = ancho // 2 if origen in (4, 5, 6, 7, 8) else 0
    yo = alto // 2 if origen in (2, 3, 4, 5, 6, 7, 8) else 0
    return gm_json({
        "$GMSprite": "v2",
        "%Name": nombre,
        "bboxMode": 0,
        "bbox_bottom": alto - 1,
        "bbox_left": 0,
        "bbox_right": ancho - 1,
        "bbox_top": 0,
        "collisionKind": 1,
        "collisionTolerance": 0,
        "DynamicTexturePage": False,
        "edgeFiltering": False,
        "For3D": False,
        "frames": [
            {"$GMSpriteFrame": "v1", "%Name": marco, "name": marco,
             "resourceType": "GMSpriteFrame", "resourceVersion": "2.0"},
        ],
        "gridX": 0,
        "gridY": 0,
        "height": alto,
        "HTile": False,
        "layers": [
            {"$GMImageLayer": "", "%Name": capa, "blendMode": 0, "displayName": "default",
             "isLocked": False, "name": capa, "opacity": 100.0,
             "resourceType": "GMImageLayer", "resourceVersion": "2.0", "visible": True},
        ],
        "name": nombre,
        "nineSlice": None,
        "origin": origen,
        "parent": {"name": carpeta, "path": "folders/%s.yy" % carpeta},
        "preMultiplyAlpha": False,
        "resourceType": "GMSprite",
        "resourceVersion": "2.0",
        "sequence": {
            "$GMSequence": "v1",
            "%Name": nombre,
            "autoRecord": True,
            "backdropHeight": 768,
            "backdropImageOpacity": 0.5,
            "backdropImagePath": "",
            "backdropWidth": 1366,
            "backdropXOffset": 0.0,
            "backdropYOffset": 0.0,
            "events": {"$KeyframeStore<MessageEventKeyframe>": "", "Keyframes": [],
                       "resourceType": "KeyframeStore<MessageEventKeyframe>",
                       "resourceVersion": "2.0"},
            "eventStubScript": None,
            "eventToFunction": {},
            "length": 1.0,
            "lockOrigin": False,
            "moments": {"$KeyframeStore<MomentsEventKeyframe>": "", "Keyframes": [],
                        "resourceType": "KeyframeStore<MomentsEventKeyframe>",
                        "resourceVersion": "2.0"},
            "name": nombre,
            "playback": 1,
            "playbackSpeed": 30.0,
            "playbackSpeedType": 0,
            "resourceType": "GMSequence",
            "resourceVersion": "2.0",
            "showBackdrop": True,
            "showBackdropImage": False,
            "timeUnits": 1,
            "tracks": [
                {"$GMSpriteFramesTrack": "", "builtinName": 0, "events": [],
                 "inheritsTrackColour": True, "interpolation": 1, "isCreationTrack": False,
                 "keyframes": {"$KeyframeStore<SpriteFrameKeyframe>": "", "Keyframes": [
                     {"$Keyframe<SpriteFrameKeyframe>": "", "Channels": {
                         "0": {"$SpriteFrameKeyframe": "", "Id": {"name": marco, "path": "sprites/%s/%s.yy" % (nombre, nombre)},
                               "resourceType": "SpriteFrameKeyframe", "resourceVersion": "2.0"}},
                         "Disabled": False, "id": clave, "IsCreationKey": False, "Key": 0.0,
                         "Length": 1.0, "resourceType": "Keyframe<SpriteFrameKeyframe>",
                         "resourceVersion": "2.0", "Stretch": False},
                 ], "resourceType": "KeyframeStore<SpriteFrameKeyframe>", "resourceVersion": "2.0"},
                 "modifiers": [], "name": "frames", "resourceType": "GMSpriteFramesTrack",
                 "resourceVersion": "2.0", "spriteId": None, "trackColour": 0, "tracks": [],
                 "traits": 0},
            ],
            "visibleRange": None,
            "volume": 1.0,
            "xorigin": xo,
            "yorigin": yo,
        },
        "swatchColours": None,
        "swfPrecision": 0.5,
        "textureGroupId": {"name": "Default", "path": "texturegroups/Default"},
        "type": 0,
        "VTile": False,
        "width": ancho,
    })


def objeto_yy(nombre, sprite=None, eventos=(), padre=None, carpeta="Objetos", solido=False,
              persistente=False):
    """Devuelve el contenido del .yy de un objeto.

    `eventos` es una lista de (tipo_evento, nombre_fichero_gml).
    """
    lista = []
    for tipo, _ in eventos:
        lista.append({"$GMEvent": "v1", "%Name": "", "collisionObjectId": None,
                      "eventNum": 0, "eventType": tipo, "isDnD": False, "name": "",
                      "resourceType": "GMEvent", "resourceVersion": "2.0"})
    return gm_json({
        "$GMObject": "",
        "%Name": nombre,
        "eventList": lista,
        "managed": True,
        "name": nombre,
        "overriddenProperties": [],
        "parent": {"name": carpeta, "path": "folders/%s.yy" % carpeta},
        "parentObjectId": ({"name": padre, "path": "objects/%s/%s.yy" % (padre, padre)}
                           if padre else None),
        "persistent": persistente,
        "physicsAngularDamping": 0.1,
        "physicsDensity": 0.5,
        "physicsFriction": 0.2,
        "physicsGroup": 1,
        "physicsKinematic": False,
        "physicsLinearDamping": 0.1,
        "physicsObject": False,
        "physicsRestitution": 0.1,
        "physicsSensor": False,
        "physicsShape": 1,
        "physicsShapePoints": [],
        "physicsStartAwake": True,
        "properties": [],
        "resourceType": "GMObject",
        "resourceVersion": "2.0",
        "solid": solido,
        "spriteId": ({"name": sprite, "path": "sprites/%s/%s.yy" % (sprite, sprite)}
                     if sprite else None),
        "spriteMaskId": None,
        "visible": True,
    })


def script_yy(nombre, carpeta="Scripts"):
    return gm_json({
        "$GMScript": "v1",
        "%Name": nombre,
        "isCompatibility": False,
        "isDnD": False,
        "name": nombre,
        "parent": {"name": carpeta, "path": "folders/%s.yy" % carpeta},
        "resourceType": "GMScript",
        "resourceVersion": "2.0",
    })


def carpeta_yy(nombre):
    return gm_json({
        "$GMFolder": "",
        "%Name": nombre,
        "folderPath": "folders/%s.yy" % nombre,
        "name": nombre,
        "resourceType": "GMFolder",
        "resourceVersion": "2.0",
    })


def instancia(nombre, objeto, x, y, escala_x=1.0, escala_y=1.0, rotacion=0.0,
              color=4294967295):
    return {
        "$GMRInstance": "v4",
        "%Name": nombre,
        "colour": color,
        "frozen": False,
        "hasCreationCode": False,
        "ignore": False,
        "imageIndex": 0,
        "imageSpeed": 1.0,
        "inheritCode": False,
        "inheritedItemId": None,
        "inheritItemSettings": False,
        "isDnd": False,
        "name": nombre,
        "objectId": {"name": objeto, "path": "objects/%s/%s.yy" % (objeto, objeto)},
        "properties": [],
        "resourceType": "GMRInstance",
        "resourceVersion": "2.0",
        "rotation": rotacion,
        "scaleX": escala_x,
        "scaleY": escala_y,
        "x": float(x),
        "y": float(y),
    }


def capa_instancias(nombre, profundidad, instancias):
    return {
        "$GMRInstanceLayer": "",
        "%Name": nombre,
        "depth": profundidad,
        "effectEnabled": True,
        "effectType": None,
        "gridX": 32,
        "gridY": 32,
        "hierarchyFrozen": False,
        "inheritLayerDepth": False,
        "inheritLayerSettings": False,
        "inheritSubLayers": True,
        "inheritVisibility": True,
        "instances": instancias,
        "layers": [],
        "name": nombre,
        "properties": [],
        "resourceType": "GMRInstanceLayer",
        "resourceVersion": "2.0",
        "userdefinedDepth": False,
        "visible": True,
    }


def capa_tiles(nombre, profundidad, datos, columnas, filas, tileset, x=0, y=0):
    return {
        "$GMRTileLayer": "",
        "%Name": nombre,
        "depth": profundidad,
        "effectEnabled": True,
        "effectType": None,
        "gridX": 32,
        "gridY": 32,
        "hierarchyFrozen": False,
        "inheritLayerDepth": False,
        "inheritLayerSettings": False,
        "inheritSubLayers": True,
        "inheritVisibility": True,
        "layers": [],
        "name": nombre,
        "properties": [],
        "resourceType": "GMRTileLayer",
        "resourceVersion": "2.0",
        "tiles": {"SerialiseHeight": filas, "SerialiseWidth": columnas,
                  "TileSerialiseData": datos},
        "tilesetId": {"name": tileset, "path": "tilesets/%s/%s.yy" % (tileset, tileset)},
        "userdefinedDepth": False,
        "visible": True,
        "x": x,
        "y": y,
    }


def capa_fondo(nombre, profundidad, sprite=None, color=4278190080, x=0, y=0):
    return {
        "$GMRBackgroundLayer": "",
        "%Name": nombre,
        "animationFPS": 15.0,
        "animationSpeedType": 0,
        "colour": color,
        "depth": profundidad,
        "effectEnabled": True,
        "effectType": None,
        "gridX": 32,
        "gridY": 32,
        "hierarchyFrozen": False,
        "hspeed": 0.0,
        "htiled": False,
        "inheritLayerDepth": False,
        "inheritLayerSettings": False,
        "inheritSubLayers": True,
        "inheritVisibility": True,
        "layers": [],
        "name": nombre,
        "properties": [],
        "resourceType": "GMRBackgroundLayer",
        "resourceVersion": "2.0",
        "spriteId": ({"name": sprite, "path": "sprites/%s/%s.yy" % (sprite, sprite)}
                     if sprite else None),
        "stretch": False,
        "userdefinedAnimFPS": False,
        "userdefinedDepth": False,
        "visible": True,
        "vspeed": 0.0,
        "vtiled": False,
        "x": x,
        "y": y,
    }
