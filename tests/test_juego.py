"""El juego ejecutado (tools/pruebas.py) y los dibujos contra la VRAM. Necesita PIL, numpy, gcc y las ROM de un MSX2 japones: si faltan, falla."""
import os
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def ve(que):
    """Una maquina por proceso."""
    s = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "pruebas.py"), que], capture_output=True, text=True, encoding="utf-8")
    assert s.returncode == 0, s.stderr[-800:]
    return eval(s.stdout[len(que):].strip())


class Secretos(unittest.TestCase):
    def test_el_cofre_de_nantoka_se_llena_otra_vez(self):
        self.assertEqual(ve("cofre_dos_veces()"), [40000, 80000])

    def test_en_tierra_no_se_falla(self):
        f, n, r = ve("tiros('OTO-F', 60)")
        self.assertEqual((f, n, r), (0, 60, [0, 0, 0, 0]))
        f, n, r = ve("tiros('SPACE1', 60)")
        self.assertGreater(f, 5)
        self.assertEqual(r, [30, 20, 10, 0])

    def test_dead_randar_cae_sin_llevar_nada(self):
        self.assertEqual(ve("sin_nada_contra_el_jefe() == 'END.BAS'"), True)


class Fallos(unittest.TestCase):
    def test_el_taller_de_nantoka_deja_dinero_negativo(self):
        self.assertEqual(ve("taller_de_nantoka()"), (-480, 0))

    def test_el_escudo_grande_lleva_el_numero_del_cuadrado(self):
        self.assertEqual(ve("escudo_grande()")[1:], (3, 150))

    def test_el_boton_del_mando_no_corta_la_espera(self):
        self.assertLess(ve("boton_del_mando(False)"), 10)
        self.assertGreater(ve("boton_del_mando(True)"), 150)


class Dibujos(unittest.TestCase):
    def test_la_ventana_es_la_del_mapa(self):
        self.assertEqual(ve("ventanas()"), {p: 0 for p in ("OTO-F", "SIZ-F", "JIN-F", "NAN-F", "URU-F", "OTO-C", "SIZ-C", "MIK-C", "JIN-C", "URU-C", "ANK-C")})

    def test_un_enemigo_de_cada_sitio(self):
        self.assertEqual(ve("dibujos_de_enemigos()"), {p: 0 for p in ("OTO-F", "SIZ-F", "JIN-F", "URU-F", "OTO-C", "SIZ-C", "MIK-C", "JIN-C", "URU-C", "ANK-C")})


if __name__ == "__main__":
    unittest.main()
