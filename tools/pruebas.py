#!/usr/bin/env python3
"""Lo que la web cuenta como secreto o como fallo, comprobado en tools/maquina.c con las partidas de jugador.py. Cada prueba devuelve lo que ha visto."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador as J  # noqa: E402

F = J.FUERTE


def cofre_dos_veces():
    """El cofre de Nantoka: se abre, se entra en el pueblo, se vuelve al campo y se abre otra vez. Solo se cambia la casilla de salida."""
    j = J.Juego("NAN-F", xy=0xD406, h=F | {13: 0}, retoques={"NAN-F": {125: "XY=&HD406", 1080: "GOTO 700"}}, hasta=710)
    r = [abre(j)]
    j.m.fija("XY", 0xD88D - 0x10000)
    j.anda("derecha")
    j.prog = "NAN-T"
    j.menu(5, 435, tope=20000)
    j.linea(650)
    j.m.corre(10)
    j.pulsa("espacio", 5, 3)
    j.prog = "NAN-F"
    j.linea(710)
    return r + [abre(j)]


def abre(j):
    """MIRAR, que es la primera orden del campo; devuelve el dinero."""
    j.linea(710)
    j.aprieta("espacio", j.prog + ".BAS", 420)
    j.linea(420)
    j.m.corre(15)
    j.pulsa("espacio", 5, 2)
    j.linea(1200)
    j.m.corre(10)
    j.pulsa("return", 5, 5)
    j.linea(710)
    return int(j.m.valor("H", 13))


def tiros(p="OTO-F", n=40):
    """Cuantos tiros falla de n quien tiene el rango mas bajo: en el campo y en el espacio."""
    E = {"OTO-F": {700: "GOTO 2190", 2200: "B=1"}, "SPACE1": {310: "GOTO 2190", 2200: "A=1"}}[p]
    j = J.Juego(p, xy=0xD376, h=F | {3: 1, 4: 1, 5: 0, 10: 9999}, retoques={p: E | {2280: "E(1)=0:E(6)=0", 4090: "E(1)=0"}})
    fallos = 0
    for _ in range(n):
        j.linea(2480)
        j.m.corre(3)
        j.pulsa("espacio", 5, 2)
        fallos += j.linea(4010, 4030, tope=9000) == 4010
    return fallos, n, [int(j.m.valor("R", i)) for i in (1, 2, 3, 4)]


def sin_nada_contra_el_jefe():
    """La opcion contra Dead Randar, sin la Sadameja, sin Naoruze y sin el amuleto."""
    j = J.Juego("BATTLE", h=F | {8: 0, 9: 0, 27: 0}, carga3=True)
    j.sigue(2480, tope=30000, cada=60)
    j.m.corre(20)
    j.pulsa("abajo", 5, 10)
    j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 3)
    j.m.linea("END.BAS", 160, tope=20000)
    return j.m.programa()


def boton_del_mando(mando):
    """Las esperas de los pueblos: cuadros que tarda en volver el menu apretando el boton del mando o la barra."""
    j = J.Juego("ALK-T", h=F, hasta=330)
    j.menu(1, 330)
    j.linea(570, tope=9000)
    j.m.corre(3)
    k = j.m.cuadro
    j.m.con_mando = mando
    j.m.tecla("espacio")
    j.linea(610, 700, tope=3000)
    return j.m.cuadro - k


def taller_de_nantoka(dinero=1500, dano=99):
    """Pide 20 GOLD por cada 1 %, pero solo mira si llegan a 10."""
    j = J.Juego("NAN-T", h=F | {13: dinero, 2: dano}, hasta=435)
    j.menu(1, 435)
    j.linea(650, tope=9000)
    j.m.corre(10)
    j.pulsa("espacio", 5, 3)
    j.linea(700, tope=9000)
    j.m.foto(True).save(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work", "nantoka.png"))
    return int(j.m.valor("H", 13)), int(j.m.valor("H", 2))


def escudo_grande():
    """El Large Shield de Otto se apunta con el numero del Square Shield."""
    j = J.Juego("OTO-T", h=F | {13: 9000, 17: 0, 14: 0, 10: 1000}, hasta=435)
    j.menu(1, 435)
    j.linea(1100, tope=9000)
    j.m.corre(10)
    for _ in range(7):
        j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 10)                                          # la segunda hoja
    j.linea(1100)
    j.m.corre(20)
    for _ in range(4):
        j.pulsa("abajo", 5, 10)
    j.pulsa("espacio", 5, 3)
    j.linea(650, tope=9000)
    j.m.corre(10)
    j.pulsa("espacio", 5, 3)
    j.linea(1330, tope=9000)
    return j.m.valor("A$"), int(j.m.valor("H", 17)), int(j.m.valor("H", 14))


def ventanas():
    """La ventana del juego (VRAM, pagina 0) contra lo montado con el mapa y las casillas del disco: puntos distintos en cada sitio."""
    import formatos as D
    import mapas as MP
    from escenas import SITIO
    r = {}
    for p in SITIO:
        t = {700: "GOTO 700"}
        if p == "ANK-C":
            t = {5600: "TJ=1:XY=&HD5C2:GOTO 5610"}
        j = J.Juego(p, xy=SITIO[p], h=F, retoques={p: t}, carga3=p == "ANK-C", hasta=710 if p == "ANK-C" else 700)
        j.m.corre(10)
        f = MP.fichero(p)
        m, (d, _) = bytearray(D.mapa(f)), D.dibujo(D.MAPAS[f])
        if p == "ANK-C":
            m[0x80E] = 27                                              # la persiana abierta: el dibujo 23 con el centro en negro (lineas 57, 58 y 86)
            d = bytearray(d.ljust(48 * 128, bytes(1)))
            for y in range(16):
                f = [x for c in d[(16 + y) * 128 + 56:(16 + y) * 128 + 64] for x in (c >> 4, c & 15)]
                if 2 <= y <= 12:
                    f[2:13] = [0] * 11
                d[(16 + y) * 128 + 88:(16 + y) * 128 + 96] = bytes(f[2 * k] << 4 | f[2 * k + 1] for k in range(8))
        i = (int(j.m.valor("XY")) & 0xFFFF) - 0xD000
        mal = 0
        for a in range(7):
            for b in range(7):
                k = m[i + (a - 3) * 50 + b - 3]
                q = j.m.puntos(16 + b * 16, 24 + a * 16, 16, 16)
                for y in range(16):
                    z = (k // 16 * 16 + y) * 128 + k % 16 * 8
                    w = bytes(x for c in d[z:z + 8] for x in (c >> 4, c & 15))
                    mal += sum(1 for u, v in zip(q[y * 16:y * 16 + 16], w) if u != v)
        r[p] = mal
        del j
    return r


def dibujos_de_enemigos():
    """El primer enemigo de cada sitio, en la VRAM, contra lo que sale de descomprimir sus ficheros."""
    import re
    import formatos as D
    from escenas import pelea
    r = {}
    for p in ("OTO-F", "SIZ-F", "JIN-F", "URU-F", "OTO-C", "SIZ-C", "MIK-C", "JIN-C", "URU-C", "ANK-C"):
        j = pelea(p, 0)
        t = D.lineas(p)
        for n in (2331, 2340):
            m = re.match(r"COPY\((B\*64|\d+),(\d+)\)-\((?:B\*64\+)?(\d+),(\d+)\),1 TO \((\d+),(\w+)\),0", t.get(n, ""))
            if m:
                break
        x0, y0, x1, y1, x, y = (0 if v.startswith("B") else 40 if v == "V" else int(v) for v in m.groups())
        q = D.Paginas(p, 64).coge(x0, y0, x1, y1, 1)
        alto = y1 - y0 + 1
        # el menu de la pelea tapa los primeros renglones por la derecha: se compara de ahi para abajo
        s = max(0, 64 - y)
        an = x1 - x0 + 1
        a, b = j.m.puntos(x, y + s, an, alto - s), q[s * an:]
        r[p] = sum(1 for u, v in zip(a, b) if u != v)
    return r


if __name__ == "__main__":
    for n in sys.argv[1:]:
        print(n, eval(n))
