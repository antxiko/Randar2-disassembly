"""Las escenas de la historia para tools/escenas.py. Cada una devuelve su camara."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402
import disco as D  # noqa: E402
from escenas import Camara, pelea  # noqa: E402

F = J.FUERTE
SOLO = {1080: "GOTO 700"}                                              # sin enemigos por el camino


def titulo():
    m = M.Maquina(D.abre().b)
    m.linea("TITLE.BAS", 240, tope=8000)
    c = Camara(m)
    m.linea("TITLE.BAS", 310, tope=8000)
    m.corre(60)
    return c


def nombre():
    """Letras latinas en vez de kana."""
    m = M.Maquina(D.abre().b)
    m.linea("TITLE.BAS", 310, tope=8000)
    p = lambda t, a=6, b=10: (m.tecla(t), m.corre(a), m.tecla(), m.corre(b))      # noqa: E731
    p("espacio")
    m.linea("TITLE.BAS", 410, tope=4000)
    p("espacio")
    m.linea("TITLE.BAS", 550, tope=4000)
    c = Camara(m)
    m.corre(40)
    m.pon(0xFCAC, 0)
    p("r")
    m.linea("TITLE.BAS", 550, tope=4000)
    m.corre(40)
    return c


def tienda():
    j = J.Juego("OTO-T", h={13: 9000, 3: 2}, hasta=435)
    c = Camara(j.m)
    j.m.corre(30)
    j.pulsa("espacio")
    j.linea(1100)
    j.m.corre(40)
    j.pulsa("abajo", 5, 10)
    j.pulsa("abajo", 5, 10)
    j.pulsa("espacio")
    j.sigue(1540, 1460, 1470, tope=3000)
    j.m.corre(60)
    return c


def bar():
    j = J.Juego("SIZ-T", h=F | {23: 0, 20: 0}, hasta=435)
    c = Camara(j.m)
    j.menu(4, 435)
    j.linea(2660)
    j.m.corre(40)
    j.pulsa("abajo", 5, 10)
    j.pulsa("abajo", 5, 10)
    j.pulsa("abajo", 5, 10)
    j.m.corre(10)
    j.pulsa("espacio")
    j.linea(800, 810)
    j.m.corre(90)
    return c


def castillo():
    j = J.Juego("SIZ-T", h=F | {23: 0, 24: 0}, retoques={"SIZ-T": {410: "GOTO 2100"}}, hasta=2101)
    c = Camara(j.m, tope=60)
    j.sigue(2350, tope=9000, cada=120)
    j.m.corre(100)
    return c


def guardias():
    j = J.Juego("SIZ-T", h=F | {23: 0, 20: 0}, retoques={"SIZ-T": {410: "GOTO 2100"}}, hasta=2101)
    c = Camara(j.m, tope=60)
    j.linea(700)
    j.m.corre(100)
    return c


def campo():
    j = J.Juego("OTO-F", xy=0xD376, h=F, retoques={"OTO-F": SOLO}, hasta=710)
    c = Camara(j.m, tope=30)
    j.anda("abajo"), j.anda("derecha", 4), j.anda("abajo", 2), j.anda("izquierda", 3)
    j.linea(710)
    return c


def dark_light():
    """La cueva de Shizukani a oscuras, y el cofre con la luz."""
    j = J.Juego("SIZ-C", xy=0xD4DC - 1, h=F | {21: 0}, retoques={"SIZ-C": SOLO | {125: "XY=&HD4DB"}}, hasta=710)
    c = Camara(j.m)
    j.m.corre(40)
    j.anda("derecha")
    cofre(j)
    j.linea(710)
    j.anda("izquierda", 2)
    j.linea(710)
    return c


def cofre(j):
    """El menu, y la primera orden: mirar."""
    j.m.tecla("espacio")
    j.linea(420)
    j.m.tecla()
    j.linea(420)
    j.m.corre(20)
    j.pulsa("espacio", 5, 2)
    j.linea(1200)
    j.m.corre(60)
    j.pulsa("return", 5, 2)


def salto():
    j = J.Juego("SPACE1", h=F | {1: 1, 31: 0}, m4=1, hasta=1360)
    c = Camara(j.m, tope=40)
    j.pulsa("derecha", 5, 20)
    j.linea(1360)
    j.pulsa("espacio", 5, 5)
    j.linea(420)
    j.m.corre(30)
    j.pulsa("espacio", 5, 5)
    j.linea(420, 2360, tope=9000)
    return c


def senal():
    """La senial rara y la nave pirata: tres combates y el capitan. Los enemigos, a un golpe."""
    j = J.Juego("KAI-I", h=F | {20: 0, 31: 1}, retoques={"KAI-I": {4040: "D2=99", 320: "TJ=4:GOTO 900", 1270: "PUTSPRITE 1,(0,215):GOTO 5700"}}, hasta=5700)
    c = Camara(j.m, tope=60)
    j.sigue(5960, tope=20000, cada=110)
    return c


def naufrago():
    j = J.Juego("SPACE2", h=F | {28: 0}, retoques={"SPACE2": {310: "M(9)=5:GOTO 5800"}}, hasta=5800)
    c = Camara(j.m, tope=60)
    j.linea(6010, tope=9000)
    return c


def mirin(estado, linea_=700, **k):
    j = J.Juego("OTO-T", h=F | {28: 1} | k["h"], retoques={"OTO-T": {406: "GOTO 2000"}}, hasta=2005)
    c = Camara(j.m, tope=60)
    j.sigue(*estado, tope=9000, cada=120)
    j.m.corre(100)
    return c


def mirin_pide():
    return mirin((2060,), h={24: 0})


def mirin_muere():
    return mirin((2990,), h={24: 1, 29: 5})


def barrera():
    j = J.Juego("MIK-C", xy=0xD1BA + 50, h=F | {24: 0}, retoques={"MIK-C": {700: "IF H(24)=0 THEN 1600"}}, hasta=1600)
    c = Camara(j.m, tope=60)
    j.linea(1670)
    j.m.corre(20)
    j.teclea("babibabi")
    j.pulsa("return")
    j.sigue(1190, tope=4000, cada=200)
    return c


def barrera_mal():
    j = J.Juego("MIK-C", xy=0xD1BA + 50, h=F | {24: 0}, retoques={"MIK-C": {700: "IF H(24)=0 THEN 1600"}}, hasta=1600)
    c = Camara(j.m, tope=60)
    j.linea(1670)
    j.m.corre(20)
    j.teclea("abre")
    j.pulsa("return")
    j.linea(1190)
    j.m.corre(60)
    return c


def licencia():
    j = J.Juego("JIN-C", xy=0xD183, h=F | {25: 0}, retoques={"JIN-C": {700: "IF H(25)=0 THEN 1600"}}, hasta=1600)
    c = Camara(j.m, tope=60)
    j.linea(560)
    j.m.corre(40)
    j.pulsa("espacio")
    j.linea(2480)
    return c


def teletransporte():
    j = J.Juego("JIN-C", xy=0xD849, h=F, retoques={"JIN-C": {700: "GOTO 5200"}}, hasta=5200)
    c = Camara(j.m, tope=60)
    j.linea(5300)
    return c


def curry(jt=0, dinero=99000):
    j = J.Juego("URU-F", xy=0xD65C, h=F | {13: dinero}, retoques={"URU-F": {700: "JT=%d:GOTO 1400" % jt}}, hasta=1400)
    return j


def curry_si():
    j = curry()
    c = Camara(j.m, tope=60)
    j.linea(560)
    j.m.corre(40)
    j.pulsa("espacio")
    j.linea(1850, tope=9000)
    j.m.corre(60)
    return c


def curry_no():
    """La cuarta vez que se le dice que no, y volver."""
    j = curry(3)
    c = Camara(j.m, tope=60)
    j.linea(560)
    j.m.corre(40)
    j.pulsa("abajo", 5, 10)
    j.pulsa("espacio")
    j.linea(1850, tope=9000)
    j.m.corre(60)
    return c


def ankoku(xy, **k):
    j = J.Juego("ANK-C", xy=xy, h=F | {26: 1, 16: 8} | k.get("h", {}), retoques={"ANK-C": k["r"]}, carga3=True, hasta=k["hasta"])
    return j


def sadameja():
    j = ankoku(0xD14C, r={5600: "TJ=1:XY=&HD14C:GOTO 5610", 700: "IF H(8)<>10 THEN 9015"}, hasta=9015)
    c = Camara(j.m, tope=60)
    j.sigue(700, tope=30000, cada=100)
    return c


def josephine():
    j = ankoku(0xD130, r={5600: "TJ=1:XY=&HD130:GOTO 5610", 700: "IF JT=0 THEN 9400"}, hasta=9400)
    c = Camara(j.m, tope=60)
    j.sigue(9460, 1190, tope=20000, cada=100)
    return c


def despedida():
    j = ankoku(0xD8D0, r={5600: "TJ=1:XY=&HD8D0:GOTO 5610", 700: "IF JT=0 THEN JT=1:GOTO 1600"}, hasta=1650)
    c = Camara(j.m, tope=60)
    j.sigue(10145, tope=30000, cada=100)
    return c


def cuenta_atras():
    j = ankoku(0xD590, r={5600: "TJ=1:XY=&HD590:GOTO 5610", 700: "IF TJ=1 THEN JT=2:GOTO 10150"}, hasta=10150)
    c = Camara(j.m, tope=60)
    j.sigue(710, tope=9000, cada=150)
    j.m.corre(240)
    return c


def dead_randar():
    j = J.Juego("BATTLE", h=F | {8: 10, 9: 1, 27: 1}, carga3=True, hasta=900)
    c = Camara(j.m, tope=60)
    j.sigue(2480, tope=9000, cada=120)
    j.m.corre(20)
    j.pulsa("espacio", 5, 3)
    j.linea(2430, tope=20000)
    return c


def la_luz(h=None):
    """La opcion, contra Dead Randar."""
    j = J.Juego("BATTLE", h=F | {8: 10, 9: 1, 27: 1} | (h or {}), carga3=True)
    j.sigue(2480, tope=30000, cada=60)
    c = Camara(j.m, tope=60)
    j.m.corre(20)
    j.pulsa("abajo", 5, 10)
    j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 3)
    j.linea(4550, tope=9000)
    return c


def huir_del_jefe():
    j = J.Juego("BATTLE", h=F | {8: 10, 9: 1, 27: 1}, carga3=True)
    j.sigue(2480, tope=30000, cada=60)
    c = Camara(j.m, tope=60)
    for _ in range(3):
        j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 3)
    j.linea(2430, tope=9000)
    return c


def final():
    j = J.Juego("END", h=F, carga3=True)
    j.m.linea("END.BAS", 160, tope=30000)
    c = Camara(j.m, tope=100)
    j.linea(1790, 1800, tope=60000)
    return c


def creditos():
    j = J.Juego("END", h=F, carga3=True)
    j.linea(1800, tope=90000)
    c = Camara(j.m, tope=60)
    j.linea(2310, tope=90000)
    j.m.corre(40)
    return c


def muerte():
    j = pelea("SPACE1", 0, h={10: 1, 2: 99, 14: 0, 12: 0})
    c = Camara(j.m, tope=60)
    j.pulsa("espacio", 5, 3)
    j.m.linea("OVER.BAS", 780, tope=20000)
    j.m.corre(60)
    return c


def pirata():
    j = pelea("KAI-I", 0)
    c = Camara(j.m, tope=60)
    for _ in range(3):
        j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 3)
    j.linea(2430)
    return c


def taller_nantoka():
    """1.500 GOLD y 99 % de danio: la reparacion cuesta 1.980 y la hace igual."""
    j = J.Juego("NAN-T", h=F | {13: 1500, 2: 99}, hasta=435)
    c = Camara(j.m, tope=60)
    j.menu(1, 435)
    j.linea(650, tope=9000)
    j.m.corre(40)
    j.pulsa("espacio", 5, 3)
    j.linea(700, tope=9000)
    j.m.corre(60)
    return c


def nantoka_sos():
    j = J.Juego("SPACE3", h=F | {26: 0, 3: 4}, retoques={"SPACE3": {310: "M4=1:GOTO 5800"}}, hasta=5800)
    c = Camara(j.m, tope=60)
    j.linea(6020, tope=9000)
    return c


TODAS = "taller_nantoka nantoka_sos dark_light titulo nombre tienda bar castillo guardias campo salto senal naufrago mirin_pide mirin_muere barrera barrera_mal licencia teletransporte curry_si curry_no sadameja josephine despedida cuenta_atras dead_randar la_luz huir_del_jefe final creditos muerte pirata".split()
