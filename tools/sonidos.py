#!/usr/bin/env python3
"""Las musicas y los ruidos de los tres motores (BRN2-1, 2 y 3.OBJ), tocados por el propio motor del juego: se arranca el disco hasta que ese motor
esta instalado y se le pide el sonido con su rutina (0x537D, la de _SOUT). Lo que la interrupcion escribe en los chips lo convierte tools/fmsynth.c.
Sin FM-PAC suena el PSG solo; con el, el YM2413.

Uso: sonidos.py <carpeta> [motor psg|fm]
"""
import ctypes as ct
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import jugador as J  # noqa: E402
import maquina as M  # noqa: E402

SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (1.43, 0.90), True: (0.75, 0.90)}                   # PSG solo; PSG y FM juntos
MUSICAS = {2: [1], 1: [2, 4, 6, 7, 8, 10, 11, 12, 14], 3: [3, 5, 9, 13, 14]}
RUIDOS = {2: [], 1: range(0x20, 0x2F), 3: []}
NOMBRES = {(2, 1): "titulo", (1, 2): "al_morir", (1, 4): "peleas", (1, 6): "espacio", (1, 7): "otro_universo", (1, 8): "campos", (1, 10): "pueblos", (1, 11): "cuevas", (1, 12): "colgante",
           (1, 14): "tristeza", (3, 3): "creditos", (3, 5): "dead_randar", (3, 9): "planeta_oscuro", (3, 13): "sin_usar", (3, 14): "despedida"}
SITIO = {1: ("OTO-T", False), 3: ("ANK-C", True)}
FICHAS, LARGO, VOCES = 0x7D60, 0x28, 12
STUB = 0xF55E                                                          # el tampon de linea del BASIC, que aqui no se usa


def prepara(motor, fm):
    if motor == 2:
        m = M.Maquina(D.abre().b, fm=fm)
        m.linea("TITLE.BAS", 310, tope=8000)
    else:
        p, tercero = SITIO[motor]
        m = J.Juego(p, carga3=tercero, fm=fm, hasta=435 if motor == 1 else 710, retoques={"ANK-C": {5600: "TJ=1:XY=&HD840:GOTO 5610"}} if motor == 3 else None).m
    m._a8.value = 0xFC                                                 # la memoria del motor a la vista en 0x4000
    m._ff.value &= ~0x0C
    assert (m.lee(0x7D5D) != 0) == fm, hex(m.lee(0x7D5D))
    return m


def pide(m, n):
    """Calla y pide el sonido n desde un trozo de codigo que luego se queda dando vueltas."""
    m.pon(STUB, 0xF3, 0xCD, 0x48, 0x53, 0x3E, n, 0xCD, 0x7D, 0x53, 0xFB, 0x18, 0xFE)
    m.z.pc, m.z.sp, m.z.iff, m.z.halt = STUB, 0xC000, 0, 0


def estado(m):
    f = m.lee(FICHAS, LARGO * VOCES)
    return bytes(f[LARGO * i + k] if f[LARGO * i] else 0 for i in range(VOCES) for k in (0, 7, 8, 13, 14, 16, 17, 19, 4))


def toca(m, base, n, tope):
    """[(ciclo, registro, valor)], cuadros, y donde vuelve. La que da vueltas se corta al repetirse el estado entero de las voces."""
    m.repon(base)
    m.sonidos()
    ini = m.reloj
    pide(m, n)
    ev, k, visto, vuelta, ant = [], 0, {}, None, None
    voz, dada = [{} for _ in range(VOCES)], {}                          # y por si no se repite entera: cuando ha dado una vuelta cada voz
    while k < tope:
        m.corre(1)
        k += 1
        ev += m.sonidos()
        e = estado(m)
        if k > 2 and not any(e[9 * i] for i in range(VOCES)):
            break
        for i in range(VOCES):
            q = e[9 * i:9 * i + 9]
            if n < 0x20 and i not in dada and any(q) and (ant is None or q != ant[9 * i:9 * i + 9]):
                if q in voz[i]:
                    dada[i] = k
                voz[i][q] = k
        if n < 0x20 and e != ant:
            if e in visto:
                vuelta = visto[e]
                break
            visto[e] = k
            ant = e
    todas = [i for i in range(VOCES) if voz[i]]
    if n < 0x20 and vuelta is None and k >= tope and todas and all(i in dada for i in todas):
        k = max(dada.values())
        ev = [x for x in ev if (x[0] - ini) & 0xFFFFFFFF < k * M.CUADRO]
    return [(max(((c - ini) & 0xFFFFFFFF) if c >= ini & 0xFFFFFFFF else 0, 0), r, v) for c, r, v in ev], k, vuelta


def sintetiza(ev, cuadros, fm):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([M.GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(M.GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * M.CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16).astype(float)


def mp3(x, ruta):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(96), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def main(carpeta, motor, fm):
    os.makedirs(carpeta, exist_ok=True)
    m = prepara(motor, fm)
    base = m.guarda()
    for n in (*MUSICAS[motor], *RUIDOS[motor]):
        mus = n < 0x20
        # la del Planeta Oscuro, con FM, tiene una voz que no llega a repetirse: se corta donde da la vuelta la del PSG
        ev, k, vuelta = toca(m, base, n, 3254 if (motor, n, fm) == (3, 9, True) else 60 * 240 if mus else 60 * 8)
        notas = sum(1 for _, r, v in ev if 0x120 <= r < 0x129 and v & 16), sum(1 for _, r, v in ev if r in (8, 9, 10) and v)
        if fm and not mus and not notas[0]:
            print("ruido %02X no usa el FM" % n, flush=True)
            continue
        nom = ("musica_%d_%02x_%s" % (motor, n, NOMBRES[motor, n]) if mus else "ruido_%02x" % n) + ("_fm.mp3" if fm else "_psg.mp3")
        b, pico = mp3(sintetiza(ev, k + 30, fm), os.path.join(carpeta, nom))
        print("%-34s %5.1f s, %s, notas FM y volumenes PSG %s, pico %d, %d bytes" % (nom, k / 59.92, "vuelve al cuadro %d" % vuelta if vuelta else "cortada" if k >= 60 * 240 else "se acaba" if not mus or k < 600 else "una vuelta de la voz mas larga", notas, pico, b), flush=True)


if __name__ == "__main__":
    if len(sys.argv) > 3:
        main(sys.argv[1], int(sys.argv[2]), sys.argv[3] == "fm")
    else:
        for q in ("psg", "fm"):                                        # una maquina por proceso
            for n in (2, 1, 3):
                subprocess.check_call([sys.executable, os.path.abspath(__file__), sys.argv[1], str(n), q])
