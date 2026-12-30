#!/usr/bin/env python3
"""Todos los textos en japones del disco, como salen en la pantalla. Van en kana de media anchura con el dakuten suelto; aqui se junta con su
letra. En los mensajes que se escriben letra a letra, "R" es linea nueva, "E" el final y una "D" delante, la voz del jefe final.

    textos.py                 los imprime todos: programa, linea, texto
    textos.py comprueba       que cada uno tiene su traduccion en tools/traducciones.tsv y que ninguna sobra
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402

KANA = re.compile("[ぁ-んァ-ヴ]")


def limpia(t):
    if t.endswith("E") and not t.endswith(("LE", "GE")):                    # escrito letra a letra: R, E y D son ordenes
        t = re.sub(r"^D(?=[^A-Z])", "", t[:-1])
    t = re.sub(r"(?<![A-Za-z])R(?=GOLD|HIT|[^A-Za-z]|$)", " / ", t)
    return re.sub(r" +", " ", B.junta(t)).strip(" /")


def en_programa(p):
    r = []
    for _, n, b in B.lineas(B.leido(p))[0]:
        for _, _, o in B.ordenes(b):
            o = o.strip()
            if o.startswith(("'", "REM")):
                break
            q = re.findall(r'"([^"]*)"?', o)
            if o.startswith("DATA"):                                   # en los datos, tambien lo que va sin comillas
                q += re.sub(r'"[^"]*"?', "", o[4:]).split(",")
            r += [(p, n, limpia(x)) for x in q if KANA.search(x)]
    return r


def textos():
    return [t for p in B.PROGRAMAS for t in en_programa(p)]


def traducciones():
    """{texto como se ve: (castellano, ingles)}"""
    r = {}
    with open(os.path.join(AQUI, "traducciones.tsv"), encoding="utf-8") as f:
        for x in f.read().split("\n"):
            if x:
                j, es, en = x.split("\t")
                assert j not in r, j
                r[j] = (es, en)
    return r


def comprueba():
    ts, tr = textos(), traducciones()
    faltan = [x for x in ts if x[2] not in tr]
    sobran = set(tr) - {x[2] for x in ts}
    for x in faltan:
        print("  SIN TRADUCIR: %s %d %s" % x)
    for x in sobran:
        print("  SOBRA: %s" % x)
    print("  %d textos, %d distintos, %d traducidos" % (len(ts), len({x[2] for x in ts}), len(tr)))
    return 1 if faltan or sobran else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["comprueba"]:
        sys.exit(comprueba())
    for x in textos():
        print("%s\t%d\t%s" % x)
