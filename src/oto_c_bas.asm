; RANDAR II - MSX2 (COMPILE, 1989) - OTO-C.BAS: la cueva de Otto, 500 lineas
; Es el fichero OTO-C.BAS. El mismo programa, solo en texto: src/oto_c.bas. Generado por tools/programa.py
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


; La cueva del planeta Otto
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ OTO-C.BAS ]
	defb 05bh,020h,04fh,054h,04fh,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,034h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-4.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;807c   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8080   _BIRON(3,0,1,0)
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;8090   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8094   SETPAGE,3:
	defb 09fh,03ah	;809c   CLS:
	defb 0cfh,020h,022h,043h,02dh,04fh,054h,04fh,02eh,043h,04fh,04dh,022h,02ch,053h	;809e   BLOAD "C-OTO.COM",S
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;80ae   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80b2   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;80c2   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;80c6   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l65:	defw l65_fin,65		;80dd   65
	defb 0cfh,020h,022h,043h,02dh,04fh,054h,04fh,02eh,04dh,041h,050h,022h	;80e1   BLOAD "C-OTO.MAP"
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
	defb 058h,059h,0efh,00ch,0cdh,0d3h	;8194   XY=&HD3CD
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

; La musica de las cuevas
l275:	defw l275_fin,275		;83ab   275
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;83af   _SOUT(&HB,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;83bc   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;83c0   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;83d0   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;83d4   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;83df   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;83e3   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;83fb
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;83fd   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;8401   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8419
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;841b   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;841f   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8427   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;843f
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;8448   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;844c   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;8456   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;8460   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8464   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;846d   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;8475   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;847d   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8481   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;848b   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8494   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;849d   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;84a1   C=USR1(0):
	defb 083h	;84a9   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;84ab   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;84af   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;84b7   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;84bf   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;84c3   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;84d3   340
	defb 089h,020h,00eh,0bch,002h	;84d7   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;84dd   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;84e1   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;84f6   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;84fa   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8512
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8519   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;851d   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8535
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;853c   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8540   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8556   390
	defb 059h,0efh,012h,03ah	;855a   Y=1:
	defb 059h,031h,0efh,013h,03ah	;855e   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8563   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;857a   BA=0
	defb 000h
l390_fin:

; Al menu
l410:	defw l410_fin,410		;857f   410
	defb 03ah,08fh,0e6h	;8583   '
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;8587   420
	defb 08dh,020h,00eh,02ah,008h	;858b   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8591   430
	defb 08dh,020h,00eh,0eeh,007h	;8595   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;859b   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;859f   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;85ae   450
	defb 089h,020h,00eh,0a4h,001h	;85b2   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;85b8   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;85bc   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;85c2   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;85c8   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;85cc   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;85de   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;85e2   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;85ee   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85f2   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;860a
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8611   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8615   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;862b   510
	defb 08eh	;862f   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;8631   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8635   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8647   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;864b   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8663
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;866a   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;866e   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8686
	defb 059h,0efh,012h	;868d   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8691   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8695   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;86ac   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;86b0   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;86c1   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;86c5   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;86d3    Y=1:
	defb 089h,020h,00eh,026h,002h	;86d8   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;86de   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;86e2   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;86f0    Y=2:
	defb 089h,020h,00eh,026h,002h	;86f5   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;86fb   590
	defb 08dh,020h,00eh,0eeh,007h	;86ff   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8705   600
	defb 08bh,020h,054h,033h,020h,0dah	;8709   IF T3 THEN
	defb 020h,08eh	;870f    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8712   610
	defb 089h,020h,00eh,030h,002h	;8716   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;871c   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;8720   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8731   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8735   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8741   640
	defb 08dh,020h,00eh,0d6h,001h	;8745   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;874b   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;874f   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;875d   660
	defb 089h,020h,00eh,094h,002h	;8761   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;8767   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;876b   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8779   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;877d   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;878d   720
	defb 08bh,020h,053h,020h,0dah	;8791   IF S THEN
	defb 020h,00eh,020h,003h	;8796    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;879b   730
	defb 08dh,020h,00eh,0eeh,007h	;879f   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;87a5   740
	defb 08bh,020h,054h,033h,020h,0dah	;87a9   IF T3 THEN
	defb 020h,00eh,05eh,001h	;87af    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;87b4   750
	defb 089h,020h,00eh,0bch,002h	;87b8   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;87be   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;87c2   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;87ca   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;87ce   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;87e6
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;87f4   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;87f8   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8802   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;8806   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;8812   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8818   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;881c   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8825   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;882e   850
	defb 089h,020h,00eh,01ah,004h	;8832   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8838   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;883c   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8849   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;884d   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;8858   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;885e   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8862   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;886b   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8873   890
	defb 089h,020h,00eh,01ah,004h	;8877   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;887d   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8881   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;888d   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8891   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;889d   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;88a3   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;88a7   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;88b0   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;88b9   930
	defb 089h,020h,00eh,01ah,004h	;88bd   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;88c3   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;88c7   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;88d3   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;88d7   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;88e2   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;88e8   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;88ec   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;88f5   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;88fd   970
	defb 089h,020h,00eh,01ah,004h	;8901   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;8907   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;890b   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;891e   1010
	defb 08bh,020h,041h,0eeh,019h,020h,0f6h,020h,041h,0f0h,00fh,016h,020h,0dah	;8922   IF A>8 AND A<22 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;8930    RETURN 700
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8937   1020
	defb 08eh	;893b   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;893d   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8941   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8953   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8957   A=USR1(0)
	defb 000h
l1060_fin:

; Cuatro escaleras
l1061:	defw l1061_fin,1061		;895f   1061
	defb 08bh,020h,058h,059h,0efh,00ch,07fh,0d1h,020h,0dah	;8963   IF XY=&HD17F THEN
	defb 020h,041h,0efh,012h,03ah	;896d    A=1:
	defb 089h,020h,00eh,04ch,004h	;8972   GOTO 1100
	defb 000h
l1061_fin:
l1062:	defw l1062_fin,1062		;8978   1062
	defb 08bh,020h,058h,059h,0efh,00ch,06ch,0d1h,020h,0dah	;897c   IF XY=&HD16C THEN
	defb 020h,041h,0efh,013h,03ah	;8986    A=2:
	defb 089h,020h,00eh,04ch,004h	;898b   GOTO 1100
	defb 000h
l1062_fin:
l1063:	defw l1063_fin,1063		;8991   1063
	defb 08bh,020h,058h,059h,0efh,00ch,05fh,0d7h,020h,0dah	;8995   IF XY=&HD75F THEN
	defb 020h,041h,0efh,014h,03ah	;899f    A=3:
	defb 089h,020h,00eh,04ch,004h	;89a4   GOTO 1100
	defb 000h
l1063_fin:
l1064:	defw l1064_fin,1064		;89aa   1064
	defb 08bh,020h,058h,059h,0efh,00ch,077h,0d7h,020h,0dah	;89ae   IF XY=&HD777 THEN
	defb 020h,041h,0efh,015h,03ah	;89b8    A=4:
	defb 089h,020h,00eh,04ch,004h	;89bd   GOTO 1100
	defb 000h
l1064_fin:

; La salida
l1070:	defw l1070_fin,1070		;89c3   1070
	defb 08bh,020h,058h,059h,0efh,00ch,0ceh,0d3h,020h,0dah	;89c7   IF XY=&HD3CE THEN
	defb 020h,00eh,044h,016h	;89d1    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;89d6   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;89da   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;89eb   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;89f2    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;89f7   1090
	defb 089h,020h,00eh,0bch,002h	;89fb   GOTO 700
	defb 000h
l1090_fin:

; Cada escalera, a su pareja
l1100:	defw l1100_fin,1100		;8a01   1100
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8a05   PUTSPRITE 1,(0,215):
	defb 042h,0efh,0ddh,028h,011h,029h	;8a11   B=USR(0)
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8a18   1110
	defb 095h,020h,041h,020h,089h,020h,00eh,057h,004h,02ch,00eh,058h,004h,02ch,00eh,059h,004h,02ch,00eh,05ah,004h	;8a1c   ON A GOTO 1111,1112,1113,1114
	defb 000h
l1110_fin:
l1111:	defw l1111_fin,1111		;8a32   1111
	defb 058h,059h,0efh,00ch,05fh,0d7h,03ah	;8a36   XY=&HD75F:
	defb 089h,020h,00eh,018h,001h	;8a3d   GOTO 280
	defb 000h
l1111_fin:
l1112:	defw l1112_fin,1112		;8a43   1112
	defb 058h,059h,0efh,00ch,077h,0d7h,03ah	;8a47   XY=&HD777:
	defb 089h,020h,00eh,018h,001h	;8a4e   GOTO 280
	defb 000h
l1112_fin:
l1113:	defw l1113_fin,1113		;8a54   1113
	defb 058h,059h,0efh,00ch,07fh,0d1h,03ah	;8a58   XY=&HD17F:
	defb 089h,020h,00eh,018h,001h	;8a5f   GOTO 280
	defb 000h
l1113_fin:
l1114:	defw l1114_fin,1114		;8a65   1114
	defb 058h,059h,0efh,00ch,06ch,0d1h,03ah	;8a69   XY=&HD16C:
	defb 089h,020h,00eh,018h,001h	;8a70   GOTO 280
	defb 000h
l1114_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8a76   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8a7a   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 0
l1170:	defw l1170_fin,1170		;8a88   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,011h,020h,0dah	;8a8c   IF PEEK(XY)=0 THEN
	defb 020h,00eh,000h,005h	;8a98    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8a9d   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8aa1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8aaa   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.
l1190:	defw l1190_fin,1190		;8ac1   1190
	defb 03ah,08fh,0e6h	;8ac5   '
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8ac9   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8acd   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8ade    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8ae3   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8ae7   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8af8    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8afd   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8b01   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8b15    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8b1a   1230
	defb 089h,020h,00eh,0b0h,004h	;8b1e   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8b24   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8b28   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8b3e   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8b42   FOR I=1 TO 100:
	defb 083h	;8b4d   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8b4f   1260
	defb 089h,020h,00eh,0bch,002h	;8b53   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8b59   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8b5d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8b66   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8b7a   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8b7e   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre: que lleva
l1290:	defw l1290_fin,1290		;8b89   1290
	defb 0d6h,028h,00fh,010h,02ch,011h,029h,0f2h,028h,00fh,01fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;8b8d   COPY(16,0)-(31,15),2 TO (64,72),0
	defb 00fh,048h,029h,02ch,011h	;8ba5
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8bab   1300
	defb 098h,020h,058h,059h,02ch,012h	;8baf   POKE XY,1
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8bb6   1310
	defb 08bh,020h,058h,059h,0efh,00ch,03fh,0d3h,020h,0f7h,020h,058h,059h,0efh,00ch,030h,0d3h,020h,0dah	;8bba   IF XY=&HD33F OR XY=&HD330 THEN
	defb 020h,041h,0efh,00fh,032h,03ah	;8bcd    A=50:
	defb 089h,020h,00eh,03ch,005h	;8bd3   GOTO 1340
	defb 000h
l1310_fin:
l1315:	defw l1315_fin,1315		;8bd9   1315
	defb 08bh,020h,058h,059h,0efh,00ch,0bah,0d5h,020h,0dah	;8bdd   IF XY=&HD5BA THEN
	defb 020h,041h,0efh,00fh,064h,03ah	;8be7    A=100:
	defb 089h,020h,00eh,03ch,005h	;8bed   GOTO 1340
	defb 000h
l1315_fin:
l1320:	defw l1320_fin,1320		;8bf3   1320
	defb 08bh,020h,058h,059h,0efh,00ch,080h,0d8h,020h,0f7h,020h,058h,059h,0efh,00ch,07ah,0d8h,020h,0dah	;8bf7   IF XY=&HD880 OR XY=&HD87A THEN
	defb 020h,00eh,078h,005h	;8c0a    1400
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8c0f   1330
	defb 08bh,020h,058h,059h,0efh,00ch,0f6h,0d5h,020h,0f6h,020h,048h,028h,00fh,016h,029h,0efh,012h,020h,0dah	;8c13   IF XY=&HD5F6 AND H(22)=1 THEN
	defb 020h,00eh,0dch,005h,020h	;8c27    1500 
	defb 03ah,0a1h,020h,00eh,00eh,006h	;8c2c   ELSE 1550
	defb 000h
l1330_fin:

; Dinero
l1340:	defw l1340_fin,1340		;8c33   1340
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8c37   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,047h,04fh,04ch,044h,091h	;8c40   PRINT#1,MID$(STR$(A),2,3)+"GOLDありました。"
	defb 0f8h,0efh,09ch,0e0h,0a1h,022h	;8c58
	defb 000h
l1340_fin:
;     GOLD habia.
l1350:	defw l1350_fin,1350		;8c5f   1350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8c63   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,08fh,0e3h,095h,097h,0efh,09dh,0a1h,022h	;8c6c   PRINT#1,"ひろっておきます。"
	defb 000h
l1350_fin:
;     Te lo llevas.
l1360:	defw l1360_fin,1360		;8c7c   1360
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,041h,03ah	;8c80   H(13)=H(13)+A:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8c8e   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8c9d    H(13)=99990
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8caa   1370
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8cae   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8cb7   PRINT#1,USING"#####";H(13)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8cca   1380
	defb 089h,020h,00eh,0a6h,004h	;8cce   GOTO 1190
	defb 000h
l1380_fin:

; Sugunaoru: cura todo el danio, y desaparece
l1400:	defw l1400_fin,1400		;8cd4   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8cd8   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8ce1   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8cf7   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8cfb   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8d06   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8d16   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d1a   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8d24    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8d29   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8d2d   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8d39   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8d3d   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8d47    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8d4f   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8d55   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8d5c   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8d60   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8d69   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8d81
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8d86   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8d8a   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8d93   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8dab
	defb 089h,020h,00eh,0a6h,004h	;8dac   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; El del Seeker, ya vacio
l1500:	defw l1500_fin,1500		;8db2   1500
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8db6   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,0a1h,022h	;8dbf   PRINT#1,"しかし なかは からっほ゜た゛った。":
	defb 03ah	;8dd7
	defb 089h,020h,00eh,0a6h,004h	;8dd8   GOTO 1190
	defb 000h
l1500_fin:
;     Pero estaba vacio.

; El Seeker: hace falta en Uru
l1550:	defw l1550_fin,1550		;8dde   1550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8de2   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bch,0b0h,0b6h,0b0h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;8deb   PRINT#1,"シーカーを みつけました。"
	defb 000h
l1550_fin:
;     Has encontrado el Seeker.
l1560:	defw l1560_fin,1560		;8dff   1560
	defb 048h,028h,00fh,016h,029h,0efh,012h,03ah	;8e03   H(22)=1:
	defb 0d6h,028h,00fh,0f0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,00fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,0c8h,02ch	;8e0b   COPY(240,0)-(255,15),1 TO (200,112),0
	defb 00fh,070h,029h,02ch,011h	;8e23
	defb 000h
l1560_fin:

; Vuelve a mirar que hay alrededor
l1570:	defw l1570_fin,1570		;8e29   1570
	defb 089h,020h,00eh,0a6h,004h	;8e2d   GOTO 1190
	defb 000h
l1570_fin:

; Los botones
l2030:	defw l2030_fin,2030		;8e33   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8e37   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8e4e   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8e52   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8e64    T3=1:
	defb 089h,020h,00eh,016h,008h	;8e6a   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8e70   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8e74   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8e89    T3=2:
	defb 089h,020h,00eh,016h,008h	;8e8f   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8e95   2060
	defb 054h,033h,0efh,011h,03ah	;8e99   T3=0:
	defb 08eh	;8e9e   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8ea0   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8ea4   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8ead    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8eb2   2080
	defb 08eh	;8eb6   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8eb8   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8ebc   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8ed4
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8eda   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8ede   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8eef   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8ef3   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8efc    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8f01   2120
	defb 08eh	;8f05   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8f07   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8f0b   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8f19    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8f20   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8f26   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8f2a   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8f39    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8f40   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8f46   2150
	defb 08eh	;8f4a   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8f4c   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8f50   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8f67   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8f6b   FOR I=1 TO 10:
	defb 083h,03ah	;8f76   NEXT:
	defb 08eh	;8f78   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8f7a   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8f7e   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8f82   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8f86   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8f95   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8f99   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8fa3   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8fa7   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8fb3   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8fbf   COLOR=(5,7,7,7):
	defb 083h	;8fcb   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;8fcd   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;8fd1   B=INT(RND(1)*5+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8fe1   2210
	defb 08ch,020h,00eh,030h,020h	;8fe5   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8feb   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8fef   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;8ff9   READ MS$:
	defb 083h	;8fff   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9001   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;9005   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;901d
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;901f   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;9023   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;9029   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;902f   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;9033   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;9039   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;903f   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;9043   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;9049   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;904f   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;9053   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;9059   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;905f   2265
	defb 08ch,020h,00eh,028h,020h	;9063   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;9069   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;906d   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9078   READ E(I):
	defb 083h,03ah	;907f   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;9081   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;908c   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;9090   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;90a4   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;90b6   2290
	defb 08dh,020h,00eh,0f4h,001h	;90ba   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;90c0   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;90c4   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;90cf   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90d3   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;90dc   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;90f3   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;90f7   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;9100   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;9115   2320
	defb 042h,0efh,042h,0f2h,012h	;9119   B=B-1
	defb 000h
l2320_fin:
l2325:	defw l2325_fin,2325		;911f   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9123   PUTSPRITE 1,(0,215):
	defb 056h,0efh,00fh,030h	;912f   V=48
	defb 000h
l2325_fin:
l2330:	defw l2330_fin,2330		;9134   2330
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;9138   A=USR(0):
	defb 08bh,020h,042h,0efh,011h,020h,0dah	;913f   IF B=0 THEN
	defb 020h,056h,0efh,00fh,028h	;9146    V=40
	defb 000h
l2330_fin:
l2335:	defw l2335_fin,2335		;914c   2335
	defb 08bh,020h,042h,0eeh,013h,020h,0dah	;9150   IF B>2 THEN
	defb 020h,042h,0efh,042h,0f2h,014h,03ah	;9157    B=B-3:
	defb 089h,020h,00eh,029h,009h	;915e   GOTO 2345
	defb 000h
l2335_fin:
l2340:	defw l2340_fin,2340		;9164   2340
	defb 0d6h,028h,042h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,042h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h	;9168   COPY(B*64,0)-(B*64+63,63),1 TO (40,V),0:
	defb 020h,0d9h,020h,028h,00fh,028h,02ch,056h,029h,02ch,011h,03ah	;9180
	defb 089h,020h,00eh,038h,009h	;918c   GOTO 2360
	defb 000h
l2340_fin:
l2345:	defw l2345_fin,2345		;9192   2345
	defb 0d6h,028h,042h,0f3h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,042h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,08fh,029h,02ch	;9196   COPY(B*64,64)-(B*64+63,143),1 TO (40,48),0
	defb 012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,030h,029h,02ch,011h	;91ae
	defb 000h
l2345_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;91bc   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;91c0   FOR I=1 TO 100:
	defb 083h	;91cb   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;91cd   2370
	defb 054h,053h,0efh,011h,03ah	;91d1   TS=0:
	defb 053h,031h,0efh,012h,03ah	;91d6   S1=1:
	defb 053h,032h,0efh,012h,03ah	;91db   S2=1:
	defb 042h,041h,0efh,012h	;91e0   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;91e5   2380
	defb 03ah,08fh,0e6h	;91e9   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;91ed   2390
	defb 03ah,08fh,0e6h	;91f1   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;91f5   2430
	defb 08dh,020h,00eh,0f4h,001h	;91f9   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;91ff   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;9203   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;921b
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9222   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9226   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;923e
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9245   2460
	defb 059h,0efh,012h,03ah	;9249   Y=1:
	defb 059h,031h,0efh,015h,03ah	;924d   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9252   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;9269   2470
	defb 03ah,08fh,0e6h	;926d   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9271   2480
	defb 08dh,020h,00eh,02ah,008h	;9275   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;927b   2490
	defb 08dh,020h,00eh,0eeh,007h	;927f   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;9285   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;9289   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;929e   2510
	defb 08dh,020h,00eh,0d6h,001h	;92a2   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;92a8   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;92ac   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;92c2   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;92c6   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;92d1   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;92d5   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;92e6   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;92ea   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;92fa    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;92ff   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9303   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;930c   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;9323   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;9329   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;932d   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9334   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;933d   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica de la cueva otra vez
l2575:	defw l2575_fin,2575		;9354   2575
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;9358   _SOUT(&HB,0)
	defb 000h
l2575_fin:

; Ha escapado: otra vez al mapa
l2580:	defw l2580_fin,2580		;9365   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9369   FOR I=1 TO 100:
	defb 083h	;9374   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9376   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;937a   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;9390   2590
	defb 089h,020h,00eh,018h,001h	;9394   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;939a   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;939e   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;93a8   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93ac   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;93b5   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;93c8   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;93cc   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;93d7   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;93db   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;93f3
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;93fa   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;93fe   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9408   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;940c   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9424
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9435   2650
	defb 083h,03ah	;9439   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;943b   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9453
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9465   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9469   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9473   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9477   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;948f
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;94a7
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;94b4   2680
	defb 083h	;94b8   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;94ba   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;94be   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;94c8   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;94cc   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;94e4
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;94eb   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;94ef   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9507
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;951b   2730
	defb 083h	;951f   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9521   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9525   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;953d
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9544   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9548   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9550   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9558   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9560   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9566   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;956a   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9575   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9579   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9582    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9587   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;958b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9594   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;95a9   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;95af   3030
	defb 08ch,020h,00eh,03ah,020h	;95b3   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;95b9   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;95bd   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;95cb   READ V:
	defb 083h	;95cf   NEXT
	defb 000h
l3040_fin:
l3041:	defw l3041_fin,3041		;95d1   3041
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;95d5   _SOUT(&H26)
	defb 000h
l3041_fin:
l3045:	defw l3045_fin,3045		;95e0   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;95e4   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;95ed   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;9600   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9604   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;961c
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9623   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9627   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;963f
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9650   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9654   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;966c
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9673   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9677   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;968f
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;96a0   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;96a4   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;96bc
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;96c3   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;96c7   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;96df
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;96f0   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;96f4   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;970c
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9716   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;971a   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9732
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9739   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;973d   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9755
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;975c   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9760   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9778
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9782   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9786   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;979e
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;97a5   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;97a9   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;97b2   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;97ba   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;97c2   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;97c8   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;97cc   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;97de   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;97e2   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;97ed   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;97f1   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9809
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9814   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9818   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9830
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9835   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9839   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9851
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;985d   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9861   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9879
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;987e   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9882   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;989a
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;98a2   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;98a6   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;98be
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;98c3   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;98c7   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;98d2   3520
	defb 08eh	;98d6   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;98d8   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;98dc   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;98ed   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;98f1   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;98fa   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Pitan MK-2 ataca con un calambrazo
l3545:	defw l3545_fin,3545		;990d   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cbh,0dfh,0b0h,0c0h,0ddh,04dh,04bh,02dh,032h,022h,020h,0dah	;9911   IF MS$="ヒ゜ータンMK-2" THEN
	defb 020h,00eh,0f2h,012h	;9924    4850
	defb 000h
l3545_fin:
;     Pitan MK-2

; Los que tienen espada la usan tres veces de cada diez
l3550:	defw l3550_fin,3550		;9929   3550
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;992d   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;9937    3600
	defb 000h
l3550_fin:
l3560:	defw l3560_fin,3560		;993c   3560
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;9940   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;9951   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;9964    3760
	defb 000h
l3560_fin:

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9969   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;996d   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9979   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;997d   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9988   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;998c   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;99a4
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;99ae   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;99b2   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;99bc   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;99c0   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;99d8
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;99e8   3640
	defb 083h	;99ec   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;99ee   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;99f2   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;99fc   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9a00   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9a18
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9a1f   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9a23   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9a3b
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9a4b   3680
	defb 083h	;9a4f   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9a51   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9a55   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9a60   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9a64   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9a7c
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9a8c   3710
	defb 083h	;9a90   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9a92   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9a96   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9aa5   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9aa9   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9ac1
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9ad7   3740
	defb 083h	;9adb   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9add   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9ae1   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9ae9   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;9aef   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9af3   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;9afe   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9b02   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9b0d   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b11   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9b29
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;9b30   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9b34   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9b4c
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9b56   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9b5a   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9b72
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9b79   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9b7d   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9b95
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;9b9f   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9ba3   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9bbb
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9bc2   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9bc6   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9bde
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;9be8   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9bec   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c04
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;9c0e   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9c12   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9c2a
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;9c31   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c35   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c4d
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;9c54   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c58   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c70
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9c7a   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c7e   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c96
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9c9d   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;9ca1   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;9ca9   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9caf   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9cb3   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9cc1   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9cc5   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9cd0   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9cd4   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;9ce4   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;9cf3   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9cf7   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9d0f
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9d26   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9d2a   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9d33   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9d3c   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9d42   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9d46   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9d57    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9d5c   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9d60   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9d69    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9d6e   3940
	defb 083h	;9d72   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9d74   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9d78   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9d83   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;9d8a   3970
	defb 08eh	;9d8e   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9d90   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9d94   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9daa   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9dae   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;9dbf   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;9dc3   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;9dd0    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;9dd5   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9dd9   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;9de2   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9dfa
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9dfc   4020
	defb 044h,0efh,011h,03ah	;9e00   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9e04   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9e0a   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e0e   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9e19   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9e1d   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9e35   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9e3d    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9e43   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9e47   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9e5f   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9e63   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9e6c    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9e71   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9e77   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9e7b   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9e92   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9e96   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9e9e    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9ea4   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ea8   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9eb1   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9ec9
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9ecf   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ed3   FOR I=1 TO 100:
	defb 083h	;9ede   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9ee0   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9ee4   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9ef0   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9ef4   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9eff    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9f04   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9f08   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9f1e   4120
	defb 089h,020h,00eh,0cah,00dh	;9f22   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9f28   4130
	defb 08dh,020h,00eh,01eh,00fh	;9f2c   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9f32   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9f36   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9f3f   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica de la cueva otra vez
l4145:	defw l4145_fin,4145		;9f51   4145
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;9f55   _SOUT(&HB,0)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;9f62   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9f66   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9f6f   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9f87
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9f8d   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9f91   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9fa2   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;9fb1    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;9fbe   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9fc2   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9fcb   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;9fde   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9fe2   FOR I=1 TO 100:
	defb 083h	;9fed   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;9fef   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9ff3   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Lo que suelta
l4190:	defw l4190_fin,4190		;a009   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a00d   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a01e   IF A>5 THEN
	defb 020h,00eh,018h,001h	;a025    280
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a02a   4200
	defb 042h,041h,0efh,013h,03ah	;a02e   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a033   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a03c   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a054
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;a057   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a05b   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;a06c   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;a078    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a07d   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a081   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a08a   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a0a2
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a0aa   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a0ae   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a0b4   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a0ba   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a0be   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a0cc    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a0d1   4240
	defb 089h,020h,00eh,0a2h,012h	;a0d5   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a0db   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a0df   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a0f6   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a0fa   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a10b   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a10f   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a11a    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a11f   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a123   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a12c   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a144   4290
	defb 089h,020h,00eh,008h,011h	;a148   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a14e   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a152   _SOUT(&H2D)
	defb 000h
l4300_fin:

; El danio: el ataque del enemigo menos la defensa por un numero al azar, entre diez
l4305:	defw l4305_fin,4305		;a15d   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a161   D2=INT((EG-H(10)*RND(1))/10)
	defb 00ah,029h	;a179
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a17c   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a180   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a189    D=1:
	defb 089h,020h,00eh,0eah,010h	;a18e   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a194   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a198   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a1b0
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a1b4   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a1bc    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a1c2   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1c6   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a1cf   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a1e7
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a1ed   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a1f1   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a1fd   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a208    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a20d   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a211   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a21a   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a22a   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a22e   FOR I=1 TO 100:
	defb 083h	;a239   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a23b   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a23f   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a255   4380
	defb 089h,020h,00eh,056h,009h	;a259   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a25f   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a263   '●●●● RANDAR USE OPTION
	defb 04eh	;a27b
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a27d   4400
	defb 08dh,020h,00eh,0d6h,001h	;a281   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a287   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a28b   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a293    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a298   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a29c   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a2a5   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a2bb   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a2bf   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a2c5    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a2ca   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a2d1   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a2d5   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a2db    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a2e0   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a2e7   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a2eb   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a2fa    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a2ff   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a306   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a30a   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a31b    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a320   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a327   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a32b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a334   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a349   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a34d   FOR I=1 TO 100:
	defb 083h	;a358   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a35a   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a35e   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a36a   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a374    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a379   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a37d   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a386   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a395   4510
	defb 089h,020h,00eh,0a2h,012h	;a399   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a39f   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a3a3   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a3b9   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a3c2   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a3cb   4530
	defb 089h,020h,00eh,09eh,011h	;a3cf   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a3d5   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a3d9   FOR I=1 TO 100:
	defb 083h,03ah	;a3e4   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a3e6   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a3ec   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3f0   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a3f9   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a40d   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a413   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a417   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a424   4780
	defb 041h,0efh,048h,028h,013h,029h	;a428   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a42f   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a433   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a43d    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a442   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a446   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a452   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a45c    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a464   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a468   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a473   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a483   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a489   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a48d   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a496   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a4ae
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a4ba   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a4be   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a4c6    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a4cb   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a4d1   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a4d5   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a4dd    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a4e2   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo: baja por la pantalla
l4850:	defw l4850_fin,4850		;a4e9   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a4ed   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a4ff   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a503   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a50e   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a512   COPY(56,48)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a52a
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a531   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a535   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a53f   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a549   4865
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a54d   COPY(160,64+I*16)-(191,79+I*16),1 TO (56,48),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a565
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a579   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a57d   COPY(112,80)-(143,95),3 TO (56,48),0:
	defb 02ch,00fh,030h,029h,02ch,011h,03ah	;a595
	defb 083h,020h,049h,02ch,04bh	;a59c   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a5a2   4871
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a5a6   COPY(160,64+I*16)-(191,79+I*16),1 TO (56,48),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a5be
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a5d2   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a5d6   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,080h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,00fh,08fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a5e0   COPY(128+I*16,112)-(143+I*16,135),1 TO (64,48),0,TPSET
	defb 087h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a5f8
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a60c   4873
	defb 083h	;a610   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a612   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a616   COPY(112,80)-(143,95),3 TO (56,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;a62e
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a635   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;a639   FOR I=0 TO 3
	defb 000h
l4880_fin:
l4881:	defw l4881_fin,4881		;a643   4881
	defb 0d6h,028h,00fh,080h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03eh	;a647   COPY(128,64)-(143,79),1 TO (62,52+I*16),0,TPSET
	defb 02ch,00fh,034h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a65f
	defb 000h
l4881_fin:
l4885:	defw l4885_fin,4885		;a66e   4885
	defb 083h	;a672   NEXT
	defb 000h
l4885_fin:
l4890:	defw l4890_fin,4890		;a674   4890
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;a678   FOR I=0 TO 1
	defb 000h
l4890_fin:
l4895:	defw l4895_fin,4895		;a682   4895
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a686   COPY(128,80+I*16)-(143,95+I*16),1 TO (62,100+I*16),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03eh,02ch,00fh,064h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a69e
	defb 000h
l4895_fin:
l4900:	defw l4900_fin,4900		;a6b7   4900
	defb 083h	;a6bb   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a6bd   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ah	;a6c1   FOR I=0 TO 9
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a6cb   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;a6cf   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,48+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,0f1h,049h,0f3h,019h,029h,02ch,011h	;a6e7
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a6fa   4930
	defb 083h	;a6fe   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a700   4940
	defb 089h,020h,00eh,0a6h,00eh	;a704   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;a70a   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;a70e   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:
l4960:	defw l4960_fin,4960		;a722   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h,02ch,00eh,063h,013h	;a726   ON E(13) GOTO 4961,4962,4963
	defb 000h
l4960_fin:
l4961:	defw l4961_fin,4961		;a73c   4961
	defb 041h,024h,0efh,022h,0d2h,0b6h,0deh,0dah,0b0h,0bbh,0deh,0b0h,0b6h,0deh,0ddh,022h,03ah	;a740   A$="メカ゛レーサ゛ーカ゛ン":
	defb 089h,020h,00eh,06ah,013h	;a751   GOTO 4970
	defb 000h
l4961_fin:
;     Mega Laser Gun
l4962:	defw l4962_fin,4962		;a757   4962
	defb 041h,024h,0efh,022h,0cch,0d8h,0b0h,0bdh,0deh,0b6h,0afh,0c0h,0b0h,022h,03ah	;a75b   A$="フリース゛カッター":
	defb 089h,020h,00eh,06ah,013h	;a76a   GOTO 4970
	defb 000h
l4962_fin:
;     Freeze Cutter
l4963:	defw l4963_fin,4963		;a770   4963
	defb 041h,024h,0efh,022h,0d0h,0bbh,0b2h,0d9h,0b7h,0ach,0c9h,0ddh,022h,03ah	;a774   A$="ミサイルキャノン":
	defb 089h,020h,00eh,06ah,013h	;a782   GOTO 4970
	defb 000h
l4963_fin:
;     Missile Cannon
l4970:	defw l4970_fin,4970		;a788   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a78c   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;a795   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;a7a8   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a7ac   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;a7b5   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;a7c5   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;a7c9   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a7cf   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;a7d5   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a7d9   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a7e7    280
	defb 000h
l4980_fin:
l4985:	defw l4985_fin,4985		;a7ec   4985
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07ah,013h,02ch,00eh,07bh,013h,02ch,00eh,07ah,013h	;a7f0   ON E(13) GOTO 4986,4987,4986
	defb 000h
l4985_fin:
l4986:	defw l4986_fin,4986		;a806   4986
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;a80a   PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a813   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,07eh,013h	;a829   GOTO 4990
	defb 000h
l4986_fin:
l4987:	defw l4987_fin,4987		;a82f   4987
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;a833   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;a83c   PRINT#1,USING"&         &";A$
	defb 000h
l4987_fin:
l4990:	defw l4990_fin,4990		;a852   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h,02ch,00eh,081h,013h	;a856   ON E(13) GOTO 4991,4992,4993
	defb 000h
l4990_fin:
l4991:	defw l4991_fin,4991		;a86c   4991
	defb 048h,028h,00fh,012h,029h,0efh,016h,03ah	;a870   H(18)=5:
	defb 048h,028h,015h,029h,0efh,01ch,0f4h,001h,03ah	;a878   H(4)=500:
	defb 048h,028h,016h,029h,0efh,00fh,032h,03ah	;a881   H(5)=50:
	defb 089h,020h,00eh,018h,001h	;a889   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;a88f   4992
	defb 048h,028h,00fh,013h,029h,0efh,016h,03ah	;a893   H(19)=5:
	defb 048h,028h,017h,029h,0efh,01ch,0f4h,001h,03ah	;a89b   H(6)=500:
	defb 048h,028h,018h,029h,0efh,00fh,050h,03ah	;a8a4   H(7)=80:
	defb 089h,020h,00eh,018h,001h	;a8ac   GOTO 280
	defb 000h
l4992_fin:
l4993:	defw l4993_fin,4993		;a8b2   4993
	defb 048h,028h,00fh,012h,029h,0efh,017h,03ah	;a8b6   H(18)=6:
	defb 048h,028h,015h,029h,0efh,01ch,008h,002h,03ah	;a8be   H(4)=520:
	defb 048h,028h,016h,029h,0efh,011h,03ah	;a8c7   H(5)=0:
	defb 089h,020h,00eh,018h,001h	;a8ce   GOTO 280
	defb 000h
l4993_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a8d4   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a8d8   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a8ee   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a8f2   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a8fb   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a906   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a90a   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a916   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a923   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a927   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a932   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a936   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a945   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;a954   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a958   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a970
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;a987   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a98b   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a994   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a99d   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a9a3   5170
	defb 083h	;a9a7   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a9a9   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a9ad   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a9b8   FOR I=1 TO 2000:
	defb 083h	;a9c4   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a9c6   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a9ca   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a9d1   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a9d5   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a9e2   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a9e6   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a9fc   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;aa00   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;aa18
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;aa1a   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;aa1e   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;aa26   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;aa2a   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;aa42
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;aa5b   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;aa5f   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;aa77
	defb 00fh,011h,029h	;aa8f
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;aa93   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;aa97   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;aaaf
	defb 00fh,019h,029h	;aac7
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;aacb   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;aacf   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;aae7
	defb 00fh,021h,029h	;aaff
	defb 000h
l5560_fin:

; La casilla del campo donde se sale
l5570:	defw l5570_fin,5570		;ab03   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,00ch,057h,0d8h	;ab07   PRINT#2,T1;T2;M4;&HD857
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;ab18   5580
	defb 0b4h,020h,023h,013h	;ab1c   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;ab21   5590
	defb 08eh	;ab25   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ab27   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;ab2b   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;ab41   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;ab45   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;ab5e   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;ab62   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;ab6a   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;ab6e   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;ab86
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;ab9f   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;aba3   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;abbb
	defb 00fh,011h,029h	;abd3
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;abd7   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;abdb   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;abf3
	defb 00fh,019h,029h	;ac0b
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ac0f   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ac13   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;ac2b
	defb 00fh,021h,029h	;ac43
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;ac47   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;ac4b   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;ac58   5680
	defb 0b4h,020h,023h,013h	;ac5c   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;ac61   5690
	defb 08eh	;ac65   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;ac67   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;ac6b   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Al campo
l5710:	defw l5710_fin,5710		;ac81   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;ac85   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,06ch,020h	;ac91   GOSUB 8300
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;ac97   5715
	defb 08dh,020h,00eh,07ch,015h	;ac9b   GOSUB 5500
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;aca1   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;aca5   ON ERROR GOTO 5800
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;acaf   5730
	defb 08ah,020h,022h,04fh,054h,04fh,02dh,046h,02eh,042h,041h,053h,022h	;acb3   RUN "OTO-F.BAS"
	defb 000h
l5730_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;acc1   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;acc5   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;acd6   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;acda   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;ace3   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;acf8   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;acfc   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;ad05   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;ad1e   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;ad22   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;ad2b   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;ad43   5840
	defb 0a7h,020h,00eh,0dah,016h	;ad47   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;ad4d   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;ad51   FOR I=1 TO 100:
	defb 083h	;ad5c   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;ad5e   5860
	defb 041h,024h,0efh,0ech	;ad62   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;ad67   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;ad6b   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;ad78    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;ad7d   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;ad84   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;ad88   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;ad91    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;ad96   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;ad9a   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;adb0   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;adb4   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;adbe   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;adc4   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;adc8   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;addb   8010
	defb 084h,020h,031h,02ch,032h,02ch,030h,02ch,020h,031h,02ch,030h,02ch,030h,02ch,020h,036h,02ch,033h,02ch,031h,02ch,020h,032h	;addf   DATA 1,2,0, 1,0,0, 6,3,1, 2,4,0, 7,7,7, 5,0,0, 7,6,0, 1,1,0
	defb 02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;adf7
	defb 030h,02ch,020h,031h,02ch,031h,02ch,030h	;ae0f
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;ae18   8020
	defb 084h,020h,033h,02ch,032h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;ae1c   DATA 3,2,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;ae34
	defb 030h	;ae4c
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;ae4e   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;ae52   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;ae66   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;ae6a   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;ae82
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;ae93   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;ae97   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;aeaf
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;aeb9   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;aebd   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;aed5
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;aeee   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;aef2   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;af0a
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;af23   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;af27   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;af3f
	defb 043h	;af57
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;af59   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;af5d   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;af75
	defb 046h	;af8d
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;af8f   8090
	defb 03ah,08fh,0e6h	;af93   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;af97   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;af9b   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;afb3
	defb 034h	;afcb
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;afcd   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;afd1   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;afe9
	defb 035h	;b001
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;b003   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b007   '●●●● M.S DATA
	defb 000h
l8200_fin:

; クシライ: 80 puntos, ataque 122, defensa 280, falla el 15 %; de lo que deja, el 2 % es un arma
l8210:	defw l8210_fin,8210		;b018   8210
	defb 084h,020h,030h,02ch,038h,030h,02ch,031h,032h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,032h,038h,030h,02ch	;b01c   DATA 0,80,122,0,0,0,80,280,0,0,1,2,1,15,         53,63,6
	defb 030h,02ch,030h,02ch,031h,02ch,032h,02ch,031h,02ch,031h,035h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,035h,033h	;b034
	defb 02ch,036h,033h,02ch,036h	;b04c
	defb 000h
l8210_fin:

; ヒータンMK-2: 150 puntos, ataque 100, defensa 300, falla el 10 %
l8220:	defw l8220_fin,8220		;b052   8220
	defb 084h,020h,030h,02ch,031h,035h,030h,02ch,031h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,033h,030h,030h	;b056   DATA 0,150,100,0,0,0,60,300,40,-40,1,0,0,10,     89,80,4
	defb 02ch,034h,030h,02ch,02dh,034h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,020h,020h,020h,020h,020h,038h,039h	;b06e
	defb 02ch,038h,030h,02ch,034h	;b086
	defb 000h
l8220_fin:

; アーイース: 90 puntos, ataque 110, defensa 320, falla el 22 %; de lo que deja, el 2 % es un arma
l8230:	defw l8230_fin,8230		;b08c   8230
	defb 084h,020h,030h,02ch,039h,030h,02ch,031h,031h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,033h,032h,030h,02ch	;b090   DATA 0,90,110,0,0,0,10,320,30,-20,1,2,2,22,      64,79,4
	defb 033h,030h,02ch,02dh,032h,030h,02ch,031h,02ch,032h,02ch,032h,02ch,032h,032h,02ch,020h,020h,020h,020h,020h,020h,036h,034h	;b0a8
	defb 02ch,037h,039h,02ch,034h	;b0c0
	defb 000h
l8230_fin:

; オクト・ハス: 120 puntos, ataque 136, defensa 350, falla el 15 %; de lo que deja, el 3 % es un arma
l8231:	defw l8231_fin,8231		;b0c6   8231
	defb 084h,020h,030h,02ch,031h,032h,030h,02ch,031h,033h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,032h,02ch,033h,035h,030h	;b0ca   DATA 0,120,136,0,0,0,92,350,-20,30,1,3,3,15,     64,71,5
	defb 02ch,02dh,032h,030h,02ch,033h,030h,02ch,031h,02ch,033h,02ch,033h,02ch,031h,035h,02ch,020h,020h,020h,020h,020h,036h,034h	;b0e2
	defb 02ch,037h,031h,02ch,035h	;b0fa
	defb 000h
l8231_fin:

; ハート: 90 puntos, ataque 90, defensa 235, falla el 60 %
l8232:	defw l8232_fin,8232		;b100   8232
	defb 084h,020h,030h,02ch,039h,030h,02ch,039h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,032h,033h,035h,02ch	;b104   DATA 0,90,90,0,0,0,100,235,5,25,0,0,0,60,        64,88,3
	defb 035h,02ch,032h,035h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,036h,034h	;b11c
	defb 02ch,038h,038h,02ch,033h	;b134
	defb 000h
l8232_fin:

; Y sus nombres
l8240:	defw l8240_fin,8240		;b13a   8240
	defb 084h,020h,0b8h,0bch,0deh,0d7h,0b2h,02ch,0cbh,0dfh,0b0h,0c0h,0ddh,04dh,04bh,02dh,032h,02ch,0b1h,0b0h,0b2h,0b0h,0bdh,02ch	;b13e   DATA クシ゛ライ,ヒ゜ータンMK-2,アーイース,オクト・ハ゜ス,ハ゛ート
	defb 0b5h,0b8h,0c4h,0a5h,0cah,0dfh,0bdh,02ch,0cah,0deh,0b0h,0c4h	;b156
	defb 000h
l8240_fin:
;     Kujirai
;     Pitan MK-2
;     Aaiisu
;     Octo Pus
;     Bart

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b163   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b167   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b17a   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b17e   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b196
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b1a0   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b1a4   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b1b6   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b1ba   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b1ca   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b1ce   FOR I=1 TO 600:
	defb 083h	;b1da   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b1dc   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b1e0   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b1e7   8340
	defb 08eh	;b1eb   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b1ed
