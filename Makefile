# Randar II (Compile, 1989) para MSX2 - desensamblado
#
# Un disco de 720 KB con ficheros de MSX-DOS. El juego son veintiocho programas en BASIC, tres motores de musica en codigo maquina
# (BRN2-1, BRN2-2 y BRN2-3.OBJ), tres rutinas sueltas (HM1, DN1 y DEL.BIN), un juego de letras (ASCII.BIN), once mapas (*.MAP) y los dibujos
# (*.COM, comprimidos, y *.BG).
#
# El orden: sacar los trozos del disco -> trazar el codigo maquina -> generar los listados -> ensamblarlos, volver a montar el disco y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# El disco no se distribuye: hace falta en la raiz como randar2.dsk, y `make comprueba` verifica su sha256.

SHA     = cc0b6cb09aa3391b9595a6eea346c21e65ad6fbc4313327a75d9b9c13ad89691
SRC     = src
WORK    = work
W       = $(WORK)
PARTES  = $(W)/partes
MONTA   = $(W)/monta
MODULOS = arranque ventana anda anda_oscuro letras instala2 musica2 instala1 musica1 instala3 musica3 mapa_f_siz mapa_f_oto mapa_f_jin mapa_f_nan mapa_f_uru mapa_c_siz mapa_c_oto mapa_c_mik mapa_c_jin mapa_c_uru mapa_c_ank
CODIGO  = arranque ventana anda anda_oscuro instala1 musica1 instala2 musica2 instala3 musica3
BASICO  = autoexec title load1 alk_t oto_t siz_t mik_t jin_t nan_t siz_f oto_f jin_f nan_f uru_f siz_c oto_c mik_c jin_c uru_c ank_c space1 kai_i space2 space3 load2 battle over end
export W WORK

all: listado verify sanity

randar2.dsk:
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es el disco de Randar II (1989) para MSX2, de 737280 bytes."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: randar2.dsk
	@echo "$(SHA)  randar2.dsk" | sha256sum -c -

partes: comprueba
	@python3 tools/monta.py extrae

trace: partes
	@for m in $(MODULOS); do \
	  python3 tools/z80trace.py $(PARTES)/$$m.bin `python3 tools/monta.py org $$m` $(SRC)/$$m.entries $(W)/$$m $(SRC)/$$m.nocode > $(W)/$$m.traza.txt || exit 1; \
	done
	@echo "trazados: $(MODULOS)"

listado: trace
	@for m in $(MODULOS); do \
	  python3 tools/mkasm.py $(PARTES)/$$m.bin `python3 tools/monta.py org $$m` $(W)/$$m.trace.json $(SRC)/$$m.notes tools/msx.sym $(SRC)/$$m.asm \
	        "`python3 tools/monta.py titulo $$m`" || exit 1; \
	done
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: cada listado da sus bytes, y con ellos sale el disco entero.
verify: partes
	@mkdir -p $(MONTA)
	@set -e; for m in $(MODULOS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(PARTES)/$$m.bin $$m; done
	@set -e; for n in $(BASICO); do sh tools/verify_build.sh $(SRC)/$${n}_bas.asm $(PARTES)/$${n}_bas.bin $$n.bas; done
	@echo "== el disco, montado con lo reensamblado =="
	@python3 tools/monta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que quede algo sin explicar.
sanity: trace
	@set -e; for m in $(MODULOS); do \
	  python3 tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	  python3 tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	  python3 tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	done
	@echo "OK: ningun dato sale como codigo, ninguna entrada cae en datos y ninguna nota esta fuera de sitio"
	@python3 tools/presupuesto.py
	@python3 tools/programa.py comprueba
	@python3 tools/textos.py comprueba

densidad:
	@for m in $(CODIGO); do echo "-- $$m"; python3 tools/densidad.py $(SRC)/$$m.asm; done

PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
test:
	@python3 -m unittest tests.test_listado tests.test_web
	@$(PYIMG) -m unittest tests.test_juego

.PHONY: all comprueba partes trace listado verify sanity densidad test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar el disco: PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 japones (variable MSX2_ROMS)
# ---------------------------------------------------------------------------
imagenes:
	$(PYIMG) tools/imagenes.py $(W)/web/img

gif:
	$(PYIMG) tools/escenas.py $(W)/web/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(W)/web/audio

.PHONY: imagenes gif sonidos

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	$(JEKYLL) build -s docs -d $(W)/_site
	python3 tools/check_enlaces.py $(W)/_site

.PHONY: web
