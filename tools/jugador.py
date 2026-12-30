#!/usr/bin/env python3
"""Partidas hechas a medida para tools/maquina.py. El juego empieza de verdad (AUTOEXEC, el titulo, CONTINUE), pero con un disco cambiado: otra
partida guardada, LOAD1 o LOAD2 saltan al programa que se pida y, si hace falta, alguna linea retocada (la tirada de un enemigo, por ejemplo). Todo
lo demas es el programa del disco.

    j = Juego("OTO-F", xy=0xD376, h={18: 4, 4: 420}, retoques={"OTO-F": {2200: "B=2"}})
    j.m.foto()
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import maquina as M  # noqa: E402

PLANETA = {"ALK": 1, "OTO": 2, "SIZ": 3, "JIN": 4, "MIK": 5, "NAN": 6, "SPACE1": 1, "KAI": 2, "SPACE2": 5, "SPACE3": 5}
NOMBRE = "ランタ゛ー"                                                    # con el dakuten suelto, como lo guarda el juego
# armas, espadas, armaduras, escudos y motores: numero y sus dos cifras, de los DATA de las tiendas y de lo que se encuentra
NUEVA = {1: 1, 2: 0, 3: 1, 4: 180, 5: 0, 6: 0, 7: 0, 8: 0, 9: 0, 10: 20, 11: 100, 12: 10, 13: 0, 14: 10, 15: 1, 16: 0, 17: 0, 18: 0, 19: 0, 20: 0, 21: 0, 22: 0,
         23: 0, 24: 0, 25: 0, 26: 0, 27: 0, 28: 0, 29: 0, 30: 1, 31: 0, 32: 0, 33: 0}
FUERTE = dict(NUEVA) | {1: 8, 3: 4, 4: 1750, 5: 0, 6: 1580, 7: 0, 8: 5, 9: 9, 10: 1760, 11: 9000, 12: 1000, 13: 60000, 14: 760, 15: 5, 16: 8, 17: 7, 18: 15, 19: 13,
                        20: 1, 21: 1, 22: 1, 23: 1, 25: 1}


def cambia(p, lineas_):
    """El programa p, en bytes, con esas lineas cambiadas o anadidas."""
    t = {n: B.texto(b) for _, n, b in B.lineas(B.leido(p + ".BAS"))[0]}
    t.update(lineas_)
    return b"\xff" + B.programa("".join("%d %s\n" % (n, t[n]) for n in sorted(t)))


def pon_fichero(o, nombre, b):
    """Mete b en el sitio de ese fichero, sin pasarse de los trozos que ya tiene."""
    d = D.abre()
    n, largo, cad, _ = next(x for x in d.fichas if x[0] == nombre)
    assert len(b) <= len(cad) * D.TROZO, (nombre, len(b), largo)
    q = D.DATOS + (cad[0] - 2) * D.TROZO
    o[q:q + len(b)] = b
    k = (nombre.split(".")[0].ljust(8) + nombre.split(".")[1].ljust(3)).encode()
    for i in range(112):
        p = D.RAIZ_DIR + 32 * i
        if o[p:p + 11] == k:
            o[p + 28:p + 32] = len(b).to_bytes(4, "little")
            return
    raise KeyError(nombre)


def partida(h, m4, nombre=NOMBRE):
    """Un RAN1.DAT, como lo escribe el juego en los pueblos."""
    f = lambda *i: "".join("%d " % h[x] if h[x] < 0 else " %d " % h[x] for x in i)      # noqa: E731
    t = "%s\r\n%s\r\n%s\r\n%s\r\n%s\r\n%s 1  3  %d \r\n" % (nombre, f(*range(1, 10)), f(*range(10, 17)), f(17, 18, 19), f(*range(20, 28)), f(*range(28, 34)), m4)
    return b"".join(B.bytes_de(c) if c > "\x7f" else c.encode() for c in t) + b"\x1a"


class Juego:
    def __init__(self, prog, xy=0, h=None, retoques=None, fm=False, carga3=False, m4=None, ciega=True, nombre=NOMBRE, hasta=None):
        o = bytearray(D.abre().b)
        r = {k: dict(v) for k, v in (retoques or {}).items()}
        h = dict(NUEVA) | (h or {})
        m4 = m4 or next((v for k, v in PLANETA.items() if prog.startswith(k)), 1)
        t = r.setdefault("TITLE", {})
        t[1070] = "PRINT#2,T1;T2;%d;%d" % (m4, xy - 0x10000 if xy > 0x7FFF else xy)
        t[1040] = "PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)"
        r.setdefault("LOAD1", {})[52] = 'BLOAD"HM1.BIN"'                 # en el juego ya la ha cargado el campo del que se viene
        r["LOAD1"][55] = 'RUN"LOAD2.BAS"' if carga3 else 'RUN"%s.BAS"' % prog
        if prog == "KAI-I":                                            # la nave pirata usa lo que SPACE1 ha dejado en la pagina 1
            r["LOAD1"][55] = 'RUN"SPACE1.BAS"'
            r.setdefault("SPACE1", {})[310] = 'RUN"KAI-I.BAS"'
        if carga3:
            r.setdefault("LOAD2", {})[65] = 'RUN"%s.BAS"' % prog
        for p, l in r.items():
            pon_fichero(o, p + ".BAS", cambia(p, l))
        pon_fichero(o, "RAN1.DAT", partida(h, min(m4, 6), nombre))
        self.prog, self.m = prog, M.Maquina(bytes(o), ciega=ciega, fm=fm)
        m = self.m
        m.linea("TITLE.BAS", 310, tope=8000)
        self.pulsa("espacio", 10)
        m.linea("TITLE.BAS", 410, tope=8000)
        self.pulsa("abajo", 10)
        m.linea("TITLE.BAS", 410, tope=4000)
        self.aprieta("espacio", "TITLE.BAS", 630)
        if hasta is not None:
            m.linea(prog + ".BAS", hasta, tope=40000)

    def pulsa(self, t, cuadros=6, luego=6):
        self.m.tecla(t)
        self.m.corre(cuadros)
        self.m.tecla()
        self.m.corre(luego)

    def aprieta(self, t, programa, *lineas, tope=4000):
        self.m.tecla(t)
        n = self.m.linea(programa, *lineas, tope=tope)
        self.m.tecla()
        return n

    def linea(self, *n, tope=30000):
        return self.m.linea(self.prog + ".BAS", *n, tope=tope)

    def menu(self, q, espera, tope=6000):
        """En un menu: baja hasta la opcion q y acepta. espera: la linea en la que el programa mira el mando."""
        for _ in range(q - 1):
            self.linea(espera, tope=tope)
            self.pulsa("abajo", 5, 3)
        self.linea(espera, tope=tope)
        self.pulsa("espacio", 5, 3)

    def sigue(self, *n, cada=50, tope=20000, prog=None, botones=("espacio",)):
        """Como quien va leyendo: aprieta el boton cada poco, hasta que el programa llegue a esa linea."""
        k = 0
        while k * cada < tope:
            try:
                return self.m.linea((prog or self.prog) + ".BAS", *n, tope=cada)
            except RuntimeError:
                self.pulsa(botones[k % len(botones)], 4, 0)
                k += 1
        raise RuntimeError("no llega a %s %s" % (prog or self.prog, n))

    def anda(self, t, veces=1, linea=710):
        """Una casilla cada vez."""
        for _ in range(veces):
            self.linea(linea)
            self.m.tecla(t)
            self.linea(800)
            self.m.tecla()

    def teclea(self, t):
        for c in t:
            self.pulsa(c, 5, 6)
