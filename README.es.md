# Randar II - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Randar II** (Compile, 1989) para MSX, un disquete con 10.587 líneas de BASIC y 70.280 bytes de código máquina, música, letras y mapas.

- **100 %** del binario explicado: 17.977 bytes de código y 52.303 de datos con nombre; ni un byte sin asignar.
- **44,5 %** de las instrucciones comentadas, 1.208 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las **10.587 líneas de BASIC** de los veintiocho programas del disquete, explicadas por trozos en `src/`.
- La guía para acabarlo, sacada del programa: [LA GUÍA](docs/es/LA-GUIA.md). Los once mapas enteros, con todos los cofres: [LOS MAPAS](docs/es/LOS-MAPAS.md).
- Los sesenta enemigos, en movimiento y con sus números: [LOS ENEMIGOS](docs/es/LOS-ENEMIGOS.md). Los 403 textos, en japonés y traducidos: [LOS TEXTOS](docs/es/LOS-TEXTOS.md).
- Un cofre de 40.000 GOLD que se vuelve a llenar, un taller que cobra lo que no tienes y una música que nadie toca: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer el disquete o de ejecutarlo en un MSX2 emulado por nosotros.

La web: <https://antxiko.github.io/Randar2-disassembly/es/>
(en inglés: <https://antxiko.github.io/Randar2-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `randar2.dsk` (sha1 `bb608364...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
