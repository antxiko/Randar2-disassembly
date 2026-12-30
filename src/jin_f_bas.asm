; RANDAR II - MSX2 (COMPILE, 1989) - JIN-F.BAS: el campo de Jin, 442 lineas
; Es el fichero JIN-F.BAS. El mismo programa, solo en texto: src/jin_f.bas. Generado por tools/programa.py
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


; El campo del planeta Jin
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ JIN-F.BAS ]
	defb 05bh,020h,04ah,049h,04eh,02dh,046h,02eh,042h,041h,053h,020h,05dh	;804a
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h	;805c   '
	defb 000h
l30_fin:

; Los dibujos de los enemigos y del suelo, comprimidos
l40:	defw l40_fin,40		;8060   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8064   SETPAGE,3:
	defb 09fh,03ah	;806c   CLS:
	defb 0cfh,020h,022h,045h,02dh,034h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-4.COM",S
	defb 000h
l40_fin:
l41:	defw l41_fin,41		;807c   41
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8080   _BIRON(3,0,1,0)
	defb 000h
l41_fin:

; Los enemigos vienen de dos ficheros y se juntan en una pagina
l42:	defw l42_fin,42		;8090   42
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8094   SETPAGE,3:
	defb 09fh,03ah	;809c   CLS:
	defb 0cfh,020h,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h	;809e   BLOAD "E-5.COM",S
	defb 000h
l42_fin:
l43:	defw l43_fin,43		;80ac   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80b0   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;80c0   COPY(128,0)-(191,79),2 TO (64,0),1
	defb 011h,029h,02ch,012h	;80d8
	defb 000h
l43_fin:
l44:	defw l44_fin,44		;80dd   44
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e1   SETPAGE,3:
	defb 09fh,03ah	;80e9   CLS:
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h	;80eb   BLOAD "E-URA.COM",S
	defb 000h
l44_fin:
l45:	defw l45_fin,45		;80fb   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80ff   _BIRON(3,0,2,0):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,011h,029h	;810f   COPY(0,0)-(63,63),2 TO (0,0),1
	defb 02ch,012h	;8127
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;812a   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;812e   SETPAGE,3:
	defb 09fh,03ah	;8136   CLS:
	defb 0cfh,020h,022h,046h,02dh,04ah,049h,04eh,02eh,043h,04fh,04dh,022h,02ch,053h	;8138   BLOAD "F-JIN.COM",S
	defb 000h
l50_fin:

; Los dibujos de los enemigos y del suelo, comprimidos
l51:	defw l51_fin,51		;8148   51
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;814c   _BIRON(3,0,2,0)
	defb 000h
l51_fin:

; Los disparos y los menus
l55:	defw l55_fin,55		;815c   55
	defb 0d6h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;8160   COPY"WAPON.BG" TO (0,0),3
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;8176   60
	defb 0d6h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;817a   COPY"F-COM.BG" TO (192,48),2
	defb 000h
l60_fin:

; El mapa
l65:	defw l65_fin,65		;8192   65
	defb 0cfh,020h,022h,046h,02dh,04ah,049h,04eh,02eh,04dh,041h,050h,022h	;8196   BLOAD "F-JIN.MAP"
	defb 000h
l65_fin:

; El mapa, y el codigo que lo mueve
l66:	defw l66_fin,66		;81a4   66
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;81a8   BLOAD "HM1.BIN"
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81b4   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81b8   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81c0   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81c4   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81c9   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;81d7   90
	defb 08dh,020h,00eh,0e0h,015h	;81db   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;81e1   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;81e5   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;81f3   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;81f7   DEFUSR 1=&HCA20
	defb 000h
l110_fin:
l115:	defw l115_fin,115		;8200   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh,03ah	;8204   DEFUSR 0=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;820d   A=USR(0)
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;8214   116
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8218   A=RND(-TIME)
	defb 000h
l116_fin:

; Desde que casilla se pinta el mapa
l120:	defw l120_fin,120		;8221   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;8225   '●●●● SCROOL DATA
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;8239   125
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;823d   XY=XY+50*7
	defb 000h
l125_fin:
l130:	defw l130_fin,130		;8248   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;824c   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;8264
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8266   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;826a   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8282
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8284   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;8288   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8290   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;82a8
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;82b1   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;82b5   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;82cd
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;82d3   161
	defb 041h,0efh,013h,03ah	;82d7   A=2:
	defb 042h,0efh,019h,03ah	;82db   B=8:
	defb 089h,020h,00eh,0aah,000h	;82df   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;82e5   162
	defb 041h,0efh,015h,03ah	;82e9   A=4:
	defb 042h,0efh,015h,03ah	;82ed   B=4:
	defb 089h,020h,00eh,0aah,000h	;82f1   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;82f7   163
	defb 041h,0efh,019h,03ah	;82fb   A=8:
	defb 042h,0efh,013h,03ah	;82ff   B=2:
	defb 089h,020h,00eh,0aah,000h	;8303   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;8309   164
	defb 041h,0efh,00fh,010h,03ah	;830d   A=16:
	defb 042h,0efh,012h	;8312   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;8316   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;831a   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8322   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;833a
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8342   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;8346   POKE &HCA14,B:
	defb 050h,0efh,012h	;834e   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8352   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8356   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8368   210
	defb 08ch,020h,00eh,040h,01fh	;836c   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8372   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;8376   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8381   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8389   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;838d   COLOR=(I,A,B,C):
	defb 083h	;8399   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;839b   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;839f   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83b2   250
	defb 08ch,020h,00eh,05eh,01fh	;83b6   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;83bc   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;83c0   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;83ca   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;83d0   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;83d4   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;83df   265
	defb 087h,020h,041h,024h,03ah	;83e3   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;83e8   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;83fe   270
	defb 083h,03ah	;8402   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;8404   SPRITE$(J)=B$:
	defb 083h	;840d   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;840f   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;8413   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;841d   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;8423   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;8427   FOR I=1 TO 16:
	defb 087h,020h,041h	;8432   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;8436   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;843a   A$=A$+CHR$(A):
	defb 083h	;8446   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;8448   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;844c   COLORSPRITE$(J)=A$:
	defb 083h	;8456   NEXT
	defb 000h
l274_fin:

; La musica del campo
l275:	defw l275_fin,275		;8458   275
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;845c   _SOUT(8,0)
	defb 000h
l275_fin:

; Ensenia el mapa subiendo siete filas
l280:	defw l280_fin,280		;8467   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,050h,055h,054h	;846b   '●●●● MAP PUT
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;847b   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;847f   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;8489   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;8493   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8497   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;84a0   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;84a8   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;84b0   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;84b4   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;84be   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;84c7   XY=XY-50
	defb 000h
l295_fin:
l300:	defw l300_fin,300		;84d0   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;84d4   C=USR1(0):
	defb 083h,03ah	;84dc   NEXT:
	defb 089h,020h,00eh,040h,001h	;84de   GOTO 320
	defb 000h
l300_fin:

; Corre el mapa siete filas hacia arriba
l305:	defw l305_fin,305		;84e4   305   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;84e8   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;84f2   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;84fb   XY=XY-50
	defb 000h
l305_fin:

; Lo mismo hacia abajo. No se llega nunca
l310:	defw l310_fin,310		;8504   310   (no se llega nunca)
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;8508   C=USR1(0):
	defb 083h	;8510   NEXT
	defb 000h
l310_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;8512   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8516   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;851e   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8526   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;852a   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;853a   340
	defb 089h,020h,00eh,0bch,002h	;853e   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;8544   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;8548   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;855d   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8561   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8579
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8580   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8584   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;859c
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;85a3   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;85a7   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;85bd   390
	defb 059h,0efh,012h,03ah	;85c1   Y=1:
	defb 059h,031h,0efh,013h,03ah	;85c5   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;85ca   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;85e1   BA=0
	defb 000h
l390_fin:

; Una pausa que quitaron
l410:	defw l410_fin,410		;85e6   410
	defb 03ah,08fh,0e6h,046h,04fh,052h,020h,049h,03dh,031h,020h,054h,04fh,020h,035h,030h,03ah,04eh,045h,058h,054h	;85ea   'FOR I=1 TO 50:NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;8600   420
	defb 08dh,020h,00eh,02ah,008h	;8604   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;860a   430
	defb 08dh,020h,00eh,0eeh,007h	;860e   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8614   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8618   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8627   450
	defb 089h,020h,00eh,0a4h,001h	;862b   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8631   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8635   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;863b   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;8641   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8645   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8657   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;865b   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8667   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;866b   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8683
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;868a   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;868e   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;86a4   510
	defb 08eh	;86a8   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;86aa   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;86ae   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;86c0   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;86c4   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;86dc
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;86e3   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;86e7   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;86ff
	defb 059h,0efh,012h	;8706   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;870a   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;870e   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8725   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8729   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;873a   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;873e   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;874c    Y=1:
	defb 089h,020h,00eh,026h,002h	;8751   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8757   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;875b   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8769    Y=2:
	defb 089h,020h,00eh,026h,002h	;876e   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8774   590
	defb 08dh,020h,00eh,0eeh,007h	;8778   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;877e   600
	defb 08bh,020h,054h,033h,020h,0dah	;8782   IF T3 THEN
	defb 020h,08eh	;8788    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;878b   610
	defb 089h,020h,00eh,030h,002h	;878f   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;8795   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;8799   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;87aa   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87ae   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;87ba   640
	defb 08dh,020h,00eh,0d6h,001h	;87be   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;87c4   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;87c8   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;87d6   660
	defb 089h,020h,00eh,094h,002h	;87da   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;87e0   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;87e4   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;87f2   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;87f6   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8806   720
	defb 08bh,020h,053h,020h,0dah	;880a   IF S THEN
	defb 020h,00eh,020h,003h	;880f    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8814   730
	defb 08dh,020h,00eh,0eeh,007h	;8818   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;881e   740
	defb 08bh,020h,054h,033h,020h,0dah	;8822   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8828    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;882d   750
	defb 089h,020h,00eh,0bch,002h	;8831   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8837   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;883b   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8843   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;8847   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;885f
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;886d   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;8871   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;887b   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;887f   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;888b   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8891   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8895   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;889e   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;88a7   850
	defb 089h,020h,00eh,01ah,004h	;88ab   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;88b1   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;88b5   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;88c2   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;88c6   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;88d1   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;88d7   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;88db   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;88e4   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;88ec   890
	defb 089h,020h,00eh,01ah,004h	;88f0   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;88f6   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;88fa   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8906   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;890a   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8916   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;891c   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8920   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8929   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8932   930
	defb 089h,020h,00eh,01ah,004h	;8936   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;893c   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;8940   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;894c   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;8950   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;895b   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8961   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;8965   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;896e   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8976   970
	defb 089h,020h,00eh,01ah,004h	;897a   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;8980   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;8984   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; El mar y las montanias no dejan pasar
l1010:	defw l1010_fin,1010		;8997   1010
	defb 08bh,020h,041h,0efh,00fh,010h,020h,0f7h,020h,041h,0efh,00fh,011h,020h,0f7h,020h,041h,0efh,00fh,012h,020h,0dah	;899b   IF A=16 OR A=17 OR A=18 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;89b1    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;89b8   1020
	defb 08eh	;89bc   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;89be   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;89c2   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;89d4   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;89d8   A=USR1(0)
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;89e0   1070
	defb 08bh,020h,058h,059h,0efh,00ch,033h,0d1h,020h,0f7h,020h,058h,059h,0efh,00ch,0c2h,0d8h,020h,0dah	;89e4   IF XY=&HD133 OR XY=&HD8C2 THEN
	defb 020h,00eh,044h,016h	;89f7    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;89fc   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8a00   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8a11   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8a18    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8a1d   1090
	defb 089h,020h,00eh,0bch,002h	;8a21   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8a27   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8a2b   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:
l1170:	defw l1170_fin,1170		;8a39   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,015h,020h,0dah	;8a3d   IF PEEK(XY)=21 THEN
	defb 020h,00eh,000h,005h	;8a4a    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8a4f   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a53   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8a5c   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa
l1190:	defw l1190_fin,1190		;8a73   1190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8a77   FOR I=1 TO 100:
	defb 083h	;8a82   NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8a84   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8a88   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8a99    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8a9e   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8aa2   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8ab3    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8ab8   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8abc   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8ad0    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8ad5   1230
	defb 089h,020h,00eh,0b0h,004h	;8ad9   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8adf   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8ae3   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8af9   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8afd   FOR I=1 TO 100:
	defb 083h	;8b08   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8b0a   1260
	defb 089h,020h,00eh,0bch,002h	;8b0e   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8b14   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8b18   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8b21   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8b35   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8b39   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre
l1290:	defw l1290_fin,1290		;8b44   1290
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;8b48   COPY(48,0)-(63,15),2 TO (64,72),0
	defb 00fh,048h,029h,02ch,011h	;8b60
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8b66   1300
	defb 098h,020h,058h,059h,02ch,014h	;8b6a   POKE XY,3
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8b71   1310
	defb 08bh,020h,058h,059h,0efh,00ch,0f2h,0d0h,020h,0dah	;8b75   IF XY=&HD0F2 THEN
	defb 020h,00eh,078h,005h	;8b7f    1400
	defb 000h
l1310_fin:
l1330:	defw l1330_fin,1330		;8b84   1330
	defb 041h,0efh,00fh,0c8h	;8b88   A=200
	defb 000h
l1330_fin:

; Dinero
l1340:	defw l1340_fin,1340		;8b8d   1340
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b91   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,047h,04fh,04ch,044h,091h	;8b9a   PRINT#1,MID$(STR$(A),2,3)+"GOLDありました。"
	defb 0f8h,0efh,09ch,0e0h,0a1h,022h	;8bb2
	defb 000h
l1340_fin:
;     GOLD habia.
l1350:	defw l1350_fin,1350		;8bb9   1350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8bbd   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,08fh,0e3h,095h,097h,0efh,09dh,0a1h,022h	;8bc6   PRINT#1,"ひろっておきます。"
	defb 000h
l1350_fin:
;     Te lo llevas.
l1360:	defw l1360_fin,1360		;8bd6   1360
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,041h,03ah	;8bda   H(13)=H(13)+A:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8be8   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8bf7    H(13)=99990
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8c04   1370
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8c08   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8c11   PRINT#1,USING"#####";H(13)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8c24   1380
	defb 089h,020h,00eh,0a6h,004h	;8c28   GOTO 1190
	defb 000h
l1380_fin:

; Sugunaoru: cura todo el danio, y desaparece
l1400:	defw l1400_fin,1400		;8c2e   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8c32   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8c3b   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8c51   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8c55   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8c60   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8c70   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8c74   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8c7e    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8c83   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8c87   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8c93   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8c97   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8ca1    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8ca9   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8caf   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8cb6   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8cba   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8cc3   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8cdb
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8ce0   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8ce4   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8ced   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8d05
	defb 089h,020h,00eh,0a6h,004h	;8d06   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; Los botones
l2030:	defw l2030_fin,2030		;8d0c   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8d10   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8d27   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8d2b   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8d3d    T3=1:
	defb 089h,020h,00eh,016h,008h	;8d43   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8d49   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8d4d   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8d62    T3=2:
	defb 089h,020h,00eh,016h,008h	;8d68   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8d6e   2060
	defb 054h,033h,0efh,011h,03ah	;8d72   T3=0:
	defb 08eh	;8d77   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8d79   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8d7d   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8d86    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8d8b   2080
	defb 08eh	;8d8f   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8d91   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8d95   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8dad
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8db3   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8db7   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8dc8   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8dcc   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8dd5    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8dda   2120
	defb 08eh	;8dde   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8de0   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8de4   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8df2    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8df9   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8dff   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8e03   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8e12    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8e19   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8e1f   2150
	defb 08eh	;8e23   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8e25   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8e29   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8e40   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8e44   FOR I=1 TO 10:
	defb 083h,03ah	;8e4f   NEXT:
	defb 08eh	;8e51   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8e53   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8e57   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8e5b   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8e5f   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8e6e   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8e72   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8e7c   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8e80   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8e8c   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8e98   COLOR=(5,7,7,7):
	defb 083h	;8ea4   NEXT
	defb 000h
l2196_fin:

; Cual de los tres, y sus numeros
l2200:	defw l2200_fin,2200		;8ea6   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;8eaa   B=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8eba   2210
	defb 08ch,020h,00eh,030h,020h	;8ebe   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8ec4   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8ec8   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;8ed2   READ MS$:
	defb 083h	;8ed8   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;8eda   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;8ede   ON B GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;8ef0   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;8ef4   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;8efa   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;8f00   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;8f04   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;8f0a   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;8f10   2260
	defb 08ch,020h,00eh,026h,020h	;8f14   RESTORE 8230
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8f1a   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8f1e   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8f29   READ E(I):
	defb 083h,03ah	;8f30   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;8f32   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;8f3d   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;8f41   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;8f55   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;8f67   2290
	defb 08dh,020h,00eh,0f4h,001h	;8f6b   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;8f71   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;8f75   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;8f80   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8f84   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;8f8d   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;8fa4   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8fa8   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;8fb1   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2325:	defw l2325_fin,2325		;8fc6   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8fca   PUTSPRITE 1,(0,215)
	defb 000h
l2325_fin:

; Dibuja al enemigo
l2330:	defw l2330_fin,2330		;8fd6   2330
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8fda   A=USR(0):
	defb 095h,020h,042h,020h,089h,020h,00eh,024h,009h,02ch,00eh,025h,009h,02ch,00eh,026h,009h	;8fe1   ON B GOTO 2340,2341,2342
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;8ff3   2340
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;8ff7   COPY(0,0)-(63,63),1 TO (40,44),0:
	defb 02ch,029h,02ch,011h,03ah	;900f
	defb 089h,020h,00eh,038h,009h	;9014   GOTO 2360
	defb 000h
l2340_fin:
l2341:	defw l2341_fin,2341		;901a   2341
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;901e   COPY(64,0)-(127,63),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;9036
	defb 089h,020h,00eh,038h,009h	;903c   GOTO 2360
	defb 000h
l2341_fin:
l2342:	defw l2342_fin,2342		;9042   2342
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,029h,02ch	;9046   COPY(128,0)-(191,63),1 TO (41,48),0
	defb 00fh,030h,029h,02ch,011h	;905e
	defb 000h
l2342_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;9064   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9068   FOR I=1 TO 100:
	defb 083h	;9073   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;9075   2370
	defb 054h,053h,0efh,011h,03ah	;9079   TS=0:
	defb 053h,031h,0efh,012h,03ah	;907e   S1=1:
	defb 053h,032h,0efh,012h,03ah	;9083   S2=1:
	defb 042h,041h,0efh,012h	;9088   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;908d   2380
	defb 03ah,08fh,0e6h	;9091   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;9095   2390
	defb 03ah,08fh,0e6h	;9099   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;909d   2430
	defb 08dh,020h,00eh,0f4h,001h	;90a1   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;90a7   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;90ab   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;90c3
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;90ca   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;90ce   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;90e6
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;90ed   2460
	defb 059h,0efh,012h,03ah	;90f1   Y=1:
	defb 059h,031h,0efh,015h,03ah	;90f5   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;90fa   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;9111   2470
	defb 03ah,08fh,0e6h	;9115   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9119   2480
	defb 08dh,020h,00eh,02ah,008h	;911d   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9123   2490
	defb 08dh,020h,00eh,0eeh,007h	;9127   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;912d   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;9131   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9146   2510
	defb 08dh,020h,00eh,0d6h,001h	;914a   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;9150   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;9154   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;916a   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;916e   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9179   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;917d   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;918e   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;9192   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;91a2    2570
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;91a7   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;91ab   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;91b4   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 044h,0efh,011h,03ah	;91cb   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;91cf   GOTO 4080
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;91d5   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;91d9   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;91e0   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;91e9   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;9200   2575
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9204   _SOUT(8,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;920f   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9213   FOR I=1 TO 100:
	defb 083h	;921e   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9220   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9224   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;923a   2590
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;923e   XY=XY+50*7
	defb 000h
l2590_fin:
l2591:	defw l2591_fin,2591		;9249   2591
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;924d   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;9265
	defb 000h
l2591_fin:
l2592:	defw l2592_fin,2592		;9267   2592
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;926b   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;9283
	defb 000h
l2592_fin:
l2593:	defw l2593_fin,2593		;9285   2593
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;9289   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;9291   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;92a9
	defb 000h
l2593_fin:
l2595:	defw l2595_fin,2595		;92b2   2595
	defb 089h,020h,00eh,018h,001h	;92b6   GOTO 280
	defb 000h
l2595_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;92bc   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;92c0   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;92ca   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;92ce   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;92d7   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;92ea   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;92ee   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;92f9   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;92fd   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9315
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;931c   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9320   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;932a   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;932e   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9346
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9357   2650
	defb 083h,03ah	;935b   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;935d   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9375
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9387   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;938b   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9395   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9399   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;93b1
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;93c9
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;93d6   2680
	defb 083h	;93da   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;93dc   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;93e0   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;93ea   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;93ee   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9406
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;940d   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9411   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9429
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;943d   2730
	defb 083h	;9441   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9443   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9447   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;945f
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9466   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;946a   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9472   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;947a   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9482   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9488   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;948c   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9497   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;949b   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;94a4    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;94a9   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;94ad   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;94b6   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;94cb   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;94d1   3030
	defb 08ch,020h,00eh,03ah,020h	;94d5   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;94db   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;94df   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;94ed   READ V:
	defb 083h	;94f1   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;94f3   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;94f7   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9500   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;9513   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9517   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3050:	defw l3050_fin,3050		;9522   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9526   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;953e
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9545   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9549   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9561
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9572   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9576   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;958e
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9595   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9599   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;95b1
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;95c2   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;95c6   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;95de
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;95e5   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;95e9   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9601
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9612   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9616   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;962e
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9638   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;963c   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9654
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;965b   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;965f   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9677
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;967e   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9682   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;969a
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;96a4   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;96a8   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;96c0
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;96c7   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;96cb   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;96d4   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;96dc   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;96e4   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;96ea   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;96ee   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9700   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9704   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;970f   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9713   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;972b
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9736   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;973a   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9752
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9757   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;975b   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9773
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;977f   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9783   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;979b
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;97a0   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;97a4   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;97bc
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;97c4   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;97c8   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;97e0
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;97e5   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;97e9   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;97f4   3520
	defb 08eh	;97f8   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;97fa   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;97fe   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;980f   3540
	defb 03ah,08fh,0e6h	;9813   '
	defb 000h
l3540_fin:

; El ataque del enemigo
l3550:	defw l3550_fin,3550		;9817   3550
	defb 03ah,08fh,0e6h	;981b   '
	defb 000h
l3550_fin:

; Le toca al enemigo: un rayo que baja
l3590:	defw l3590_fin,3590		;981f   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9823   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;982c   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!
l3600:	defw l3600_fin,3600		;983f   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9843   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;984f   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9853   _SOUT(&H24)
	defb 000h
l3605_fin:

; Guarda lo que hay debajo del rayo
l3610:	defw l3610_fin,3610		;985e   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9862   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;987a
	defb 000h
l3610_fin:

; Le toca al enemigo: un rayo que baja
l3620:	defw l3620_fin,3620		;9884   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9888   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9892   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9896   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;98ae
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;98be   3640
	defb 083h	;98c2   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;98c4   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;98c8   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;98d2   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;98d6   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;98ee
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;98f5   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;98f9   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9911
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9921   3680
	defb 083h	;9925   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9927   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;992b   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9936   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;993a   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9952
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9962   3710
	defb 083h	;9966   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9968   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;996c   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;997b   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;997f   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9997
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;99ad   3740
	defb 083h	;99b1   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;99b3   3750
	defb 089h,020h,00eh,09ah,010h	;99b7   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;99bd   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;99c1   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;99cf   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;99d3   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;99de   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;99e2   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;99f2   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;9a01   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9a05   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9a1d
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9a34   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9a38   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9a41   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9a4a   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9a50   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9a54   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9a65    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9a6a   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9a6e   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9a77    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9a7c   3940
	defb 083h	;9a80   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9a82   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9a86   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9a91   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;9a98   3970
	defb 08eh	;9a9c   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9a9e   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9aa2   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9ab8   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9abc   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;9acd   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;9ad1   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;9ade    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;9ae3   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ae7   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;9af0   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9b08
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9b0a   4020
	defb 044h,0efh,011h,03ah	;9b0e   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9b12   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9b18   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9b1c   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9b27   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9b2b   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9b43   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9b4b    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9b51   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9b55   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9b6d   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9b71   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9b7a    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9b7f   GOTO 4070
	defb 000h
l4050_fin:

; Con el Naoruze gastado, S2 parte el danio
l4060:	defw l4060_fin,4060		;9b85   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h,03ah	;9b89   D=D2+INT((RG/D1)*RND(1)):
	defb 044h,0efh,0ffh,085h,028h,044h,0f4h,053h,032h,029h	;9ba0   D=INT(D/S2)
	defb 000h
l4060_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4065:	defw l4065_fin,4065		;9bab   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9baf   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9bb7    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9bbd   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9bc1   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9bca   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9be2
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9be8   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9bec   FOR I=1 TO 100:
	defb 083h	;9bf7   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9bf9   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9bfd   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9c09   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9c0d   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9c18    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9c1d   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9c21   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9c37   4120
	defb 089h,020h,00eh,0cah,00dh	;9c3b   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9c41   4130
	defb 08dh,020h,00eh,01eh,00fh	;9c45   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9c4b   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9c4f   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9c58   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;9c6a   4145
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9c6e   _SOUT(8,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;9c79   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9c7d   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9c86   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9c9e
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9ca4   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9ca8   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9cb9   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;9cc8    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;9cd5   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9cd9   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9ce2   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;9cf5   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9cf9   FOR I=1 TO 100:
	defb 083h	;9d04   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;9d06   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9d0a   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Aqui suelta algo una vez de cada diez
l4185:	defw l4185_fin,4185		;9d20   4185
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9d24   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,00fh,00ah,020h,0dah	;9d35   IF A>10 THEN
	defb 020h,00eh,01eh,00ah	;9d3d    2590
	defb 000h
l4185_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4200:	defw l4200_fin,4200		;9d42   4200
	defb 042h,041h,0efh,013h,03ah	;9d46   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9d4b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;9d54   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;9d6c
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;9d6f   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9d73   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;9d84   IF A<=E(12) THEN
	defb 020h,00eh,0f2h,012h	;9d90    4850
	defb 000h
l4205_fin:
l4210:	defw l4210_fin,4210		;9d95   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9d99   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;9da2   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;9dba
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;9dc2   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;9dc6   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;9dcc   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;9dd2   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9dd6   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9de4    2590
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;9de9   4240
	defb 089h,020h,00eh,0a2h,012h	;9ded   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;9df3   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;9df7   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9e0e   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9e12   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;9e23   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;9e27   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;9e32    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;9e37   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9e3b   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;9e44   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;9e5c   4290
	defb 089h,020h,00eh,008h,011h	;9e60   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;9e66   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9e6a   _SOUT(&H2D)
	defb 000h
l4300_fin:
l4305:	defw l4305_fin,4305		;9e75   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9e79   D2=INT((E(3)-H(10)*RND(1))/10)
	defb 0f4h,00fh,00ah,029h	;9e91
	defb 000h
l4305_fin:
l4310:	defw l4310_fin,4310		;9e96   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9e9a   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9ea3    D=1:
	defb 089h,020h,00eh,0eah,010h	;9ea8   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9eae   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9eb2   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9eca
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9ece   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9ed6    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9edc   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ee0   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9ee9   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9f01
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;9f07   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9f0b   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9f17   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9f22    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9f27   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9f2b   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9f34   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9f44   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f48   FOR I=1 TO 100:
	defb 083h	;9f53   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;9f55   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9f59   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;9f6f   4380
	defb 089h,020h,00eh,056h,009h	;9f73   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;9f79   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;9f7d   '●●●● RANDAR USE OPTION
	defb 04eh	;9f95
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;9f97   4400
	defb 08dh,020h,00eh,0d6h,001h	;9f9b   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;9fa1   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;9fa5   IF H(9) THEN
	defb 020h,00eh,076h,011h	;9fad    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;9fb2   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9fb6   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;9fbf   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;9fd5   4430
	defb 08bh,020h,042h,041h,020h,0dah	;9fd9   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;9fdf    4360 
	defb 03ah,0a1h,020h,00eh,0a6h,004h	;9fe4   ELSE 1190
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;9feb   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9fef   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;9ff8   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a00d   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a011   FOR I=1 TO 100:
	defb 083h	;a01c   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a01e   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a022   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a02e   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a038    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a03d   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a041   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a04a   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a059   4510
	defb 089h,020h,00eh,0a2h,012h	;a05d   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a063   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a067   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a07d   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a086   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a08f   4530
	defb 089h,020h,00eh,09eh,011h	;a093   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a099   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a09d   FOR I=1 TO 100:
	defb 083h,03ah	;a0a8   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a0aa   GOTO 1190
	defb 000h
l4540_fin:

; Naoruze: baja el danio de cinco en cinco hasta cero
l4770:	defw l4770_fin,4770		;a0b0   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;a0b4   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a0c2   4780
	defb 041h,0efh,048h,028h,013h,029h	;a0c6   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a0cd   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a0d1   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a0db    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a0e0   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a0e4   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a0f0   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a0fa    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a102   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a106   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a111   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a121   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a127   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a12b   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a134   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a14c
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a158   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a15c   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a164    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a169   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a16f   4840
	defb 08bh,020h,042h,041h,0efh,013h,020h,0dah	;a173   IF BA=2 THEN
	defb 020h,00eh,014h,00ah,020h	;a17b    2580 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a180   ELSE 4540
	defb 000h
l4840_fin:

; Un arma entre los restos: si se acepta, cambia por la que se lleva
l4850:	defw l4850_fin,4850		;a187   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;a18b   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4850_fin:
l4855:	defw l4855_fin,4855		;a19f   4855
	defb 08bh,020h,045h,028h,00fh,00dh,029h,0efh,012h,020h,0dah	;a1a3   IF E(13)=1 THEN
	defb 020h,041h,024h,0efh,022h,0dah,0b0h,0bbh,0deh,0b0h,0d7h,0b2h,0cch,0d9h,022h,020h	;a1ae    A$="レーサ゛ーライフル" 
	defb 03ah,0a1h,020h,041h,024h,0efh,022h,0cbh,0b0h,0c4h,0b6h,0afh,0c0h,0b0h,022h	;a1be   ELSE A$="ヒートカッター"
	defb 000h
l4855_fin:
;     Laser Rifle
;     Heat Cutter
l4860:	defw l4860_fin,4860		;a1ce   4860
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1d2   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,09fh,093h,0ebh,0deh,09ch,0efh,09dh	;a1db   PRINT#1,A$+"のようて゛すか゛ そうひ゛しますか?"
	defb 096h,03fh,022h	;a1f3
	defb 000h
l4860_fin:
;     . Te lo pones?
l4890:	defw l4890_fin,4890		;a1f7   4890
	defb 08dh,020h,00eh,008h,002h,03ah	;a1fb   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a201   GOSUB 470
	defb 000h
l4890_fin:
l4895:	defw l4895_fin,4895		;a207   4895
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a20b   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;a219    2590
	defb 000h
l4895_fin:
l4900:	defw l4900_fin,4900		;a21e   4900
	defb 08bh,020h,045h,028h,00fh,00dh,029h,0efh,012h,020h,0dah	;a222   IF E(13)=1 THEN
	defb 020h,0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;a22d    PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a237   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,02eh,013h	;a24d   GOTO 4910
	defb 000h
l4900_fin:
l4905:	defw l4905_fin,4905		;a253   4905
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;a257   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a260   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,038h,013h	;a276   GOTO 4920
	defb 000h
l4905_fin:
l4910:	defw l4910_fin,4910		;a27c   4910
	defb 048h,028h,00fh,012h,029h,0efh,015h,03ah	;a280   H(18)=4:
	defb 048h,028h,015h,029h,0efh,01ch,0a4h,001h,03ah	;a288   H(4)=420:
	defb 048h,028h,016h,029h,0efh,011h,03ah	;a291   H(5)=0:
	defb 089h,020h,00eh,042h,013h	;a298   GOTO 4930
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a29e   4920
	defb 048h,028h,00fh,013h,029h,0efh,017h,03ah	;a2a2   H(19)=6:
	defb 048h,028h,017h,029h,0efh,01ch,0feh,001h,03ah	;a2aa   H(6)=510:
	defb 048h,028h,018h,029h,0efh,00fh,064h	;a2b3   H(7)=100
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a2bb   4930
	defb 089h,020h,00eh,014h,00ah	;a2bf   GOTO 2580
	defb 000h
l4930_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a2c5   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a2c9   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a2df   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a2e3   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a2ec   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a2f7   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a2fb   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a307   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a314   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a318   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a323   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a327   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a336   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;a345   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a349   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a361
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;a378   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a37c   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a385   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a38e   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a394   5170
	defb 083h	;a398   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a39a   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a39e   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a3a9   FOR I=1 TO 2000:
	defb 083h	;a3b5   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a3b7   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a3bb   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a3c2   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a3c6   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a3d3   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a3d7   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a3ed   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;a3f1   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a409
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;a40b   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a40f   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a417   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a41b   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a433
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a44c   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a450   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;a468
	defb 00fh,011h,029h	;a480
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a484   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a488   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a4a0
	defb 00fh,019h,029h	;a4b8
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a4bc   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a4c0   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a4d8
	defb 00fh,021h,029h	;a4f0
	defb 000h
l5560_fin:

; Guarda la casilla de la puerta del pueblo
l5570:	defw l5570_fin,5570		;a4f4   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,00ch,06dh,0d1h	;a4f8   PRINT#2,T1;T2;M4;&HD16D
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;a509   5580
	defb 0b4h,020h,023h,013h	;a50d   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;a512   5590
	defb 08eh	;a516   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a518   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a51c   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a532   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a536   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a54f   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a553   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a55b   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a55f   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a577
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a590   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a594   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;a5ac
	defb 00fh,011h,029h	;a5c4
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a5c8   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a5cc   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a5e4
	defb 00fh,019h,029h	;a5fc
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a600   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a604   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a61c
	defb 00fh,021h,029h	;a634
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;a638   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;a63c   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;a64c   5680
	defb 0b4h,020h,023h,013h	;a650   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a655   5690
	defb 08eh	;a659   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;a65b   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;a65f   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:
l5710:	defw l5710_fin,5710		;a675   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a679   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,06ch,020h	;a685   GOSUB 8300
	defb 000h
l5710_fin:

; Guarda la partida
l5715:	defw l5715_fin,5715		;a68b   5715
	defb 08dh,020h,00eh,07ch,015h	;a68f   GOSUB 5500
	defb 000h
l5715_fin:

; Ha llegado al pueblo o a la cueva
l5720:	defw l5720_fin,5720		;a695   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a699   ON ERROR GOTO 5800
	defb 000h
l5720_fin:

; En la casilla D133 esta el pueblo
l5730:	defw l5730_fin,5730		;a6a3   5730
	defb 08bh,020h,058h,059h,0efh,00ch,033h,0d1h,020h,0dah	;a6a7   IF XY=&HD133 THEN
	defb 020h,08ah,020h,022h,04ah,049h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;a6b1    RUN "JIN-T.BAS"
	defb 000h
l5730_fin:

; En la otra, la cueva
l5740:	defw l5740_fin,5740		;a6c0   5740
	defb 08ah,020h,022h,04ah,049h,04eh,02dh,043h,02eh,042h,041h,053h,022h	;a6c4   RUN "JIN-C.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;a6d2   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;a6d6   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;a6e7   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a6eb   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;a6f4   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;a709   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a70d   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;a716   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;a72f   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a733   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;a73c   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;a754   5840
	defb 0a7h,020h,00eh,0dah,016h	;a758   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;a75e   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a762   FOR I=1 TO 100:
	defb 083h	;a76d   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;a76f   5860
	defb 041h,024h,0efh,0ech	;a773   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;a778   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a77c   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;a789    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;a78e   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;a795   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a799   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;a7a2    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a7a7   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a7ab   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;a7c1   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a7c5   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;a7cf   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a7d5   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;a7d9   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a7ec   8010
	defb 084h,020h,034h,02ch,031h,02ch,030h,02ch,020h,032h,02ch,035h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,033h,02ch,020h,037h	;a7f0   DATA 4,1,0, 2,5,0, 7,7,3, 7,4,0, 7,7,7, 5,0,0, 7,6,0, 2,0,0
	defb 02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;a808
	defb 030h,02ch,020h,032h,02ch,030h,02ch,030h	;a820
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a829   8020
	defb 084h,020h,036h,02ch,030h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a82d   DATA 6,0,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a845
	defb 030h	;a85d
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;a85f   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a863   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;a877   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a87b   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a893
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;a8a4   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;a8a8   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a8c0
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;a8ca   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;a8ce   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;a8e6
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;a8ff   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;a903   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;a91b
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a934   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;a938   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;a950
	defb 043h	;a968
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;a96a   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;a96e   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;a986
	defb 046h	;a99e
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;a9a0   8090
	defb 03ah,08fh,0e6h	;a9a4   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;a9a8   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a9ac   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a9c4
	defb 034h	;a9dc
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;a9de   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;a9e2   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;a9fa
	defb 035h	;aa12
	defb 000h
l8110_fin:

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8200:	defw l8200_fin,8200		;aa14   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;aa18   '●●●● M.S DATA
	defb 000h
l8200_fin:

; レイ・キャット: 180 puntos, ataque 440, defensa 780, falla el 50 %
l8210:	defw l8210_fin,8210		;aa29   8210
	defb 084h,020h,030h,02ch,031h,038h,030h,02ch,034h,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,037h,038h,030h	;aa2d   DATA 0,180,440,0,0,0,10,780,-30,60,0,0,0,50,        56,63,6
	defb 02ch,02dh,033h,030h,02ch,036h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,030h,02ch,020h,020h,020h,020h,020h,020h,020h	;aa45
	defb 020h,035h,036h,02ch,036h,033h,02ch,036h	;aa5d
	defb 000h
l8210_fin:

; フェニックス: 280 puntos, ataque 480, defensa 800, falla el 30 %; de lo que deja, el 3 % es un arma
l8220:	defw l8220_fin,8220		;aa66   8220
	defb 084h,020h,030h,02ch,032h,038h,030h,02ch,034h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,038h,030h,030h	;aa6a   DATA 0,280,480,0,0,0,30,800,0,-50,1,3,1,30,         35,88,3
	defb 02ch,030h,02ch,02dh,035h,030h,02ch,031h,02ch,033h,02ch,031h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;aa82
	defb 020h,033h,035h,02ch,038h,038h,02ch,033h	;aa9a
	defb 000h
l8220_fin:

; ティアモンス: 340 puntos, ataque 510, defensa 920, falla el 20 %
l8230:	defw l8230_fin,8230		;aaa3   8230
	defb 084h,020h,030h,02ch,033h,034h,030h,02ch,035h,031h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,039h,032h,030h	;aaa7   DATA 0,340,510,0,0,0,20,920,0,80,1,0,0,20,          65,78,4
	defb 02ch,030h,02ch,038h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h	;aabf
	defb 020h,036h,035h,02ch,037h,038h,02ch,034h	;aad7
	defb 000h
l8230_fin:

; Los nombres de los tres enemigos
l8240:	defw l8240_fin,8240		;aae0   8240
	defb 084h,020h,0dah,0b2h,0a5h,0b7h,0ach,0afh,0c4h,02ch,0cch,0aah,0c6h,0afh,0b8h,0bdh,02ch,0c3h,0deh,0a8h,0b1h,0d3h,0ddh,0bdh	;aae4   DATA レイ・キャット,フェニックス,テ゛ィアモンス゛
	defb 0deh	;aafc
	defb 000h
l8240_fin:
;     Ray Cat
;     Phoenix
;     Diamonds

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;aafe   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;ab02   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;ab15   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;ab19   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;ab31
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;ab3b   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;ab3f   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;ab51   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;ab55   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;ab65   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;ab69   FOR I=1 TO 600:
	defb 083h	;ab75   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;ab77   8330
	defb 05fh,043h,04ch,052h,053h,044h	;ab7b   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;ab82   8340
	defb 08eh	;ab86   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;ab88
