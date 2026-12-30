# Por dentro

## Rehacer el disquete

El disquete no se distribuye. Con el tuyo en la raíz como `randar2.dsk` (737.280 bytes, sha1 `bb6083643277d38c76eda5744cb93e3779306b14`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete montado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El volcado trae una partida guardada sin empezar, con el nombre ランダー, Randar.

## Veintiocho programas

El juego no cabe a la vez en la memoria. Hay un programa por pueblo, por campo, por cueva y por tramo del espacio, y cada uno borra al anterior.

La partida viaja por un **disco en memoria**: los MSX2 pueden usar un trozo de su RAM como si fuera un disquete (`MEM:`). Antes de cargar el siguiente, cada programa escribe allí el nombre y 33 números; el siguiente los lee al empezar. Una partida guardada es ese mismo texto en el disquete.

## Las órdenes nuevas

El motor de sonido añade siete órdenes al BASIC. Cuatro son del sonido. Las otras tres:

| | |
|---|---|
| `_FONTRN`, `_FONSET` | ponen el juego de letras del disquete |
| `_BIRON` | descomprime un dibujo |

Los 44 dibujos vienen comprimidos: un número y, detrás, un color repetido tantas veces o tantos bytes tal cual. `orden_biron` 0x4360 los lee y los escribe **en la propia memoria de vídeo**, de una página a otra, sin que el BASIC toque un punto.

## Andar

El héroe no se mueve: se corre el mapa. `anda` 0xCA20 pinta en una página escondida la fila o la columna que asoma, junto a una copia de la ventana, y trae el conjunto corrido unos puntos. De cuántos en cuántos depende del motor que lleves.

A oscuras se carga la misma rutina con otros números: tres casillas por tres en vez de siete por siete.

## Las cifras

Del código máquina, la música, las letras y los mapas:

| | |
|---|---|
| bytes | 70.280 |
| de ellos, código | 17.977 |
| y datos, con nombre | 52.303 |
| bytes sin identificar | 0 |
| instrucciones | 9.416 |
| instrucciones comentadas | 4.189 (44,5 %) |
| rutinas y etiquetas | 1.208 |

El motor va tres veces, con dos números distintos entre copia y copia, así que esas cifras lo cuentan tres veces. Esta es la cuenta de una de cada:

| Listado | Instrucciones | A mano | Copiados | Automáticos | Comentado |
|---|---|---|---|---|---|
| `arranque.asm`, el sector de arranque | 37 | 0 | 27 | 2 | 78,4 % |
| `ventana.asm`, borrar la ventana | 42 | 15 | 0 | 20 | 83,3 % |
| `anda.asm`, andar por el mapa | 348 | 96 | 0 | 116 | 60,9 % |
| `anda_oscuro.asm`, lo mismo, a oscuras | 352 | 96 | 0 | 118 | 60,8 % |
| `instala1.asm`, el instalador de la música | 124 | 0 | 52 | 0 | 41,9 % |
| `musica1.asm`, el motor de sonido | 2.755 | 64 | 377 | 740 | 42,9 % |

**Copiados** son los del motor de sonido del primer Randar: donde el código es igual se han traído los nombres y los comentarios. **Automáticos** son los que pone una herramienta: a qué rutina se llama o qué variable se toca.

Del BASIC: **10.587 líneas**, con 2.432 notas; 897 escritas para su línea y 1.535 repetidas donde un programa copia a otro.

## Las comprobaciones

- Cada listado reensambla a sus bytes, y con ellos sale el disquete entero.
- Los secretos y los fallos, provocados en el juego uno por uno.
- La ventana del mapa y los enemigos, contra los ficheros del disquete: 0 puntos distintos.

**Lo que no está comprobado:** no se ha jugado de principio a fin. La guía sale de leer las condiciones de cada programa, y las escenas se han visto una a una preparando la partida.

## Los ficheros

| Fichero | Qué es |
|---|---|
| AUTOEXEC, TITLE, LOAD1, LOAD2 (.BAS) | el arranque, el título y los cambios de música |
| ALK, OTO, SIZ, MIK, JIN, NAN con -T | los pueblos |
| los que acaban en -F y en -C | los campos y las cuevas |
| SPACE1 a SPACE3, KAI-I | el espacio y la nave pirata |
| BATTLE, OVER, END | el último combate, la muerte y el final |
| BRN2-1 a BRN2-3 (.OBJ) | el motor de sonido y las músicas |
| HM1, DN1, DEL (.BIN) | andar, andar a oscuras y borrar la ventana |
| ASCII.BIN | las letras |
| .MAP | los mapas |
| .COM | los dibujos, comprimidos |
| .BG | trozos de dibujo sueltos: armas, objetos y menús |
| RAN1.DAT | una partida guardada |

Detrás del final de muchos ficheros quedan restos de otros, de lo último que hubo en la memoria al escribirlos: 50.133 bytes en total. El resto del disco está sin usar.
