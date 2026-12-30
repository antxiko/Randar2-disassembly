"""Que hay en cada mapa: cofres, puertas y escaleras, sacado de los programas (las casillas y los contenidos son los de sus IF)."""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

COFRE = {"OTO-F": 44, "SIZ-F": 30, "JIN-F": 21, "NAN-F": 19, "URU-F": 27, "OTO-C": 0, "SIZ-C": 0, "MIK-C": 12, "JIN-C": 12, "URU-C": 31}
URU_FUERA = 0xD871
SUGU = ("Sugunaoru: quita todo el daño", "Sugunaoru: heals all damage")
G = lambda n: ("%s GOLD" % "{:,}".format(n).replace(",", ".") if n > 999 else "%d GOLD" % n, "%d GOLD" % n)      # noqa: E731
DENTRO = {"OTO-F": ({0xD1AE: G(40), 0xD261: SUGU}, G(80)), "SIZ-F": ({0xD7CB: SUGU, 0xD613: G(100)}, G(200)), "JIN-F": ({0xD0F2: SUGU}, G(200)), "NAN-F": ({}, G(40000)),
          "URU-F": ({}, SUGU), "OTO-C": ({0xD33F: G(50), 0xD330: G(50), 0xD5BA: G(100), 0xD880: SUGU, 0xD87A: SUGU}, ("el **Seeker**", "the **Seeker**")),
          "SIZ-C": ({0xD323: G(100), 0xD36D: SUGU}, ("la **Dark Light**", "the **Dark Light**")), "MIK-C": ({}, ("el **Sasanishiki**", "the **Sasanishiki**")),
          "JIN-C": ({}, SUGU), "URU-C": ({}, SUGU)}
SITIOS = {"OTO-F": {0xD344: ("el pueblo", "the town"), 0xD858: ("la cueva", "the cave")},
          "SIZ-F": {0xD562: ("el pueblo", "the town"), 0xD177: ("la cueva", "the cave")},
          "JIN-F": {0xD133: ("el pueblo", "the town"), 0xD8C2: ("la cueva", "the cave")},
          "NAN-F": {0xD88E: ("el pueblo", "the town")},
          "URU-F": {0xD145: ("el edificio, o al espacio", "the building, or out into space"), 0xD65C: ("el profesor Curry: hay que mirar aquí con el Seeker", "Professor Curry: search here with the Seeker")},
          "OTO-C": {0xD3CE: ("la salida", "the way out")}, "SIZ-C": {0xD0CC: ("la salida", "the way out")},
          "MIK-C": {0xD0A4: ("al pueblo", "to the village"), 0xD7B4: ("al espacio", "out into space"), 0xD1BA - 50: ("la barrera del hechizo", "the spell barrier")},
          "JIN-C": {0xD19F: ("la salida", "the way out"), 0xD183: ("la vieja de la licencia", "the old woman with the licence"), 0xD849: ("el teletransporte a Uru", "the teleporter to Uru")},
          "URU-C": {0xD82B: ("el teletransporte a Jin", "the teleporter to Jin"), URU_FUERA: ("la salida a las ruinas", "the way out to the ruins")},
          "ANK-C": {0xD8F8: ("la persiana por la que se entra", "the shutter you come in through"), 0xD14C: ("el profesor Curry, preso", "Professor Curry, a prisoner"), 0xD130: ("Josephine y las demás", "Josephine and the others"),
                    0xD8D0: ("la nave de guerra", "the battleship"), 0xD590: ("el ordenador central", "the central computer"), 0xD8C6: ("la salida, después del ordenador", "the way out, after the computer")}}


def fichero(p):
    a, b = p.split("-")
    return b + "-" + a


def escaleras(p):
    """[(casilla, casilla)] de los IF de subir y bajar, una vez cada pareja."""
    r = []
    t = F.lineas(p)
    for x in t.values():
        m = re.match(r"IF XY=&H(\w+) THEN XY=&H(\w+):GOTO 280", x)
        if m:
            q = tuple(sorted(int(y, 16) for y in m.groups()))
            if q not in r:
                r.append(q)
    if p == "OTO-C":
        r = [(0xD17F, 0xD75F), (0xD16C, 0xD777)]
    return r


def marcas(p):
    """[(rotulo, casilla, (es, en))]: numeros para cofres y puertas, letras para las escaleras."""
    d = F.mapa(fichero(p))
    o = [(a, t) for a, t in SITIOS.get(p, {}).items()]
    if p in COFRE:
        x, otro = DENTRO[p]
        o += [(0xD000 + i, ("cofre: ", "chest: ", x.get(0xD000 + i, otro))) for i in range(2500) if d[i] == COFRE[p]]
        assert set(x) <= {a for a, _ in o}, (p, [hex(a) for a in set(x) - {a for a, _ in o}])
    r = [(str(k + 1), a, t if len(t) == 2 else (t[0] + t[2][0], t[1] + t[2][1])) for k, (a, t) in enumerate(o)]
    for k, (a, b) in enumerate(escaleras(p)):
        r += [(chr(65 + k), q, ("escalera", "stairs")) for q in (a, b)]
    return r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for p in SITIOS:
        print(p, [(r, "%04X" % a, t[0], F.mapa(fichero(p))[a - 0xD000]) for r, a, t in marcas(p)])
