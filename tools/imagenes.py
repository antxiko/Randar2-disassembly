#!/usr/bin/env python3
"""Los mapas y los dibujos sueltos de la web, sacados de los ficheros del disco, sin emulador.

    imagenes.py CARPETA
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import mapas as MP  # noqa: E402

LETRA = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 21)
CHICA = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 11)


def imagen(q, w, h, pal, cero=None):
    im = Image.new("P", (w, h))
    im.putdata(list(q))
    p = list(pal)
    if cero:
        p[0] = cero
    im.putpalette([x for c in p for x in c] + [0] * 720)
    return im.convert("RGB")


def hoja(f, pal):
    b, _ = F.dibujo(f)
    q = bytes(x for c in b for x in (c >> 4, c & 15))
    return imagen(q, 256, len(q) // 256, pal)


def guarda(c, im, n, ancho=0):
    im.quantize(256).save(os.path.join(c, n + ".png"), optimize=True)
    if ancho:
        im.resize((ancho, im.height * ancho // im.width), Image.LANCZOS).quantize(200).save(os.path.join(c, n + "_peq.png"), optimize=True)


def chapa(d, x, y, t):
    r = 15
    f = (200, 20, 20) if t.isdigit() else (20, 60, 200)
    d.ellipse((x - r, y - r, x + r, y + r), fill=f, outline=(255, 255, 255), width=2)
    a, b, c, e = d.textbbox((0, 0), t, font=LETRA)
    d.text((x - (a + c) / 2, y - (b + e) / 2), t, font=LETRA, fill=(255, 255, 255))


def mapa(c, p):
    f = MP.fichero(p)
    dib = hoja(F.MAPAS[f], F.paleta(p))
    m = F.mapa(f)
    im = Image.new("RGB", (800, 800))
    for i, k in enumerate(m):
        x, y = k % 16 * 16, k // 16 * 16
        im.paste(dib.crop((x, y, x + 16, y + 16)), (i % 50 * 16, i // 50 * 16))
    d = ImageDraw.Draw(im)
    for t, a, _ in MP.marcas(p):
        i = a - 0xD000
        chapa(d, i % 50 * 16 + 8, i // 50 * 16 + 8, t)
    guarda(c, im, "mapa_" + p.lower(), 460)


def objetos(c):
    """Lo que se lleva en ITEM: ocho dibujos de 16 x 16."""
    q, w, h = F.trozo("ITEM.BG")
    im = imagen(q, w, h, F.paleta("SIZ-F"))
    print("ITEM.BG", w, h)
    for i in range(w // 16 * (h // 16)):
        x, y = i % (w // 16) * 16, i // (w // 16) * 16
        guarda(c, im.crop((x, y, x + 16, y + 16)).resize((48, 48), 0), "objeto_%d" % (i + 1))


PLANETAS = {1: [(88, 120), (63, 51), (34, 110), (100, 34), (20, 40)], 2: [(97, 120), (92, 40), (72, 83), (40, 68), (20, 32), (22, 108)]}


def espacio(c):
    """Los mapas del espacio, con un numero donde el juego pone el cursor de cada sitio (sus X() e Y())."""
    for n, f, p in ((1, "AMAP0.COM", "SPACE1"), (2, "AMAP1.COM", "SPACE2")):
        im = hoja(f, F.paleta(p)).crop((0, 0, 112, 112)).resize((448, 448), 0)
        d = ImageDraw.Draw(im)
        for k, (x, y) in enumerate(PLANETAS[n]):
            chapa(d, (x - 16) * 4 + 4, (y - 24) * 4 + 16, str(k + 1))
        guarda(c, im, "espacio_%d" % n)


if __name__ == "__main__":
    c = sys.argv[1]
    os.makedirs(c, exist_ok=True)
    for p in MP.SITIOS:
        mapa(c, p)
    objetos(c)
    espacio(c)
