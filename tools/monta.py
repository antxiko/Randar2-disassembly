#!/usr/bin/env python3
"""Saca del disco cada trozo que tiene listado (codigo, mapas y programas en BASIC) y vuelve a montar el disco con lo reensamblado.

    monta.py extrae          work/partes/*.bin, y todos los ficheros a work/disco
    monta.py monta CARPETA   mete en el disco los .bin de esa carpeta y comprueba que sale byte a byte
    monta.py modulos         los listados de codigo y de mapas
    monta.py org MODULO / titulo MODULO
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402

# nombre: (fichero, o None para el sector 0; donde empieza dentro; largo o None; direccion; que es)
MODULOS = {
    "arranque": (None, 0, 512, 0xC000, "el sector 0, el arranque de un disco formateado"),
    "ventana": ("DEL.BIN", 7, None, 0xCD50, "DEL.BIN: borra la ventana de los dibujos"),
    "anda": ("HM1.BIN", 7, None, 0xCA20, "HM1.BIN: mueve el mapa al andar"),
    "anda_oscuro": ("DN1.BIN", 7, None, 0xCA20, "DN1.BIN: mueve el mapa a oscuras"),
    "letras": ("ASCII.BIN", 7, None, 0xD000, "ASCII.BIN: el juego de letras"),
    "instala2": ("BRN2-2.OBJ", 7, 0x100, 0x9700, "BRN2-2.OBJ: el instalador de la musica"),
    "musica2": ("BRN2-2.OBJ", 0x107, None, 0x4000, "BRN2-2.OBJ: las ordenes nuevas, el motor de sonido y las musicas, la del titulo"),
    "instala1": ("BRN2-1.OBJ", 7, 0x100, 0x9700, "BRN2-1.OBJ: el instalador de la musica"),
    "musica1": ("BRN2-1.OBJ", 0x107, None, 0x4000, "BRN2-1.OBJ: las ordenes nuevas, el motor de sonido y las musicas, las del viaje"),
    "instala3": ("BRN2-3.OBJ", 7, 0x100, 0x9700, "BRN2-3.OBJ: el instalador de la musica"),
    "musica3": ("BRN2-3.OBJ", 0x107, None, 0x4000, "BRN2-3.OBJ: las ordenes nuevas, el motor de sonido y las musicas, las del Planeta Oscuro"),
    "mapa_f_siz": ("F-SIZ.MAP", 7, None, 0xD000, "F-SIZ.MAP: el campo de Shizukani"),
    "mapa_f_oto": ("F-OTO.MAP", 7, None, 0xD000, "F-OTO.MAP: el campo de Otto"),
    "mapa_f_jin": ("F-JIN.MAP", 7, None, 0xD000, "F-JIN.MAP: el campo de Jin"),
    "mapa_f_nan": ("F-NAN.MAP", 7, None, 0xD000, "F-NAN.MAP: el campo de Nantoka"),
    "mapa_f_uru": ("F-URU.MAP", 7, None, 0xD000, "F-URU.MAP: las ruinas de Uru"),
    "mapa_c_siz": ("C-SIZ.MAP", 7, None, 0xD000, "C-SIZ.MAP: la cueva de Shizukani"),
    "mapa_c_oto": ("C-OTO.MAP", 7, None, 0xD000, "C-OTO.MAP: la cueva de Otto"),
    "mapa_c_mik": ("C-MIK.MAP", 7, None, 0xD000, "C-MIK.MAP: la cueva de Mikan"),
    "mapa_c_jin": ("C-JIN.MAP", 7, None, 0xD000, "C-JIN.MAP: la cueva de Jin"),
    "mapa_c_uru": ("C-URU.MAP", 7, None, 0xD000, "C-URU.MAP: el edificio de Uru"),
    "mapa_c_ank": ("C-ANK.MAP", 7, None, 0xD000, "C-ANK.MAP: la base del Planeta Oscuro"),
}
CODIGO = ("arranque", "ventana", "anda", "anda_oscuro", "instala1", "musica1", "instala2", "musica2", "instala3", "musica3")
BASICOS = [(p[:-4].lower().replace("-", "_"), p) for p in B.PROGRAMAS]


def trozo(d, m):
    f, a, n, _, _ = MODULOS[m]
    b = d.b[:512] if f is None else d.lee(f)
    return b[a:] if n is None else b[a:a + n]


def extrae():
    d = D.abre()
    for c in ("partes", "disco"):
        os.makedirs(os.path.join(RAIZ, "work", c), exist_ok=True)
    for m in MODULOS:
        with open(os.path.join(RAIZ, "work", "partes", m + ".bin"), "wb") as g:
            g.write(trozo(d, m))
    for n, f in BASICOS:
        with open(os.path.join(RAIZ, "work", "partes", n + "_bas.bin"), "wb") as g:
            g.write(d.lee(f))
    for n, _, _, _ in d.fichas:
        with open(os.path.join(RAIZ, "work", "disco", n), "wb") as g:
            g.write(d.lee(n))


def monta(c):
    d = D.abre()
    o = bytearray(d.b)
    puesto = 0
    for n, f, a, largo in [(m, x[0], x[1], x[2]) for m, x in MODULOS.items()] + [(n + "_bas", f, 0, None) for n, f in BASICOS]:
        with open(os.path.join(c, n + ".bin"), "rb") as g:
            b = g.read()
        if f is None:
            p, cabe = a, 512
        else:
            _, total, cad, _ = next(x for x in d.fichas if x[0] == f)
            p, cabe = D.DATOS + (cad[0] - 2) * D.TROZO + a, total - a       # los ficheros van seguidos: lo comprueba tests/test_listado.py
        assert len(b) == (largo or cabe), (n, len(b), largo, cabe)
        o[p:p + len(b)] = bytes(len(b))
        o[p:p + len(b)] = b
        puesto += len(b)
    igual = bytes(o) == d.b
    print("  randar2.dsk: %d bytes, de ellos %d reensamblados y el resto copiado; %s" % (len(o), puesto, "igual que el original" if igual else "DISTINTO"))
    return 0 if igual else 1


if __name__ == "__main__":
    q = sys.argv[1]
    if q == "monta":
        sys.exit(monta(sys.argv[2]))
    if q == "extrae":
        extrae()
    elif q == "modulos":
        print(" ".join(MODULOS))
    elif q == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif q == "titulo":
        print("RANDAR II - MSX2 (COMPILE, 1989) - " + MODULOS[sys.argv[2]][4])
