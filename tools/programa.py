#!/usr/bin/env python3
"""Los veintiocho programas en BASIC del disco. Lo que hace cada trozo sale de tools/lineas.tsv
(programa, primera linea, ultima, que hace); las variables, de tools/variables.tsv, y los textos traducidos, de tools/traducciones.tsv.

    programa.py genera       escribe src/*.bas (el texto) y src/*_bas.asm (cada linea con sus bytes, lo que hace y lo que dice)
    programa.py comprueba    que el texto vuelve a dar los bytes del disco, que no hay linea ni variable sin explicar, que cada salto cae en
                             una linea que existe, y en que se va cada byte del disco
"""
import os
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import flujo as F  # noqa: E402
import monta as M  # noqa: E402
import textos as T  # noqa: E402

FICHERO = {p: p[:-4].lower().replace("-", "_") for p in B.PROGRAMAS}
QUE = {"AUTOEXEC.BAS": "lo que arranca el disco",
       "TITLE.BAS": "el titulo, el nombre y la partida guardada",
       "LOAD1.BAS": "la musica del viaje, y al pueblo donde se guardo",
       "LOAD2.BAS": "la musica del Planeta Oscuro",
       "ALK-T.BAS": "el pueblo de Alcali, el planeta natal",
       "OTO-T.BAS": "el pueblo de Otto",
       "SIZ-T.BAS": "el pueblo y el castillo de Shizukani",
       "MIK-T.BAS": "el pueblo de Mikan",
       "JIN-T.BAS": "el pueblo de Jin",
       "NAN-T.BAS": "el pueblo de Nantoka",
       "OTO-F.BAS": "el campo de Otto",
       "SIZ-F.BAS": "el campo de Shizukani",
       "JIN-F.BAS": "el campo de Jin",
       "NAN-F.BAS": "el campo de Nantoka",
       "URU-F.BAS": "las ruinas de Uru",
       "OTO-C.BAS": "la cueva de Otto",
       "SIZ-C.BAS": "la cueva de Shizukani",
       "MIK-C.BAS": "la cueva de Mikan",
       "JIN-C.BAS": "la cueva de Jin",
       "URU-C.BAS": "el edificio de Uru",
       "ANK-C.BAS": "la base del Planeta Oscuro",
       "SPACE1.BAS": "el espacio, primer universo",
       "SPACE2.BAS": "el espacio, segundo universo",
       "SPACE3.BAS": "el espacio, lo ultimo del viaje",
       "KAI-I.BAS": "la nave pirata",
       "BATTLE.BAS": "el combate final",
       "OVER.BAS": "al morir",
       "END.BAS": "el final"}

with open(os.path.join(AQUI, "lineas.tsv"), encoding="utf-8") as _f:
    NOTAS = [(p, int(a), int(b), es) for p, a, b, es in (x.split("\t") for x in _f.read().split("\n") if x)]

with open(os.path.join(AQUI, "variables.tsv"), encoding="utf-8") as _f:
    VARIABLES = {tuple(x.split("\t")[:2]): x.split("\t")[2:] for x in _f.read().split("\n") if x}


def grupo(p):
    return "JUEGO"


def variable(p, v):
    return VARIABLES.get((grupo(p), v))


def lineas(p):
    """[(direccion, numero, bytes)]"""
    return B.lineas(B.leido(p))[0]


def explica(p, n, i=0):
    """Lo que hace el trozo donde esta la linea n: la nota mas estrecha que la cubre."""
    c = [(b - a, a, b, t) for q, a, b, *t in NOTAS if q == p and a <= n <= b]
    return min(c)[3][i] if c else ""


def usadas(p):
    e, l = F.variables(p)
    return sorted(set(e) | set(l))


def llano(s):
    s = s.replace("ñ", "ni").replace("«", '"').replace("»", '"').replace("¡", "").replace("¿", "").replace("º", "")
    return "".join(c for c in unicodedata.normalize("NFD", s) if not unicodedata.combining(c))


def genera():
    tr = T.traducciones()
    for p, f in FICHERO.items():
        ls = lineas(p)
        with open(os.path.join(RAIZ, "src", f + ".bas"), "w", encoding="utf-8", newline="\n") as g:
            g.write("".join("%d %s\n" % (n, B.texto(b)) for _, n, b in ls))
        no = F.alcanza(p)[1]
        o = ["; RANDAR II - MSX2 (COMPILE, 1989) - %s: %s, %d lineas" % (p, QUE[p], len(ls)),
             "; Es el fichero %s. El mismo programa, solo en texto: src/%s.bas. Generado por tools/programa.py" % (p, f), ";",
             "; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.", ";",
             "; LAS VARIABLES (el BASIC solo mira las dos primeras letras)"]
        o += [";   %-5s %s" % (v, llano(variable(p, v)[0])) for v in usadas(p)]
        o += ["", "\torg 0%04xh" % (B.INICIO - 1), "\tdefb 0ffh\t\t;8000   la marca de programa guardado; en la memoria no se queda", ""]
        dicho = None
        ts = {}
        for q, n, t in T.textos():
            if q == p:
                ts.setdefault(n, []).append(t)
        for a, n, b in ls:
            e = explica(p, n)
            if e != dicho:
                o += ["", "; %s" % llano(e)]
                dicho = e
            o.append("l%d:\tdefw l%d_fin,%d\t\t;%04x   %d%s" % (n, n, n, a, n, "   (no se llega nunca)" if n in no else ""))
            for i, z, t in B.ordenes(b):
                for j in range(i, z, 24):
                    o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[j:min(z, j + 24)]), a + 4 + j, "   " + t if j == i else ""))
            o += ["\tdefb 000h", "l%d_fin:" % n]
            o += [";     %s" % llano(tr[t][0]) for t in ts.get(n, []) if tr[t][0] != t]
        fin = ls[-1][0] + 5 + len(ls[-1][2])
        o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin]
        cola = B.leido(p)[fin + 2 - B.INICIO:]
        if cola:
            o.append("\tdefb %s\t;%04x   lo que sobra en el fichero" % (",".join("0%02xh" % x for x in cola), fin + 2))
        o.append("")
        with open(os.path.join(RAIZ, "src", f + "_bas.asm"), "w", encoding="utf-8", newline="\n") as g:
            g.write("\n".join(o))
        print("  src/%s.bas: %d lineas; src/%s_bas.asm: %d renglones; cola de %d bytes" % (f, len(ls), f, len(o), len(cola)))


def comprueba():
    mal, vs, total = [], set(), [0, 0]
    for p, f in FICHERO.items():
        ls = lineas(p)
        ns = {n for _, n, _ in ls}
        with open(os.path.join(RAIZ, "src", f + ".bas"), encoding="utf-8") as g:
            if not B.leido(p).startswith(B.programa(g.read())):
                mal.append("%s.bas no da los bytes del disco" % f)
        mal += ["%s %d sin explicar" % (p, n) for n in sorted(ns) if not explica(p, n)]
        s = [(n, d) for _, n, b in ls for _, d in F.destinos(b) if d]
        mal += ["%s %d salta a la %d, que no existe" % (p, n, d) for n, d in s if d not in ns and (p, n, d) not in F.COLGADOS]
        for v in usadas(p):
            if variable(p, v):
                vs.add((grupo(p), v))
            else:
                mal.append("variable %s de %s sin explicar" % (v, p))
        k = sum(len(B.ordenes(b)) for _, _, b in ls)
        total = [total[0] + len(ls), total[1] + k]
        print("  %-12s %3d lineas, todas explicadas; %d saltos, %d ordenes; no se llega a %d" % (p, len(ls), len(s), k, len(F.alcanza(p)[1])))
    print("  en total: %d lineas, %d ordenes, %d trozos explicados, %d variables" % (total[0], total[1], len(NOTAS), len(vs)))
    for q, a, b, _ in NOTAS:
        ns = {n for _, n, _ in lineas(q)}
        if a not in ns or b not in ns:
            mal.append("nota de lineas que no existen: %s %d-%d" % (q, a, b))
    mal += ["variable %s que no se usa" % (v,) for v in sorted(set(VARIABLES) - vs)]
    d = D.abre()
    con = {f for f, *_ in M.MODULOS.values()} | set(B.PROGRAMAS)
    s = {"con listado: arranque": 512, "las dos FAT": 3072, "directorio": 3584, "con listado: programas en BASIC": 0,
         "con listado: codigo, letras y mapas": 0, "dibujos (.COM comprimidos y .BG)": 0, "partida guardada (RAN1.DAT)": 0}
    colas = 0
    for n, largo, cad, _ in d.fichas:
        q = ("con listado: programas en BASIC" if n.endswith(".BAS") else "con listado: codigo, letras y mapas" if n in con
             else "partida guardada (RAN1.DAT)" if n == "RAN1.DAT" else "dibujos (.COM comprimidos y .BG)")
        s[q] += largo
        colas += len(cad) * D.TROZO - largo
    s["restos detras del final de cada fichero"] = colas
    libres = d.libres()
    s["sitio libre, a 0x40"] = sum(len(b) for _, b in libres if D.vacio(b))
    s["sectores que no llenan un trozo"] = len(d.b) - D.DATOS - d.clusters * D.TROZO
    for q, v in s.items():
        print("    %-46s %6d" % (q, v))
    print("    %-46s %6d de %d" % ("total", sum(s.values()), len(d.b)))
    if sum(s.values()) != len(d.b) or any(set(b) != {0x40} for _, b in libres if D.vacio(b)):
        mal.append("no cuadra el disco")
    for m in mal:
        print("  MAL: " + m)
    print("  OK: ni una linea ni un byte del disco sin explicar" if not mal else "  %d fallos" % len(mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(comprueba() if sys.argv[1:] == ["comprueba"] else genera())
