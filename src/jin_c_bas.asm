; RANDAR II - MSX2 (COMPILE, 1989) - JIN-C.BAS: la cueva de Jin, 536 lineas
; Es el fichero JIN-C.BAS. El mismo programa, solo en texto: src/jin_c.bas. Generado por tools/programa.py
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


; La cueva del planeta Jin, con el teletransporte
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ JIN-C.BAS ]
	defb 05bh,020h,04ah,049h,04eh,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-URA.COM",S
	defb 000h
l40_fin:
l41:	defw l41_fin,41		;807e   41
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8082   _BIRON(3,0,1,0)
	defb 000h
l41_fin:
l42:	defw l42_fin,42		;8092   42
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8096   SETPAGE,3:
	defb 09fh,03ah	;809e   CLS:
	defb 0cfh,020h,022h,045h,02dh,034h,02eh,043h,04fh,04dh,022h,02ch,053h	;80a0   BLOAD "E-4.COM",S
	defb 000h
l42_fin:
l43:	defw l43_fin,43		;80ae   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80b2   _BIRON(3,0,2,0):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,011h,029h	;80c2   COPY(0,0)-(63,63),2 TO (0,0),1
	defb 02ch,012h	;80da
	defb 000h
l43_fin:
l44:	defw l44_fin,44		;80dd   44
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;80e1   COPY(128,0)-(191,63),2 TO (64,0),1
	defb 011h,029h,02ch,012h	;80f9
	defb 000h
l44_fin:
l45:	defw l45_fin,45		;80fe   45
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8102   SETPAGE,3:
	defb 09fh,03ah	;810a   CLS:
	defb 0cfh,020h,022h,045h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h	;810c   BLOAD "E-3.COM",S
	defb 000h
l45_fin:
l46:	defw l46_fin,46		;811a   46
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;811e   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;812e   COPY(64,0)-(127,79),2 TO (64,64),1
	defb 00fh,040h,029h,02ch,012h	;8146
	defb 000h
l46_fin:

; El dibujo de la cueva
l50:	defw l50_fin,50		;814c   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8150   SETPAGE,3:
	defb 09fh,03ah	;8158   CLS:
	defb 0cfh,020h,022h,043h,02dh,04ah,049h,04eh,02eh,043h,04fh,04dh,022h,02ch,053h	;815a   BLOAD "C-JIN.COM",S
	defb 000h
l50_fin:

; Los enemigos vienen de dos ficheros
l55:	defw l55_fin,55		;816a   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;816e   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;817e   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;8182   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l61:	defw l61_fin,61		;8199   61
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;819d   COPY "F-COM.BG" TO (192,48),2
	defb 000h
l61_fin:

; El mapa
l65:	defw l65_fin,65		;81b6   65
	defb 0cfh,020h,022h,043h,02dh,04ah,049h,04eh,02eh,04dh,041h,050h,022h	;81ba   BLOAD "C-JIN.MAP"
	defb 000h
l65_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81c8   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81cc   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81d4   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81d8   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81dd   DIM H(35),E(15)
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;81eb   85
	defb 08dh,020h,00eh,0e0h,015h	;81ef   GOSUB 5600
	defb 000h
l85_fin:

; Sin la Dark Light entra la rutina que pinta a oscuras; con ella, la normal
l90:	defw l90_fin,90		;81f5   90
	defb 08bh,020h,048h,028h,00fh,015h,029h,0efh,011h,020h,0dah	;81f9   IF H(21)=0 THEN
	defb 020h,0cfh,020h,022h,044h,04eh,031h,02eh,042h,049h,04eh,022h,03ah	;8204    BLOAD "DN1.BIN":
	defb 089h,020h,00eh,064h,000h	;8211   GOTO 100
	defb 000h
l90_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;8217   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;821b   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8229   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;822d   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;8236   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;823a   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;8243   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8247   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;824e   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;8257   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;825b   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;826f   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;8273   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;828b
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;828d   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;8291   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;82a9
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;82ab   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;82af   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;82b7   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;82cf
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;82d8   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;82dc   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;82f4
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;82fa   161
	defb 041h,0efh,013h,03ah	;82fe   A=2:
	defb 042h,0efh,019h,03ah	;8302   B=8:
	defb 089h,020h,00eh,0aah,000h	;8306   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;830c   162
	defb 041h,0efh,015h,03ah	;8310   A=4:
	defb 042h,0efh,015h,03ah	;8314   B=4:
	defb 089h,020h,00eh,0aah,000h	;8318   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;831e   163
	defb 041h,0efh,019h,03ah	;8322   A=8:
	defb 042h,0efh,013h,03ah	;8326   B=2:
	defb 089h,020h,00eh,0aah,000h	;832a   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;8330   164
	defb 041h,0efh,00fh,010h,03ah	;8334   A=16:
	defb 042h,0efh,012h	;8339   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;833d   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8341   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8349   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;8361
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8369   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;836d   POKE &HCA14,B:
	defb 050h,0efh,012h	;8375   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8379   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;837d   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;838f   210
	defb 08ch,020h,00eh,040h,01fh	;8393   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8399   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;839d   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;83a8   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;83b0   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;83b4   COLOR=(I,A,B,C):
	defb 083h	;83c0   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;83c2   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;83c6   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83d9   250
	defb 08ch,020h,00eh,05eh,01fh	;83dd   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;83e3   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;83e7   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;83f1   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;83f7   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;83fb   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;8406   265
	defb 087h,020h,041h,024h,03ah	;840a   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;840f   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8425   270
	defb 083h,03ah	;8429   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;842b   SPRITE$(J)=B$:
	defb 083h	;8434   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8436   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;843a   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8444   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;844a   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;844e   FOR I=1 TO 16:
	defb 087h,020h,041h	;8459   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;845d   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;8461   A$=A$+CHR$(A):
	defb 083h	;846d   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;846f   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;8473   COLORSPRITE$(J)=A$:
	defb 083h	;847d   NEXT
	defb 000h
l274_fin:

; La musica de las cuevas
l275:	defw l275_fin,275		;847f   275
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;8483   _SOUT(&HB,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;8490   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;8494   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;84a4   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;84a8   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;84b3   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;84b7   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;84cf
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;84d1   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;84d5   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;84ed
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;84ef   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;84f3   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;84fb   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;8513
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;851c   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;8520   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;852a   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;8534   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8538   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;8541   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;8549   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;8551   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8555   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;855f   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8568   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;8571   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;8575   C=USR1(0):
	defb 083h	;857d   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;857f   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8583   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;858b   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8593   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;8597   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;85a7   340
	defb 089h,020h,00eh,0bch,002h	;85ab   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;85b1   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;85b5   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;85ca   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;85ce   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;85e6
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;85ed   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85f1   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8609
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8610   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8614   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;862a   390
	defb 059h,0efh,012h,03ah	;862e   Y=1:
	defb 059h,031h,0efh,013h,03ah	;8632   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8637   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;864e   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;8653   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8657   FOR I=1 TO 50:
	defb 083h	;8662   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;8664   420
	defb 08dh,020h,00eh,02ah,008h	;8668   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;866e   430
	defb 08dh,020h,00eh,0eeh,007h	;8672   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8678   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;867c   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;868b   450
	defb 089h,020h,00eh,0a4h,001h	;868f   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8695   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8699   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;869f   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;86a5   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;86a9   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;86bb   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;86bf   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;86cb   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;86cf   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;86e7
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;86ee   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;86f2   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8708   510
	defb 08eh	;870c   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;870e   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8712   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8724   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8728   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8740
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8747   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;874b   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8763
	defb 059h,0efh,012h	;876a   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;876e   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8772   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8789   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;878d   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;879e   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;87a2   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;87b0    Y=1:
	defb 089h,020h,00eh,026h,002h	;87b5   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;87bb   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;87bf   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;87cd    Y=2:
	defb 089h,020h,00eh,026h,002h	;87d2   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;87d8   590
	defb 08dh,020h,00eh,0eeh,007h	;87dc   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;87e2   600
	defb 08bh,020h,054h,033h,020h,0dah	;87e6   IF T3 THEN
	defb 020h,08eh	;87ec    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;87ef   610
	defb 089h,020h,00eh,030h,002h	;87f3   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;87f9   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;87fd   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;880e   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8812   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;881e   640
	defb 08dh,020h,00eh,0d6h,001h	;8822   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8828   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;882c   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;883a   660
	defb 089h,020h,00eh,094h,002h	;883e   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;8844   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;8848   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8856   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;885a   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;886a   720
	defb 08bh,020h,053h,020h,0dah	;886e   IF S THEN
	defb 020h,00eh,020h,003h	;8873    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8878   730
	defb 08dh,020h,00eh,0eeh,007h	;887c   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8882   740
	defb 08bh,020h,054h,033h,020h,0dah	;8886   IF T3 THEN
	defb 020h,00eh,05eh,001h	;888c    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8891   750
	defb 089h,020h,00eh,0bch,002h	;8895   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;889b   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;889f   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;88a7   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;88ab   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;88c3
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;88d1   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;88d5   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;88df   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;88e3   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;88ef   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;88f5   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;88f9   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8902   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;890b   850
	defb 089h,020h,00eh,01ah,004h	;890f   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8915   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8919   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8926   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;892a   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;8935   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;893b   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;893f   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8948   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8950   890
	defb 089h,020h,00eh,01ah,004h	;8954   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;895a   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;895e   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;896a   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;896e   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;897a   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8980   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8984   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;898d   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8996   930
	defb 089h,020h,00eh,01ah,004h	;899a   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;89a0   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;89a4   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;89b0   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;89b4   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;89bf   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;89c5   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;89c9   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;89d2   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;89da   970
	defb 089h,020h,00eh,01ah,004h	;89de   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;89e4   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;89e8   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; Las paredes no dejan pasar
l1010:	defw l1010_fin,1010		;89fb   1010
	defb 08bh,020h,041h,0eeh,011h,020h,0f6h,020h,041h,0f0h,00fh,00ah,020h,0f7h,020h,041h,0efh,00fh,00bh,020h,0dah	;89ff   IF A>0 AND A<10 OR A=11 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;8a14    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8a1b   1020
	defb 08eh	;8a1f   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8a21   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8a25   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8a37   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8a3b   A=USR1(0)
	defb 000h
l1060_fin:

; El teletransporte
l1061:	defw l1061_fin,1061		;8a43   1061
	defb 08bh,020h,058h,059h,0efh,00ch,049h,0d8h,020h,0dah	;8a47   IF XY=&HD849 THEN
	defb 020h,00eh,050h,014h	;8a51    5200
	defb 000h
l1061_fin:

; La vieja de la licencia
l1062:	defw l1062_fin,1062		;8a56   1062
	defb 08bh,020h,058h,059h,0efh,00ch,083h,0d1h,020h,0dah	;8a5a   IF XY=&HD183 THEN
	defb 020h,00eh,040h,006h	;8a64    1600
	defb 000h
l1062_fin:

; Escaleras: 14 y 16 bajan, 13 y 15 suben
l1070:	defw l1070_fin,1070		;8a69   1070
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,010h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00eh,020h	;8a6d   IF PEEK(XY)=16 OR PEEK(XY)=14 THEN
	defb 0dah	;8a85
	defb 020h,00eh,056h,004h	;8a86    1110
	defb 000h
l1070_fin:
l1075:	defw l1075_fin,1075		;8a8b   1075
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00fh,020h,0f7h,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00dh,020h	;8a8f   IF PEEK(XY)=15 OR PEEK(XY)=13 THEN
	defb 0dah	;8aa7
	defb 020h,00eh,06ah,004h	;8aa8    1130
	defb 000h
l1075_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;8aad   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8ab1   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8ac2   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8ac9    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8ace   1090
	defb 089h,020h,00eh,0bch,002h	;8ad2   GOTO 700
	defb 000h
l1090_fin:

; Cada escalera, a su pareja
l1100:	defw l1100_fin,1100		;8ad8   1100   (no se llega nunca)
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8adc   PUTSPRITE 1,(0,215):
	defb 042h,0efh,0ddh,028h,011h,029h	;8ae8   B=USR(0)
	defb 000h
l1100_fin:

; Bajar: quince escaleras, una a una
l1110:	defw l1110_fin,1110		;8aef   1110
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0c0h,0c6h,020h,0b5h,0d8h,0d9h	;8af3   '●●●● シタニ オリル
	defb 000h
l1110_fin:
l1111:	defw l1111_fin,1111		;8b03   1111
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b07   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8b13   A=USR(0)
	defb 000h
l1111_fin:

; Una escalera, y la salida
l1112:	defw l1112_fin,1112		;8b1a   1112
	defb 08bh,020h,058h,059h,0efh,00ch,028h,0d4h,020h,0dah	;8b1e   IF XY=&HD428 THEN
	defb 020h,058h,059h,0efh,00ch,06dh,0d4h,03ah	;8b28    XY=&HD46D:
	defb 089h,020h,00eh,018h,001h	;8b30   GOTO 280
	defb 000h
l1112_fin:
l1130:	defw l1130_fin,1130		;8b36   1130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b3h,0b4h,0c6h,020h,0b1h,0b6h,0deh,0d9h	;8b3a   '●●●● ウエニ アカ゛ル
	defb 000h
l1130_fin:
l1131:	defw l1131_fin,1131		;8b4b   1131
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b4f   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8b5b   A=USR(0)
	defb 000h
l1131_fin:
l1132:	defw l1132_fin,1132		;8b62   1132
	defb 08bh,020h,058h,059h,0efh,00ch,06dh,0d4h,020h,0dah	;8b66   IF XY=&HD46D THEN
	defb 020h,058h,059h,0efh,00ch,028h,0d4h,03ah	;8b70    XY=&HD428:
	defb 089h,020h,00eh,018h,001h	;8b78   GOTO 280
	defb 000h
l1132_fin:
l1133:	defw l1133_fin,1133		;8b7e   1133
	defb 08bh,020h,058h,059h,0efh,00ch,09fh,0d1h,020h,0dah	;8b82   IF XY=&HD19F THEN
	defb 020h,058h,059h,0efh,00ch,0c1h,0d8h,03ah	;8b8c    XY=&HD8C1:
	defb 089h,020h,00eh,044h,016h	;8b94   GOTO 5700
	defb 000h
l1133_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8b9a   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8b9e   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 0
l1170:	defw l1170_fin,1170		;8bac   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00ch,020h,0dah	;8bb0   IF PEEK(XY)=12 THEN
	defb 020h,00eh,000h,005h	;8bbd    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8bc2   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8bc6   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8bcf   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa que quitaron
l1190:	defw l1190_fin,1190		;8be6   1190
	defb 03ah,08fh,0e6h,046h,04fh,052h,020h,049h,03dh,031h,020h,054h,04fh,020h,031h,030h,030h,03ah,04eh,045h,058h,054h	;8bea   'FOR I=1 TO 100:NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8c01   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8c05   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8c16    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8c1b   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8c1f   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8c30    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8c35   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8c39   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8c4d    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8c52   1230
	defb 089h,020h,00eh,0b0h,004h	;8c56   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8c5c   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8c60   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8c76   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8c7a   FOR I=1 TO 100:
	defb 083h	;8c85   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8c87   1260
	defb 089h,020h,00eh,0bch,002h	;8c8b   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8c91   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8c95   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8c9e   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8cb2   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8cb6   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre: que lleva
l1290:	defw l1290_fin,1290		;8cc1   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8cc5   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8cdd
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8ce2   1300
	defb 098h,020h,058h,059h,02ch,011h	;8ce6   POKE XY,0
	defb 000h
l1300_fin:

; Un cofre
l1400:	defw l1400_fin,1400		;8ced   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8cf1   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8cfa   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8d10   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8d14   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8d1f   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8d2f   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d33   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8d3d    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8d42   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,013h	;8d46   H(2)=H(2)-2
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8d52   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d56   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8d60    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8d68   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8d6e   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8d75   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8d79   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8d82   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8d9a
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8d9f   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8da3   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8dac   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8dc4
	defb 089h,020h,00eh,0a6h,004h	;8dc5   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; La vieja que cuida el teletransporte: quieres la licencia?
l1600:	defw l1600_fin,1600		;8dcb   1600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d7h,0b2h,0beh,0ddh,0bdh,0eah,0deh,0eah,0deh,091h	;8dcf   '●●●● ライセンスは゛は゛あ
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;8de2   1605
	defb 08bh,020h,048h,028h,00fh,019h,029h,0efh,012h,020h,0dah	;8de6   IF H(25)=1 THEN
	defb 020h,042h,024h,0efh,022h,0f3h,093h,020h,0f6h,093h,0eah,0e5h,092h,0eah,09dh,0deh,09ch,0deh,08ch,0a1h,052h,0eah,0f4h,098h	;8df1    B$="もう ようはないはす゛し゛ゃ。Rはやく いきなされ。E":
	defb 020h,092h,097h,0e5h,09bh,0fah,0a1h,045h,022h,03ah	;8e09
	defb 089h,020h,00eh,07ch,006h	;8e13   GOTO 1660
	defb 000h
l1605_fin:
;     Ya no tienes nada que hacer aqui. / Venga, vete.
l1610:	defw l1610_fin,1610		;8e19   1610
	defb 042h,024h,0efh,022h,093h,0ebh,08ch,0ebh,08ch,0a1h,052h,0fch,09ch,08ch,020h,0e3h,0fdh,09fh,093h,09fh,093h,0e1h,0e9h,020h	;8e1d   B$="うひゃひゃ。Rわしゃ てんそうそうちの かんりにんし゛ゃ。Rおぬし、ライセンスをとりたいか?E"
	defb 096h,0fdh,0f8h,0e6h,0fdh,09ch,0deh,08ch,0a1h,052h,095h,0e7h,09ch,0a4h,0d7h,0b2h,0beh,0ddh,0bdh,086h,0e4h,0f8h,0e0h,092h	;8e35
	defb 096h,03fh,045h,022h	;8e4d
	defb 000h
l1610_fin:
;     Je, je, je. / Soy la que cuida el teletransporte. / Quieres sacarte la licencia?
l1620:	defw l1620_fin,1620		;8e52   1620
	defb 08dh,020h,00eh,06ch,007h	;8e56   GOSUB 1900
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8e5c   1630
	defb 08dh,020h,00eh,008h,002h,03ah	;8e60   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;8e66   GOSUB 470
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8e6c   1640
	defb 08bh,020h,054h,033h,0efh,013h,020h,0f7h,020h,059h,0efh,013h,020h,0dah	;8e70   IF T3=2 OR Y=2 THEN
	defb 020h,00eh,072h,006h,020h	;8e7e    1650 
	defb 03ah,0a1h,020h,00eh,086h,006h	;8e83   ELSE 1670
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8e8a   1650
	defb 042h,024h,0efh,022h,0d7h,0b2h,0beh,0ddh,0bdh,0e5h,09ch,0e3h,0deh,0a4h,0e3h,0fdh,09fh,093h,09fh,093h,0e1h,0eah,052h,0e2h	;8e8e   B$="ライセンスなして゛、てんそうそうちはRつかえんそ゛。E"
	defb 096h,094h,0fdh,09fh,0deh,0a1h,045h,022h	;8ea6
	defb 000h
l1650_fin:
;     Sin licencia no puedes / usar el teletransporte.
l1660:	defw l1660_fin,1660		;8eaf   1660
	defb 08dh,020h,00eh,06ch,007h,03ah	;8eb3   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;8eb9   GOTO 1190
	defb 000h
l1660_fin:

; Hay que ganarle: guarda el danio y empieza la pelea
l1670:	defw l1670_fin,1670		;8ebf   1670
	defb 042h,024h,0efh,022h,09fh,093h,096h,0a4h,0eeh,09ch,092h,096h,0a1h,052h,0e0h,0e0h,0deh,09ch,0a4h,0d7h,0b2h,0beh,0ddh,0bdh	;8ec3   B$="そうか、ほしいか。Rたた゛し、ライセンスを たた゛て゛やるわけにはいかぬ。Rおぬしを ためさせてもらうそ゛。E"
	defb 086h,020h,0e0h,0e0h,0deh,0e3h,0deh,0f4h,0f9h,0fch,099h,0e6h,0eah,092h,096h,0e7h,0a1h,052h,095h,0e7h,09ch,086h,020h,0e0h	;8edb
	defb 0f2h,09bh,09eh,0e3h,0f3h,0f7h,093h,09fh,0deh,0a1h,045h,022h	;8ef3
	defb 000h
l1670_fin:
;     Vaya, asi que la quieres. / Pero no te la voy a dar por la cara. / Vamos a ponerte a prueba.
l1680:	defw l1680_fin,1680		;8f00   1680
	defb 08dh,020h,00eh,06ch,007h	;8f04   GOSUB 1900
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;8f0a   1690
	defb 042h,0efh,016h,03ah	;8f0e   B=5:
	defb 048h,028h,00fh,021h,029h,0efh,048h,028h,013h,029h,03ah	;8f12   H(33)=H(2):
	defb 089h,020h,00eh,0a2h,008h	;8f1d   GOTO 2210
	defb 000h
l1690_fin:

; Ganas: la licencia
l1700:	defw l1700_fin,1700		;8f23   1700
	defb 042h,024h,0efh,022h,0f6h,098h,020h,096h,0e2h,09ah,0e4h,096h,0deh,0e3h,0deh,097h,0e0h,0e5h,0a1h,052h,0f4h,098h,09fh,098h	;8f27   B$="よく かつことか゛て゛きたな。Rやくそくし゛ゃ。 ライセンスをやろう。Rこれからも か゛んは゛ってゆくのし゛ゃ。Rいいな。E"
	defb 09ch,0deh,08ch,0a1h,020h,0d7h,0b2h,0beh,0ddh,0bdh,086h,0f4h,0fbh,093h,0a1h,052h,09ah,0fah,096h,0f7h,0f3h,020h,096h,0deh	;8f3f
	defb 0fdh,0eah,0deh,08fh,0e3h,0f5h,098h,0e9h,09ch,0deh,08ch,0a1h,052h,092h,092h,0e5h,0a1h,045h,022h	;8f57
	defb 000h
l1700_fin:
;     Has ganado, que bien. / Lo prometido: aqui tienes la licencia. / Sigue esforzandote, / eh?
l1710:	defw l1710_fin,1710		;8f6b   1710
	defb 08dh,020h,00eh,06ch,007h	;8f6f   GOSUB 1900
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;8f75   1720
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,080h,029h,02ch,014h	;8f79   COPY "ITEM.BG" TO (0,128),3
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;8f90   1730
	defb 0d6h,028h,00fh,050h,02ch,00fh,080h,029h,0f2h,028h,00fh,05fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,0b8h	;8f94   COPY(80,128)-(95,143),3 TO (184,128),0
	defb 02ch,00fh,080h,029h,02ch,011h	;8fac
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;8fb3   1740
	defb 048h,028h,00fh,019h,029h,0efh,012h,03ah	;8fb7   H(25)=1:
	defb 089h,020h,00eh,0feh,006h	;8fbf   GOTO 1790
	defb 000h
l1740_fin:

; Pierdes, pero no mueres
l1750:	defw l1750_fin,1750		;8fc5   1750
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8fc9   FOR I=1 TO 500:
	defb 083h	;8fd5   NEXT
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;8fd7   1760
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;8fdb   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;8ff1   A=USR(0)
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;8ff8   1770
	defb 042h,024h,0efh,022h,0ebh,08ch,08fh,0ebh,08ch,08fh,0ebh,08ch,021h,052h,09ah,0fdh,0e5h,09ah,0e4h,0e3h,0deh,0eah,020h,0d7h	;8ffc   B$="ひゃっひゃっひゃ!Rこんなことて゛は ライセンスをやれないな。Rもっとつよくなってからくるんし゛ゃな。E"
	defb 0b2h,0beh,0ddh,0bdh,086h,0f4h,0fah,0e5h,092h,0e5h,0a1h,052h,0f3h,08fh,0e4h,0e2h,0f6h,098h,0e5h,08fh,0e3h,096h,0f7h,098h	;9014
	defb 0f9h,0fdh,09ch,0deh,08ch,0e5h,0a1h,045h,022h	;902c
	defb 000h
l1770_fin:
;     Ja, ja, ja! / Asi no te puedo dar la licencia. / Vuelve cuando seas mas fuerte.
l1780:	defw l1780_fin,1780		;9036   1780
	defb 08dh,020h,00eh,06ch,007h	;903a   GOSUB 1900
	defb 000h
l1780_fin:

; El danio vuelve a ser el de antes de la pelea
l1790:	defw l1790_fin,1790		;9040   1790
	defb 048h,028h,013h,029h,0efh,048h,028h,00fh,021h,029h	;9044   H(2)=H(33)
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;904f   1800
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9053   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;905c   PRINT#1,USING"##%";H(2)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;906c   1810
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;9070   FOR I=1 TO 500:
	defb 083h	;907c   NEXT
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;907e   1820
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9082   LINE(16,161)-(239,192),0,BF
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9098   1830
	defb 089h,020h,00eh,018h,001h	;909c   GOTO 280
	defb 000h
l1830_fin:

; Dice una frase
l1900:	defw l1900_fin,1900		;90a2   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0bch,0deh,0d3h,0bch,0deh,020h,0b8h,0ddh	;90a6   '●●●● モシ゛モシ゛ クン
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;90b8   1910
	defb 051h,0efh,012h,03ah	;90bc   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;90c0   X=16:
	defb 059h,0efh,00fh,0a1h	;90c5   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;90ca   1920
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;90ce   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;90dc   1930
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;90e0   IF A$="E" THEN
	defb 020h,08eh	;90ea    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;90ed   1940
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;90f1   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;90fb    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;9102   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;9107   Y=Y+8:
	defb 089h,020h,00eh,080h,007h	;910d   GOTO 1920
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;9113   1950
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9117   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;9120   PRINT#1,A$
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9127   1960
	defb 058h,0efh,058h,0f1h,019h,03ah	;912b   X=X+8:
	defb 051h,0efh,051h,0f1h,012h,03ah	;9131   Q=Q+1:
	defb 089h,020h,00eh,080h,007h	;9137   GOTO 1920
	defb 000h
l1960_fin:

; Los botones
l2030:	defw l2030_fin,2030		;913d   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9141   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;9158   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;915c   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;916e    T3=1:
	defb 089h,020h,00eh,016h,008h	;9174   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;917a   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;917e   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9193    T3=2:
	defb 089h,020h,00eh,016h,008h	;9199   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;919f   2060
	defb 054h,033h,0efh,011h,03ah	;91a3   T3=0:
	defb 08eh	;91a8   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;91aa   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;91ae   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;91b7    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;91bc   2080
	defb 08eh	;91c0   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;91c2   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;91c6   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;91de
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;91e4   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;91e8   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;91f9   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;91fd   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;9206    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;920b   2120
	defb 08eh	;920f   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9211   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9215   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9223    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;922a   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9230   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;9234   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9243    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;924a   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9250   2150
	defb 08eh	;9254   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9256   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;925a   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9271   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;9275   FOR I=1 TO 10:
	defb 083h,03ah	;9280   NEXT:
	defb 08eh	;9282   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;9284   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;9288   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;928c   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;9290   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;929f   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;92a3   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;92ad   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;92b1   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;92bd   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;92c9   COLOR=(5,7,7,7):
	defb 083h	;92d5   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;92d7   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h	;92db   B=INT(RND(1)*4+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;92eb   2210
	defb 08ch,020h,00eh,030h,020h	;92ef   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;92f5   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;92f9   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;9303   READ MS$:
	defb 083h	;9309   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;930b   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;930f   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;9327
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9329   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;932d   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;9333   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;9339   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;933d   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;9343   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;9349   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;934d   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;9353   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;9359   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;935d   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;9363   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;9369   2265
	defb 08ch,020h,00eh,028h,020h	;936d   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;9373   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;9377   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9382   READ E(I):
	defb 083h,03ah	;9389   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;938b   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9396   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;939a   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;93ae   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; El Blue Stone sale entero
l2285:	defw l2285_fin,2285		;93c0   2285
	defb 08bh,020h,042h,0efh,016h,020h,0dah	;93c4   IF B=5 THEN
	defb 020h,045h,028h,012h,029h,0efh,011h	;93cb    E(1)=0
	defb 000h
l2285_fin:

; Uno de cinco enemigos
l2290:	defw l2290_fin,2290		;93d3   2290
	defb 08dh,020h,00eh,0f4h,001h	;93d7   GOSUB 500
	defb 000h
l2290_fin:

; La musica del combate
l2295:	defw l2295_fin,2295		;93dd   2295
	defb 05fh,053h,04fh,055h,054h,028h,00ch,004h,000h,02ch,011h,029h	;93e1   _SOUT(&H4,0)
	defb 000h
l2295_fin:

; Uno de cinco enemigos
l2300:	defw l2300_fin,2300		;93ee   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93f2   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;93fb   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9412   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9416   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;941f   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;9434   2320
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9438   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;9444   A=USR(0)
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;944b   2330
	defb 095h,020h,042h,020h,089h,020h,00eh,01bh,009h,02ch,00eh,01ch,009h,02ch,00eh,01dh,009h,02ch,00eh,01eh,009h,02ch,00eh,01fh	;944f   ON B GOTO 2331,2332,2333,2334,2335
	defb 009h	;9467
	defb 000h
l2330_fin:
l2331:	defw l2331_fin,2331		;9469   2331
	defb 0d6h,028h,011h,02ch,019h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;946d   COPY(0,8)-(63,63),1 TO (40,48),0:
	defb 030h,029h,02ch,011h,03ah	;9485
	defb 089h,020h,00eh,038h,009h	;948a   GOTO 2360
	defb 000h
l2331_fin:
l2332:	defw l2332_fin,2332		;9490   2332
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9494   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;94ac
	defb 089h,020h,00eh,038h,009h	;94b2   GOTO 2360
	defb 000h
l2332_fin:
l2333:	defw l2333_fin,2333		;94b8   2333
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;94bc   COPY(128,0)-(191,63),1 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;94d4
	defb 089h,020h,00eh,038h,009h	;94da   GOTO 2360
	defb 000h
l2333_fin:
l2334:	defw l2334_fin,2334		;94e0   2334
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;94e4   COPY(0,72)-(63,143),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;94fc
	defb 089h,020h,00eh,038h,009h	;9502   GOTO 2360
	defb 000h
l2334_fin:
l2335:	defw l2335_fin,2335		;9508   2335
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;950c   COPY(64,64)-(127,127),1 TO (40,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;9524
	defb 000h
l2335_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;952b   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;952f   FOR I=1 TO 100:
	defb 083h	;953a   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;953c   2370
	defb 054h,053h,0efh,011h,03ah	;9540   TS=0:
	defb 053h,031h,0efh,012h,03ah	;9545   S1=1:
	defb 053h,032h,0efh,012h,03ah	;954a   S2=1:
	defb 042h,041h,0efh,012h	;954f   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9554   2380
	defb 03ah,08fh,0e6h	;9558   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;955c   2390
	defb 03ah,08fh,0e6h	;9560   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;9564   2430
	defb 08dh,020h,00eh,0f4h,001h	;9568   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;956e   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;9572   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;958a
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9591   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9595   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;95ad
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;95b4   2460
	defb 059h,0efh,012h,03ah	;95b8   Y=1:
	defb 059h,031h,0efh,015h,03ah	;95bc   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;95c1   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;95d8   2470
	defb 03ah,08fh,0e6h	;95dc   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;95e0   2480
	defb 08dh,020h,00eh,02ah,008h	;95e4   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;95ea   2490
	defb 08dh,020h,00eh,0eeh,007h	;95ee   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;95f4   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;95f8   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;960d   2510
	defb 08dh,020h,00eh,0d6h,001h	;9611   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;9617   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;961b   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9631   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;9635   '●● ニケ゛ル
	defb 000h
l2530_fin:

; De el no se huye
l2535:	defw l2535_fin,2535		;9640   2535
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh,022h,020h,0dah	;9644   IF MS$="フ゛ルーストーン" THEN
	defb 020h,00eh,000h,00ah	;9656    2560
	defb 000h
l2535_fin:
;     Blue Stone

; Huir depende del rango: cuanto mas alto, mas facil
l2540:	defw l2540_fin,2540		;965b   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;965f   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;9670   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;9674   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;9684    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;9689   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;968d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;9696   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;96ad   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;96b3   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;96b7   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;96be   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;96c7   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica de la cueva otra vez
l2575:	defw l2575_fin,2575		;96de   2575
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;96e2   _SOUT(&HB,0)
	defb 000h
l2575_fin:

; Ha escapado: otra vez al mapa
l2580:	defw l2580_fin,2580		;96ef   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;96f3   FOR I=1 TO 100:
	defb 083h	;96fe   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9700   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9704   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;971a   2590
	defb 089h,020h,00eh,018h,001h	;971e   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;9724   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;9728   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;9732   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9736   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;973f   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;9752   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9756   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;9761   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9765   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;977d
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9784   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9788   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9792   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9796   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;97ae
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;97bf   2650
	defb 083h,03ah	;97c3   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;97c5   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;97dd
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;97ef   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;97f3   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;97fd   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9801   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;9819
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9831
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;983e   2680
	defb 083h	;9842   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9844   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9848   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9852   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9856   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;986e
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9875   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9879   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9891
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;98a5   2730
	defb 083h	;98a9   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;98ab   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;98af   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;98c7
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;98ce   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;98d2   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;98da   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;98e2   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;98ea   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;98f0   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;98f4   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;98ff   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9903   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;990c    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9911   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9915   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;991e   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9933   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;9939   3030
	defb 08ch,020h,00eh,03ah,020h	;993d   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9943   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9947   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9955   READ V:
	defb 083h	;9959   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;995b   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;995f   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9968   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;997b   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;997f   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;998a   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;998e   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;99a6
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;99ad   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;99b1   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;99c9
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;99da   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;99de   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;99f6
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;99fd   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a01   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a19
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9a2a   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a2e   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a46
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9a4d   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a51   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9a69
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9a7a   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9a7e   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a96
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9aa0   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9aa4   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9abc
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9ac3   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9ac7   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9adf
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9ae6   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9aea   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9b02
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9b0c   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9b10   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9b28
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9b2f   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9b33   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9b3c   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9b44   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9b4c   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9b52   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9b56   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9b68   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9b6c   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9b77   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9b7b   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9b93
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9b9e   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9ba2   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9bba
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9bbf   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9bc3   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9bdb
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9be7   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9beb   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c03
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9c08   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9c0c   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9c24
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9c2c   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9c30   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c48
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;9c4d   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9c51   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9c5c   3520
	defb 08eh	;9c60   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9c62   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9c66   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9c77   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9c7b   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9c84   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Sukeretts ataca con descargas
l3545:	defw l3545_fin,3545		;9c97   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0bdh,0b9h,0dah,0afh,0c2h,022h,020h,0dah	;9c9b   IF MS$="スケレッツ" THEN
	defb 020h,00eh,0f2h,012h	;9caa    4850
	defb 000h
l3545_fin:
;     Sukerettsu ("Esqueletos")

; El Nindou, siempre con la espada
l3550:	defw l3550_fin,3550		;9caf   3550
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0c6h,0ddh,0c4h,0deh,0b3h,022h,020h,0dah	;9cb3   IF MS$="ニント゛ウ" THEN
	defb 020h,00eh,0b0h,00eh	;9cc2    3760
	defb 000h
l3550_fin:
;     Nindou

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9cc7   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9ccb   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9cd7   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9cdb   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9ce6   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9cea   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9d02
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9d0c   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9d10   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9d1a   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9d1e   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9d36
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9d46   3640
	defb 083h	;9d4a   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9d4c   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9d50   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9d5a   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9d5e   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9d76
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9d7d   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9d81   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9d99
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9da9   3680
	defb 083h	;9dad   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9daf   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9db3   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9dbe   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9dc2   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9dda
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9dea   3710
	defb 083h	;9dee   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9df0   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9df4   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9e03   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9e07   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9e1f
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9e35   3740
	defb 083h	;9e39   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9e3b   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9e3f   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9e47   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;9e4d   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9e51   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;9e5c   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9e60   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9e6b   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9e6f   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9e87
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;9e8e   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9e92   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9eaa
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9eb4   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9eb8   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9ed0
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9ed7   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9edb   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9ef3
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;9efd   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9f01   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9f19
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9f20   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9f24   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9f3c
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;9f46   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9f4a   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9f62
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;9f6c   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9f70   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9f88
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;9f8f   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9f93   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9fab
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;9fb2   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9fb6   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9fce
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9fd8   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9fdc   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9ff4
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9ffb   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;9fff   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;a007   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;a00d   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;a011   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;a01f   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;a023   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a02e   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a032   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a042   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;a051   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a055   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a06d
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a084   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a088   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a091   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a09a   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a0a0   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a0a4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a0b5    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a0ba   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a0be   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a0c7    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a0cc   3940
	defb 083h	;a0d0   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a0d2   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a0d6   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a0e1   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;a0e8   3970
	defb 08eh	;a0ec   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a0ee   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a0f2   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a108   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a10c   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a11d   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a121   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a12e    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a133   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a137   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a140   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a158
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a15a   4020
	defb 044h,0efh,011h,03ah	;a15e   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a162   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a168   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a16c   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;a177   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a17b   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a193   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a19b    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;a1a1   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a1a5   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a1bd   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a1c1   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a1ca    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a1cf   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a1d5   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a1d9   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a1f0   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a1f4   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a1fc    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a202   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a206   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a20f   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a227
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a22d   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a231   FOR I=1 TO 100:
	defb 083h	;a23c   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a23e   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a242   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a24e   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a252   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a25d    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a262   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a266   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a27c   4120
	defb 089h,020h,00eh,0cah,00dh	;a280   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a286   4130
	defb 08dh,020h,00eh,01eh,00fh	;a28a   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a290   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a294   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a29d   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica de la cueva otra vez
l4145:	defw l4145_fin,4145		;a2af   4145
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;a2b3   _SOUT(&HB,0)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;a2c0   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a2c4   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a2cd   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a2e5
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a2eb   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a2ef   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a300   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a30f    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a31c   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a320   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a329   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a33c   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a340   FOR I=1 TO 100:
	defb 083h	;a34b   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a34d   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a351   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Al ganarle, la vieja cumple
l4185:	defw l4185_fin,4185		;a367   4185
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh,022h,020h,0dah	;a36b   IF MS$="フ゛ルーストーン" THEN
	defb 020h,00eh,0a4h,006h	;a37d    1700
	defb 000h
l4185_fin:
;     Blue Stone

; Lo que suelta
l4190:	defw l4190_fin,4190		;a382   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a386   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a397   IF A>5 THEN
	defb 020h,00eh,018h,001h	;a39e    280
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a3a3   4200
	defb 042h,041h,0efh,013h,03ah	;a3a7   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3ac   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a3b5   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a3cd
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;a3d0   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a3d4   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;a3e5   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;a3f1    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a3f6   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a3fa   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a403   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a41b
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a423   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a427   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a42d   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a433   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a437   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a445    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a44a   4240
	defb 089h,020h,00eh,0a2h,012h	;a44e   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a454   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a458   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a46f   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a473   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a484   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a488   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a493    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a498   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a49c   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a4a5   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a4bd   4290
	defb 089h,020h,00eh,008h,011h	;a4c1   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a4c7   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a4cb   _SOUT(&H2D)
	defb 000h
l4300_fin:

; El danio: el ataque del enemigo menos la defensa por un numero al azar, entre diez
l4305:	defw l4305_fin,4305		;a4d6   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a4da   D2=INT((EG-H(10)*RND(1))/10)
	defb 00ah,029h	;a4f2
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a4f5   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a4f9   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a502    D=1:
	defb 089h,020h,00eh,0eah,010h	;a507   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a50d   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a511   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a529
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a52d   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a535    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a53b   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a53f   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a548   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a560
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a566   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a56a   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a576   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a581    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a586   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a58a   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a593   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a5a3   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a5a7   FOR I=1 TO 100:
	defb 083h	;a5b2   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a5b4   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a5b8   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a5ce   4380
	defb 089h,020h,00eh,056h,009h	;a5d2   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a5d8   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a5dc   '●●●● RANDAR USE OPTION
	defb 04eh	;a5f4
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a5f6   4400
	defb 08dh,020h,00eh,0d6h,001h	;a5fa   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a600   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a604   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a60c    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a611   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a615   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a61e   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a634   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a638   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a63e    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a643   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a64a   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a64e   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a654    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a659   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a660   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a664   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a673    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a678   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a67f   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a683   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a694    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a699   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a6a0   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a6a4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a6ad   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a6c2   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6c6   FOR I=1 TO 100:
	defb 083h	;a6d1   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a6d3   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a6d7   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a6e3   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a6ed    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a6f2   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a6f6   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a6ff   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a70e   4510
	defb 089h,020h,00eh,0a2h,012h	;a712   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a718   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a71c   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a732   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a73b   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a744   4530
	defb 089h,020h,00eh,09eh,011h	;a748   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a74e   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a752   FOR I=1 TO 100:
	defb 083h,03ah	;a75d   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a75f   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a765   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a769   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a772   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a786   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a78c   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a790   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a79d   4780
	defb 041h,0efh,048h,028h,013h,029h	;a7a1   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a7a8   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a7ac   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a7b6    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a7bb   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a7bf   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a7cb   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a7d5    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a7dd   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a7e1   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a7ec   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a7fc   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a802   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a806   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a80f   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a827
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a833   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a837   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a83f    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a844   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a84a   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a84e   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a856    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a85b   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;a862   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a866   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a878   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a87c   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a887   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a88b   COPY(56,68)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a8a3
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a8aa   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a8ae   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a8b8   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a8c2   4865
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a8c6   COPY(184,80+I*16)-(219,95+I*16),1 TO (56,68),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a8de
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a8f2   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a8f6   COPY(112,80)-(143,95),3 TO (56,68),0:
	defb 02ch,00fh,044h,029h,02ch,011h,03ah	;a90e
	defb 083h,020h,049h,02ch,04bh	;a915   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a91b   4871
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a91f   COPY(184,112)-(219,127),1 TO (56,68),0,TPSET
	defb 02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a937
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a941   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a945   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,098h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a94f   COPY(152+I*16,128)-(167+I*16,143),1 TO (63,68),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03fh,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a967
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a97b   4873
	defb 083h	;a97f   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a981   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a985   COPY(112,80)-(143,95),3 TO (56,68),0
	defb 02ch,00fh,044h,029h,02ch,011h	;a99d
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a9a4   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;a9a8   FOR I=0 TO 5
	defb 000h
l4880_fin:

; El calambrazo: baja por la pantalla
l4890:	defw l4890_fin,4890		;a9b2   4890
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,057h,0f1h,049h,0f3h,019h,029h	;a9b6   COPY(152,80+I*8)-(183,87+I*8),1 TO (56,80+I*8),0,TPSET
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;a9ce
	defb 000h
l4890_fin:

; El calambrazo
l4900:	defw l4900_fin,4900		;a9e4   4900
	defb 083h	;a9e8   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a9ea   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h	;a9ee   FOR I=0 TO 6
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a9f8   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;a9fc   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,68+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,0f1h,049h,0f3h,019h,029h,02ch,011h	;aa14
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;aa27   4930
	defb 083h	;aa2b   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;aa2d   4940
	defb 089h,020h,00eh,0a6h,00eh	;aa31   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;aa37   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;aa3b   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:
l4960:	defw l4960_fin,4960		;aa4f   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h,02ch,00eh,0a4h,006h	;aa53   ON E(13) GOTO 4961,4962,1700
	defb 000h
l4960_fin:

; Lo que puede soltar: el rifle electrico o la espada electrica
l4961:	defw l4961_fin,4961		;aa69   4961
	defb 041h,024h,0efh,022h,0b4h,0dah,0b8h,0c4h,0dbh,0d7h,0b2h,0cch,0d9h,022h,03ah	;aa6d   A$="エレクトロライフル":
	defb 089h,020h,00eh,06ah,013h	;aa7c   GOTO 4970
	defb 000h
l4961_fin:
;     Electro Rifle
l4962:	defw l4962_fin,4962		;aa82   4962
	defb 041h,024h,0efh,022h,0b4h,0dah,0b8h,0c4h,0d8h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,022h,03ah	;aa86   A$="エレクトリックカッター":
	defb 089h,020h,00eh,06ah,013h	;aa97   GOTO 4970
	defb 000h
l4962_fin:
;     Electric Cutter

; Un arma entre los restos
l4970:	defw l4970_fin,4970		;aa9d   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;aaa1   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;aaaa   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;aabd   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;aac1   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;aaca   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;aada   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;aade   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;aae4   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;aaea   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;aaee   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;aafc    280
	defb 000h
l4980_fin:

; Escribe el nombre en su renglon: arma o espada
l4985:	defw l4985_fin,4985		;ab01   4985
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07ah,013h,02ch,00eh,07bh,013h	;ab05   ON E(13) GOTO 4986,4987
	defb 000h
l4985_fin:

; Un arma entre los restos
l4986:	defw l4986_fin,4986		;ab17   4986
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;ab1b   PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;ab24   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,07eh,013h	;ab3a   GOTO 4990
	defb 000h
l4986_fin:
l4987:	defw l4987_fin,4987		;ab40   4987
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;ab44   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;ab4d   PRINT#1,USING"&         &";A$
	defb 000h
l4987_fin:

; Y se lo pone, con su fuerza
l4990:	defw l4990_fin,4990		;ab63   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h	;ab67   ON E(13) GOTO 4991,4992
	defb 000h
l4990_fin:

; Un arma entre los restos
l4991:	defw l4991_fin,4991		;ab79   4991
	defb 048h,028h,00fh,012h,029h,0efh,00fh,00ah,03ah	;ab7d   H(18)=10:
	defb 048h,028h,015h,029h,0efh,01ch,0d8h,004h,03ah	;ab86   H(4)=1240:
	defb 048h,028h,016h,029h,0efh,00fh,064h,03ah	;ab8f   H(5)=100:
	defb 089h,020h,00eh,018h,001h	;ab97   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;ab9d   4992
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00bh,03ah	;aba1   H(19)=11:
	defb 048h,028h,017h,029h,0efh,01ch,046h,005h,03ah	;abaa   H(6)=1350:
	defb 048h,028h,018h,029h,0efh,00fh,064h,03ah	;abb3   H(7)=100:
	defb 089h,020h,00eh,018h,001h	;abbb   GOTO 280
	defb 000h
l4992_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;abc1   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;abc5   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:

; Al perder, la vieja se rie
l5105:	defw l5105_fin,5105		;abdb   5105
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh,022h,020h,0dah	;abdf   IF MS$="フ゛ルーストーン" THEN
	defb 020h,00eh,0d6h,006h	;abf1    1750
	defb 000h
l5105_fin:
;     Blue Stone

; Randar muere: treinta explosiones, y al programa OVER
l5110:	defw l5110_fin,5110		;abf6   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;abfa   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;ac03   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;ac0e   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;ac12   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;ac1e   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;ac2b   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;ac2f   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;ac3a   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;ac3e   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;ac4d   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;ac5c   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;ac60   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;ac78
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;ac8f   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;ac93   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;ac9c   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;aca5   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;acab   5170
	defb 083h	;acaf   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;acb1   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;acb5   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;acc0   FOR I=1 TO 2000:
	defb 083h	;accc   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;acce   5176
	defb 05fh,043h,04ch,052h,053h,044h	;acd2   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;acd9   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;acdd   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; El teletransporte: sin licencia no funciona
l5200:	defw l5200_fin,5200		;acea   5200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0ddh,0bfh,0b3h,0bfh,0b3h,0c1h	;acee   '●●●● テンソウソウチ
	defb 000h
l5200_fin:
l5210:	defw l5210_fin,5210		;acfe   5210
	defb 08bh,020h,048h,028h,00fh,019h,029h,0efh,012h,020h,0dah	;ad02   IF H(25)=1 THEN
	defb 020h,00eh,082h,014h	;ad0d    5250
	defb 000h
l5210_fin:
l5220:	defw l5220_fin,5220		;ad12   5220
	defb 042h,024h,0efh,022h,0d7h,0b2h,0beh,0ddh,0bdh,0a6h,020h,0d3h,0afh,0c3h,0b2h,0c5h,0b2h,0cbh,0c4h,0cah,0a4h,052h,0dch,0b0h	;ad16   B$="ライセンスヲ モッテイナイヒトハ、Rワーフ゜テ゛キマセン。 アシカラス゛。E"
	defb 0cch,0dfh,0c3h,0deh,0b7h,0cfh,0beh,0ddh,0a1h,020h,0b1h,0bch,0b6h,0d7h,0bdh,0deh,0a1h,045h,022h	;ad2e
	defb 000h
l5220_fin:
;     QUIEN NO TIENE LICENCIA / NO SE PUEDE TELETRANSPORTAR. LO SIENTO.
l5230:	defw l5230_fin,5230		;ad42   5230
	defb 08dh,020h,00eh,06ch,007h,03ah	;ad46   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;ad4c   GOTO 1190
	defb 000h
l5230_fin:
l5250:	defw l5250_fin,5250		;ad52   5250
	defb 042h,024h,0efh,022h,0d7h,0b2h,0beh,0ddh,0bdh,0a4h,0b6h,0b8h,0c6h,0ddh,04fh,04bh,021h,052h,0b3h,0d9h,0beh,0b2h,0c6h,020h	;ad56   B$="ライセンス、カクニンOK!Rウルセイニ ワーフ゜シマス。E"
	defb 0dch,0b0h,0cch,0dfh,0bch,0cfh,0bdh,0a1h,045h,022h	;ad6e
	defb 000h
l5250_fin:
;     LICENCIA CORRECTA! / SALTO A URU.

; Randar parpadea y sale en Uru
l5260:	defw l5260_fin,5260		;ad79   5260
	defb 08dh,020h,00eh,06ch,007h	;ad7d   GOSUB 1900
	defb 000h
l5260_fin:
l5270:	defw l5270_fin,5270		;ad83   5270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h	;ad87   FOR I=1 TO 50
	defb 000h
l5270_fin:
l5280:	defw l5280_fin,5280		;ad92   5280
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h	;ad96   PUTSPRITE 1,(64,72),,1
	defb 000h
l5280_fin:
l5290:	defw l5290_fin,5290		;ada6   5290
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;adaa   PUTSPRITE 1,(0,215):
	defb 083h	;adb6   NEXT
	defb 000h
l5290_fin:
l5295:	defw l5295_fin,5295		;adb8   5295
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;adbc   LINE(16,161)-(239,192),0,BF
	defb 000h
l5295_fin:
l5300:	defw l5300_fin,5300		;add2   5300
	defb 058h,059h,0efh,00ch,02bh,0d8h,03ah	;add6   XY=&HD82B:
	defb 089h,020h,00eh,044h,016h	;addd   GOTO 5700
	defb 000h
l5300_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;ade3   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;ade7   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;adfd   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ae01   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;ae19
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;ae1b   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;ae1f   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ae27   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ae2b   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ae43
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ae5c   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ae60   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ae78
	defb 00fh,011h,029h	;ae90
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;ae94   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;ae98   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;aeb0
	defb 00fh,019h,029h	;aec8
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;aecc   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;aed0   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;aee8
	defb 00fh,021h,029h	;af00
	defb 000h
l5560_fin:

; Los mandos, el planeta y la casilla
l5570:	defw l5570_fin,5570		;af04   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,058h,059h	;af08   PRINT#2,T1;T2;M4;XY
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;af18   5580
	defb 0b4h,020h,023h,013h	;af1c   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;af21   5590
	defb 08eh	;af25   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;af27   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;af2b   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;af41   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;af45   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;af5e   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;af62   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;af6a   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;af6e   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;af86
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;af9f   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;afa3   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;afbb
	defb 00fh,011h,029h	;afd3
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;afd7   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;afdb   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;aff3
	defb 00fh,019h,029h	;b00b
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;b00f   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;b013   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;b02b
	defb 00fh,021h,029h	;b043
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;b047   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;b04b   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;b05b   5680
	defb 0b4h,020h,023h,013h	;b05f   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;b064   5690
	defb 08eh	;b068   RETURN
	defb 000h
l5690_fin:

; Al espacio o al pueblo
l5700:	defw l5700_fin,5700		;b06a   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;b06e   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Al espacio, o al edificio?
l5710:	defw l5710_fin,5710		;b084   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;b088   PUTSPRITE 1,(0,215)
	defb 000h
l5710_fin:

; A Uru o al campo
l5715:	defw l5715_fin,5715		;b094   5715
	defb 08dh,020h,00eh,06ch,020h,03ah	;b098   GOSUB 8300:
	defb 08dh,020h,00eh,07ch,015h	;b09e   GOSUB 5500
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;b0a4   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;b0a8   ON ERROR GOTO 5800
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;b0b2   5730
	defb 08bh,020h,058h,059h,0efh,00ch,02bh,0d8h,020h,0dah	;b0b6   IF XY=&HD82B THEN
	defb 020h,08ah,020h,022h,055h,052h,055h,02dh,043h,02eh,042h,041h,053h,022h	;b0c0    RUN "URU-C.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;b0cf   5740
	defb 08ah,020h,022h,04ah,049h,04eh,02dh,046h,02eh,042h,041h,053h,022h	;b0d3   RUN "JIN-F.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;b0e1   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;b0e5   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;b0f6   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;b0fa   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;b103   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;b118   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;b11c   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;b125   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;b13e   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;b142   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;b14b   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;b163   5840
	defb 0a7h,020h,00eh,0dah,016h	;b167   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;b16d   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b171   FOR I=1 TO 100:
	defb 083h	;b17c   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;b17e   5860
	defb 041h,024h,0efh,0ech	;b182   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;b187   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b18b   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;b198    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;b19d   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;b1a4   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;b1a8   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;b1b1    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;b1b6   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b1ba   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;b1d0   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;b1d4   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;b1de   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;b1e4   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;b1e8   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;b1fb   8010
	defb 084h,020h,032h,02ch,030h,02ch,033h,02ch,020h,030h,02ch,032h,02ch,030h,02ch,020h,031h,02ch,035h,02ch,035h,02ch,020h,034h	;b1ff   DATA 2,0,3, 0,2,0, 1,5,5, 4,2,6, 7,7,7, 5,0,0, 7,6,0, 1,0,1
	defb 02ch,032h,02ch,036h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;b217
	defb 030h,02ch,020h,031h,02ch,030h,02ch,031h	;b22f
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b238   8020
	defb 084h,020h,030h,02ch,034h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;b23c   DATA 0,4,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;b254
	defb 030h	;b26c
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;b26e   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b272   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b286   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b28a   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b2a2
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;b2b3   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;b2b7   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b2cf
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;b2d9   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;b2dd   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;b2f5
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b30e   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;b312   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;b32a
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b343   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;b347   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;b35f
	defb 043h	;b377
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;b379   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;b37d   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;b395
	defb 046h	;b3ad
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;b3af   8090
	defb 03ah,08fh,0e6h	;b3b3   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;b3b7   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b3bb   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b3d3
	defb 034h	;b3eb
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;b3ed   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;b3f1   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;b409
	defb 035h	;b421
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;b423   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b427   '●●●● M.S DATA
	defb 000h
l8200_fin:

; ホエールン: 410 puntos, ataque 590, defensa 950, falla el 30 %
l8210:	defw l8210_fin,8210		;b438   8210
	defb 084h,020h,030h,02ch,034h,031h,030h,02ch,035h,039h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,039h,035h,030h	;b43c   DATA 0,410,590,0,0,0,60,950,0,50,1,0,0,30,       52,63,6
	defb 02ch,030h,02ch,035h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,035h,032h	;b454
	defb 02ch,036h,033h,02ch,036h	;b46c
	defb 000h
l8210_fin:

; イミテート: 900 puntos, ataque 600, defensa 950, falla el 20 %; de lo que deja, el 4 % es un arma
l8220:	defw l8220_fin,8220		;b472   8220
	defb 084h,020h,030h,02ch,039h,030h,030h,02ch,036h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,039h,035h,030h	;b476   DATA 0,900,600,0,0,0,10,950,30,100,0,4,1,20,     64,78,4
	defb 02ch,033h,030h,02ch,031h,030h,030h,02ch,030h,02ch,034h,02ch,031h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,036h,034h	;b48e
	defb 02ch,037h,038h,02ch,034h	;b4a6
	defb 000h
l8220_fin:

; スケレッツ: 200 puntos, ataque 450, defensa 640, falla el 35 %
l8230:	defw l8230_fin,8230		;b4ac   8230
	defb 084h,020h,030h,02ch,032h,030h,030h,02ch,034h,035h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,02ch,036h,034h,030h,02ch	;b4b0   DATA 0,200,450,0,0,0,5,640,0,0,0,0,0,35,         64,86,3
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,035h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h,034h	;b4c8
	defb 02ch,038h,036h,02ch,033h	;b4e0
	defb 000h
l8230_fin:

; ニントウ: 580 puntos, ataque 560 y 600, defensa 920, falla el 20 %; de lo que deja, el 4 % es un arma
l8231:	defw l8231_fin,8231		;b4e6   8231
	defb 084h,020h,030h,02ch,035h,038h,030h,02ch,035h,036h,030h,02ch,036h,030h,030h,02ch,030h,02ch,030h,02ch,037h,030h,02ch,039h	;b4ea   DATA 0,580,560,600,0,0,70,920,-20,20,1,4,2,20,   69,71,5
	defb 032h,030h,02ch,02dh,032h,030h,02ch,032h,030h,02ch,031h,02ch,034h,02ch,032h,02ch,032h,030h,02ch,020h,020h,020h,036h,039h	;b502
	defb 02ch,037h,031h,02ch,035h	;b51a
	defb 000h
l8231_fin:

; フルーストーン: 500 puntos, ataque 1700, defensa 1600, falla el 5 %; de lo que deja, el 100 % es un arma
l8232:	defw l8232_fin,8232		;b520   8232
	defb 084h,020h,030h,02ch,035h,030h,030h,02ch,031h,037h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,02ch,031h,036h,030h	;b524   DATA 0,500,1700,0,0,0,5,1600,0,0,1,100,3,5,      50,72,5
	defb 030h,02ch,030h,02ch,030h,02ch,031h,02ch,031h,030h,030h,02ch,033h,02ch,035h,02ch,020h,020h,020h,020h,020h,020h,035h,030h	;b53c
	defb 02ch,037h,032h,02ch,035h	;b554
	defb 000h
l8232_fin:

; Los nombres de los cinco enemigos
l8240:	defw l8240_fin,8240		;b55a   8240
	defb 084h,020h,0ceh,0b4h,0b0h,0d9h,0ddh,02ch,0b2h,0d0h,0c3h,0b0h,0c4h,02ch,0bdh,0b9h,0dah,0afh,0c2h,02ch,0c6h,0ddh,0c4h,0deh	;b55e   DATA ホエールン,イミテート,スケレッツ,ニント゛ウ,フ゛ルーストーン
	defb 0b3h,02ch,0cch,0deh,0d9h,0b0h,0bdh,0c4h,0b0h,0ddh	;b576
	defb 000h
l8240_fin:
;     Hoeerun ("Ballena")
;     Imitate
;     Sukerettsu ("Esqueletos")
;     Nindou
;     Blue Stone

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b581   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b585   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b598   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b59c   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b5b4
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b5be   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b5c2   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b5d4   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b5d8   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b5e8   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b5ec   FOR I=1 TO 600:
	defb 083h	;b5f8   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b5fa   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b5fe   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b605   8340
	defb 08eh	;b609   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b60b
