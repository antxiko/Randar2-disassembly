#!/usr/bin/env python3
"""Ni un byte sin explicar en los listados de codigo maquina y de mapas: o es codigo que el trazador alcanza, o esta en un rango de datos con
nombre (una directiva D de las notas). El reparto de cada byte del disco entero lo hace programa.py comprueba.
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import monta as M  # noqa: E402


def mira(m):
    org = M.MODULOS[m][3]
    n = os.path.getsize(os.path.join(RAIZ, "work", "partes", m + ".bin"))
    q = bytearray(n)
    with open(os.path.join(RAIZ, "work", m + ".trace.json"), encoding="utf-8") as f:
        for k, a, z in json.load(f)["blocks"]:
            if k == "c":
                q[a - org:z - org] = b"\1" * (z - a)
    with open(os.path.join(RAIZ, "src", m + ".notes"), encoding="utf-8") as f:
        for x in f:
            if x.startswith("D "):
                _, a, z, r = x.split(None, 3)
                a, z = int(a, 16) - org, int(z, 16) - org
                assert len(r.split()) > 1, x
                for i in range(a, z):
                    if q[i]:
                        raise SystemExit("%s: 0x%04X es dos cosas" % (m, i + org))
                    q[i] = 2
    return n, q.count(1), q.count(2), [i + org for i in range(n) if not q[i]]


def main():
    mal = 0
    t = [0, 0, 0]
    for m in M.MODULOS:
        n, c, d, f = mira(m)
        t = [t[0] + n, t[1] + c, t[2] + d]
        print("  %-14s %6d bytes: %5d de codigo, %5d de datos, %d sin explicar %s" % (m, n, c, d, len(f), ["%04X" % x for x in f[:6]]))
        mal += len(f)
    print("  %-14s %6d bytes: %5d de codigo, %5d de datos" % ("en total", *t))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())
