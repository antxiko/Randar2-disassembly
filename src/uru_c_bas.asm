; RANDAR II - MSX2 (COMPILE, 1989) - URU-C.BAS: el edificio de Uru, 506 lineas
; Es el fichero URU-C.BAS. El mismo programa, solo en texto: src/uru_c.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   B     cuentas; que enemigo sale
;   B$    la frase que se va a escribir letra a letra; el dibujo de un sprite
;   BA    1 dentro de una pelea
;   C     cuentas; un color; la fuerza de una pieza
;   D     el danio de un golpe, en %
;   D1    la defensa que le queda al enemigo
;   D2    el danio antes del ultimo numero al azar
;   E()   el enemigo: 1 danio, 2 puntos que da, 3 ataque, 4 segundo ataque, 7 no lo lee nadie, 8 defensa, 9 lo que cambia contra un arma, 10 contra una espada, 11 cuanto pesa la correccion del arma, 12 de lo que deja, % de que sea un arma, 13 que arma, 14 % de fallar
;   EG    el ataque del enemigo; o lo que cambia su defensa contra este arma
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   J     cuentas
;   K     cuentas; en Nantoka, por donde va la escena
;   LY    lo que tarda en llegar el rayo hasta el enemigo
;   M4    el planeta en el que se esta
;   MP    la esquina del mapa que se pinta
;   MS$   el nombre del enemigo
;   NA$   el nombre del jugador
;   P     la hoja de la lista de la tienda; en los mapas, 1 con el mapa ya puesto
;   Q     por que letra de la frase va, o en que columna
;   R()   por cada rango, % de fallar el tiro. Solo se rellena en el espacio: en tierra vale 0
;   RG    la fuerza del arma
;   S     hacia donde se empuja el mando
;   S1    no la lee nadie
;   S2    divide el danio, pero siempre vale 1
;   SG    la correccion del arma
;   ST    hacia donde se empuja el mando, en los menus
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   T3    1 si se ha pulsado aceptar, 2 si se ha pulsado cancelar
;   TS    no la lee nadie
;   V     que dibujo le toca a la espada
;   X     donde se pinta: columna
;   XL    donde esta el enemigo: columna
;   XY    la casilla del heroe: su direccion en el mapa
;   Y     donde se pinta: fila; o la opcion elegida
;   Y1    cuantas opciones tiene el menu
;   YL    donde esta el enemigo: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El edificio del planeta Uru
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ URU-C.BAS ]
	defb 05bh,020h,055h,052h,055h,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h	;805c   '
	defb 000h
l30_fin:

; Los enemigos vienen de dos ficheros
l40:	defw l40_fin,40		;8060   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8064   SETPAGE,3:
	defb 09fh,03ah	;806c   CLS:
	defb 0cfh,020h,022h,045h,02dh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-2.COM",S
	defb 000h
l40_fin:
l41:	defw l41_fin,41		;807c   41
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h,03ah	;8080   _BIRON(3,0,1,0):
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,011h,02ch,011h	;8090   COPY(0,64)-(63,143),1 TO (0,0),1
	defb 029h,02ch,012h	;80a8
	defb 000h
l41_fin:
l42:	defw l42_fin,42		;80ac   42
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80b0   SETPAGE,3:
	defb 09fh,03ah	;80b8   CLS:
	defb 0cfh,020h,022h,045h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h	;80ba   BLOAD "E-3.COM",S
	defb 000h
l42_fin:
l43:	defw l43_fin,43		;80c8   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80cc   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;80dc   COPY(64,0)-(191,63),2 TO (64,0),1
	defb 011h,029h,02ch,012h	;80f4
	defb 000h
l43_fin:

; Mas dibujos de enemigos
l45:	defw l45_fin,45		;80f9   45
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80fd   SETPAGE,3:
	defb 09fh,03ah	;8105   CLS:
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h	;8107   BLOAD "E-URA.COM",S
	defb 000h
l45_fin:
l46:	defw l46_fin,46		;8117   46
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;811b   _BIRON(3,0,2,0):
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,00fh	;812b   COPY(0,64)-(63,143),2 TO (0,64),1
	defb 040h,029h,02ch,012h	;8143
	defb 000h
l46_fin:

; El dibujo de la cueva
l50:	defw l50_fin,50		;8148   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;814c   SETPAGE,3:
	defb 09fh,03ah	;8154   CLS:
	defb 0cfh,020h,022h,043h,02dh,055h,052h,055h,02eh,043h,04fh,04dh,022h,02ch,053h	;8156   BLOAD "C-URU.COM",S
	defb 000h
l50_fin:

; Los enemigos vienen de dos ficheros
l55:	defw l55_fin,55		;8166   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;816a   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;817a   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;817e   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l61:	defw l61_fin,61		;8195   61
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;8199   COPY "F-COM.BG" TO (192,48),2
	defb 000h
l61_fin:

; El mapa
l65:	defw l65_fin,65		;81b2   65
	defb 0cfh,020h,022h,043h,02dh,055h,052h,055h,02eh,04dh,041h,050h,022h	;81b6   BLOAD "C-URU.MAP"
	defb 000h
l65_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81c4   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81c8   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81d0   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81d4   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81d9   DIM H(35),E(15)
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;81e7   85
	defb 08dh,020h,00eh,0e0h,015h	;81eb   GOSUB 5600
	defb 000h
l85_fin:

; Sin la Dark Light entra la rutina que pinta a oscuras; con ella, la normal
l90:	defw l90_fin,90		;81f1   90
	defb 08bh,020h,048h,028h,00fh,015h,029h,0efh,011h,020h,0dah	;81f5   IF H(21)=0 THEN
	defb 020h,0cfh,020h,022h,044h,04eh,031h,02eh,042h,049h,04eh,022h,03ah	;8200    BLOAD "DN1.BIN":
	defb 089h,020h,00eh,064h,000h	;820d   GOTO 100
	defb 000h
l90_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;8213   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8217   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8225   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;8229   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;8232   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;8236   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;823f   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8243   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;824a   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;8253   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;8257   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;826b   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;826f   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;8287
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8289   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;828d   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;82a5
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;82a7   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;82ab   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;82b3   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;82cb
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;82d4   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;82d8   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;82f0
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;82f6   161
	defb 041h,0efh,013h,03ah	;82fa   A=2:
	defb 042h,0efh,019h,03ah	;82fe   B=8:
	defb 089h,020h,00eh,0aah,000h	;8302   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;8308   162
	defb 041h,0efh,015h,03ah	;830c   A=4:
	defb 042h,0efh,015h,03ah	;8310   B=4:
	defb 089h,020h,00eh,0aah,000h	;8314   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;831a   163
	defb 041h,0efh,019h,03ah	;831e   A=8:
	defb 042h,0efh,013h,03ah	;8322   B=2:
	defb 089h,020h,00eh,0aah,000h	;8326   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;832c   164
	defb 041h,0efh,00fh,010h,03ah	;8330   A=16:
	defb 042h,0efh,012h	;8335   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;8339   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;833d   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8345   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;835d
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8365   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;8369   POKE &HCA14,B:
	defb 050h,0efh,012h	;8371   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8375   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8379   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;838b   210
	defb 08ch,020h,00eh,040h,01fh	;838f   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8395   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;8399   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;83a4   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;83ac   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;83b0   COLOR=(I,A,B,C):
	defb 083h	;83bc   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;83be   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;83c2   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83d5   250
	defb 08ch,020h,00eh,05eh,01fh	;83d9   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;83df   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;83e3   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;83ed   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;83f3   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;83f7   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;8402   265
	defb 087h,020h,041h,024h,03ah	;8406   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;840b   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8421   270
	defb 083h,03ah	;8425   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;8427   SPRITE$(J)=B$:
	defb 083h	;8430   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8432   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;8436   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8440   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;8446   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;844a   FOR I=1 TO 16:
	defb 087h,020h,041h	;8455   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;8459   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;845d   A$=A$+CHR$(A):
	defb 083h	;8469   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;846b   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;846f   COLORSPRITE$(J)=A$:
	defb 083h	;8479   NEXT
	defb 000h
l274_fin:

; La musica de las cuevas
l275:	defw l275_fin,275		;847b   275
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;847f   _SOUT(&HB,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;848c   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;8490   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;84a0   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;84a4   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;84af   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;84b3   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;84cb
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;84cd   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;84d1   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;84e9
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;84eb   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;84ef   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;84f7   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;850f
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;8518   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;851c   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;8526   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;8530   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8534   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;853d   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;8545   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;854d   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8551   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;855b   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8564   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;856d   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;8571   C=USR1(0):
	defb 083h	;8579   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;857b   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;857f   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;8587   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;858f   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;8593   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;85a3   340
	defb 089h,020h,00eh,0bch,002h	;85a7   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;85ad   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;85b1   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;85c6   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;85ca   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;85e2
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;85e9   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85ed   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8605
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;860c   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8610   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8626   390
	defb 059h,0efh,012h,03ah	;862a   Y=1:
	defb 059h,031h,0efh,013h,03ah	;862e   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8633   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;864a   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;864f   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8653   FOR I=1 TO 50:
	defb 083h	;865e   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;8660   420
	defb 08dh,020h,00eh,02ah,008h	;8664   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;866a   430
	defb 08dh,020h,00eh,0eeh,007h	;866e   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8674   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8678   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8687   450
	defb 089h,020h,00eh,0a4h,001h	;868b   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8691   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8695   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;869b   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;86a1   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;86a5   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;86b7   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;86bb   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;86c7   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;86cb   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;86e3
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;86ea   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;86ee   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8704   510
	defb 08eh	;8708   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;870a   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;870e   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8720   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8724   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;873c
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8743   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8747   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;875f
	defb 059h,0efh,012h	;8766   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;876a   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;876e   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8785   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8789   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;879a   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;879e   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;87ac    Y=1:
	defb 089h,020h,00eh,026h,002h	;87b1   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;87b7   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;87bb   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;87c9    Y=2:
	defb 089h,020h,00eh,026h,002h	;87ce   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;87d4   590
	defb 08dh,020h,00eh,0eeh,007h	;87d8   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;87de   600
	defb 08bh,020h,054h,033h,020h,0dah	;87e2   IF T3 THEN
	defb 020h,08eh	;87e8    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;87eb   610
	defb 089h,020h,00eh,030h,002h	;87ef   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;87f5   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;87f9   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;880a   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;880e   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;881a   640
	defb 08dh,020h,00eh,0d6h,001h	;881e   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8824   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8828   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8836   660
	defb 089h,020h,00eh,094h,002h	;883a   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;8840   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;8844   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8852   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8856   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8866   720
	defb 08bh,020h,053h,020h,0dah	;886a   IF S THEN
	defb 020h,00eh,020h,003h	;886f    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8874   730
	defb 08dh,020h,00eh,0eeh,007h	;8878   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;887e   740
	defb 08bh,020h,054h,033h,020h,0dah	;8882   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8888    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;888d   750
	defb 089h,020h,00eh,0bch,002h	;8891   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8897   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;889b   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;88a3   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;88a7   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;88bf
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;88cd   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;88d1   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;88db   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;88df   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;88eb   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;88f1   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;88f5   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;88fe   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8907   850
	defb 089h,020h,00eh,01ah,004h	;890b   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8911   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8915   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8922   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8926   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;8931   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8937   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;893b   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8944   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;894c   890
	defb 089h,020h,00eh,01ah,004h	;8950   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8956   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;895a   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8966   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;896a   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8976   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;897c   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8980   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8989   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8992   930
	defb 089h,020h,00eh,01ah,004h	;8996   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;899c   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;89a0   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;89ac   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;89b0   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;89bb   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;89c1   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;89c5   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;89ce   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;89d6   970
	defb 089h,020h,00eh,01ah,004h	;89da   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;89e0   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;89e4   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; Todo lo que va antes del dibujo 28 es pared
l1010:	defw l1010_fin,1010		;89f7   1010
	defb 08bh,020h,041h,0f0h,00fh,01ch,020h,0dah	;89fb   IF A<28 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;8a03    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8a0a   1020
	defb 08eh	;8a0e   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8a10   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8a14   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8a26   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8a2a   A=USR1(0)
	defb 000h
l1060_fin:

; El teletransporte
l1061:	defw l1061_fin,1061		;8a32   1061
	defb 08bh,020h,058h,059h,0efh,00ch,02bh,0d8h,020h,0dah	;8a36   IF XY=&HD82B THEN
	defb 020h,00eh,050h,014h	;8a40    5200
	defb 000h
l1061_fin:

; Dos escaleras
l1070:	defw l1070_fin,1070		;8a45   1070
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,01eh,020h,0dah	;8a49   IF PEEK(XY)=30 THEN
	defb 020h,00eh,056h,004h	;8a56    1110
	defb 000h
l1070_fin:
l1075:	defw l1075_fin,1075		;8a5b   1075
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,01dh,020h,0dah	;8a5f   IF PEEK(XY)=29 THEN
	defb 020h,00eh,06ah,004h	;8a6c    1130
	defb 000h
l1075_fin:
l1080:	defw l1080_fin,1080		;8a71   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8a75   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8a86   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8a8d    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8a92   1090
	defb 089h,020h,00eh,0bch,002h	;8a96   GOTO 700
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8a9c   1100   (no se llega nunca)
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8aa0   PUTSPRITE 1,(0,215):
	defb 042h,0efh,0ddh,028h,011h,029h	;8aac   B=USR(0)
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8ab3   1110
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0c0h,0c6h,020h,0b5h,0d8h,0d9h	;8ab7   '●●●● シタニ オリル
	defb 000h
l1110_fin:
l1111:	defw l1111_fin,1111		;8ac7   1111
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8acb   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8ad7   A=USR(0)
	defb 000h
l1111_fin:
l1112:	defw l1112_fin,1112		;8ade   1112
	defb 08bh,020h,058h,059h,0efh,00ch,0f7h,0d2h,020h,0dah	;8ae2   IF XY=&HD2F7 THEN
	defb 020h,058h,059h,0efh,00ch,090h,0d6h,03ah	;8aec    XY=&HD690:
	defb 089h,020h,00eh,018h,001h	;8af4   GOTO 280
	defb 000h
l1112_fin:
l1113:	defw l1113_fin,1113		;8afa   1113
	defb 08bh,020h,058h,059h,0efh,00ch,0b2h,0d2h,020h,0dah	;8afe   IF XY=&HD2B2 THEN
	defb 020h,058h,059h,0efh,00ch,0f8h,0d4h,03ah	;8b08    XY=&HD4F8:
	defb 089h,020h,00eh,018h,001h	;8b10   GOTO 280
	defb 000h
l1113_fin:
l1114:	defw l1114_fin,1114		;8b16   1114
	defb 089h,020h,00eh,044h,016h	;8b1a   GOTO 5700
	defb 000h
l1114_fin:
l1130:	defw l1130_fin,1130		;8b20   1130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b3h,0b4h,0c6h,020h,0b1h,0b6h,0deh,0d9h	;8b24   '●●●● ウエニ アカ゛ル
	defb 000h
l1130_fin:
l1131:	defw l1131_fin,1131		;8b35   1131
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b39   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8b45   A=USR(0)
	defb 000h
l1131_fin:
l1132:	defw l1132_fin,1132		;8b4c   1132
	defb 08bh,020h,058h,059h,0efh,00ch,0f8h,0d4h,020h,0dah	;8b50   IF XY=&HD4F8 THEN
	defb 020h,058h,059h,0efh,00ch,0b2h,0d2h,03ah	;8b5a    XY=&HD2B2:
	defb 089h,020h,00eh,018h,001h	;8b62   GOTO 280
	defb 000h
l1132_fin:
l1133:	defw l1133_fin,1133		;8b68   1133
	defb 058h,059h,0efh,00ch,0f7h,0d2h,03ah	;8b6c   XY=&HD2F7:
	defb 089h,020h,00eh,018h,001h	;8b73   GOTO 280
	defb 000h
l1133_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8b79   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8b7d   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 0
l1170:	defw l1170_fin,1170		;8b8b   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,01fh,020h,0dah	;8b8f   IF PEEK(XY)=31 THEN
	defb 020h,00eh,000h,005h	;8b9c    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8ba1   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8ba5   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8bae   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa
l1190:	defw l1190_fin,1190		;8bc5   1190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8bc9   FOR I=1 TO 100:
	defb 083h	;8bd4   NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8bd6   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8bda   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8beb    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8bf0   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8bf4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8c05    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8c0a   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8c0e   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8c22    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8c27   1230
	defb 089h,020h,00eh,0b0h,004h	;8c2b   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8c31   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8c35   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8c4b   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8c4f   FOR I=1 TO 100:
	defb 083h	;8c5a   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8c5c   1260
	defb 089h,020h,00eh,0bch,002h	;8c60   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8c66   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8c6a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8c73   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8c87   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8c8b   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre
l1290:	defw l1290_fin,1290		;8c96   1290
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;8c9a   COPY(192,16)-(207,31),2 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;8cb2
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8cb9   1300
	defb 098h,020h,058h,059h,02ch,00fh,01ch	;8cbd   POKE XY,28
	defb 000h
l1300_fin:
l1400:	defw l1400_fin,1400		;8cc5   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8cc9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8cd2   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8ce8   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8cec   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8cf7   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8d07   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d0b   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8d15    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8d1a   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8d1e   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8d2a   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d2e   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8d38    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8d40   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8d46   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8d4d   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8d51   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8d5a   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8d72
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8d77   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8d7b   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8d84   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8d9c
	defb 089h,020h,00eh,0a6h,004h	;8d9d   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; Dice una frase
l1900:	defw l1900_fin,1900		;8da3   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0bch,0deh,0d3h,0bch,0deh,020h,0b8h,0ddh	;8da7   '●●●● モシ゛モシ゛ クン
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8db9   1910
	defb 051h,0efh,012h,03ah	;8dbd   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;8dc1   X=16:
	defb 059h,0efh,00fh,0a1h	;8dc6   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;8dcb   1920
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;8dcf   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;8ddd   1930
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8de1   IF A$="E" THEN
	defb 020h,08eh	;8deb    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;8dee   1940
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8df2   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8dfc    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;8e03   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;8e08   Y=Y+8:
	defb 089h,020h,00eh,080h,007h	;8e0e   GOTO 1920
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;8e14   1950
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;8e18   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;8e21   PRINT#1,A$
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;8e28   1960
	defb 058h,0efh,058h,0f1h,019h,03ah	;8e2c   X=X+8:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8e32   Q=Q+1:
	defb 089h,020h,00eh,080h,007h	;8e38   GOTO 1920
	defb 000h
l1960_fin:

; Los botones
l2030:	defw l2030_fin,2030		;8e3e   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8e42   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8e59   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8e5d   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8e6f    T3=1:
	defb 089h,020h,00eh,016h,008h	;8e75   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8e7b   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8e7f   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8e94    T3=2:
	defb 089h,020h,00eh,016h,008h	;8e9a   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8ea0   2060
	defb 054h,033h,0efh,011h,03ah	;8ea4   T3=0:
	defb 08eh	;8ea9   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8eab   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8eaf   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8eb8    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8ebd   2080
	defb 08eh	;8ec1   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8ec3   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8ec7   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8edf
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8ee5   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8ee9   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8efa   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8efe   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8f07    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8f0c   2120
	defb 08eh	;8f10   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8f12   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8f16   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8f24    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8f2b   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8f31   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8f35   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8f44    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8f4b   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8f51   2150
	defb 08eh	;8f55   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8f57   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8f5b   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8f72   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8f76   FOR I=1 TO 10:
	defb 083h,03ah	;8f81   NEXT:
	defb 08eh	;8f83   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8f85   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8f89   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8f8d   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8f91   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8fa0   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8fa4   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8fae   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8fb2   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8fbe   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8fca   COLOR=(5,7,7,7):
	defb 083h	;8fd6   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;8fd8   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;8fdc   B=INT(RND(1)*5+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8fec   2210
	defb 08ch,020h,00eh,030h,020h	;8ff0   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8ff6   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8ffa   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;9004   READ MS$:
	defb 083h	;900a   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;900c   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;9010   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;9028
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;902a   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;902e   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;9034   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;903a   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;903e   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;9044   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;904a   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;904e   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;9054   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;905a   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;905e   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;9064   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;906a   2265
	defb 08ch,020h,00eh,028h,020h	;906e   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;9074   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;9078   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9083   READ E(I):
	defb 083h,03ah	;908a   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;908c   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9097   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;909b   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;90af   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; El enemigo especial sale entero
l2285:	defw l2285_fin,2285		;90c1   2285
	defb 08bh,020h,042h,0efh,016h,020h,0dah	;90c5   IF B=5 THEN
	defb 020h,045h,028h,012h,029h,0efh,011h	;90cc    E(1)=0
	defb 000h
l2285_fin:

; Uno de cinco enemigos
l2290:	defw l2290_fin,2290		;90d4   2290
	defb 08dh,020h,00eh,0f4h,001h	;90d8   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;90de   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;90e2   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;90ed   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90f1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;90fa   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9111   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9115   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;911e   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;9133   2320
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9137   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;9143   A=USR(0)
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;914a   2330
	defb 095h,020h,042h,020h,089h,020h,00eh,01bh,009h,02ch,00eh,01ch,009h,02ch,00eh,01dh,009h,02ch,00eh,01eh,009h,02ch,00eh,01fh	;914e   ON B GOTO 2331,2332,2333,2334,2335
	defb 009h	;9166
	defb 000h
l2330_fin:
l2331:	defw l2331_fin,2331		;9168   2331
	defb 0d6h,028h,011h,02ch,019h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;916c   COPY(0,8)-(63,63),1 TO (40,48),0:
	defb 030h,029h,02ch,011h,03ah	;9184
	defb 089h,020h,00eh,038h,009h	;9189   GOTO 2360
	defb 000h
l2331_fin:
l2332:	defw l2332_fin,2332		;918f   2332
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9193   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;91ab
	defb 089h,020h,00eh,038h,009h	;91b1   GOTO 2360
	defb 000h
l2332_fin:
l2333:	defw l2333_fin,2333		;91b7   2333
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;91bb   COPY(128,0)-(191,63),1 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;91d3
	defb 089h,020h,00eh,038h,009h	;91d9   GOTO 2360
	defb 000h
l2333_fin:
l2334:	defw l2334_fin,2334		;91df   2334
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;91e3   COPY(0,64)-(63,143),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;91fb
	defb 089h,020h,00eh,038h,009h	;9201   GOTO 2360
	defb 000h
l2334_fin:
l2335:	defw l2335_fin,2335		;9207   2335
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,07fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;920b   COPY(64,64)-(127,143),1 TO (40,42),0
	defb 02ch,00fh,02ah,029h,02ch,011h	;9223
	defb 000h
l2335_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;922a   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;922e   FOR I=1 TO 100:
	defb 083h	;9239   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;923b   2370
	defb 054h,053h,0efh,011h,03ah	;923f   TS=0:
	defb 053h,031h,0efh,012h,03ah	;9244   S1=1:
	defb 053h,032h,0efh,012h,03ah	;9249   S2=1:
	defb 042h,041h,0efh,012h	;924e   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9253   2380
	defb 03ah,08fh,0e6h	;9257   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;925b   2390
	defb 03ah,08fh,0e6h	;925f   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;9263   2430
	defb 08dh,020h,00eh,0f4h,001h	;9267   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;926d   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;9271   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;9289
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9290   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9294   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;92ac
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;92b3   2460
	defb 059h,0efh,012h,03ah	;92b7   Y=1:
	defb 059h,031h,0efh,015h,03ah	;92bb   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;92c0   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;92d7   2470
	defb 03ah,08fh,0e6h	;92db   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;92df   2480
	defb 08dh,020h,00eh,02ah,008h	;92e3   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;92e9   2490
	defb 08dh,020h,00eh,0eeh,007h	;92ed   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;92f3   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;92f7   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;930c   2510
	defb 08dh,020h,00eh,0d6h,001h	;9310   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;9316   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;931a   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9330   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;9334   '●● ニケ゛ル
	defb 000h
l2530_fin:

; De el no se huye
l2535:	defw l2535_fin,2535		;933f   2535
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh,022h,020h,0dah	;9343   IF MS$="フ゛ルーストーン" THEN
	defb 020h,00eh,000h,00ah	;9355    2560
	defb 000h
l2535_fin:
;     Blue Stone

; Huir depende del rango: cuanto mas alto, mas facil
l2540:	defw l2540_fin,2540		;935a   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;935e   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;936f   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;9373   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;9383    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;9388   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;938c   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;9395   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;93ac   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;93b2   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;93b6   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93bd   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;93c6   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica de la cueva otra vez
l2575:	defw l2575_fin,2575		;93dd   2575
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;93e1   _SOUT(&HB,0)
	defb 000h
l2575_fin:

; Ha escapado: otra vez al mapa
l2580:	defw l2580_fin,2580		;93ee   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;93f2   FOR I=1 TO 100:
	defb 083h	;93fd   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;93ff   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9403   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;9419   2590
	defb 089h,020h,00eh,018h,001h	;941d   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;9423   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;9427   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;9431   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9435   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;943e   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;9451   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9455   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;9460   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9464   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;947c
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9483   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9487   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9491   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9495   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;94ad
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;94be   2650
	defb 083h,03ah	;94c2   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;94c4   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;94dc
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;94ee   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;94f2   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;94fc   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9500   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;9518
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9530
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;953d   2680
	defb 083h	;9541   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9543   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9547   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9551   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9555   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;956d
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9574   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9578   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9590
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;95a4   2730
	defb 083h	;95a8   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;95aa   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;95ae   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;95c6
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;95cd   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;95d1   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;95d9   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;95e1   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;95e9   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;95ef   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;95f3   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;95fe   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9602   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;960b    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9610   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9614   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;961d   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9632   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;9638   3030
	defb 08ch,020h,00eh,03ah,020h	;963c   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9642   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9646   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9654   READ V:
	defb 083h	;9658   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;965a   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;965e   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9667   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;967a   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;967e   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;9689   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;968d   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;96a5
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;96ac   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;96b0   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;96c8
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;96d9   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;96dd   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;96f5
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;96fc   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9700   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9718
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9729   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;972d   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9745
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;974c   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9750   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9768
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9779   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;977d   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9795
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;979f   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;97a3   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;97bb
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;97c2   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;97c6   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;97de
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;97e5   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;97e9   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9801
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;980b   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;980f   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9827
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;982e   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9832   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;983b   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9843   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;984b   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9851   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9855   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9867   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;986b   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9876   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;987a   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9892
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;989d   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;98a1   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;98b9
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;98be   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;98c2   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;98da
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;98e6   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;98ea   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9902
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9907   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;990b   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9923
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;992b   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;992f   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9947
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;994c   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9950   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;995b   3520
	defb 08eh	;995f   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9961   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9965   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9976   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;997a   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9983   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Shinobis usa la espada
l3545:	defw l3545_fin,3545		;9996   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0bch,0c9h,0cbh,0deh,0bdh,022h,020h,0dah	;999a   IF MS$="シノヒ゛ス" THEN
	defb 020h,00eh,0b0h,00eh	;99a9    3760
	defb 000h
l3545_fin:
;     Shinobis

; Los que tienen espada la usan tres veces de cada diez
l3550:	defw l3550_fin,3550		;99ae   3550
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;99b2   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;99bc    3600
	defb 000h
l3550_fin:
l3555:	defw l3555_fin,3555		;99c1   3555
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;99c5   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;99d6   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;99e9    3760
	defb 000h
l3555_fin:

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;99ee   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;99f2   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;99fe   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9a02   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9a0d   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9a11   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9a29
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9a33   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9a37   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9a41   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9a45   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9a5d
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9a6d   3640
	defb 083h	;9a71   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9a73   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9a77   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9a81   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9a85   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9a9d
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9aa4   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9aa8   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9ac0
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9ad0   3680
	defb 083h	;9ad4   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9ad6   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9ada   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9ae5   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9ae9   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9b01
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9b11   3710
	defb 083h	;9b15   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9b17   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9b1b   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9b2a   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9b2e   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9b46
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9b5c   3740
	defb 083h	;9b60   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9b62   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9b66   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9b6e   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;9b74   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9b78   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;9b83   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9b87   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9b92   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b96   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9bae
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;9bb5   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9bb9   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9bd1
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9bdb   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9bdf   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9bf7
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9bfe   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c02   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c1a
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;9c24   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c28   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c40
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9c47   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9c4b   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9c63
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;9c6d   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c71   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c89
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;9c93   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9c97   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9caf
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;9cb6   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9cba   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9cd2
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;9cd9   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9cdd   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9cf5
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9cff   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9d03   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9d1b
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9d22   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;9d26   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;9d2e   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9d34   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9d38   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9d46   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9d4a   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9d55   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9d59   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;9d69   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;9d78   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9d7c   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9d94
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9dab   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9daf   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9db8   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9dc1   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9dc7   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9dcb   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9ddc    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9de1   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9de5   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9dee    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9df3   3940
	defb 083h	;9df7   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9df9   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9dfd   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9e08   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;9e0f   3970
	defb 08eh	;9e13   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9e15   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9e19   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9e2f   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9e33   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;9e44   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;9e48   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;9e55    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;9e5a   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9e5e   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;9e67   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9e7f
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9e81   4020
	defb 044h,0efh,011h,03ah	;9e85   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9e89   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9e8f   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e93   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9e9e   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9ea2   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9eba   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9ec2    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9ec8   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9ecc   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9ee4   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9ee8   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9ef1    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9ef6   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9efc   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9f00   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9f17   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9f1b   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9f23    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9f29   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9f2d   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9f36   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9f4e
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9f54   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f58   FOR I=1 TO 100:
	defb 083h	;9f63   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9f65   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9f69   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9f75   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9f79   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9f84    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9f89   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9f8d   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9fa3   4120
	defb 089h,020h,00eh,0cah,00dh	;9fa7   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9fad   4130
	defb 08dh,020h,00eh,01eh,00fh	;9fb1   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9fb7   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9fbb   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9fc4   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica de la cueva otra vez
l4145:	defw l4145_fin,4145		;9fd6   4145
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;9fda   _SOUT(&HB,0)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;9fe7   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9feb   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9ff4   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a00c
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a012   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a016   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a027   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a036    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a043   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a047   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a050   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a063   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a067   FOR I=1 TO 100:
	defb 083h	;a072   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a074   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a078   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Suelta algo una vez de cada diez
l4190:	defw l4190_fin,4190		;a08e   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a092   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,00fh,00ah,020h,0dah	;a0a3   IF A>10 THEN
	defb 020h,00eh,018h,001h	;a0ab    280
	defb 000h
l4190_fin:

; Lo que suelta
l4200:	defw l4200_fin,4200		;a0b0   4200
	defb 042h,041h,0efh,013h,03ah	;a0b4   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a0b9   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a0c2   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a0da
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;a0dd   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a0e1   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;a0f2   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;a0fe    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a103   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a107   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a110   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a128
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a130   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a134   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a13a   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a140   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a144   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a152    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a157   4240
	defb 089h,020h,00eh,0a2h,012h	;a15b   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a161   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a165   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a17c   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a180   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a191   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a195   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a1a0    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a1a5   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1a9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a1b2   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a1ca   4290
	defb 089h,020h,00eh,008h,011h	;a1ce   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a1d4   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a1d8   _SOUT(&H2D)
	defb 000h
l4300_fin:

; Aqui el danio se parte entre 35
l4305:	defw l4305_fin,4305		;a1e3   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a1e7   D2=INT((EG-H(10)*RND(1))/35)
	defb 023h,029h	;a1ff
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a202   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a206   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a20f    D=1:
	defb 089h,020h,00eh,0eah,010h	;a214   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a21a   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a21e   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a236
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a23a   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a242    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a248   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a24c   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a255   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a26d
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a273   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a277   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a283   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a28e    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a293   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a297   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a2a0   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a2b0   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a2b4   FOR I=1 TO 100:
	defb 083h	;a2bf   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a2c1   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a2c5   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a2db   4380
	defb 089h,020h,00eh,056h,009h	;a2df   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a2e5   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a2e9   '●●●● RANDAR USE OPTION
	defb 04eh	;a301
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a303   4400
	defb 08dh,020h,00eh,0d6h,001h	;a307   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a30d   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a311   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a319    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a31e   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a322   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a32b   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a341   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a345   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a34b    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a350   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a357   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a35b   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a361    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a366   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a36d   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a371   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a380    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a385   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a38c   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a390   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a3a1    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a3a6   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a3ad   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3b1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a3ba   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a3cf   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a3d3   FOR I=1 TO 100:
	defb 083h	;a3de   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a3e0   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a3e4   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a3f0   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a3fa    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a3ff   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a403   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a40c   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a41b   4510
	defb 089h,020h,00eh,0a2h,012h	;a41f   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a425   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a429   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a43f   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a448   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a451   4530
	defb 089h,020h,00eh,09eh,011h	;a455   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a45b   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a45f   FOR I=1 TO 100:
	defb 083h,03ah	;a46a   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a46c   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a472   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a476   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a47f   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a493   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a499   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a49d   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a4aa   4780
	defb 041h,0efh,048h,028h,013h,029h	;a4ae   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a4b5   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a4b9   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a4c3    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a4c8   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a4cc   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a4d8   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a4e2    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a4ea   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a4ee   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a4f9   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a509   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a50f   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a513   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a51c   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a534
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a540   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a544   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a54c    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a551   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a557   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a55b   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a563    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a568   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;a56f   4850   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a573   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a585   4851   (no se llega nunca)
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a589   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a594   4855   (no se llega nunca)
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a598   COPY(56,68)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a5b0
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a5b7   4860   (no se llega nunca)
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a5bb   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a5c5   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a5cf   4865   (no se llega nunca)
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a5d3   COPY(184,80+I*16)-(219,95+I*16),1 TO (56,68),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a5eb
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a5ff   4870   (no se llega nunca)
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a603   COPY(112,80)-(143,95),3 TO (56,68),0:
	defb 02ch,00fh,044h,029h,02ch,011h,03ah	;a61b
	defb 083h,020h,049h,02ch,04bh	;a622   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a628   4871   (no se llega nunca)
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a62c   COPY(184,112)-(219,127),1 TO (56,68),0,TPSET
	defb 02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a644
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a64e   4872   (no se llega nunca)
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a652   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,098h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a65c   COPY(152+I*16,128)-(167+I*16,143),1 TO (63,68),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03fh,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a674
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a688   4873   (no se llega nunca)
	defb 083h	;a68c   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a68e   4874   (no se llega nunca)
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a692   COPY(112,80)-(143,95),3 TO (56,68),0
	defb 02ch,00fh,044h,029h,02ch,011h	;a6aa
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a6b1   4880   (no se llega nunca)
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;a6b5   FOR I=0 TO 5
	defb 000h
l4880_fin:

; El calambrazo: baja por la pantalla
l4890:	defw l4890_fin,4890		;a6bf   4890   (no se llega nunca)
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,057h,0f1h,049h,0f3h,019h,029h	;a6c3   COPY(152,80+I*8)-(183,87+I*8),1 TO (56,80+I*8),0,TPSET
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;a6db
	defb 000h
l4890_fin:

; El calambrazo
l4900:	defw l4900_fin,4900		;a6f1   4900   (no se llega nunca)
	defb 083h	;a6f5   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a6f7   4910   (no se llega nunca)
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h	;a6fb   FOR I=0 TO 6
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a705   4920   (no se llega nunca)
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;a709   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,68+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,0f1h,049h,0f3h,019h,029h,02ch,011h	;a721
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a734   4930   (no se llega nunca)
	defb 083h	;a738   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a73a   4940   (no se llega nunca)
	defb 089h,020h,00eh,0a6h,00eh	;a73e   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;a744   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;a748   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:

; Un arma entre los restos
l4960:	defw l4960_fin,4960		;a75c   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h	;a760   ON E(13) GOTO 4961,4962
	defb 000h
l4960_fin:
l4961:	defw l4961_fin,4961		;a772   4961
	defb 041h,024h,0efh,022h,0b3h,0aah,0b0h,0cch,0deh,0b6h,0afh,0c0h,0b0h,022h,03ah	;a776   A$="ウェーフ゛カッター":
	defb 089h,020h,00eh,06ah,013h	;a785   GOTO 4970
	defb 000h
l4961_fin:
;     Wave Cutter
l4962:	defw l4962_fin,4962		;a78b   4962
	defb 041h,024h,0efh,022h,0cah,0dfh,0dch,0cch,0d9h,0c4h,0cfh,0ceh,0b0h,0b8h,022h,03ah	;a78f   A$="ハ゜ワフルトマホーク":
	defb 089h,020h,00eh,06ah,013h	;a79f   GOTO 4970
	defb 000h
l4962_fin:
;     Powerful Tomahawk
l4970:	defw l4970_fin,4970		;a7a5   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a7a9   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;a7b2   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;a7c5   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a7c9   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;a7d2   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;a7e2   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;a7e6   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a7ec   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;a7f2   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a7f6   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a804    280
	defb 000h
l4980_fin:
l4987:	defw l4987_fin,4987		;a809   4987
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;a80d   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;a816   PRINT#1,USING"&         &";A$
	defb 000h
l4987_fin:
l4990:	defw l4990_fin,4990		;a82c   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h	;a830   ON E(13) GOTO 4991,4992
	defb 000h
l4990_fin:
l4991:	defw l4991_fin,4991		;a842   4991
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00eh,03ah	;a846   H(19)=14:
	defb 048h,028h,017h,029h,0efh,01ch,040h,006h,03ah	;a84f   H(6)=1600:
	defb 048h,028h,018h,029h,0efh,00fh,096h,03ah	;a858   H(7)=150:
	defb 089h,020h,00eh,018h,001h	;a860   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;a866   4992
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00fh,03ah	;a86a   H(19)=15:
	defb 048h,028h,017h,029h,0efh,01ch,0b8h,006h,03ah	;a873   H(6)=1720:
	defb 048h,028h,018h,029h,0efh,00fh,0b4h,03ah	;a87c   H(7)=180:
	defb 089h,020h,00eh,018h,001h	;a884   GOTO 280
	defb 000h
l4992_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a88a   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a88e   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:

; Queda de copiar la otra cueva: aqui no hay vieja
l5105:	defw l5105_fin,5105		;a8a4   5105
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh,022h,020h,0dah	;a8a8   IF MS$="フ゛ルーストーン" THEN
	defb 020h,00eh,0d6h,006h	;a8ba    1750
	defb 000h
l5105_fin:
;     Blue Stone

; Randar muere: treinta explosiones, y al programa OVER
l5110:	defw l5110_fin,5110		;a8bf   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a8c3   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a8cc   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a8d7   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a8db   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a8e7   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a8f4   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a8f8   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a903   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a907   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a916   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;a925   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a929   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a941
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;a958   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a95c   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a965   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a96e   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a974   5170
	defb 083h	;a978   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a97a   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a97e   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a989   FOR I=1 TO 2000:
	defb 083h	;a995   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a997   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a99b   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a9a2   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a9a6   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; El teletransporte de vuelta a Jin
l5200:	defw l5200_fin,5200		;a9b3   5200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0ddh,0bfh,0b3h,0bfh,0b3h,0c1h	;a9b7   '●●●● テンソウソウチ
	defb 000h
l5200_fin:
l5250:	defw l5250_fin,5250		;a9c7   5250
	defb 042h,024h,0efh,022h,0d7h,0b2h,0beh,0ddh,0bdh,0a4h,0b6h,0b8h,0c6h,0ddh,04fh,04bh,021h,052h,0bch,0deh,0ddh,0beh,0b2h,0c6h	;a9cb   B$="ライセンス、カクニンOK!Rシ゛ンセイニ ワーフ゜シマス。E"
	defb 020h,0dch,0b0h,0cch,0dfh,0bch,0cfh,0bdh,0a1h,045h,022h	;a9e3
	defb 000h
l5250_fin:
;     LICENCIA CORRECTA! / SALTO A JIN.
l5260:	defw l5260_fin,5260		;a9ef   5260
	defb 08dh,020h,00eh,06ch,007h	;a9f3   GOSUB 1900
	defb 000h
l5260_fin:
l5270:	defw l5270_fin,5270		;a9f9   5270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h	;a9fd   FOR I=1 TO 50
	defb 000h
l5270_fin:
l5280:	defw l5280_fin,5280		;aa08   5280
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h	;aa0c   PUTSPRITE 1,(64,72),,1
	defb 000h
l5280_fin:
l5290:	defw l5290_fin,5290		;aa1c   5290
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;aa20   PUTSPRITE 1,(0,215):
	defb 083h	;aa2c   NEXT
	defb 000h
l5290_fin:
l5295:	defw l5295_fin,5295		;aa2e   5295
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;aa32   LINE(16,161)-(239,192),0,BF
	defb 000h
l5295_fin:
l5300:	defw l5300_fin,5300		;aa48   5300
	defb 058h,059h,0efh,00ch,049h,0d8h,03ah	;aa4c   XY=&HD849:
	defb 089h,020h,00eh,044h,016h	;aa53   GOTO 5700
	defb 000h
l5300_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;aa59   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;aa5d   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;aa73   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;aa77   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;aa8f
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;aa91   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;aa95   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;aa9d   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;aaa1   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;aab9
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;aad2   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;aad6   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;aaee
	defb 00fh,011h,029h	;ab06
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;ab0a   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;ab0e   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;ab26
	defb 00fh,019h,029h	;ab3e
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;ab42   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;ab46   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;ab5e
	defb 00fh,021h,029h	;ab76
	defb 000h
l5560_fin:

; Los mandos, el planeta y la casilla
l5570:	defw l5570_fin,5570		;ab7a   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,058h,059h	;ab7e   PRINT#2,T1;T2;M4;XY
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;ab8e   5580
	defb 0b4h,020h,023h,013h	;ab92   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;ab97   5590
	defb 08eh	;ab9b   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ab9d   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;aba1   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;abb7   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;abbb   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;abd4   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;abd8   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;abe0   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;abe4   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;abfc
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;ac15   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;ac19   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;ac31
	defb 00fh,011h,029h	;ac49
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;ac4d   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;ac51   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;ac69
	defb 00fh,019h,029h	;ac81
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ac85   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ac89   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;aca1
	defb 00fh,021h,029h	;acb9
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;acbd   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;acc1   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;acd1   5680
	defb 0b4h,020h,023h,013h	;acd5   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;acda   5690
	defb 08eh	;acde   RETURN
	defb 000h
l5690_fin:

; Al espacio o al pueblo
l5700:	defw l5700_fin,5700		;ace0   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;ace4   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Al espacio, o al edificio?
l5710:	defw l5710_fin,5710		;acfa   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;acfe   PUTSPRITE 1,(0,215)
	defb 000h
l5710_fin:

; A Uru o al campo
l5715:	defw l5715_fin,5715		;ad0a   5715
	defb 08dh,020h,00eh,06ch,020h,03ah	;ad0e   GOSUB 8300:
	defb 08dh,020h,00eh,07ch,015h	;ad14   GOSUB 5500
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;ad1a   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;ad1e   ON ERROR GOTO 5800
	defb 000h
l5720_fin:

; En la casilla D849 esta el teletransporte: a la cueva de Jin
l5730:	defw l5730_fin,5730		;ad28   5730
	defb 08bh,020h,058h,059h,0efh,00ch,049h,0d8h,020h,0dah	;ad2c   IF XY=&HD849 THEN
	defb 020h,08ah,020h,022h,04ah,049h,04eh,02dh,043h,02eh,042h,041h,053h,022h	;ad36    RUN "JIN-C.BAS"
	defb 000h
l5730_fin:

; En la otra, sale a las ruinas
l5740:	defw l5740_fin,5740		;ad45   5740
	defb 08ah,020h,022h,055h,052h,055h,02dh,046h,02eh,042h,041h,053h,022h	;ad49   RUN "URU-F.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;ad57   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;ad5b   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;ad6c   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;ad70   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;ad79   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;ad8e   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;ad92   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;ad9b   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;adb4   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;adb8   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;adc1   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;add9   5840
	defb 0a7h,020h,00eh,0dah,016h	;addd   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;ade3   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;ade7   FOR I=1 TO 100:
	defb 083h	;adf2   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;adf4   5860
	defb 041h,024h,0efh,0ech	;adf8   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;adfd   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;ae01   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;ae0e    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;ae13   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;ae1a   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;ae1e   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;ae27    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;ae2c   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;ae30   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;ae46   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;ae4a   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;ae54   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;ae5a   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;ae5e   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;ae71   8010
	defb 084h,020h,037h,02ch,035h,02ch,030h,02ch,020h,036h,02ch,032h,02ch,030h,02ch,020h,033h,02ch,030h,02ch,034h,02ch,020h,033h	;ae75   DATA 7,5,0, 6,2,0, 3,0,4, 3,5,0, 7,7,7, 5,0,0, 7,6,0, 1,4,0
	defb 02ch,035h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;ae8d
	defb 030h,02ch,020h,031h,02ch,034h,02ch,030h	;aea5
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;aeae   8020
	defb 084h,020h,030h,02ch,033h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;aeb2   DATA 0,3,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;aeca
	defb 030h	;aee2
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;aee4   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;aee8   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;aefc   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;af00   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;af18
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;af29   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;af2d   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;af45
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;af4f   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;af53   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;af6b
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;af84   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;af88   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;afa0
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;afb9   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;afbd   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;afd5
	defb 043h	;afed
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;afef   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;aff3   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;b00b
	defb 046h	;b023
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;b025   8090
	defb 03ah,08fh,0e6h	;b029   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;b02d   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b031   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b049
	defb 034h	;b061
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;b063   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;b067   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;b07f
	defb 035h	;b097
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;b099   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b09d   '●●●● M.S DATA
	defb 000h
l8200_fin:

; スヒターキンク: 720 puntos, ataque 1720, defensa 1600, falla el 10 %
l8210:	defw l8210_fin,8210		;b0ae   8210
	defb 084h,020h,030h,02ch,037h,032h,030h,02ch,031h,037h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,031h,036h	;b0b2   DATA 0,720,1720,0,0,0,20,1600,0,-100,1,0,0,10,   64,80,4
	defb 030h,030h,02ch,030h,02ch,02dh,031h,030h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,020h,020h,020h,036h,034h	;b0ca
	defb 02ch,038h,030h,02ch,034h	;b0e2
	defb 000h
l8210_fin:

; ハーフルストーン: 680 puntos, ataque 1720, defensa 1600, falla el 20 %
l8220:	defw l8220_fin,8220		;b0e8   8220
	defb 084h,020h,030h,02ch,036h,038h,030h,02ch,031h,037h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,031h,036h	;b0ec   DATA 0,680,1720,0,0,0,20,1600,0,0,1,0,0,20,      50,72,5
	defb 030h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,035h,030h	;b104
	defb 02ch,037h,032h,02ch,035h	;b11c
	defb 000h
l8220_fin:

; レットフライ: 460 puntos, ataque 1690, defensa 1640, falla el 30 %
l8230:	defw l8230_fin,8230		;b122   8230
	defb 084h,020h,030h,02ch,034h,036h,030h,02ch,031h,036h,039h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,031h,036h	;b126   DATA 0,460,1690,0,0,0,30,1640,-40,100,1,0,0,30,  64,80,4
	defb 034h,030h,02ch,02dh,034h,030h,02ch,031h,030h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,036h,034h	;b13e
	defb 02ch,038h,030h,02ch,034h	;b156
	defb 000h
l8230_fin:

; シノヒス: 750 puntos, ataque 1740 y 1750, defensa 1000, falla el 20 %; de lo que deja, el 3 % es un arma
l8231:	defw l8231_fin,8231		;b15c   8231
	defb 084h,020h,030h,02ch,037h,035h,030h,02ch,031h,037h,034h,030h,02ch,031h,037h,035h,030h,02ch,030h,02ch,030h,02ch,035h,030h	;b160   DATA 0,750,1740,1750,0,0,50,1000,0,0,1,3,1,20,   69,71,5
	defb 02ch,031h,030h,030h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,033h,02ch,031h,02ch,032h,030h,02ch,020h,020h,020h,036h,039h	;b178
	defb 02ch,037h,031h,02ch,035h	;b190
	defb 000h
l8231_fin:

; トライサー: 580 puntos, ataque 1700 y 1690, defensa 1650, falla el 30 %; de lo que deja, el 2 % es un arma
l8232:	defw l8232_fin,8232		;b196   8232
	defb 084h,020h,030h,02ch,035h,038h,030h,02ch,031h,037h,030h,030h,02ch,031h,036h,039h,030h,02ch,030h,02ch,030h,02ch,032h,030h	;b19a   DATA 0,580,1700,1690,0,0,20,1650,0,0,1,2,2,30,   86,71,5
	defb 02ch,031h,036h,035h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,032h,02ch,032h,02ch,033h,030h,02ch,020h,020h,020h,038h,036h	;b1b2
	defb 02ch,037h,031h,02ch,035h	;b1ca
	defb 000h
l8232_fin:

; Los nombres de los cinco enemigos
l8240:	defw l8240_fin,8240		;b1d0   8240
	defb 084h,020h,0bdh,0cbh,0dfh,0c0h,0deh,0b0h,0b7h,0ddh,0b8h,0deh,02ch,0cah,0dfh,0b0h,0cch,0dfh,0d9h,0bdh,0c4h,0b0h,0ddh,02ch	;b1d4   DATA スヒ゜タ゛ーキンク゛,ハ゜ーフ゜ルストーン,レット゛フライ,シノヒ゛ス,トライサ゛ー
	defb 0dah,0afh,0c4h,0deh,0cch,0d7h,0b2h,02ch,0bch,0c9h,0cbh,0deh,0bdh,02ch,0c4h,0d7h,0b2h,0bbh,0deh,0b0h	;b1ec
	defb 000h
l8240_fin:
;     Spider King
;     Purple Stone
;     Red Fly
;     Shinobis
;     Trizer

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b201   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b205   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b218   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b21c   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b234
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b23e   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b242   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b254   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b258   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b268   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b26c   FOR I=1 TO 600:
	defb 083h	;b278   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b27a   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b27e   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b285   8340
	defb 08eh	;b289   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b28b
