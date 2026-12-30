; RANDAR II - MSX2 (COMPILE, 1989) - SIZ-C.BAS: la cueva de Shizukani, 484 lineas
; Es el fichero SIZ-C.BAS. El mismo programa, solo en texto: src/siz_c.bas. Generado por tools/programa.py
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


; La cueva del planeta Shizukani
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ SIZ-C.BAS ]
	defb 05bh,020h,053h,049h,05ah,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h	;805c   '
	defb 000h
l30_fin:

; Los enemigos, el suelo, los disparos y el mapa
l40:	defw l40_fin,40		;8060   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8064   SETPAGE,3:
	defb 09fh,03ah	;806c   CLS:
	defb 0cfh,020h,022h,045h,02dh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-2.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;807c   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8080   _BIRON(3,0,1,0)
	defb 000h
l45_fin:

; El dibujo de la cueva
l50:	defw l50_fin,50		;8090   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8094   SETPAGE,3:
	defb 09fh,03ah	;809c   CLS:
	defb 0cfh,020h,022h,043h,02dh,053h,049h,05ah,02eh,043h,04fh,04dh,022h,02ch,053h	;809e   BLOAD "C-SIZ.COM",S
	defb 000h
l50_fin:

; Los enemigos, el suelo, los disparos y el mapa
l55:	defw l55_fin,55		;80ae   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80b2   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;80c2   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;80c6   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:

; El mapa
l65:	defw l65_fin,65		;80dd   65
	defb 0cfh,020h,022h,043h,02dh,053h,049h,05ah,02eh,04dh,041h,050h,022h	;80e1   BLOAD "C-SIZ.MAP"
	defb 000h
l65_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;80ef   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;80f3   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80fb   80
	defb 0cdh,0b7h,0efh,013h,03ah	;80ff   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;8104   DIM H(35),E(15)
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;8112   85
	defb 08dh,020h,00eh,0e0h,015h	;8116   GOSUB 5600
	defb 000h
l85_fin:

; Sin el Dark Light, el codigo que solo ensenia lo que se tiene al lado
l90:	defw l90_fin,90		;811c   90
	defb 08bh,020h,048h,028h,00fh,015h,029h,0efh,011h,020h,0dah	;8120   IF H(21)=0 THEN
	defb 020h,0cfh,020h,022h,044h,04eh,031h,02eh,042h,049h,04eh,022h	;812b    BLOAD "DN1.BIN"
	defb 000h
l90_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;8138   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;813c   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;814a   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;814e   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;8157   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;815b   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;8164   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8168   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;816f   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;8178   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;817c   '●●●● SCROOL DATA
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;8190   125
	defb 058h,059h,0efh,00ch,09ah,0d0h	;8194   XY=&HD09A
	defb 000h
l125_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;819b   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;819f   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;81b7
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;81b9   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;81bd   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;81d5
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;81d7   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;81db   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;81e3   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;81fb
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;8204   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;8208   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;8220
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;8226   161
	defb 041h,0efh,013h,03ah	;822a   A=2:
	defb 042h,0efh,019h,03ah	;822e   B=8:
	defb 089h,020h,00eh,0aah,000h	;8232   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;8238   162
	defb 041h,0efh,015h,03ah	;823c   A=4:
	defb 042h,0efh,015h,03ah	;8240   B=4:
	defb 089h,020h,00eh,0aah,000h	;8244   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;824a   163
	defb 041h,0efh,019h,03ah	;824e   A=8:
	defb 042h,0efh,013h,03ah	;8252   B=2:
	defb 089h,020h,00eh,0aah,000h	;8256   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;825c   164
	defb 041h,0efh,00fh,010h,03ah	;8260   A=16:
	defb 042h,0efh,012h	;8265   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;8269   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;826d   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8275   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;828d
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8295   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;8299   POKE &HCA14,B:
	defb 050h,0efh,012h	;82a1   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;82a5   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;82a9   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;82bb   210
	defb 08ch,020h,00eh,040h,01fh	;82bf   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;82c5   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;82c9   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;82d4   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;82dc   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;82e0   COLOR=(I,A,B,C):
	defb 083h	;82ec   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;82ee   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;82f2   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8305   250
	defb 08ch,020h,00eh,05eh,01fh	;8309   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;830f   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;8313   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;831d   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;8323   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;8327   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;8332   265
	defb 087h,020h,041h,024h,03ah	;8336   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;833b   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8351   270
	defb 083h,03ah	;8355   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;8357   SPRITE$(J)=B$:
	defb 083h	;8360   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8362   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;8366   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8370   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;8376   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;837a   FOR I=1 TO 16:
	defb 087h,020h,041h	;8385   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;8389   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;838d   A$=A$+CHR$(A):
	defb 083h	;8399   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;839b   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;839f   COLORSPRITE$(J)=A$:
	defb 083h	;83a9   NEXT
	defb 000h
l274_fin:

; La musica de la cueva
l275:	defw l275_fin,275		;83ab   275
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,029h	;83af   _SOUT(&HB)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;83ba   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;83be   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;83ce   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;83d2   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;83dd   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;83e1   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;83f9
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;83fb   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;83ff   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8417
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;8419   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;841d   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8425   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;843d
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;8446   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;844a   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;8454   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;845e   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8462   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;846b   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;8473   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;847b   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;847f   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8489   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8492   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;849b   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;849f   C=USR1(0):
	defb 083h	;84a7   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;84a9   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;84ad   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;84b5   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;84bd   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;84c1   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;84d1   340
	defb 089h,020h,00eh,0bch,002h	;84d5   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;84db   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;84df   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;84f4   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;84f8   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8510
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8517   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;851b   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8533
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;853a   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;853e   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8554   390
	defb 059h,0efh,012h,03ah	;8558   Y=1:
	defb 059h,031h,0efh,013h,03ah	;855c   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8561   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;8578   BA=0
	defb 000h
l390_fin:

; Se elige
l420:	defw l420_fin,420		;857d   420
	defb 08dh,020h,00eh,02ah,008h	;8581   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8587   430
	defb 08dh,020h,00eh,0eeh,007h	;858b   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8591   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8595   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;85a4   450
	defb 089h,020h,00eh,0a4h,001h	;85a8   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;85ae   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;85b2   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;85b8   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;85be   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;85c2   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;85d4   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;85d8   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;85e4   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85e8   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8600
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8607   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;860b   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8621   510
	defb 08eh	;8625   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;8627   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;862b   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;863d   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8641   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8659
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8660   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8664   COPY(192,112)-(255,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;867c
	defb 059h,0efh,012h	;8683   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8687   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;868b   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;86a2   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;86a6   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;86b7   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;86bb   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;86c9    Y=1:
	defb 089h,020h,00eh,026h,002h	;86ce   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;86d4   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;86d8   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;86e6    Y=2:
	defb 089h,020h,00eh,026h,002h	;86eb   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;86f1   590
	defb 08dh,020h,00eh,0eeh,007h	;86f5   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;86fb   600
	defb 08bh,020h,054h,033h,020h,0dah	;86ff   IF T3 THEN
	defb 020h,08eh	;8705    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8708   610
	defb 089h,020h,00eh,030h,002h	;870c   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;8712   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;8716   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8727   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;872b   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8737   640
	defb 08dh,020h,00eh,0d6h,001h	;873b   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8741   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8745   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8753   660
	defb 089h,020h,00eh,094h,002h	;8757   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;875d   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;8761   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;876f   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8773   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8783   720
	defb 08bh,020h,053h,020h,0dah	;8787   IF S THEN
	defb 020h,00eh,020h,003h	;878c    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8791   730
	defb 08dh,020h,00eh,0eeh,007h	;8795   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;879b   740
	defb 08bh,020h,054h,033h,020h,0dah	;879f   IF T3 THEN
	defb 020h,00eh,05eh,001h	;87a5    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;87aa   750
	defb 089h,020h,00eh,0bch,002h	;87ae   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;87b4   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;87b8   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;87c0   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;87c4   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;87dc
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;87ea   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;87ee   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;87f8   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;87fc   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;8808   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;880e   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8812   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;881b   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8824   850
	defb 089h,020h,00eh,01ah,004h	;8828   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;882e   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8832   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;883f   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8843   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;884e   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8854   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8858   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8861   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8869   890
	defb 089h,020h,00eh,01ah,004h	;886d   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8873   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8877   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8883   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8887   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8893   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8899   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;889d   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;88a6   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;88af   930
	defb 089h,020h,00eh,01ah,004h	;88b3   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;88b9   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;88bd   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;88c9   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;88cd   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;88d8   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;88de   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;88e2   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;88eb   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;88f3   970
	defb 089h,020h,00eh,01ah,004h	;88f7   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;88fd   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;8901   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; Por donde se pasa
l1010:	defw l1010_fin,1010		;8914   1010
	defb 08bh,020h,041h,0efh,011h,020h,0f7h,020h,041h,0eeh,00fh,01ch,020h,0dah	;8918   IF A=0 OR A>28 THEN
	defb 020h,08eh	;8926    RETURN
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8929   1020
	defb 08eh,020h,00eh,0bch,002h	;892d   RETURN 700
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8933   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8937   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8949   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;894d   A=USR1(0)
	defb 000h
l1060_fin:

; La salida
l1070:	defw l1070_fin,1070		;8955   1070
	defb 08bh,020h,058h,059h,0efh,00ch,0cch,0d0h,020h,0dah	;8959   IF XY=&HD0CC THEN
	defb 020h,00eh,044h,016h	;8963    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;8968   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;896c   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;897d   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8984    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8989   1090
	defb 089h,020h,00eh,0bch,002h	;898d   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8993   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8997   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 0
l1170:	defw l1170_fin,1170		;89a5   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,011h,020h,0dah	;89a9   IF PEEK(XY)=0 THEN
	defb 020h,00eh,000h,005h	;89b5    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;89ba   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;89be   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;89c7   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.
l1190:	defw l1190_fin,1190		;89de   1190
	defb 03ah,08fh,0e6h	;89e2   '
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;89e6   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;89ea   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;89fb    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8a00   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8a04   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8a15    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8a1a   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8a1e   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8a32    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8a37   1230
	defb 089h,020h,00eh,0b0h,004h	;8a3b   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8a41   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8a45   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8a5b   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8a5f   FOR I=1 TO 100:
	defb 083h	;8a6a   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8a6c   1260
	defb 089h,020h,00eh,0bch,002h	;8a70   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8a76   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a7a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8a83   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8a97   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8a9b   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre
l1290:	defw l1290_fin,1290		;8aa6   1290
	defb 0d6h,028h,011h,02ch,00fh,020h,029h,0f2h,028h,00fh,00fh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;8aaa   COPY(0,32)-(15,47),2 TO (64,72),0
	defb 00fh,048h,029h,02ch,011h	;8ac2
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8ac8   1300
	defb 098h,020h,058h,059h,02ch,00fh,020h	;8acc   POKE XY,32
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8ad4   1310
	defb 08bh,020h,058h,059h,0efh,00ch,023h,0d3h,020h,0dah	;8ad8   IF XY=&HD323 THEN
	defb 020h,00eh,03ch,005h	;8ae2    1340
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8ae7   1320
	defb 08bh,020h,058h,059h,0efh,00ch,06dh,0d3h,020h,0dah	;8aeb   IF XY=&HD36D THEN
	defb 020h,00eh,078h,005h	;8af5    1400
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8afa   1330
	defb 08bh,020h,048h,028h,00fh,015h,029h,0efh,012h,020h,0dah	;8afe   IF H(21)=1 THEN
	defb 020h,00eh,0dch,005h,020h	;8b09    1500 
	defb 03ah,0a1h,020h,00eh,00eh,006h	;8b0e   ELSE 1550
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8b15   1340
	defb 041h,0efh,00fh,064h,03ah	;8b19   A=100:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b1e   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,047h,04fh,04ch,044h,091h	;8b27   PRINT#1,MID$(STR$(A),2,3)+"GOLDありました。"
	defb 0f8h,0efh,09ch,0e0h,0a1h,022h	;8b3f
	defb 000h
l1340_fin:
;     GOLD habia.

; Dinero
l1350:	defw l1350_fin,1350		;8b46   1350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8b4a   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,08fh,0e3h,095h,097h,0efh,09dh,0a1h,022h	;8b53   PRINT#1,"ひろっておきます。"
	defb 000h
l1350_fin:
;     Te lo llevas.
l1360:	defw l1360_fin,1360		;8b63   1360
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,041h,03ah	;8b67   H(13)=H(13)+A:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8b75   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8b84    H(13)=99990
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8b91   1370
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8b95   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8b9e   PRINT#1,USING"#####";H(13)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8bb1   1380
	defb 089h,020h,00eh,0a6h,004h	;8bb5   GOTO 1190
	defb 000h
l1380_fin:

; Sugunaoru: cura todo el danio, y desaparece
l1400:	defw l1400_fin,1400		;8bbb   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8bbf   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8bc8   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8bde   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8be2   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8bed   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8bfd   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8c01   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8c0b    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8c10   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8c14   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8c20   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8c24   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8c2e    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8c36   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8c3c   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8c43   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8c47   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8c50   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8c68
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8c6d   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8c71   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8c7a   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8c92
	defb 089h,020h,00eh,0a6h,004h	;8c93   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; El del Seeker, ya vacio
l1500:	defw l1500_fin,1500		;8c99   1500
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8c9d   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,0a1h,022h	;8ca6   PRINT#1,"しかし なかは からっほ゜た゛った。":
	defb 03ah	;8cbe
	defb 089h,020h,00eh,0a6h,004h	;8cbf   GOTO 1190
	defb 000h
l1500_fin:
;     Pero estaba vacio.

; El Dark Light: desde ahora se ve toda la cueva
l1550:	defw l1550_fin,1550		;8cc5   1550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8cc9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0b0h,0b8h,0d7h,0b2h,0c4h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;8cd2   PRINT#1,"タ゛ークライトを みつけました。"
	defb 000h
l1550_fin:
;     Has encontrado la Dark Light.
l1560:	defw l1560_fin,1560		;8ce9   1560
	defb 048h,028h,00fh,015h,029h,0efh,012h,03ah	;8ced   H(21)=1:
	defb 0d6h,028h,00fh,0f0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,00fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,0b8h,02ch	;8cf5   COPY(240,0)-(255,15),1 TO (184,112),0
	defb 00fh,070h,029h,02ch,011h	;8d0d
	defb 000h
l1560_fin:

; Cambia el codigo que mueve el mapa y repinta la ventana entera
l1570:	defw l1570_fin,1570		;8d13   1570
	defb 0cfh,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;8d17   BLOAD"HM1.BIN"
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8d22   1580
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,099h,03ah	;8d26   MP=XY-153:
	defb 058h,0efh,00fh,010h,03ah	;8d2f   X=16:
	defb 059h,0efh,00fh,040h	;8d34   Y=64
	defb 000h
l1580_fin:
l1581:	defw l1581_fin,1581		;8d39   1581
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,018h,03ah	;8d3d   FOR J=1 TO 7:
	defb 082h,020h,049h,0efh,04dh,050h,020h,0d9h,020h,04dh,050h,0f1h,017h	;8d47   FOR I=MP TO MP+6
	defb 000h
l1581_fin:
l1582:	defw l1582_fin,1582		;8d55   1582
	defb 041h,0efh,0ffh,097h,028h,049h,029h,03ah	;8d59   A=PEEK(I):
	defb 056h,0efh,011h	;8d61   V=0
	defb 000h
l1582_fin:
l1583:	defw l1583_fin,1583		;8d65   1583
	defb 08bh,020h,041h,0eeh,00fh,01fh,020h,0dah	;8d69   IF A>31 THEN
	defb 020h,056h,0efh,013h,03ah	;8d71    V=2:
	defb 041h,0efh,041h,0f2h,00fh,020h,03ah	;8d76   A=A-32:
	defb 089h,020h,00eh,036h,006h	;8d7d   GOTO 1590
	defb 000h
l1583_fin:
l1584:	defw l1584_fin,1584		;8d83   1584
	defb 08bh,020h,041h,0eeh,00fh,00fh,020h,0dah	;8d87   IF A>15 THEN
	defb 020h,056h,0efh,012h,03ah	;8d8f    V=1:
	defb 041h,0efh,041h,0f2h,00fh,010h	;8d94   A=A-16
	defb 000h
l1584_fin:
l1590:	defw l1590_fin,1590		;8d9b   1590
	defb 0d6h,028h,041h,0f3h,00fh,010h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,056h,0f3h	;8d9f   COPY(A*16,V*16)-(A*16+15,V*16+15),2 TO (X,Y),2
	defb 00fh,010h,0f1h,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,058h,02ch,059h,029h,02ch,013h	;8db7
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8dca   1600
	defb 058h,0efh,058h,0f1h,00fh,010h,03ah	;8dce   X=X+16:
	defb 083h	;8dd5   NEXT
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8dd7   1610
	defb 04dh,050h,0efh,04dh,050h,0f1h,00fh,032h,03ah	;8ddb   MP=MP+50:
	defb 058h,0efh,00fh,010h,03ah	;8de4   X=16:
	defb 059h,0efh,059h,0f1h,00fh,010h,03ah	;8de9   Y=Y+16:
	defb 083h	;8df0   NEXT
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8df2   1620
	defb 0d6h,028h,00fh,010h,02ch,00fh,040h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0afh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,010h	;8df6   COPY(16,64)-(127,175),2 TO (16,24),0
	defb 02ch,00fh,018h,029h,02ch,011h	;8e0e
	defb 000h
l1620_fin:

; Vuelve a mirar que hay alrededor
l1640:	defw l1640_fin,1640		;8e15   1640
	defb 089h,020h,00eh,0a6h,004h	;8e19   GOTO 1190
	defb 000h
l1640_fin:

; Los botones
l2030:	defw l2030_fin,2030		;8e1f   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8e23   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8e3a   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8e3e   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8e50    T3=1:
	defb 089h,020h,00eh,016h,008h	;8e56   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8e5c   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8e60   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8e75    T3=2:
	defb 089h,020h,00eh,016h,008h	;8e7b   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8e81   2060
	defb 054h,033h,0efh,011h,03ah	;8e85   T3=0:
	defb 08eh	;8e8a   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8e8c   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8e90   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8e99    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8e9e   2080
	defb 08eh	;8ea2   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8ea4   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8ea8   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8ec0
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8ec6   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8eca   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8edb   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8edf   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8ee8    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8eed   2120
	defb 08eh	;8ef1   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8ef3   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8ef7   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8f05    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8f0c   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8f12   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8f16   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8f25    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8f2c   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8f32   2150
	defb 08eh	;8f36   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8f38   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8f3c   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8f53   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8f57   FOR I=1 TO 10:
	defb 083h,03ah	;8f62   NEXT:
	defb 08eh	;8f64   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8f66   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8f6a   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8f6e   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8f72   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8f81   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8f85   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8f8f   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8f93   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8f9f   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8fab   COLOR=(5,7,7,7):
	defb 083h	;8fb7   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;8fb9   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;8fbd   B=INT(RND(1)*5+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8fcd   2210
	defb 08ch,020h,00eh,030h,020h	;8fd1   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8fd7   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8fdb   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;8fe5   READ MS$:
	defb 083h	;8feb   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;8fed   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;8ff1   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;9009
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;900b   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;900f   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;9015   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;901b   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;901f   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;9025   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;902b   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;902f   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;9035   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;903b   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;903f   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;9045   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;904b   2265
	defb 08ch,020h,00eh,028h,020h	;904f   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;9055   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;9059   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9064   READ E(I):
	defb 083h,03ah	;906b   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;906d   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9078   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;907c   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;9090   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;90a2   2290
	defb 08dh,020h,00eh,0f4h,001h	;90a6   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;90ac   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;90b0   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;90bb   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90bf   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;90c8   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;90df   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;90e3   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;90ec   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;9101   2320
	defb 0d6h,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,07fh,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,060h	;9105   COPY(16,24)-(127,135),0 TO (96,0),3
	defb 02ch,011h,029h,02ch,014h	;911d
	defb 000h
l2320_fin:
l2325:	defw l2325_fin,2325		;9123   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;9127   PUTSPRITE 1,(0,215)
	defb 000h
l2325_fin:
l2330:	defw l2330_fin,2330		;9133   2330
	defb 041h,0efh,0ddh,028h,011h,029h	;9137   A=USR(0)
	defb 000h
l2330_fin:
l2335:	defw l2335_fin,2335		;913e   2335
	defb 095h,020h,042h,020h,089h,020h,00eh,024h,009h,02ch,00eh,025h,009h,02ch,00eh,026h,009h,02ch,00eh,028h,009h,02ch,00eh,029h	;9142   ON B GOTO 2340,2341,2342,2344,2345
	defb 009h	;915a
	defb 000h
l2335_fin:
l2340:	defw l2340_fin,2340		;915c   2340
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;9160   COPY(0,0)-(63,63),1 TO (40,48),0:
	defb 030h,029h,02ch,011h,03ah	;9178
	defb 089h,020h,00eh,038h,009h	;917d   GOTO 2360
	defb 000h
l2340_fin:
l2341:	defw l2341_fin,2341		;9183   2341
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9187   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;919f
	defb 089h,020h,00eh,038h,009h	;91a5   GOTO 2360
	defb 000h
l2341_fin:
l2342:	defw l2342_fin,2342		;91ab   2342
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;91af   COPY(128,0)-(191,63),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;91c7
	defb 089h,020h,00eh,038h,009h	;91cd   GOTO 2360
	defb 000h
l2342_fin:
l2344:	defw l2344_fin,2344		;91d3   2344
	defb 0d6h,028h,011h,02ch,00fh,044h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;91d7   COPY(0,68)-(63,143),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;91ef
	defb 089h,020h,00eh,038h,009h	;91f5   GOTO 2360
	defb 000h
l2344_fin:
l2345:	defw l2345_fin,2345		;91fb   2345
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,07fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;91ff   COPY(64,64)-(127,143),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9217
	defb 000h
l2345_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;921e   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9222   FOR I=1 TO 100:
	defb 083h	;922d   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;922f   2370
	defb 054h,053h,0efh,011h,03ah	;9233   TS=0:
	defb 053h,031h,0efh,012h,03ah	;9238   S1=1:
	defb 053h,032h,0efh,012h,03ah	;923d   S2=1:
	defb 042h,041h,0efh,012h	;9242   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9247   2380
	defb 03ah,08fh,0e6h	;924b   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;924f   2390
	defb 03ah,08fh,0e6h	;9253   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;9257   2430
	defb 08dh,020h,00eh,0f4h,001h	;925b   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;9261   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;9265   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;927d
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9284   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9288   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;92a0
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;92a7   2460
	defb 059h,0efh,012h,03ah	;92ab   Y=1:
	defb 059h,031h,0efh,015h,03ah	;92af   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;92b4   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;92cb   2470
	defb 03ah,08fh,0e6h	;92cf   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;92d3   2480
	defb 08dh,020h,00eh,02ah,008h	;92d7   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;92dd   2490
	defb 08dh,020h,00eh,0eeh,007h	;92e1   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;92e7   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;92eb   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9300   2510
	defb 08dh,020h,00eh,0d6h,001h	;9304   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;930a   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;930e   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9324   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;9328   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9333   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9337   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;9348   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;934c   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;935c    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;9361   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9365   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;936e   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;9385   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;938b   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;938f   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9396   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;939f   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica de la cueva otra vez
l2575:	defw l2575_fin,2575		;93b6   2575
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;93ba   _SOUT(&HB,0)
	defb 000h
l2575_fin:

; Ha escapado: otra vez al mapa
l2580:	defw l2580_fin,2580		;93c7   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;93cb   FOR I=1 TO 100:
	defb 083h	;93d6   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;93d8   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;93dc   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;93f2   2590
	defb 089h,020h,00eh,018h,001h	;93f6   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;93fc   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;9400   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;940a   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;940e   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9417   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;942a   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;942e   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;9439   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;943d   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9455
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;945c   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9460   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;946a   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;946e   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9486
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9497   2650
	defb 083h,03ah	;949b   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;949d   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;94b5
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;94c7   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;94cb   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;94d5   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;94d9   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;94f1
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9509
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9516   2680
	defb 083h	;951a   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;951c   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9520   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;952a   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;952e   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9546
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;954d   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9551   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9569
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;957d   2730
	defb 083h	;9581   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9583   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9587   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;959f
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;95a6   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;95aa   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;95b2   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;95ba   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;95c2   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;95c8   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;95cc   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;95d7   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;95db   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;95e4    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;95e9   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;95ed   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;95f6   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;960b   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;9611   3030
	defb 08ch,020h,00eh,03ah,020h	;9615   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;961b   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;961f   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;962d   READ V:
	defb 083h	;9631   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;9633   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9637   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9640   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;9653   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9657   _SOUT(&H25)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;9662   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9666   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;967e
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9685   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9689   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;96a1
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;96b2   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;96b6   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;96ce
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;96d5   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;96d9   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;96f1
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9702   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9706   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;971e
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9725   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9729   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9741
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9752   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9756   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;976e
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9778   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;977c   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9794
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;979b   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;979f   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;97b7
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;97be   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;97c2   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;97da
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;97e4   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;97e8   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9800
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9807   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;980b   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9814   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;981c   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9824   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;982a   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;982e   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9840   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9844   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;984f   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9853   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;986b
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9876   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;987a   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9892
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9897   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;989b   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;98b3
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;98bf   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;98c3   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;98db
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;98e0   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;98e4   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;98fc
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9904   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9908   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9920
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;9925   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9929   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9934   3520
	defb 08eh	;9938   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;993a   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;993e   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;994f   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9953   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;995c   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Pitan ataca con un calambrazo
l3545:	defw l3545_fin,3545		;996f   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cbh,0dfh,0b0h,0c0h,0ddh,022h,020h,0dah	;9973   IF MS$="ヒ゜ータン" THEN
	defb 020h,00eh,0f2h,012h	;9982    4850
	defb 000h
l3545_fin:
;     Pitan ("huevo centenario")

; Los que tienen espada la usan tres veces de cada diez
l3550:	defw l3550_fin,3550		;9987   3550
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;998b   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;9995    3600
	defb 000h
l3550_fin:
l3560:	defw l3560_fin,3560		;999a   3560
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;999e   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;99af   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;99c2    3760
	defb 000h
l3560_fin:

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;99c7   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;99cb   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;99d7   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;99db   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;99e6   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;99ea   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9a02
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9a0c   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9a10   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9a1a   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9a1e   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9a36
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9a46   3640
	defb 083h	;9a4a   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9a4c   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9a50   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9a5a   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9a5e   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9a76
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9a7d   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9a81   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9a99
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9aa9   3680
	defb 083h	;9aad   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9aaf   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9ab3   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9abe   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9ac2   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9ada
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9aea   3710
	defb 083h	;9aee   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9af0   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9af4   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9b03   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9b07   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9b1f
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9b35   3740
	defb 083h	;9b39   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9b3b   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9b3f   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9b47   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;9b4d   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9b51   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;9b5c   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9b60   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9b6b   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b6f   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9b87
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;9b8e   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9b92   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9baa
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9bb4   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9bb8   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9bd0
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9bd7   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9bdb   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9bf3
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;9bfd   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c01   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c19
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9c20   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9c24   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9c3c
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;9c46   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c4a   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c62
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;9c6c   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9c70   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9c88
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;9c8f   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c93   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9cab
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;9cb2   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9cb6   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9cce
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9cd8   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9cdc   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9cf4
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9cfb   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;9cff   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;9d07   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9d0d   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9d11   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9d1f   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9d23   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9d2e   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9d32   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;9d42   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;9d51   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9d55   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9d6d
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9d84   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9d88   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9d91   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9d9a   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9da0   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9da4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9db5    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9dba   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9dbe   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9dc7    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9dcc   3940
	defb 083h	;9dd0   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9dd2   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9dd6   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9de1   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;9de8   3970
	defb 08eh	;9dec   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9dee   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9df2   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9e08   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9e0c   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;9e1d   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;9e21   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;9e2e    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;9e33   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9e37   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;9e40   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9e58
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9e5a   4020
	defb 044h,0efh,011h,03ah	;9e5e   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9e62   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9e68   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e6c   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9e77   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9e7b   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9e93   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9e9b    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9ea1   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9ea5   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9ebd   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9ec1   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9eca    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9ecf   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9ed5   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9ed9   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9ef0   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9ef4   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9efc    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9f02   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9f06   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9f0f   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9f27
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9f2d   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f31   FOR I=1 TO 100:
	defb 083h	;9f3c   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9f3e   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9f42   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9f4e   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9f52   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9f5d    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9f62   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9f66   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9f7c   4120
	defb 089h,020h,00eh,0cah,00dh	;9f80   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9f86   4130
	defb 08dh,020h,00eh,01eh,00fh	;9f8a   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9f90   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9f94   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9f9d   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica de la cueva otra vez
l4145:	defw l4145_fin,4145		;9faf   4145
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;9fb3   _SOUT(&HB,0)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;9fc0   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9fc4   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9fcd   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9fe5
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9feb   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9fef   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a000   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a00f    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a01c   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a020   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a029   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a03c   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a040   FOR I=1 TO 100:
	defb 083h	;a04b   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a04d   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a051   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Lo que suelta
l4190:	defw l4190_fin,4190		;a067   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a06b   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a07c   IF A>5 THEN
	defb 020h,00eh,018h,001h	;a083    280
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a088   4200
	defb 042h,041h,0efh,013h,03ah	;a08c   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a091   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a09a   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a0b2
	defb 000h
l4200_fin:
;     Hay algo entre los restos!

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a0b5   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a0b9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a0c2   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a0da
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a0e2   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a0e6   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a0ec   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a0f2   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a0f6   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a104    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a109   4240
	defb 089h,020h,00eh,0a2h,012h	;a10d   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a113   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a117   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a12e   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a132   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a143   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a147   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a152    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a157   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a15b   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a164   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a17c   4290
	defb 089h,020h,00eh,008h,011h	;a180   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a186   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a18a   _SOUT(&H2D)
	defb 000h
l4300_fin:

; El danio: el ataque del enemigo menos la defensa por un numero al azar, entre diez
l4305:	defw l4305_fin,4305		;a195   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a199   D2=INT((EG-H(10)*RND(1))/10)
	defb 00ah,029h	;a1b1
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a1b4   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a1b8   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a1c1    D=1:
	defb 089h,020h,00eh,0eah,010h	;a1c6   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a1cc   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a1d0   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a1e8
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a1ec   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a1f4    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a1fa   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1fe   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a207   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a21f
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a225   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a229   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a235   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a240    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a245   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a249   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a252   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a262   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a266   FOR I=1 TO 100:
	defb 083h	;a271   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a273   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a277   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a28d   4380
	defb 089h,020h,00eh,056h,009h	;a291   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a297   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a29b   '●●●● RANDAR USE OPTION
	defb 04eh	;a2b3
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a2b5   4400
	defb 08dh,020h,00eh,0d6h,001h	;a2b9   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a2bf   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a2c3   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a2cb    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a2d0   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a2d4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a2dd   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a2f3   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a2f7   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a2fd    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a302   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a309   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a30d   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a313    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a318   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a31f   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a323   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a332    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a337   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a33e   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a342   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a353    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a358   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a35f   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a363   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a36c   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a381   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a385   FOR I=1 TO 100:
	defb 083h	;a390   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a392   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a396   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a3a2   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a3ac    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a3b1   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a3b5   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a3be   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a3cd   4510
	defb 089h,020h,00eh,0a2h,012h	;a3d1   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a3d7   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a3db   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a3f1   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a3fa   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a403   4530
	defb 089h,020h,00eh,09eh,011h	;a407   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a40d   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a411   FOR I=1 TO 100:
	defb 083h,03ah	;a41c   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a41e   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a424   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a428   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a431   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a445   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a44b   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a44f   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a45c   4780
	defb 041h,0efh,048h,028h,013h,029h	;a460   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a467   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a46b   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a475    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a47a   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a47e   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a48a   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a494    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a49c   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a4a0   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a4ab   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a4bb   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a4c1   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a4c5   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a4ce   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a4e6
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a4f2   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a4f6   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a4fe    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a503   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a509   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a50d   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a515    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a51a   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo: baja por la pantalla
l4850:	defw l4850_fin,4850		;a521   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a525   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a537   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a53b   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a546   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a54a   COPY(56,48)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a562
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a569   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a56d   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a577   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a581   4865
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a585   COPY(160,64+I*16)-(191,79+I*16),1 TO (56,48),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a59d
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a5b1   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a5b5   COPY(112,80)-(143,95),3 TO (56,48),0:
	defb 02ch,00fh,030h,029h,02ch,011h,03ah	;a5cd
	defb 083h,020h,049h,02ch,04bh	;a5d4   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a5da   4871
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a5de   COPY(160,64+I*16)-(191,79+I*16),1 TO (56,48),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a5f6
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a60a   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a60e   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,080h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,00fh,08fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a618   COPY(128+I*16,112)-(143+I*16,135),1 TO (64,48),0,TPSET
	defb 087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a630
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a644   4873
	defb 083h	;a648   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a64a   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a64e   COPY(112,80)-(143,95),3 TO (56,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;a666
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a66d   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;a671   FOR I=0 TO 3
	defb 000h
l4880_fin:
l4881:	defw l4881_fin,4881		;a67b   4881
	defb 0d6h,028h,00fh,080h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03eh	;a67f   COPY(128,64)-(143,79),1 TO (62,52+I*16),0,TPSET
	defb 02ch,00fh,034h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a697
	defb 000h
l4881_fin:
l4885:	defw l4885_fin,4885		;a6a6   4885
	defb 083h	;a6aa   NEXT
	defb 000h
l4885_fin:
l4890:	defw l4890_fin,4890		;a6ac   4890
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;a6b0   FOR I=0 TO 1
	defb 000h
l4890_fin:
l4895:	defw l4895_fin,4895		;a6ba   4895
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a6be   COPY(128,80+I*16)-(143,95+I*16),1 TO (62,100+I*16),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03eh,02ch,00fh,064h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a6d6
	defb 000h
l4895_fin:
l4900:	defw l4900_fin,4900		;a6ef   4900
	defb 083h	;a6f3   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a6f5   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah	;a6f9   FOR I=0 TO 9
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a703   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;a707   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,48+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,0f1h,049h,0f3h,019h,029h,02ch,011h	;a71f
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a732   4930
	defb 083h	;a736   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a738   4940
	defb 089h,020h,00eh,0a6h,00eh	;a73c   GOTO 3750
	defb 000h
l4940_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a742   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a746   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a75c   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a760   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a769   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a774   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a778   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a784   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a791   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a795   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a7a0   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a7a4   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a7b3   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;a7c2   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a7c6   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a7de
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;a7f5   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a7f9   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a802   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a80b   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a811   5170
	defb 083h	;a815   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a817   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a81b   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a826   FOR I=1 TO 2000:
	defb 083h	;a832   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a834   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a838   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a83f   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a843   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a850   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a854   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a86a   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;a86e   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a886
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;a888   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a88c   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a894   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a898   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a8b0
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a8c9   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a8cd   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;a8e5
	defb 00fh,011h,029h	;a8fd
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a901   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a905   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a91d
	defb 00fh,019h,029h	;a935
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a939   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a93d   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a955
	defb 00fh,021h,029h	;a96d
	defb 000h
l5560_fin:

; La casilla del campo donde se sale
l5570:	defw l5570_fin,5570		;a971   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,00ch,078h,0d1h	;a975   PRINT#2,T1;T2;M4;&HD178
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;a986   5580
	defb 0b4h,020h,023h,013h	;a98a   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;a98f   5590
	defb 08eh	;a993   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a995   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a999   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a9af   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a9b3   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a9cc   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a9d0   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a9d8   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a9dc   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a9f4
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;aa0d   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;aa11   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;aa29
	defb 00fh,011h,029h	;aa41
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;aa45   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;aa49   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;aa61
	defb 00fh,019h,029h	;aa79
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;aa7d   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;aa81   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;aa99
	defb 00fh,021h,029h	;aab1
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;aab5   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;aab9   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;aac6   5680
	defb 0b4h,020h,023h,013h	;aaca   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;aacf   5690
	defb 08eh	;aad3   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;aad5   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;aad9   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Al campo
l5705:	defw l5705_fin,5705		;aaef   5705
	defb 08dh,020h,00eh,06ch,020h	;aaf3   GOSUB 8300
	defb 000h
l5705_fin:

; Ha llegado al pueblo o a la cueva
l5710:	defw l5710_fin,5710		;aaf9   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;aafd   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,07ch,015h	;ab09   GOSUB 5500
	defb 000h
l5710_fin:

; Al campo
l5720:	defw l5720_fin,5720		;ab0f   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;ab13   ON ERROR GOTO 5800
	defb 000h
l5720_fin:

; Sale al campo de Shizukani
l5730:	defw l5730_fin,5730		;ab1d   5730
	defb 08ah,020h,022h,053h,049h,05ah,02dh,046h,02eh,042h,041h,053h,022h	;ab21   RUN "SIZ-F.BAS"
	defb 000h
l5730_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;ab2f   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;ab33   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;ab44   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;ab48   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;ab51   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;ab66   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;ab6a   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;ab73   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;ab8c   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;ab90   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;ab99   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;abb1   5840
	defb 0a7h,020h,00eh,0dah,016h	;abb5   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;abbb   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;abbf   FOR I=1 TO 100:
	defb 083h	;abca   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;abcc   5860
	defb 041h,024h,0efh,0ech	;abd0   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;abd5   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;abd9   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;abe6    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;abeb   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;abf2   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;abf6   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;abff    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;ac04   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;ac08   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;ac1e   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;ac22   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;ac2c   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;ac32   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;ac36   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;ac49   8010
	defb 084h,020h,036h,02ch,034h,02ch,037h,02ch,020h,032h,02ch,031h,02ch,030h,02ch,020h,036h,02ch,033h,02ch,031h,02ch,020h,034h	;ac4d   DATA 6,4,7, 2,1,0, 6,3,1, 4,2,4, 7,7,7, 5,0,0, 7,6,0, 2,0,2
	defb 02ch,032h,02ch,034h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;ac65
	defb 030h,02ch,020h,032h,02ch,030h,02ch,032h	;ac7d
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;ac86   8020
	defb 084h,020h,031h,02ch,030h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;ac8a   DATA 1,0,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;aca2
	defb 030h	;acba
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;acbc   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;acc0   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;acd4   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;acd8   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;acf0
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;ad01   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;ad05   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;ad1d
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;ad27   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;ad2b   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;ad43
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;ad5c   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;ad60   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;ad78
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;ad91   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;ad95   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;adad
	defb 043h	;adc5
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;adc7   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;adcb   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;ade3
	defb 046h	;adfb
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;adfd   8090
	defb 03ah,08fh,0e6h	;ae01   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;ae05   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;ae09   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;ae21
	defb 034h	;ae39
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;ae3b   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;ae3f   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;ae57
	defb 035h	;ae6f
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;ae71   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;ae75   '●●●● M.S DATA
	defb 000h
l8200_fin:

; ヒータン: 68 puntos, ataque 72, defensa 92, falla el 20 %
l8210:	defw l8210_fin,8210		;ae86   8210
	defb 084h,020h,030h,02ch,036h,038h,02ch,037h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,020h,038h,030h,02ch,039h,032h,02ch,031h	;ae8a   DATA 0,68,72,0,0,0, 80,92,18,-12, 0,0,0,20,      65,46,8
	defb 038h,02ch,02dh,031h,032h,02ch,020h,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,036h,035h	;aea2
	defb 02ch,034h,036h,02ch,038h	;aeba
	defb 000h
l8210_fin:

; ユキコーン: 75 puntos, ataque 84 y 110, defensa 134, falla el 36 %
l8220:	defw l8220_fin,8220		;aec0   8220
	defb 084h,020h,030h,02ch,037h,035h,02ch,038h,034h,02ch,031h,031h,030h,02ch,033h,02ch,030h,02ch,036h,034h,02ch,031h,033h,034h	;aec4   DATA 0,75,84,110,3,0,64,134,6,-14,1,5,0,36,      89,80,4
	defb 02ch,036h,02ch,02dh,031h,034h,02ch,031h,02ch,035h,02ch,030h,02ch,033h,036h,02ch,020h,020h,020h,020h,020h,020h,038h,039h	;aedc
	defb 02ch,038h,030h,02ch,034h	;aef4
	defb 000h
l8220_fin:

; ハッティー: 42 puntos, ataque 56, defensa 64, falla el 60 %
l8230:	defw l8230_fin,8230		;aefa   8230
	defb 084h,020h,030h,02ch,034h,032h,02ch,035h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,036h,034h,02ch,036h	;aefe   DATA 0,42,56,0,0,0,100,64,6,16,0,0,0,60,         64,88,3
	defb 02ch,031h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h,034h	;af16
	defb 02ch,038h,038h,02ch,033h	;af2e
	defb 000h
l8230_fin:

; スヒター: 58 puntos, ataque 64, defensa 72, falla el 43 %
l8231:	defw l8231_fin,8231		;af34   8231
	defb 084h,020h,030h,02ch,035h,038h,02ch,036h,034h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,037h,032h,02ch,031h,038h	;af38   DATA 0,58,64,0,0,0,90,72,18,0,1,0,0,43,          64,80,4
	defb 02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,034h,033h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h,034h	;af50
	defb 02ch,038h,030h,02ch,034h	;af68
	defb 000h
l8231_fin:

; サクラシマ: 87 puntos, ataque 90 y 95, defensa 162, falla el 18 %
l8232:	defw l8232_fin,8232		;af6e   8232
	defb 084h,020h,030h,02ch,038h,037h,02ch,039h,030h,02ch,039h,035h,02ch,032h,02ch,030h,02ch,037h,030h,02ch,031h,036h,032h,02ch	;af72   DATA 0,87,90,95,2,0,70,162,0,0,1,3,0,18,         86,71,5
	defb 030h,02ch,030h,02ch,031h,02ch,033h,02ch,030h,02ch,031h,038h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,038h,036h	;af8a
	defb 02ch,037h,031h,02ch,035h	;afa2
	defb 000h
l8232_fin:

; Los nombres de los cinco enemigos
l8240:	defw l8240_fin,8240		;afa8   8240
	defb 084h,020h,0cbh,0dfh,0b0h,0c0h,0ddh,02ch,0d5h,0b7h,0bah,0b0h,0ddh,02ch,0cah,0deh,0afh,0c3h,0a8h,0b0h,02ch,0bdh,0cbh,0dfh	;afac   DATA ヒ゜ータン,ユキコーン,ハ゛ッティー,スヒ゜タ゛ー,サクラシ゛マ
	defb 0c0h,0deh,0b0h,02ch,0bbh,0b8h,0d7h,0bch,0deh,0cfh	;afc4
	defb 000h
l8240_fin:
;     Pitan ("huevo centenario")
;     Yukicorn
;     Batty
;     Spider
;     Sakurajima

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;afcf   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;afd3   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;afe6   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;afea   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b002
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b00c   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b010   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b022   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b026   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b036   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b03a   FOR I=1 TO 600:
	defb 083h	;b046   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b048   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b04c   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b053   8340
	defb 08eh	;b057   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b059
