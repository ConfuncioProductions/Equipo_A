"""Renderiza una sala de GameMaker a PNG para revisarla sin abrir el IDE.

Uso: python3 vista_previa.py [ruta_sala.yy] [salida.png]
Lee la capa de tiles, los tilesets y las instancias de la sala y dibuja una
aproximacion de como se vera en el juego (no ejecuta GML).
"""
import json
import os
import re
import sys

from PIL import Image

PROYECTO = os.path.join(os.path.dirname(__file__), "..", "Nivel_Despacho", "Despacho_prototipo_v2")


sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gm_recursos import leer_json as _json


def _sprite_png(proyecto, nombre):
    """Ruta del PNG de la capa (recortada) de un sprite del proyecto."""
    for p in os.listdir(os.path.join(proyecto, "sprites")):
        d = os.path.join(proyecto, "sprites", p, nombre + ".yy")
        if os.path.exists(d):
            datos = _json(d)
            marco = datos["frames"][0]["name"]
            capa = datos["layers"][0]["name"]
            return os.path.join(proyecto, "sprites", p, "layers", marco, capa + ".png"), datos
    raise FileNotFoundError(nombre)


def render(sala_yy, salida):
    proyecto = os.path.dirname(os.path.dirname(os.path.dirname(sala_yy)))
    sala = _json(sala_yy)
    ancho = sala["roomSettings"]["Width"]
    alto = sala["roomSettings"]["Height"]
    lienzo = Image.new("RGBA", (ancho, alto), (20, 20, 28, 255))

    sprites = {}
    # En GameMaker la capa con mayor profundidad se dibuja primero (al fondo).
    for capa in sorted(sala["layers"], key=lambda c: -c.get("depth", 0)):
        tipo = capa["resourceType"]
        if tipo == "GMRBackgroundLayer" and capa.get("spriteId"):
            nombre = capa["spriteId"]["name"]
            if nombre not in sprites:
                sprites[nombre] = _sprite_png(proyecto, nombre)
            ruta, _ = sprites[nombre]
            img = Image.open(ruta).convert("RGBA")
            lienzo.alpha_composite(img, (int(capa.get("x", 0)), int(capa.get("y", 0))))
        elif tipo == "GMRTileLayer":
            ts = _json(os.path.join(proyecto, capa["tilesetId"]["path"]))
            nombre = ts["spriteId"]["name"]
            if nombre not in sprites:
                sprites[nombre] = _sprite_png(proyecto, nombre)
            ruta, datos = sprites[nombre]
            img = Image.open(ruta).convert("RGBA")
            tw, th = ts["tileWidth"], ts["tileHeight"]
            datos_tiles = capa["tiles"]["TileSerialiseData"]
            columnas = capa["tiles"]["SerialiseWidth"]
            for i, t in enumerate(datos_tiles):
                if t < 0:
                    continue
                c, f = t % (datos["width"] // tw), t // (datos["width"] // tw)
                trozo = img.crop((c * tw, f * th, c * tw + tw, f * th + th))
                lienzo.alpha_composite(trozo, ((i % columnas) * tw, (i // columnas) * th))
        elif tipo == "GMRInstanceLayer":
            for inst in capa["instances"]:
                obj = inst["objectId"]["name"]
                datos_obj = _json(os.path.join(proyecto, inst["objectId"]["path"]))
                if not datos_obj.get("spriteId"):
                    continue
                nombre = datos_obj["spriteId"]["name"]
                if nombre not in sprites:
                    sprites[nombre] = _sprite_png(proyecto, nombre)
                ruta, _ = sprites[nombre]
                img = Image.open(ruta).convert("RGBA")
                esc_x, esc_y = inst["scaleX"], inst["scaleY"]
                if esc_x != 1 or esc_y != 1:
                    img = img.resize((max(1, int(round(img.width * esc_x))), max(1, int(round(img.height * esc_y)))), Image.LANCZOS)
                if inst.get("rotation"):
                    img = img.rotate(-inst["rotation"], expand=True, resample=Image.BICUBIC)
                lienzo.alpha_composite(img, (int(round(inst["x"])), int(round(inst["y"]))))
    lienzo.convert("RGB").save(salida)
    print("vista previa ->", salida, lienzo.size)


if __name__ == "__main__":
    sala = sys.argv[1] if len(sys.argv) > 1 else os.path.join(PROYECTO, "rooms", "Despacho", "Despacho.yy")
    salida = sys.argv[2] if len(sys.argv) > 2 else "/tmp/opencode/prev/sala.png"
    render(sala, salida)
