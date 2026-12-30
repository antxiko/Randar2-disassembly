#!/usr/bin/env python3
"""Los formatos del disco: dibujos comprimidos de SCREEN 5 (.COM, los de _BIRON), trozos de COPY (.BG), mapas de 50 x 50 y colores."""
import functools
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

MAPAS = {"F-SIZ": "F-SIZ.COM", "F-OTO": "F-OTO.COM", "F-JIN": "F-JIN.COM", "F-NAN": "F-NAN.COM", "F-URU": "F-URU.COM", "C-SIZ": "C-SIZ.COM", "C-OTO": "C-OTO.COM",
         "C-MIK": "C-MIK.COM", "C-JIN": "C-JIN.COM", "C-URU": "C-URU.COM", "C-ANK": "C-ANK.COM"}


def descomprime(b):
    """n con el bit 7: el byte siguiente, n & 7F veces; sin el, n bytes tal cual; 0, el final."""
    o, i = bytearray(), 0
    while True:
        n = b[i]
        i += 1
        if not n:
            return bytes(o), i
        if n & 0x80:
            o += b[i:i + 1] * (n & 0x7F)
            i += 1
        else:
            o += b[i:i + n]
            i += n


def dibujo(f):
    """Los bytes de VRAM (128 por fila) que salen de un .COM, y cuantos sobran detras del final."""
    b = D.lee(f)
    assert b[0] == 0xFE
    d, i = descomprime(b[7:])
    return d, len(b) - 7 - i


def trozo(f):
    """Un .BG: ancho, alto y los puntos."""
    b = D.lee(f)
    w, h = b[0] | b[1] << 8, b[2] | b[3] << 8
    return bytes(x for q in b[4:] for x in (q >> 4, q & 15))[:w * h], w, h


def mapa(m):
    return D.lee(m + ".MAP")[7:2507]


@functools.lru_cache(None)
def lineas(p):
    return {n: B.texto(b).strip() for _, n, b in B.lineas(B.leido(p + ".BAS"))[0]}


def paleta(p, desde=8000):
    """Los quince colores de los DATA de un programa, en RGB; el 0, negro."""
    v = []
    if p in ("SPACE2", "SPACE3", "KAI-I", "BATTLE") and desde == 8000 and "POKE &H7680" in "".join(lineas(p).values()):   # en hexadecimal, como los quiere el VDP
        for n, t in sorted(lineas(p).items()):
            if n >= desde and t.startswith("DATA") and len(v) < 32:
                v += [int(x, 16) for x in t[4:].split(",")]
        return [tuple(x * 255 // 7 for x in (v[2 * i] >> 4, v[2 * i + 1], v[2 * i] & 15)) for i in range(16)]
    for n, t in sorted(lineas(p).items()):
        if n >= desde and t.startswith("DATA") and len(v) < 45:
            v += [int(x) for x in t[4:].split(",")]
    return [(0, 0, 0)] + [tuple(x * 255 // 7 for x in v[3 * i:3 * i + 3]) for i in range(15)]


class Paginas:
    """Las cuatro paginas de SCREEN 5 despues de las lineas de carga de un programa: BLOAD, _BIRON, COPY y CLS."""

    def __init__(self, p, hasta=70, extra=()):
        self.v = bytearray(0x20000)
        self.act = 0
        for n, t in sorted(lineas(p).items()):
            if n <= hasta or n in extra:
                self.orden(t)

    def orden(self, t):
        num = lambda x: int(x[2:], 16) if x.startswith("&H") else int(x)  # noqa: E731
        for o in re.split(r":(?=(?:[^\"]*\"[^\"]*\")*[^\"]*$)", t):
            o = o.strip()
            if m := re.match(r"SETPAGE *(\d?) *,? *(\d)?", o):
                if "," in o:
                    self.act = int(m[2])
                elif m[1]:
                    self.act = int(m[1])
            elif o == "CLS":
                self.v[self.act * 0x8000:self.act * 0x8000 + 0x6A00] = bytes(0x6A00)
            elif m := re.match(r'BLOAD *"([^"]+\.COM)",S(?:,(&H\w+))?', o):
                b = D.lee(m[1])[7:]
                a = self.act * 0x8000 + (num(m[2]) if m[2] else 0)
                self.v[a:a + len(b)] = b
            elif m := re.match(r"_BIRON *\((\d),([^,]+),(\d),([^)]+)\)", o):
                a = int(m[1]) * 0x8000 + num(m[2])
                d, _ = descomprime(self.v[a:])
                a = int(m[3]) * 0x8000 + num(m[4])
                self.v[a:a + len(d)] = d
            elif m := re.match(r'COPY *"([^"]+)" *TO *\((\d+),(\d+)\),(\d)', o):
                q, w, h = trozo(m[1])
                self.pon(q, w, h, *(int(x) for x in m.groups()[1:]))
            elif m := re.match(r"COPY\((\d+),(\d+)\)-\((\d+),(\d+)\),(\d) TO \((\d+),(\d+)\),(\d)$", o):
                x0, y0, x1, y1, p, x, y, q = (int(k) for k in m.groups())
                self.pon(self.coge(x0, y0, x1, y1, p), x1 - x0 + 1, y1 - y0 + 1, x, y, q)

    def coge(self, x0, y0, x1, y1, p):
        r = bytearray()
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                c = self.v[p * 0x8000 + y * 128 + (x >> 1)]
                r.append(c & 15 if x & 1 else c >> 4)
        return bytes(r)

    def pon(self, q, w, h, x, y, p):
        for j in range(h):
            for i in range(w):
                if x + i > 255:
                    continue
                a = p * 0x8000 + (y + j) * 128 + (x + i >> 1)
                c = q[j * w + i]
                self.v[a] = self.v[a] & 0xF0 | c if x + i & 1 else self.v[a] & 15 | c << 4

    def pagina(self, p, h=256):
        return self.coge(0, 0, 255, h - 1, p)


if __name__ == "__main__":
    for n, largo, _, _ in D.abre().fichas:
        if n.endswith(".COM"):
            d, s = dibujo(n)
            print(n, largo, len(d), len(d) / 128, "sobran", s)
