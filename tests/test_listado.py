"""Lo que se comprueba sin PIL ni numpy: el disco, los listados, las notas y lo que la web dice de los datos."""
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import enemigos as E  # noqa: E402
import flujo  # noqa: E402
import formatos as F  # noqa: E402
import mapas as MP  # noqa: E402
import monta as M  # noqa: E402
import programa as P  # noqa: E402
import textos as T  # noqa: E402


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class ElDisco(unittest.TestCase):
    def setUp(self):
        self.d = D.abre()

    def test_los_ficheros_van_seguidos(self):
        for n, largo, cad, _ in self.d.fichas:
            self.assertEqual(cad, list(range(cad[0], cad[0] + len(cad))), n)

    def test_es_el_original_y_no_la_version_retocada(self):
        n = {x[0] for x in self.d.fichas}
        self.assertFalse(n & {"READ.ME", "RAN2.COM", "AUTOEXEC.BA1"})
        self.assertEqual(self.d.b.upper().count(b"PHILIPS"), 0)
        self.assertEqual(sum('OPEN "MEM:' in F.lineas(p[:-4]).get(k, "") for p in B.PROGRAMAS for k in F.lineas(p[:-4])) > 40, True)
        self.assertFalse(any('"A:' in t for p in B.PROGRAMAS for t in F.lineas(p[:-4]).values()))

    def test_lo_libre_esta_sin_usar(self):
        self.assertTrue(all(set(b) == {0x40} for _, b in self.d.libres()))

    def test_las_dos_fat_son_iguales(self):
        self.assertEqual(self.d.b[0x200:0x800], self.d.b[0x800:0xE00])


class Basic(unittest.TestCase):
    def test_el_texto_vuelve_a_dar_los_bytes(self):
        n = 0
        for p, f in P.FICHERO.items():
            t = lee("src", f + ".bas")
            self.assertEqual(B.programa(t), B.leido(p), p)
            n += t.count("\n")
        self.assertEqual((len(P.FICHERO), n), (28, 10587))

    def test_cada_linea_y_cada_variable_explicada(self):
        for p in B.PROGRAMAS:
            for _, n, _ in P.lineas(p):
                self.assertTrue(P.explica(p, n), (p, n))
            for v in P.usadas(p):
                self.assertTrue(P.variable(p, v), (p, v))

    def test_solo_tres_saltos_a_lineas_que_no_existen(self):
        malos = set()
        for p in B.PROGRAMAS:
            ls = P.lineas(p)
            ns = {n for _, n, _ in ls}
            malos |= {(p, n, q) for _, n, b in ls for _, q in flujo.destinos(b) if q and q not in ns}
        self.assertEqual(malos, flujo.COLGADOS)

    def test_en_tierra_nadie_escribe_los_fallos_de_cada_rango(self):
        for p in E.SITIOS:
            hay = any(re.search(r"\bR\(1\)=", t) for t in F.lineas(p).values())
            self.assertEqual(hay, p.startswith("SPACE"), p)

    def test_strig_mal_escrito_en_los_seis_pueblos(self):
        self.assertEqual({p for p in B.PROGRAMAS if any("STIRG" in t for t in F.lineas(p[:-4]).values())}, {x + "-T.BAS" for x in ("ALK", "OTO", "SIZ", "MIK", "JIN", "NAN")})

    def test_el_taller_de_nantoka_mira_la_mitad(self):
        t = F.lineas("NAN-T")
        self.assertIn("H(13)<H(2)*10", t[1600])
        self.assertIn("H(13)=H(13)-H(2)*20", t[1605])

    def test_los_doce_del_final(self):
        t = [F.lineas("END")[n] for n in range(2800, 3100, 10)]
        self.assertEqual(sum(bool(re.search(r'"     \w', x)) for x in t), 12)


class Datos(unittest.TestCase):
    def test_los_enemigos(self):
        self.assertEqual(sum(len(E.lee(p, F.lineas(p).items())) for p in E.SITIOS), 59)

    def test_los_dibujos_se_descomprimen(self):
        n = [f for f, *_ in D.abre().fichas if f.endswith(".COM")]
        self.assertEqual(len(n), 44)
        for f in n:
            d, sobra = F.dibujo(f)
            self.assertEqual(len(d) % 128, 0, f)
            self.assertLess(sobra, 128, f)

    def test_cada_puerta_del_mapa_esta_en_su_programa(self):
        n = 0
        for p in MP.SITIOS:
            t = " ".join(F.lineas(p).values()) + " " + " ".join(F.lineas("URU-F").values())
            for r, a, _ in MP.marcas(p):
                n += 1
                if a in MP.SITIOS[p] and a not in (0xD1BA - 50, MP.URU_FUERA):
                    self.assertIn("XY=&H%04X" % a, t, (p, r))
        self.assertGreater(n, 80)

    def test_todos_los_textos_traducidos(self):
        t = {x[2] for x in T.textos()}
        self.assertEqual(t, set(T.traducciones()))
        self.assertEqual(len(t), 403)

    def test_la_musica_que_nadie_pide(self):
        n = set()
        for p in B.PROGRAMAS:
            for t in F.lineas(p[:-4]).values():
                if not t.startswith("'"):
                    n |= {int(x.replace("&H", ""), 16) for x in re.findall(r"_SOUT\((&?H?[0-9A-F]+)", t)}
        self.assertEqual(sorted(x for x in range(1, 0x2F) if x not in n and (x < 0x0F or x > 0x1F)), [0x0D, 0x2A])


class Codigo(unittest.TestCase):
    def test_minimo_cuarenta_por_ciento_y_ninguna_floja(self):
        for m in M.CODIGO:
            s = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True).stdout
            self.assertGreaterEqual(float(re.search(r"([\d.]+) %\s*$", s)[1]), 40, m)
            self.assertIn(" 0 rutinas por debajo", s, m)

    def test_la_partida_guardada_es_una_sin_empezar(self):
        x = D.lee("RAN1.DAT").split(b"\r\n")
        self.assertEqual(B.junta(B.letras(x[0]).strip()), "ランダー")
        self.assertEqual([int(v) for v in x[1].split()], [1, 0, 1, 180, 0, 0, 0, 0, 0])


if __name__ == "__main__":
    unittest.main()
