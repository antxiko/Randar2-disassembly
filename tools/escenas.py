#!/usr/bin/env python3
"""Los GIF: el juego ejecutado en tools/maquina.c, al ritmo del MSX. A cada escena se llega con una partida hecha a medida (jugador.py), y lo que se
ve lo pinta el juego. Lo unico que se acorta son los ratos en que no se mueve nada.

    escenas.py CARPETA [nombre ...]
"""
import os
import sys

import numpy as np
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import enemigos as E  # noqa: E402
import formatos as F  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402

HZ = 3579545.0 / M.CUADRO
TOPE = 90                                                              # cuadros que se deja como mucho una imagen quieta
VENTANA = (12, 18, 132, 140)


class Camara:
    def __init__(self, m, caja=None, tope=TOPE):
        self.m, self.caja, self.tope, self.f = m, caja, tope, []
        m._ciega.value = 0
        m.corre(2)
        m.cada = self.cuadro
        self.cuadro(m)

    def cuadro(self, m):
        a = np.ctypeslib.as_array(m.px).reshape(212, 512)[:, ::2].copy()
        if self.f and (self.f[-1][0] == a).all():
            self.f[-1][1] += 1
        else:
            self.f.append([a, 1])

    def corta(self):
        self.m.cada = None
        self.m._ciega.value = 1

    def guarda(self, ruta, escala=2, cola=60):
        self.corta()
        x0, y0, x1, y1 = self.caja or (0, 0, 256, 208)
        ims, durs, hecho, acum, ant = [], [], 0, 0.0, None
        self.f[-1][1] += cola
        r = []
        for a, n in self.f:                                            # recortado, y juntas las que ya son iguales
            a = a[y0:y1, x0:x1]
            if r and (r[-1][0] == a).all():
                r[-1][1] += n
            else:
                r.append([a, n])
        for a, n in r:
            v, q = np.unique(a, return_inverse=True)
            assert len(v) <= 256
            im = Image.fromarray(q.reshape(a.shape).astype(np.uint8), "P")
            im.putpalette([int(x) for c in v for x in ((c >> 3 & 7) * 255 // 7, (c >> 6 & 7) * 255 // 7, (c & 7) * 255 // 7)])
            acum += min(n, self.tope) * 100 / HZ
            d = round(acum) - hecho
            if d < 2:                                                  # el GIF no baja de dos centesimas
                continue
            hecho += d
            ims.append(im.resize((im.width * escala, im.height * escala), Image.NEAREST))
            durs.append(d * 10)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=durs, loop=0, disposal=1)
        return len(ims), hecho / 100, os.path.getsize(ruta)


# ------------------------------------------------------------------ las peleas: un enemigo, un turno
AGUANTA = J.FUERTE | {4: 1, 5: 0, 10: 9999, 9: 9}                       # un arma que no hace danio y una defensa que lo para todo
SITIO = {"OTO-F": 0xD376, "SIZ-F": 0xD561, "JIN-F": 0xD165, "NAN-F": 0xD165, "URU-F": 0xD177, "OTO-C": 0xD3CD, "SIZ-C": 0xD09A, "MIK-C": 0xD0A4, "JIN-C": 0xD82B,
         "URU-C": 0xD849, "ANK-C": 0xD840}
ENTRADA = {"SPACE1": 310, "SPACE2": 310, "SPACE3": 310}


def pelea(p, k, h=None, r=None):
    """El enemigo k (desde 0) de ese sitio, hasta que el programa pide la orden."""
    t = {2280: "E(1)=0:E(6)=0", 4270: "GOTO 4300"}
    if p == "KAI-I":
        t = {4270: "GOTO 4300", 320: "TJ=%d:GOTO 900" % (k + 1)}
    elif p in ENTRADA:
        t[2200] = "A=%d" % (k + 1)
        t[ENTRADA[p]] = "GOTO 2190"
        if p == "SPACE1" and k == 3:
            t[310] = "GOTO 5400"
        if p == "SPACE3" and k == 3:
            t[310] = "GOTO 6050"
    else:
        t[2200] = "B=%d" % (k + 1)
        t[335 if p == "ANK-C" else 700] = "GOTO 2190"
    t.update(r or {})
    return J.Juego(p, xy=SITIO.get(p, 0), h=AGUANTA | (h or {}), retoques={p: t}, carga3=p == "ANK-C", hasta=2480)


def turno(p, k):
    j = pelea(p, k)
    c = Camara(j.m, VENTANA, tope=50)
    j.m.corre(10)
    j.pulsa("espacio", 5, 3)
    j.linea(3530, tope=6000)
    j.linea(2430, tope=9000)
    c.guarda_en = "enemigo_%s_%d" % (p.lower(), k + 1)
    return c


def hazlo(carpeta, n):
    os.makedirs(carpeta, exist_ok=True)
    if ":" in n:
        p, k = n.split(":")
        c, nombre = turno(p, int(k)), "enemigo_%s_%s" % (p.lower(), k)
        q = c.guarda(os.path.join(carpeta, nombre + ".gif"), cola=20)
    else:
        import guiones as G
        nombre = n
        q = getattr(G, n)().guarda(os.path.join(carpeta, nombre + ".gif"))
    print("%-22s %4d imagenes %6.1f s %7d bytes" % ((nombre,) + q), flush=True)


def todas():
    import guiones as G
    return ["%s:%d" % (p, k) for p in E.SITIOS for k in range(len(E.lee(p, F.lineas(p).items())))] + G.TODAS


if __name__ == "__main__":
    for x in sys.argv[2:] or todas():
        if len(sys.argv) > 3 or not sys.argv[2:]:                      # una maquina por proceso
            import subprocess
            subprocess.call([sys.executable, __file__, sys.argv[1], x])
        else:
            hazlo(sys.argv[1], x)
