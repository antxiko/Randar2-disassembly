; RANDAR II - MSX2 (COMPILE, 1989) - URU-F.BAS: las ruinas de Uru, 517 lineas
; Es el fichero URU-F.BAS. El mismo programa, solo en texto: src/uru_f.bas. Generado por tools/programa.py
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
;   JT    lo que ya ha pasado con el profesor Curry; en Ankoku, si ya se ha hablado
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
;   TJ    si la frase se escribe de golpe o letra a letra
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


; Las ruinas del planeta Uru
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ URU-F.BAS ]
	defb 05bh,020h,055h,052h,055h,02dh,046h,02eh,042h,041h,053h,020h,05dh	;804a
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h	;805c   '
	defb 000h
l30_fin:

; Los enemigos vienen de dos ficheros. En D7E1 tapa una casilla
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
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,080h,02ch	;80c2   COPY(64,0)-(127,63),2 TO (128,0),1
	defb 011h,029h,02ch,012h	;80da
	defb 000h
l43_fin:
l44:	defw l44_fin,44		;80df   44
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e3   SETPAGE,3:
	defb 09fh,03ah	;80eb   CLS:
	defb 0cfh,020h,022h,04bh,052h,04ah,02eh,043h,04fh,04dh,022h,02ch,053h	;80ed   BLOAD "KRJ.COM",S
	defb 000h
l44_fin:
l45:	defw l45_fin,45		;80fb   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80ff   _BIRON(3,0,2,0):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,00fh,040h	;810f   COPY(0,0)-(63,79),2 TO (0,64),1
	defb 029h,02ch,012h	;8127
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;812b   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;812f   SETPAGE,3:
	defb 09fh,03ah	;8137   CLS:
	defb 0cfh,020h,022h,046h,02dh,055h,052h,055h,02eh,043h,04fh,04dh,022h,02ch,053h	;8139   BLOAD "F-URU.COM",S
	defb 000h
l50_fin:
l51:	defw l51_fin,51		;8149   51
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;814d   _BIRON(3,0,2,0)
	defb 000h
l51_fin:
l55:	defw l55_fin,55		;815d   55
	defb 0d6h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;8161   COPY"WAPON.BG" TO (0,0),3
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;8177   60
	defb 0d6h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;817b   COPY"F-COM.BG" TO (192,48),2
	defb 000h
l60_fin:
l65:	defw l65_fin,65		;8193   65
	defb 0cfh,020h,022h,046h,02dh,055h,052h,055h,02eh,04dh,041h,050h,022h	;8197   BLOAD "F-URU.MAP"
	defb 000h
l65_fin:
l66:	defw l66_fin,66		;81a5   66
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;81a9   BLOAD "HM1.BIN"
	defb 000h
l66_fin:
l67:	defw l67_fin,67		;81b5   67
	defb 098h,020h,00ch,0e1h,0d7h,02ch,011h	;81b9   POKE &HD7E1,0
	defb 000h
l67_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81c1   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81c5   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81cd   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81d1   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81d6   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;81e4   90
	defb 08dh,020h,00eh,0e0h,015h	;81e8   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;81ee   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;81f2   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8200   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;8204   DEFUSR 1=&HCA20
	defb 000h
l110_fin:
l115:	defw l115_fin,115		;820d   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh,03ah	;8211   DEFUSR 0=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;821a   A=USR(0)
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;8221   116
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8225   A=RND(-TIME)
	defb 000h
l116_fin:

; Desde que casilla se pinta el mapa
l120:	defw l120_fin,120		;822e   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;8232   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Se entra siempre por la casilla D177
l125:	defw l125_fin,125		;8246   125
	defb 058h,059h,0efh,00ch,077h,0d1h,03ah	;824a   XY=&HD177:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;8251   XY=XY+50*7
	defb 000h
l125_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;825c   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;8260   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;8278
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;827a   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;827e   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8296
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8298   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;829c   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;82a4   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;82bc
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;82c5   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;82c9   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;82e1
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;82e7   161
	defb 041h,0efh,013h,03ah	;82eb   A=2:
	defb 042h,0efh,019h,03ah	;82ef   B=8:
	defb 089h,020h,00eh,0aah,000h	;82f3   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;82f9   162
	defb 041h,0efh,015h,03ah	;82fd   A=4:
	defb 042h,0efh,015h,03ah	;8301   B=4:
	defb 089h,020h,00eh,0aah,000h	;8305   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;830b   163
	defb 041h,0efh,019h,03ah	;830f   A=8:
	defb 042h,0efh,013h,03ah	;8313   B=2:
	defb 089h,020h,00eh,0aah,000h	;8317   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;831d   164
	defb 041h,0efh,00fh,010h,03ah	;8321   A=16:
	defb 042h,0efh,012h	;8326   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;832a   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;832e   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8336   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;834e
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8356   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;835a   POKE &HCA14,B:
	defb 050h,0efh,012h	;8362   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8366   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;836a   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;837c   210
	defb 08ch,020h,00eh,040h,01fh	;8380   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8386   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;838a   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8395   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;839d   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;83a1   COLOR=(I,A,B,C):
	defb 083h	;83ad   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;83af   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;83b3   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83c6   250
	defb 08ch,020h,00eh,05eh,01fh	;83ca   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;83d0   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;83d4   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;83de   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;83e4   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;83e8   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;83f3   265
	defb 087h,020h,041h,024h,03ah	;83f7   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;83fc   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8412   270
	defb 083h,03ah	;8416   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;8418   SPRITE$(J)=B$:
	defb 083h	;8421   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8423   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;8427   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8431   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;8437   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;843b   FOR I=1 TO 16:
	defb 087h,020h,041h	;8446   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;844a   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;844e   A$=A$+CHR$(A):
	defb 083h	;845a   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;845c   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;8460   COLORSPRITE$(J)=A$:
	defb 083h	;846a   NEXT
	defb 000h
l274_fin:

; La musica del campo
l275:	defw l275_fin,275		;846c   275
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;8470   _SOUT(8,0)
	defb 000h
l275_fin:

; Ensenia el mapa subiendo siete filas
l280:	defw l280_fin,280		;847b   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,050h,055h,054h	;847f   '●●●● MAP PUT
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;848f   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;8493   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;849d   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;84a7   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;84ab   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;84b4   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;84bc   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;84c4   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;84c8   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;84d2   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;84db   XY=XY-50
	defb 000h
l295_fin:
l300:	defw l300_fin,300		;84e4   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;84e8   C=USR1(0):
	defb 083h,03ah	;84f0   NEXT:
	defb 089h,020h,00eh,040h,001h	;84f2   GOTO 320
	defb 000h
l300_fin:

; Corre el mapa siete filas hacia arriba
l305:	defw l305_fin,305		;84f8   305   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;84fc   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8506   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;850f   XY=XY-50
	defb 000h
l305_fin:

; Lo mismo hacia abajo. No se llega nunca
l310:	defw l310_fin,310		;8518   310   (no se llega nunca)
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;851c   C=USR1(0):
	defb 083h	;8524   NEXT
	defb 000h
l310_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;8526   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;852a   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;8532   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;853a   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;853e   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;854e   340
	defb 089h,020h,00eh,0bch,002h	;8552   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;8558   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;855c   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8571   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8575   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;858d
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8594   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8598   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;85b0
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;85b7   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;85bb   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;85d1   390
	defb 059h,0efh,012h,03ah	;85d5   Y=1:
	defb 059h,031h,0efh,013h,03ah	;85d9   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;85de   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;85f5   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;85fa   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;85fe   FOR I=1 TO 50:
	defb 083h	;8609   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;860b   420
	defb 08dh,020h,00eh,02ah,008h	;860f   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8615   430
	defb 08dh,020h,00eh,0eeh,007h	;8619   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;861f   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8623   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8632   450
	defb 089h,020h,00eh,0a4h,001h	;8636   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;863c   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8640   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;8646   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;864c   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8650   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8662   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8666   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8672   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8676   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;868e
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8695   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8699   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;86af   510
	defb 08eh	;86b3   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;86b5   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;86b9   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;86cb   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;86cf   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;86e7
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;86ee   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;86f2   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;870a
	defb 059h,0efh,012h	;8711   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8715   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8719   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8730   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8734   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8745   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8749   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8757    Y=1:
	defb 089h,020h,00eh,026h,002h	;875c   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8762   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8766   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8774    Y=2:
	defb 089h,020h,00eh,026h,002h	;8779   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;877f   590
	defb 08dh,020h,00eh,0eeh,007h	;8783   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8789   600
	defb 08bh,020h,054h,033h,020h,0dah	;878d   IF T3 THEN
	defb 020h,08eh	;8793    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8796   610
	defb 089h,020h,00eh,030h,002h	;879a   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;87a0   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;87a4   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;87b5   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87b9   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;87c5   640
	defb 08dh,020h,00eh,0d6h,001h	;87c9   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;87cf   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;87d3   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;87e1   660
	defb 089h,020h,00eh,094h,002h	;87e5   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;87eb   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;87ef   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;87fd   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8801   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8811   720
	defb 08bh,020h,053h,020h,0dah	;8815   IF S THEN
	defb 020h,00eh,020h,003h	;881a    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;881f   730
	defb 08dh,020h,00eh,0eeh,007h	;8823   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8829   740
	defb 08bh,020h,054h,033h,020h,0dah	;882d   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8833    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8838   750
	defb 089h,020h,00eh,0bch,002h	;883c   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8842   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8846   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;884e   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;8852   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;886a
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;8878   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;887c   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8886   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;888a   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;8896   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;889c   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;88a0   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;88a9   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;88b2   850
	defb 089h,020h,00eh,01ah,004h	;88b6   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;88bc   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;88c0   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;88cd   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;88d1   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;88dc   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;88e2   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;88e6   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;88ef   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;88f7   890
	defb 089h,020h,00eh,01ah,004h	;88fb   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8901   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8905   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8911   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8915   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8921   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8927   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;892b   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8934   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;893d   930
	defb 089h,020h,00eh,01ah,004h	;8941   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8947   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;894b   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8957   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;895b   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;8966   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;896c   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;8970   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;8979   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8981   970
	defb 089h,020h,00eh,01ah,004h	;8985   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;898b   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;898f   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; La casilla 5 no deja pasar
l1010:	defw l1010_fin,1010		;89a2   1010
	defb 08bh,020h,041h,0efh,00fh,00fh,020h,0dah	;89a6   IF A=15 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;89ae    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;89b5   1020
	defb 08eh	;89b9   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;89bb   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;89bf   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;89d1   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;89d5   A=USR1(0)
	defb 000h
l1060_fin:

; La salida: al espacio o al edificio
l1070:	defw l1070_fin,1070		;89dd   1070
	defb 08bh,020h,058h,059h,0efh,00ch,045h,0d1h,020h,0dah	;89e1   IF XY=&HD145 THEN
	defb 020h,00eh,044h,016h	;89eb    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;89f0   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;89f4   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8a05   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8a0c    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8a11   1090
	defb 089h,020h,00eh,0bch,002h	;8a15   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8a1b   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8a1f   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; Con el Seeker, en esta casilla esta la trampilla del refugio
l1160:	defw l1160_fin,1160		;8a2d   1160
	defb 08bh,020h,058h,059h,0efh,00ch,05ch,0d6h,020h,0f6h,020h,048h,028h,00fh,016h,029h,0efh,012h,020h,0dah	;8a31   IF XY=&HD65C AND H(22)=1 THEN
	defb 020h,00eh,078h,005h	;8a45    1400
	defb 000h
l1160_fin:

; Mirar: hay un cofre debajo?
l1170:	defw l1170_fin,1170		;8a4a   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,01bh,020h,0dah	;8a4e   IF PEEK(XY)=27 THEN
	defb 020h,00eh,000h,005h	;8a5b    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8a60   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a64   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8a6d   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa
l1190:	defw l1190_fin,1190		;8a84   1190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8a88   FOR I=1 TO 100:
	defb 083h	;8a93   NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8a95   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8a99   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8aaa    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8aaf   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8ab3   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8ac4    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8ac9   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8acd   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8ae1    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8ae6   1230
	defb 089h,020h,00eh,0b0h,004h	;8aea   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8af0   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8af4   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8b0a   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8b0e   FOR I=1 TO 100:
	defb 083h	;8b19   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8b1b   1260
	defb 089h,020h,00eh,0bch,002h	;8b1f   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8b25   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8b29   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8b32   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8b46   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8b4a   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre
l1290:	defw l1290_fin,1290		;8b55   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8b59   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8b71
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8b76   1300
	defb 098h,020h,058h,059h,02ch,011h	;8b7a   POKE XY,0
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8b81   1310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b85   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8b8e   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1310_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1320:	defw l1320_fin,1320		;8ba4   1320
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8ba8   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8bb3   PRINT#1,USING"##%";H(2)
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8bc3   1330
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8bc7   IF H(2)<1 THEN
	defb 020h,00eh,050h,005h	;8bd1    1360
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8bd6   1340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8bda   H(2)=H(2)-5
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;8be6   1350
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8bea   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8bf4    H(2)=0:
	defb 089h,020h,00eh,032h,005h,020h	;8bfc   GOTO 1330 
	defb 03ah,0a1h,020h,00eh,032h,005h	;8c02   ELSE 1330
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8c09   1360
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8c0d   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8c16   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8c2e
	defb 000h
l1360_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1370:	defw l1370_fin,1370		;8c33   1370
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8c37   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8c40   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8c58
	defb 089h,020h,00eh,0a6h,004h	;8c59   GOTO 1190
	defb 000h
l1370_fin:
;     pero te ha quitado el danio.

; El doctor Curry: si se le ha negado cuatro veces, o si ya se lo han llevado, otra frase
l1400:	defw l1400_fin,1400		;8c5f   1400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b6h,0d8h,0b0h,0cah,0b6h,0beh	;8c63   '●●●● カリーハカセ
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8c72   1410
	defb 08bh,020h,04ah,054h,0efh,015h,020h,0dah	;8c76   IF JT=4 THEN
	defb 020h,00eh,0feh,006h	;8c7e    1790
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8c83   1420
	defb 08bh,020h,048h,028h,00fh,012h,029h,0efh,00fh,010h,020h,0f6h,020h,054h,04ah,0efh,011h,020h,0dah	;8c87   IF H(18)=16 AND TJ=0 THEN
	defb 020h,00eh,0d6h,006h	;8c9a    1750
	defb 000h
l1420_fin:

; La ventana se abre y sale el
l1450:	defw l1450_fin,1450		;8c9f   1450
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8ca3   PUTSPRITE 1,(0,215)
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8caf   1460
	defb 0d6h,028h,00fh,028h,02ch,00fh,028h,029h,0f2h,028h,00fh,067h,02ch,00fh,07bh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,040h	;8cb3   COPY(40,40)-(103,123),0 TO (64,64),1
	defb 02ch,00fh,040h,029h,02ch,012h	;8ccb
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;8cd2   1470
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,027h	;8cd6   FOR I=0 TO 39
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;8ce1   1480
	defb 0d6h,028h,011h,02ch,00fh,040h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,03fh,02ch,00fh,041h,0f1h,049h,0f3h,013h,029h,02ch	;8ce5   COPY(0,64+I*2)-(63,65+I*2),1 TO (40,40+I*2),0
	defb 012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,028h,0f1h,049h,0f3h,013h,029h,02ch,011h	;8cfd
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;8d0f   1490
	defb 083h	;8d13   NEXT
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;8d15   1500
	defb 08bh,020h,054h,04ah,0efh,012h,020h,0dah	;8d19   IF TJ=1 THEN
	defb 020h,00eh,0c2h,006h	;8d21    1730
	defb 000h
l1500_fin:

; Se presenta y pide 95.000 GOLD para reconstruir el planeta
l1530:	defw l1530_fin,1530		;8d26   1530
	defb 042h,024h,0efh,022h,0f4h,091h,0f4h,091h,0a4h,0f6h,098h,097h,0e0h,0e8h,0a1h,052h,0fch,0e0h,09ch,0e9h,0e5h,0eah,0b6h,0d8h	;8d2a   B$="やあやあ、よくきたね。Rわたしのなはカリー。Rこれて゛もレーサ゛ーのけんきゅうしゃなのた゛か゛、Rアンコクせいのやつらか゛ このほしにせめてきたんて゛、Rちかシェルターに かくれていたんし゛ゃ。Rて゛、おぬしに たのみか゛あるんし゛ゃか゛・・・、E"
	defb 0b0h,0a1h,052h,09ah,0fah,0e3h,0deh,0f3h,0dah,0b0h,0bbh,0deh,0b0h,0e9h,099h,0fdh,097h,08dh,093h,09ch,08ch,0e5h,0e9h,0e0h	;8d42
	defb 0deh,096h,0deh,0a4h,052h,0b1h,0ddh,0bah,0b8h,09eh,092h,0e9h,0f4h,0e2h,0f7h,096h,0deh,020h,09ah,0e9h,0eeh,09ch,0e6h,09eh	;8d5a
	defb 0f2h,0e3h,097h,0e0h,0fdh,0e3h,0deh,0a4h,052h,0e1h,096h,0bch,0aah,0d9h,0c0h,0b0h,0e6h,020h,096h,098h,0fah,0e3h,092h,0e0h	;8d72
	defb 0fdh,09ch,0deh,08ch,0a1h,052h,0e3h,0deh,0a4h,095h,0e7h,09ch,0e6h,020h,0e0h,0e9h,0f0h,096h,0deh,091h,0f9h,0fdh,09ch,0deh	;8d8a
	defb 08ch,096h,0deh,0a5h,0a5h,0a5h,0a4h,045h,022h	;8da2
	defb 000h
l1530_fin:
;     Vaya, vaya, bienvenido. / Me llamo Curry. / Aqui donde me ves, investigo el laser. / Como los de Ankoku atacaron el planeta, / me escondi en el refugio. / Veras, queria pedirte una cosa...
l1540:	defw l1540_fin,1540		;8dac   1540
	defb 08dh,020h,00eh,06ch,007h	;8db0   GOSUB 1900
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;8db6   1550
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8dba   FOR I=1 TO 500:
	defb 083h,03ah	;8dc6   NEXT:
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8dc8   LINE(16,161)-(239,192),0,BF
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;8dde   1560
	defb 042h,024h,0efh,022h,039h,035h,030h,030h,030h,047h,04fh,04ch,044h,0eeh,0e4h,0deh,020h,0f3h,0f7h,094h,0e5h,092h,096h,03fh	;8de2   B$="95000GOLDほと゛ もらえないか?Rウルせいを さいけんするのに、しきんか゛いるんし゛ゃ。R95000GOLDを あけ゛ますか?E"
	defb 052h,0b3h,0d9h,09eh,092h,086h,020h,09bh,092h,099h,0fdh,09dh,0f9h,0e9h,0e6h,0a4h,09ch,097h,0fdh,096h,0deh,092h,0f9h,0fdh	;8dfa
	defb 09ch,0deh,08ch,0a1h,052h,039h,035h,030h,030h,030h,047h,04fh,04ch,044h,086h,020h,091h,099h,0deh,0efh,09dh,096h,03fh,045h	;8e12
	defb 022h	;8e2a
	defb 000h
l1560_fin:
;     Me podrias dar 95.000 GOLD? / Para reconstruir Uru hace falta dinero. / Le das 95.000 GOLD?
l1570:	defw l1570_fin,1570		;8e2c   1570
	defb 08dh,020h,00eh,06ch,007h	;8e30   GOSUB 1900
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8e36   1580
	defb 08dh,020h,00eh,008h,002h,03ah	;8e3a   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;8e40   GOSUB 470
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8e46   1590
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8e4a   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,040h,006h,020h	;8e58    1600 
	defb 03ah,0a1h,020h,00eh,054h,006h	;8e5d   ELSE 1620
	defb 000h
l1590_fin:

; Le dices que no
l1600:	defw l1600_fin,1600		;8e64   1600
	defb 08bh,020h,04ah,054h,0eeh,013h,020h,0dah	;8e68   IF JT>2 THEN
	defb 020h,00eh,0eah,006h	;8e70    1770
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;8e75   1605
	defb 042h,024h,0efh,022h,09fh,093h,096h,0a4h,09fh,093h,09ch,0deh,08ch,0fbh,093h,0e5h,0a1h,052h,0f0h,09dh,0deh,09ch,0f7h,09dh	;8e79   B$="そうか、そうし゛ゃろうな。Rみす゛しらす゛のやつに たいきんをわたすやつはRいないし゛ゃろう・・・。Rしかたない、あきらめるか。E"
	defb 0deh,0e9h,0f4h,0e2h,0e6h,020h,0e0h,092h,097h,0fdh,086h,0fch,0e0h,09dh,0f4h,0e2h,0eah,052h,092h,0e5h,092h,09ch,0deh,08ch	;8e91
	defb 0fbh,093h,0a5h,0a5h,0a5h,0a1h,052h,09ch,096h,0e0h,0e5h,092h,0a4h,091h,097h,0f7h,0f2h,0f9h,096h,0a1h,045h,022h	;8ea9
	defb 000h
l1605_fin:
;     Ya, claro. / Nadie le da tanto dinero / a un desconocido... / Que se le va a hacer, lo dejo.
l1610:	defw l1610_fin,1610		;8ec0   1610
	defb 08dh,020h,00eh,06ch,007h,03ah	;8ec4   GOSUB 1900:
	defb 04ah,054h,0efh,04ah,054h,0f1h,012h,03ah	;8eca   JT=JT+1:
	defb 089h,020h,00eh,03ah,007h	;8ed2   GOTO 1850
	defb 000h
l1610_fin:

; No los tienes
l1620:	defw l1620_fin,1620		;8ed8   1620
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,094h,099h,090h,020h,0dah	;8edc   IF H(13)>94999 THEN
	defb 020h,00eh,072h,006h	;8eeb    1650
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8ef0   1630
	defb 042h,024h,0efh,022h,097h,0f0h,0e9h,09eh,0deh,0fdh,092h,0eah,020h,091h,0f8h,096h,0deh,0e0h,092h,096h,0deh,0a4h,097h,0f0h	;8ef4   B$="きみのせ゛んいは ありか゛たいか゛、きみはR95000GOLDももっていないようた゛。Rきもちた゛けうけとっとくよ。E"
	defb 0eah,052h,039h,035h,030h,030h,030h,047h,04fh,04ch,044h,0f3h,0f3h,08fh,0e3h,092h,0e5h,092h,0f6h,093h,0e0h,0deh,0a1h,052h	;8f0c
	defb 097h,0f3h,0e1h,0e0h,0deh,099h,093h,099h,0e4h,08fh,0e4h,098h,0f6h,0a1h,045h,022h	;8f24
	defb 000h
l1630_fin:
;     Te agradezco la intencion, pero / no tienes 95.000 GOLD. / Me quedo con el detalle.
l1640:	defw l1640_fin,1640		;8f35   1640
	defb 08dh,020h,00eh,06ch,007h,03ah	;8f39   GOSUB 1900:
	defb 089h,020h,00eh,03ah,007h	;8f3f   GOTO 1850
	defb 000h
l1640_fin:

; Los tienes: da el Final Scatter, el arma mas fuerte
l1650:	defw l1650_fin,1650		;8f45   1650
	defb 042h,024h,0efh,022h,091h,0f8h,096h,0deh,0e4h,093h,021h,052h,0fch,09ch,0eah,020h,095h,0efh,094h,09bh,0fdh,096h,0deh,020h	;8f49   B$="ありか゛とう!Rわしは おまえさんか゛ きにいった。Rよし、わしか゛つくったレーサ゛ーカ゛ンのなかて゛Rさいこうけっさくの ファイナルスキャッターをあけ゛よう。E"
	defb 097h,0e6h,092h,08fh,0e0h,0a1h,052h,0f6h,09ch,0a4h,0fch,09ch,096h,0deh,0e2h,098h,08fh,0e0h,0dah,0b0h,0bbh,0deh,0b0h,0b6h	;8f61
	defb 0deh,0ddh,0e9h,0e5h,096h,0e3h,0deh,052h,09bh,092h,09ah,093h,099h,08fh,09bh,098h,0e9h,020h,0cch,0a7h,0b2h,0c5h,0d9h,0bdh	;8f79
	defb 0b7h,0ach,0afh,0c0h,0b0h,086h,091h,099h,0deh,0f6h,093h,0a1h,045h,022h	;8f91
	defb 000h
l1650_fin:
;     Gracias! / Me caes bien. / Te voy a dar el Final Scatter, / la mejor pistola laser que he hecho.
l1660:	defw l1660_fin,1660		;8fa0   1660
	defb 08dh,020h,00eh,06ch,007h	;8fa4   GOSUB 1900
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;8faa   1670
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,01dh,045h,095h,000h,000h,03ah	;8fae   H(13)=H(13)-95000:
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8fc0   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8fc9   PRINT#1,USING"#####";H(13)
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;8fdc   1680
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;8fe0   PSET(160,56):
	defb 091h,023h,012h,02ch,022h,0cch,0a7h,0b2h,0c5h,0d9h,0bdh,0b7h,0ach,0afh,0c0h,0b0h,022h	;8fe9   PRINT#1,"ファイナルスキャッター"
	defb 000h
l1680_fin:
;     Final Scatter
l1690:	defw l1690_fin,1690		;8ffb   1690
	defb 048h,028h,015h,029h,0efh,01ch,0d0h,007h,03ah	;8fff   H(4)=2000:
	defb 048h,028h,016h,029h,0efh,011h,03ah	;9008   H(5)=0:
	defb 048h,028h,00fh,012h,029h,0efh,00fh,010h	;900f   H(18)=16
	defb 000h
l1690_fin:

; Y manda acabar con el Planeta Oscuro
l1700:	defw l1700_fin,1700		;9018   1700
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;901c   FOR I=1 TO 500:
	defb 083h,03ah	;9028   NEXT:
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;902a   LINE(16,161)-(239,192),0,BF
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9040   1710
	defb 042h,024h,0efh,022h,09ah,0fah,0e3h,0deh,0b1h,0ddh,0bah,0b8h,09eh,092h,086h,020h,0eah,096h,092h,09ch,0e3h,0f4h,0fah,0a1h	;9044   B$="これて゛アンコクせいを はかいしてやれ。Rきっと、おまえさんか゛さか゛している ひとたちも、Rやつらに とらえられているんし゛ゃろう。Rみんなのために、か゛んは゛るんし゛ゃ!E"
	defb 052h,097h,08fh,0e4h,0a4h,095h,0efh,094h,09bh,0fdh,096h,0deh,09bh,096h,0deh,09ch,0e3h,092h,0f9h,020h,0ebh,0e4h,0e0h,0e1h	;905c
	defb 0f3h,0a4h,052h,0f4h,0e2h,0f7h,0e6h,020h,0e4h,0f7h,094h,0f7h,0fah,0e3h,092h,0f9h,0fdh,09ch,0deh,08ch,0fbh,093h,0a1h,052h	;9074
	defb 0f0h,0fdh,0e5h,0e9h,0e0h,0f2h,0e6h,0a4h,096h,0deh,0fdh,0eah,0deh,0f9h,0fdh,09ch,0deh,08ch,021h,045h,022h	;908c
	defb 000h
l1710_fin:
;     Destruye Ankoku con esto. / Seguro que ellos tienen / a la gente que buscas. / Animo, hazlo por todos!
l1720:	defw l1720_fin,1720		;90a2   1720
	defb 08dh,020h,00eh,06ch,007h,03ah	;90a6   GOSUB 1900:
	defb 054h,04ah,0efh,012h,03ah	;90ac   TJ=1:
	defb 089h,020h,00eh,03ah,007h	;90b1   GOTO 1850
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;90b7   1730
	defb 042h,024h,0efh,022h,0fch,09ch,0e9h,0ech,0deh,0fdh,0efh,0e3h,0deh,020h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0fah,0a1h	;90bb   B$="わしのふ゛んまて゛ か゛んは゛ってくれ。Rたのんた゛そ゛。E"
	defb 052h,0e0h,0e9h,0fdh,0e0h,0deh,09fh,0deh,0a1h,045h,022h	;90d3
	defb 000h
l1730_fin:
;     Hazlo tambien por mi. / Cuento contigo.
l1740:	defw l1740_fin,1740		;90df   1740
	defb 08dh,020h,00eh,06ch,007h,03ah	;90e3   GOSUB 1900:
	defb 089h,020h,00eh,03ah,007h	;90e9   GOTO 1850
	defb 000h
l1740_fin:

; Al volver a entrar, el refugio esta destruido y el ha desaparecido
l1750:	defw l1750_fin,1750		;90ef   1750
	defb 042h,024h,0efh,022h,0e1h,096h,0bch,0aah,0d9h,0c0h,0b0h,096h,0deh,020h,0eah,096h,092h,09bh,0fah,0e3h,092h,0efh,09dh,0a1h	;90f3   B$="ちかシェルターか゛ はかいされています。Rカリーはかせのいたいは と゛こにもありません。Rアンコクせいのやつらに つかまったのて゛しょうか?E"
	defb 052h,0b6h,0d8h,0b0h,0eah,096h,09eh,0e9h,092h,0e0h,092h,0eah,020h,0e4h,0deh,09ah,0e6h,0f3h,091h,0f8h,0efh,09eh,0fdh,0a1h	;910b
	defb 052h,0b1h,0ddh,0bah,0b8h,09eh,092h,0e9h,0f4h,0e2h,0f7h,0e6h,020h,0e2h,096h,0efh,08fh,0e0h,0e9h,0e3h,0deh,09ch,08eh,093h	;9123
	defb 096h,03fh,045h,022h	;913b
	defb 000h
l1750_fin:
;     El refugio esta destrozado. / Del profesor Curry no hay ni rastro. / Lo habran cogido los de Ankoku?
l1760:	defw l1760_fin,1760		;9140   1760
	defb 08dh,020h,00eh,06ch,007h,03ah	;9144   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;914a   GOTO 1190
	defb 000h
l1760_fin:

; A la tercera negativa se harta y te insulta
l1770:	defw l1770_fin,1770		;9150   1770
	defb 042h,024h,0efh,022h,09ah,0e9h,0fch,09ch,096h,0deh,020h,09ah,09ah,0efh,0e3h,0deh,0e0h,0e9h,0fdh,0e3h,0deh,092h,0f9h,0e9h	;9154   B$="このわしか゛ ここまて゛たのんて゛いるのに!!Rこの くされと゛けち!!Rあっちいけ! しっしっ!!E"
	defb 0e6h,021h,021h,052h,09ah,0e9h,020h,098h,09bh,0fah,0e4h,0deh,099h,0e1h,021h,021h,052h,091h,08fh,0e1h,092h,099h,021h,020h	;916c
	defb 09ch,08fh,09ch,08fh,021h,021h,045h,022h	;9184
	defb 000h
l1770_fin:
;     Con lo que te lo estoy rogando!! / Tacanio asqueroso!! / Fuera! Fuera de aqui!
l1780:	defw l1780_fin,1780		;918d   1780
	defb 08dh,020h,00eh,06ch,007h,03ah	;9191   GOSUB 1900:
	defb 04ah,054h,0efh,015h,03ah	;9197   JT=4:
	defb 089h,020h,00eh,03ah,007h	;919c   GOTO 1850
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;91a2   1790
	defb 042h,024h,0efh,022h,097h,09bh,0efh,0e9h,0f6h,093h,0e5h,020h,0e4h,0deh,099h,0e1h,0e6h,0eah,0f6h,093h,0eah,0e5h,092h,0a1h	;91a6   B$="きさまのような と゛けちにはようはない。Rさっさと しんて゛しまえ!!E"
	defb 052h,09bh,08fh,09bh,0e4h,020h,09ch,0fdh,0e3h,0deh,09ch,0efh,094h,021h,021h,045h,022h	;91be
	defb 000h
l1790_fin:
;     Con un tacanio como tu no quiero nada. / Muerete de una vez!!
l1800:	defw l1800_fin,1800		;91d0   1800
	defb 08dh,020h,00eh,06ch,007h,03ah	;91d4   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;91da   GOTO 1190
	defb 000h
l1800_fin:

; Se cierra la ventana
l1850:	defw l1850_fin,1850		;91e0   1850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;91e4   FOR I=1 TO 200:
	defb 083h	;91ef   NEXT
	defb 000h
l1850_fin:
l1855:	defw l1855_fin,1855		;91f1   1855
	defb 082h,020h,049h,0efh,00fh,027h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;91f5   FOR I=39 TO 0 STEP-1
	defb 000h
l1855_fin:
l1860:	defw l1860_fin,1860		;9204   1860
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,07fh,02ch,00fh,041h,0f1h,049h,0f3h,013h,029h	;9208   COPY(64,64+I*2)-(127,65+I*2),1 TO (40,40+I*2),0
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,028h,0f1h,049h,0f3h,013h,029h,02ch,011h	;9220
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9233   1870
	defb 083h	;9237   NEXT
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;9239   1880
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h	;923d   PUTSPRITE 1,(64,72),,1
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;924d   1890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;9251   LINE(16,161)-(239,192),0,BF:
	defb 089h,020h,00eh,0bch,002h	;9267   GOTO 700
	defb 000h
l1890_fin:

; Dice una frase
l1900:	defw l1900_fin,1900		;926d   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;9271   '●●●● メッセーシ゛ フ゜ット
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9285   1910
	defb 051h,0efh,012h,03ah	;9289   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;928d   X=16:
	defb 059h,0efh,00fh,0a1h	;9292   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;9297   1920
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;929b   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;92a9   1930
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;92ad   IF A$="E" THEN
	defb 020h,08eh	;92b7    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;92ba   1940
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;92be   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;92c8    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;92cf   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;92d4   Y=Y+8:
	defb 089h,020h,00eh,0bch,007h	;92da   GOTO 1980
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;92e0   1950
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;92e4   IF A$="・" THEN
	defb 020h,082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;92ee    FOR J=1 TO 100:
	defb 083h	;92fa   NEXT
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;92fc   1960
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9300   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;9309   PRINT#1,A$
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;9310   1970
	defb 051h,0efh,051h,0f1h,012h,03ah	;9314   Q=Q+1:
	defb 058h,0efh,058h,0f1h,019h,03ah	;931a   X=X+8:
	defb 089h,020h,00eh,080h,007h	;9320   GOTO 1920
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9326   1980
	defb 08bh,020h,059h,0f0h,0eeh,00fh,0c1h,020h,0dah	;932a   IF Y<>193 THEN
	defb 020h,00eh,080h,007h	;9333    1920
	defb 000h
l1980_fin:
l1985:	defw l1985_fin,1985		;9338   1985
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;933c   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;9354
	defb 000h
l1985_fin:
l1990:	defw l1990_fin,1990		;935b   1990
	defb 0afh,028h,00fh,010h,02ch,00fh,0b9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;935f   LINE(16,185)-(239,192),0,BF:
	defb 059h,0efh,00fh,0b9h,03ah	;9375   Y=185:
	defb 089h,020h,00eh,080h,007h	;937a   GOTO 1920
	defb 000h
l1990_fin:

; Los botones
l2030:	defw l2030_fin,2030		;9380   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9384   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;939b   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;939f   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;93b1    T3=1:
	defb 089h,020h,00eh,016h,008h	;93b7   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;93bd   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;93c1   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;93d6    T3=2:
	defb 089h,020h,00eh,016h,008h	;93dc   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;93e2   2060
	defb 054h,033h,0efh,011h,03ah	;93e6   T3=0:
	defb 08eh	;93eb   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;93ed   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;93f1   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;93fa    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;93ff   2080
	defb 08eh	;9403   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;9405   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9409   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9421
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9427   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;942b   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;943c   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9440   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;9449    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;944e   2120
	defb 08eh	;9452   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9454   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9458   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9466    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;946d   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9473   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;9477   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9486    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;948d   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9493   2150
	defb 08eh	;9497   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9499   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;949d   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;94b4   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;94b8   FOR I=1 TO 10:
	defb 083h,03ah	;94c3   NEXT:
	defb 08eh	;94c5   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;94c7   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;94cb   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;94cf   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;94d3   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;94e2   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;94e6   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;94f0   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;94f4   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;9500   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;950c   COLOR=(5,7,7,7):
	defb 083h	;9518   NEXT
	defb 000h
l2196_fin:

; Cual de los tres, y sus numeros
l2200:	defw l2200_fin,2200		;951a   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;951e   B=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;952e   2210
	defb 08ch,020h,00eh,030h,020h	;9532   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;9538   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;953c   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;9546   READ MS$:
	defb 083h	;954c   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;954e   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;9552   ON B GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9564   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;9568   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;956e   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;9574   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;9578   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;957e   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;9584   2260
	defb 08ch,020h,00eh,026h,020h	;9588   RESTORE 8230
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;958e   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;9592   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;959d   READ E(I):
	defb 083h,03ah	;95a4   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;95a6   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;95b1   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;95b5   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;95c9   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;95db   2290
	defb 08dh,020h,00eh,0f4h,001h	;95df   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;95e5   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;95e9   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;95f4   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;95f8   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;9601   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9618   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;961c   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;9625   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2325:	defw l2325_fin,2325		;963a   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;963e   PUTSPRITE 1,(0,215)
	defb 000h
l2325_fin:

; Dibuja al enemigo
l2330:	defw l2330_fin,2330		;964a   2330
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;964e   A=USR(0):
	defb 095h,020h,042h,020h,089h,020h,00eh,024h,009h,02ch,00eh,025h,009h,02ch,00eh,026h,009h	;9655   ON B GOTO 2340,2341,2342
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9667   2340
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;966b   COPY(0,0)-(63,63),1 TO (40,44),0:
	defb 02ch,029h,02ch,011h,03ah	;9683
	defb 089h,020h,00eh,038h,009h	;9688   GOTO 2360
	defb 000h
l2340_fin:
l2341:	defw l2341_fin,2341		;968e   2341
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9692   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;96aa
	defb 089h,020h,00eh,038h,009h	;96b0   GOTO 2360
	defb 000h
l2341_fin:
l2342:	defw l2342_fin,2342		;96b6   2342
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,029h,02ch	;96ba   COPY(128,0)-(191,63),1 TO (41,48),0
	defb 00fh,030h,029h,02ch,011h	;96d2
	defb 000h
l2342_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;96d8   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;96dc   FOR I=1 TO 100:
	defb 083h	;96e7   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;96e9   2370
	defb 054h,053h,0efh,011h,03ah	;96ed   TS=0:
	defb 053h,031h,0efh,012h,03ah	;96f2   S1=1:
	defb 053h,032h,0efh,012h,03ah	;96f7   S2=1:
	defb 042h,041h,0efh,012h	;96fc   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9701   2380
	defb 03ah,08fh,0e6h	;9705   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;9709   2390
	defb 03ah,08fh,0e6h	;970d   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;9711   2430
	defb 08dh,020h,00eh,0f4h,001h	;9715   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;971b   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;971f   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;9737
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;973e   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9742   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;975a
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9761   2460
	defb 059h,0efh,012h,03ah	;9765   Y=1:
	defb 059h,031h,0efh,015h,03ah	;9769   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;976e   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;9785   2470
	defb 03ah,08fh,0e6h	;9789   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;978d   2480
	defb 08dh,020h,00eh,02ah,008h	;9791   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9797   2490
	defb 08dh,020h,00eh,0eeh,007h	;979b   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;97a1   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;97a5   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;97ba   2510
	defb 08dh,020h,00eh,0d6h,001h	;97be   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;97c4   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;97c8   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;97de   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;97e2   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;97ed   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;97f1   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;9802   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;9806   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;9816    2570
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;981b   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;981f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;9828   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 044h,0efh,011h,03ah	;983f   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9843   GOTO 4080
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;9849   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;984d   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9854   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;985d   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;9874   2575
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9878   _SOUT(8,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;9883   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9887   FOR I=1 TO 100:
	defb 083h	;9892   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9894   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9898   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;98ae   2590
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;98b2   XY=XY+50*7
	defb 000h
l2590_fin:
l2591:	defw l2591_fin,2591		;98bd   2591
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;98c1   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;98d9
	defb 000h
l2591_fin:
l2592:	defw l2592_fin,2592		;98db   2592
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;98df   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;98f7
	defb 000h
l2592_fin:
l2593:	defw l2593_fin,2593		;98f9   2593
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;98fd   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;9905   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;991d
	defb 000h
l2593_fin:
l2595:	defw l2595_fin,2595		;9926   2595
	defb 089h,020h,00eh,018h,001h	;992a   GOTO 280
	defb 000h
l2595_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;9930   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;9934   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;993e   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9942   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;994b   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;995e   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9962   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;996d   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9971   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9989
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9990   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9994   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;999e   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;99a2   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;99ba
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;99cb   2650
	defb 083h,03ah	;99cf   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;99d1   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;99e9
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;99fb   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;99ff   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9a09   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9a0d   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;9a25
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9a3d
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9a4a   2680
	defb 083h	;9a4e   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9a50   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9a54   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9a5e   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a62   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a7a
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9a81   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9a85   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a9d
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;9ab1   2730
	defb 083h	;9ab5   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9ab7   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9abb   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9ad3
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9ada   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9ade   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9ae6   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9aee   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9af6   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9afc   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9b00   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9b0b   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9b0f   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9b18    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9b1d   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9b21   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9b2a   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9b3f   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;9b45   3030
	defb 08ch,020h,00eh,03ah,020h	;9b49   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9b4f   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9b53   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9b61   READ V:
	defb 083h	;9b65   NEXT
	defb 000h
l3040_fin:

; Ruido de la espada
l3041:	defw l3041_fin,3041		;9b67   3041
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9b6b   _SOUT(&H26)
	defb 000h
l3041_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3045:	defw l3045_fin,3045		;9b76   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9b7a   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9b83   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!
l3050:	defw l3050_fin,3050		;9b96   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b9a   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9bb2
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9bb9   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9bbd   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9bd5
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9be6   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9bea   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9c02
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9c09   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9c0d   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c25
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9c36   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c3a   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c52
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9c59   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9c5d   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9c75
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9c86   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c8a   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9ca2
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9cac   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9cb0   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9cc8
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9ccf   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9cd3   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9ceb
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9cf2   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9cf6   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9d0e
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9d18   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9d1c   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9d34
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9d3b   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9d3f   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9d48   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9d50   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9d58   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9d5e   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9d62   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9d74   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9d78   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9d83   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9d87   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9d9f
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9daa   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9dae   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9dc6
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9dcb   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9dcf   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9de7
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9df3   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9df7   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9e0f
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9e14   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9e18   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9e30
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9e38   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9e3c   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9e54
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;9e59   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e5d   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9e68   3520
	defb 08eh	;9e6c   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9e6e   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9e72   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9e83   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e87   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9e90   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Pitan Z tiene un calambrazo doble
l3550:	defw l3550_fin,3550		;9ea3   3550
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cbh,0dfh,0b0h,0c0h,0ddh,05ah,022h,020h,0dah	;9ea7   IF MS$="ヒ゜ータンZ" THEN
	defb 020h,00eh,02ah,012h	;9eb7    4650
	defb 000h
l3550_fin:
;     Pitan Z

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9ebc   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9ec0   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9ecc   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9ed0   _SOUT(&H24)
	defb 000h
l3605_fin:

; Guarda lo que hay debajo del rayo
l3610:	defw l3610_fin,3610		;9edb   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9edf   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9ef7
	defb 000h
l3610_fin:

; Le toca al enemigo: un rayo que baja
l3620:	defw l3620_fin,3620		;9f01   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9f05   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9f0f   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9f13   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9f2b
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9f3b   3640
	defb 083h	;9f3f   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9f41   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9f45   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9f4f   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9f53   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9f6b
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9f72   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9f76   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9f8e
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9f9e   3680
	defb 083h	;9fa2   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9fa4   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9fa8   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9fb3   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9fb7   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9fcf
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9fdf   3710
	defb 083h	;9fe3   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9fe5   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9fe9   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9ff8   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9ffc   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;a014
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;a02a   3740
	defb 083h	;a02e   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;a030   3750
	defb 089h,020h,00eh,09ah,010h	;a034   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;a03a   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;a03e   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;a04c   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;a050   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a05b   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a05f   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a06f   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;a07e   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a082   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a09a
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a0b1   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a0b5   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a0be   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a0c7   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a0cd   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a0d1   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a0e2    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a0e7   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a0eb   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a0f4    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a0f9   3940
	defb 083h	;a0fd   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a0ff   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a103   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a10e   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;a115   3970
	defb 08eh	;a119   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a11b   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a11f   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a135   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a139   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a14a   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a14e   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a15b    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a160   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a164   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a16d   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a185
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a187   4020
	defb 044h,0efh,011h,03ah	;a18b   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a18f   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a195   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a199   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;a1a4   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a1a8   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a1c0   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a1c8    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;a1ce   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a1d2   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a1ea   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a1ee   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a1f7    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a1fc   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a202   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a206   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a21d   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a221   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a229    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a22f   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a233   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a23c   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a254
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a25a   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a25e   FOR I=1 TO 100:
	defb 083h	;a269   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a26b   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a26f   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a27b   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a27f   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a28a    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a28f   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a293   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a2a9   4120
	defb 089h,020h,00eh,0cah,00dh	;a2ad   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a2b3   4130
	defb 08dh,020h,00eh,01eh,00fh	;a2b7   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a2bd   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a2c1   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a2ca   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;a2dc   4145
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;a2e0   _SOUT(8,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;a2eb   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a2ef   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a2f8   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a310
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a316   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a31a   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a32b   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a33a    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a347   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a34b   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a354   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a367   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a36b   FOR I=1 TO 100:
	defb 083h	;a376   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a378   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a37c   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Aqui suelta algo una vez de cada diez
l4185:	defw l4185_fin,4185		;a392   4185
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a396   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a3a7   IF A>5 THEN
	defb 020h,00eh,01eh,00ah	;a3ae    2590
	defb 000h
l4185_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4200:	defw l4200_fin,4200		;a3b3   4200
	defb 042h,041h,0efh,013h,03ah	;a3b7   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3bc   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a3c5   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a3dd
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4210:	defw l4210_fin,4210		;a3e0   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a3e4   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a3ed   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a405
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a40d   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a411   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a417   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a41d   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a421   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;a42f    2590
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a434   4240
	defb 089h,020h,00eh,0c6h,011h	;a438   GOTO 4550
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a43e   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a442   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a459   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a45d   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a46e   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a472   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a47d    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a482   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a486   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a48f   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a4a7   4290
	defb 089h,020h,00eh,008h,011h	;a4ab   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a4b1   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a4b5   _SOUT(&H2D)
	defb 000h
l4300_fin:
l4305:	defw l4305_fin,4305		;a4c0   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a4c4   D2=INT((E(3)-H(10)*RND(1))/35)
	defb 0f4h,00fh,023h,029h	;a4dc
	defb 000h
l4305_fin:
l4310:	defw l4310_fin,4310		;a4e1   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a4e5   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a4ee    D=1:
	defb 089h,020h,00eh,0eah,010h	;a4f3   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a4f9   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a4fd   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a515
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a519   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a521    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a527   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a52b   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a534   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a54c
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a552   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a556   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a562   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a56d    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a572   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a576   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a57f   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a58f   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a593   FOR I=1 TO 100:
	defb 083h	;a59e   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a5a0   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a5a4   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a5ba   4380
	defb 089h,020h,00eh,056h,009h	;a5be   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a5c4   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a5c8   '●●●● RANDAR USE OPTION
	defb 04eh	;a5e0
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a5e2   4400
	defb 08dh,020h,00eh,0d6h,001h	;a5e6   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;a5ec   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a5f0   IF H(9) THEN
	defb 020h,00eh,076h,011h	;a5f8    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a5fd   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a601   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a60a   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a620   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a624   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a62a    4360 
	defb 03ah,0a1h,020h,00eh,0a6h,004h	;a62f   ELSE 1190
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;a636   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a63a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a643   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a658   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a65c   FOR I=1 TO 100:
	defb 083h	;a667   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a669   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a66d   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a679   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a683    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a688   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a68c   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a695   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a6a4   4510
	defb 089h,020h,00eh,0c6h,011h	;a6a8   GOTO 4550
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a6ae   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a6b2   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a6c8   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a6d1   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a6da   4530
	defb 089h,020h,00eh,09eh,011h	;a6de   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a6e4   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6e8   FOR I=1 TO 100:
	defb 083h,03ah	;a6f3   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a6f5   GOTO 1190
	defb 000h
l4540_fin:

; Cura
l4550:	defw l4550_fin,4550		;a6fb   4550
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;a6ff   '●● ナオルセ゛!!
	defb 000h
l4550_fin:
l4560:	defw l4560_fin,4560		;a70d   4560
	defb 041h,0efh,048h,028h,013h,029h	;a711   A=H(2)
	defb 000h
l4560_fin:
l4570:	defw l4570_fin,4570		;a718   4570
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a71c   IF H(2)=0 THEN
	defb 020h,00eh,0f8h,011h	;a726    4600
	defb 000h
l4570_fin:
l4580:	defw l4580_fin,4580		;a72b   4580
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a72f   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a73b   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a745    H(2)=0
	defb 000h
l4580_fin:
l4590:	defw l4590_fin,4590		;a74d   4590
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a751   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a75c   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0dah,011h	;a76c   GOTO 4570
	defb 000h
l4590_fin:
l4600:	defw l4600_fin,4600		;a772   4600
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a776   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a77f   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a797
	defb 000h
l4600_fin:
;     % reparado

; Naoruze: baja el danio de cinco en cinco hasta cero
l4610:	defw l4610_fin,4610		;a7a3   4610
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a7a7   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a7af    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a7b4   GOTO 4080
	defb 000h
l4610_fin:
l4620:	defw l4620_fin,4620		;a7ba   4620
	defb 08bh,020h,042h,041h,0efh,013h,020h,0dah	;a7be   IF BA=2 THEN
	defb 020h,00eh,014h,00ah,020h	;a7c6    2580 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a7cb   ELSE 4540
	defb 000h
l4620_fin:

; El calambrazo doble: dos rayos a la vez
l4650:	defw l4650_fin,4650		;a7d2   4650
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0bah,0deh,0b2h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a7d6   '●●●● スコ゛イ シヒ゛シヒ゛
	defb 000h
l4650_fin:
l4655:	defw l4655_fin,4655		;a7ea   4655
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a7ee   _SOUT(&H24)
	defb 000h
l4655_fin:
l4660:	defw l4660_fin,4660		;a7f9   4660
	defb 0d6h,028h,00fh,02ch,02ch,00fh,02eh,029h,0f2h,028h,00fh,06dh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;a7fd   COPY(44,46)-(109,151),0 TO (192,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;a815
	defb 000h
l4660_fin:
l4670:	defw l4670_fin,4670		;a81c   4670
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;a820   FOR I=1 TO 5
	defb 000h
l4670_fin:
l4675:	defw l4675_fin,4675		;a82a   4675
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,050h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,061h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02ch	;a82e   COPY(192,80)-(255,97),1 TO (44,46),0
	defb 02ch,00fh,02eh,029h,02ch,011h	;a846
	defb 000h
l4675_fin:
l4680:	defw l4680_fin,4680		;a84d   4680
	defb 0d6h,028h,00fh,098h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02eh	;a851   COPY(152,128)-(167,143),1 TO (46,46),0,TPSET
	defb 02ch,00fh,02eh,029h,02ch,011h,02ch,054h,0c2h	;a869
	defb 000h
l4680_fin:
l4690:	defw l4690_fin,4690		;a873   4690
	defb 0d6h,028h,00fh,098h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,056h	;a877   COPY(152,128)-(167,143),1 TO (86,46),0,TPSET
	defb 02ch,00fh,02eh,029h,02ch,011h,02ch,054h,0c2h	;a88f
	defb 000h
l4690_fin:
l4695:	defw l4695_fin,4695		;a899   4695
	defb 03ah,08fh,0e6h,046h,04fh,052h,020h,04ah,03dh,031h,020h,054h,04fh,020h,032h,030h,03ah,04eh,045h,058h,054h	;a89d   'FOR J=1 TO 20:NEXT
	defb 000h
l4695_fin:
l4700:	defw l4700_fin,4700		;a8b3   4700
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02eh	;a8b7   COPY(168,128)-(183,143),1 TO (46,46),0,TPSET
	defb 02ch,00fh,02eh,029h,02ch,011h,02ch,054h,0c2h	;a8cf
	defb 000h
l4700_fin:
l4710:	defw l4710_fin,4710		;a8d9   4710
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,056h	;a8dd   COPY(168,128)-(183,143),1 TO (86,46),0,TPSET
	defb 02ch,00fh,02eh,029h,02ch,011h,02ch,054h,0c2h	;a8f5
	defb 000h
l4710_fin:
l4720:	defw l4720_fin,4720		;a8ff   4720
	defb 083h	;a903   NEXT
	defb 000h
l4720_fin:
l4730:	defw l4730_fin,4730		;a905   4730
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;a909   FOR I=0 TO 1
	defb 000h
l4730_fin:
l4740:	defw l4740_fin,4740		;a913   4740
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02ch	;a917   COPY(152,80)-(167,95),1 TO (44,54+I*16),0,TPSET
	defb 02ch,00fh,036h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a92f
	defb 000h
l4740_fin:
l4750:	defw l4750_fin,4750		;a93e   4750
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,050h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,058h	;a942   COPY(168,80)-(183,95),1 TO (88,54+I*16),0,TPSET
	defb 02ch,00fh,036h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a95a
	defb 000h
l4750_fin:
l4760:	defw l4760_fin,4760		;a969   4760
	defb 083h	;a96d   NEXT
	defb 000h
l4760_fin:
l4770:	defw l4770_fin,4770		;a96f   4770
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,067h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02ch	;a973   COPY(152,80)-(167,103),1 TO (44,86),0,TPSET
	defb 02ch,00fh,056h,029h,02ch,011h,02ch,054h,0c2h	;a98b
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a995   4780
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,050h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,067h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,058h	;a999   COPY(168,80)-(183,103),1 TO (88,86),0,TPSET
	defb 02ch,00fh,056h,029h,02ch,011h,02ch,054h,0c2h	;a9b1
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a9bb   4790
	defb 0d6h,028h,00fh,098h,02ch,00fh,068h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02ch	;a9bf   COPY(152,104)-(167,127),1 TO (44,110),0,TPSET
	defb 02ch,00fh,06eh,029h,02ch,011h,02ch,054h,0c2h	;a9d7
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a9e1   4800
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,068h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,058h	;a9e5   COPY(168,104)-(183,127),1 TO (88,110),0,TPSET
	defb 02ch,00fh,06eh,029h,02ch,011h,02ch,054h,0c2h	;a9fd
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;aa07   4810
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,019h	;aa0b   FOR I=0 TO 8
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;aa15   4820
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;aa19   COPY(192,80+I*8)-(255,95+I*8),1 TO (44,46+I*8),0
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,02ch,02ch,00fh,02eh,0f1h,049h,0f3h,019h,029h,02ch,011h	;aa31
	defb 000h
l4820_fin:
l4830:	defw l4830_fin,4830		;aa44   4830
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,02eh	;aa48   COPY(168,128)-(183,143),1 TO (46,54+I*8),0,TPSET
	defb 02ch,00fh,036h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;aa60
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;aa6e   4840
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,056h	;aa72   COPY(168,128)-(183,143),1 TO (86,54+I*8),0,TPSET
	defb 02ch,00fh,036h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;aa8a
	defb 000h
l4840_fin:
l4850:	defw l4850_fin,4850		;aa98   4850
	defb 083h	;aa9c   NEXT
	defb 000h
l4850_fin:
l4860:	defw l4860_fin,4860		;aa9e   4860
	defb 082h,020h,049h,0efh,0f2h,012h,020h,0d9h,020h,011h	;aaa2   FOR I=-1 TO 0
	defb 000h
l4860_fin:
l4870:	defw l4870_fin,4870		;aaad   4870
	defb 0afh,028h,00fh,02ch,02ch,00fh,07eh,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,077h,02ch,00fh,085h,0f1h,049h,0f3h,019h,029h	;aab1   LINE(44,126+I*8)-(119,133+I*8),0,BF
	defb 02ch,011h,02ch,042h,046h	;aac9
	defb 000h
l4870_fin:
l4880:	defw l4880_fin,4880		;aacf   4880
	defb 083h	;aad3   NEXT
	defb 000h
l4880_fin:

; Un arma entre los restos: si se acepta, cambia por la que se lleva
l4890:	defw l4890_fin,4890		;aad5   4890
	defb 089h,020h,00eh,09ah,010h	;aad9   GOTO 4250
	defb 000h
l4890_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;aadf   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;aae3   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;aaf9   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;aafd   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;ab06   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;ab11   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;ab15   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;ab21   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;ab2e   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;ab32   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;ab3d   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;ab41   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;ab50   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;ab5f   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;ab63   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;ab7b
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;ab92   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;ab96   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;ab9f   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;aba8   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;abae   5170
	defb 083h	;abb2   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;abb4   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;abb8   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;abc3   FOR I=1 TO 2000:
	defb 083h	;abcf   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;abd1   5176
	defb 05fh,043h,04ch,052h,053h,044h	;abd5   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;abdc   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;abe0   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;abed   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;abf1   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:

; Baja la musica poco a poco
l5505:	defw l5505_fin,5505		;ac07   5505
	defb 08dh,020h,00eh,06ch,020h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;ac0b   GOSUB 8300 '♦♦♦♦
	defb 000h
l5505_fin:

; La partida, al disco de la memoria
l5510:	defw l5510_fin,5510		;ac19   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ac1d   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;ac35
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;ac37   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;ac3b   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ac43   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ac47   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ac5f
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ac78   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ac7c   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ac94
	defb 00fh,011h,029h	;acac
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;acb0   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;acb4   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;accc
	defb 00fh,019h,029h	;ace4
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;ace8   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;acec   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;ad04
	defb 00fh,021h,029h	;ad1c
	defb 000h
l5560_fin:

; Los mandos, el planeta y la casilla
l5570:	defw l5570_fin,5570		;ad20   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,058h,059h	;ad24   PRINT#2,T1;T2;M4;XY
	defb 000h
l5570_fin:

; La partida, al disco de la memoria
l5580:	defw l5580_fin,5580		;ad34   5580
	defb 0b4h,020h,023h,013h	;ad38   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;ad3d   5590
	defb 08eh	;ad41   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ad43   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;ad47   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;ad5d   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;ad61   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;ad7a   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;ad7e   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;ad86   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;ad8a   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;ada2
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;adbb   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;adbf   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;add7
	defb 00fh,011h,029h	;adef
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;adf3   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;adf7   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;ae0f
	defb 00fh,019h,029h	;ae27
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ae2b   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ae2f   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;ae47
	defb 00fh,021h,029h	;ae5f
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;ae63   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;ae67   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;ae74   5680
	defb 0b4h,020h,023h,013h	;ae78   CLOSE #2
	defb 000h
l5680_fin:

; Aqui se vuelve a la primera estrella del mapa
l5685:	defw l5685_fin,5685		;ae7d   5685
	defb 04dh,034h,0efh,012h	;ae81   M4=1
	defb 000h
l5685_fin:

; Lee la partida del disco de la memoria
l5690:	defw l5690_fin,5690		;ae86   5690
	defb 08eh	;ae8a   RETURN
	defb 000h
l5690_fin:

; Al espacio, o al edificio?
l5700:	defw l5700_fin,5700		;ae8c   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;ae90   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;aea6   5705
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;aeaa   PUTSPRITE 1,(0,215)
	defb 000h
l5705_fin:
l5710:	defw l5710_fin,5710		;aeb6   5710
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;aeba   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,093h,0e1h,08dh,093h,0edh,020h,0e3h,0deh,0efh,09dh,096h,03fh,022h	;aec3   PRINT#1,"うちゅうへ て゛ますか?"
	defb 000h
l5710_fin:
;     Sales al espacio?
l5715:	defw l5715_fin,5715		;aed6   5715
	defb 08dh,020h,00eh,008h,002h,03ah	;aeda   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;aee0   GOSUB 470
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;aee6   5720
	defb 08bh,020h,054h,033h,0efh,013h,020h,0f7h,020h,059h,0efh,013h,020h,0dah	;aeea   IF T3=2 OR Y=2 THEN
	defb 020h,00eh,06ch,016h	;aef8    5740
	defb 000h
l5720_fin:
l5725:	defw l5725_fin,5725		;aefd   5725
	defb 08dh,020h,00eh,07ch,015h,03ah	;af01   GOSUB 5500:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;af07   ON ERROR GOTO 5800
	defb 000h
l5725_fin:
l5730:	defw l5730_fin,5730		;af11   5730
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,033h,02eh,042h,041h,053h,022h	;af15   RUN "SPACE3.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;af24   5740
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;af28   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0cbh,0deh,0d9h,0e6h,020h,0eah,092h,0f8h,0efh,09dh,096h,03fh,022h	;af31   PRINT#1,"ヒ゛ルに はいりますか?"
	defb 000h
l5740_fin:
;     Entras en el edificio?
l5745:	defw l5745_fin,5745		;af44   5745
	defb 08dh,020h,00eh,008h,002h,03ah	;af48   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;af4e   GOSUB 470
	defb 000h
l5745_fin:
l5750:	defw l5750_fin,5750		;af54   5750
	defb 08bh,020h,054h,033h,0efh,013h,020h,0f7h,020h,059h,0efh,013h,020h,0dah	;af58   IF T3=2 OR Y=2 THEN
	defb 020h,00eh,08ah,016h	;af66    5770
	defb 000h
l5750_fin:
l5755:	defw l5755_fin,5755		;af6b   5755
	defb 058h,059h,0efh,00ch,0a2h,0d8h,03ah	;af6f   XY=&HD8A2:
	defb 08dh,020h,00eh,07ch,015h,03ah	;af76   GOSUB 5500:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;af7c   ON ERROR GOTO 5800
	defb 000h
l5755_fin:
l5760:	defw l5760_fin,5760		;af86   5760
	defb 08ah,020h,022h,055h,052h,055h,02dh,043h,02eh,042h,041h,053h,022h	;af8a   RUN "URU-C.BAS"
	defb 000h
l5760_fin:
l5770:	defw l5770_fin,5770		;af98   5770
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h,03ah	;af9c   PUTSPRITE 1,(64,72),,1:
	defb 089h,020h,00eh,0a6h,004h	;afac   GOTO 1190
	defb 000h
l5770_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;afb2   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;afb6   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;afc7   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;afcb   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;afd4   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;afe9   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;afed   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;aff6   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;b00f   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;b013   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;b01c   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;b034   5840
	defb 0a7h,020h,00eh,0dah,016h	;b038   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;b03e   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b042   FOR I=1 TO 100:
	defb 083h	;b04d   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;b04f   5860
	defb 041h,024h,0efh,0ech	;b053   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;b058   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b05c   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;b069    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;b06e   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;b075   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;b079   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;b082    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;b087   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b08b   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;b0a1   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;b0a5   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;b0af   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;b0b5   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;b0b9   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;b0cc   8010
	defb 084h,020h,034h,02ch,033h,02ch,030h,02ch,020h,032h,02ch,030h,02ch,030h,02ch,020h,034h,02ch,031h,02ch,030h,02ch,020h,036h	;b0d0   DATA 4,3,0, 2,0,0, 4,1,0, 6,5,2, 7,7,7, 5,0,0, 7,6,0, 1,3,0
	defb 02ch,035h,02ch,032h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;b0e8
	defb 030h,02ch,020h,031h,02ch,033h,02ch,030h	;b100
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b109   8020
	defb 084h,020h,033h,02ch,035h,02ch,031h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;b10d   DATA 3,5,1, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;b125
	defb 030h	;b13d
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;b13f   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b143   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b157   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b15b   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b173
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;b184   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;b188   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b1a0
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;b1aa   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;b1ae   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;b1c6
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b1df   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;b1e3   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;b1fb
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b214   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;b218   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;b230
	defb 043h	;b248
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;b24a   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;b24e   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;b266
	defb 046h	;b27e
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;b280   8090
	defb 03ah,08fh,0e6h	;b284   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;b288   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b28c   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b2a4
	defb 034h	;b2bc
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;b2be   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;b2c2   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;b2da
	defb 035h	;b2f2
	defb 000h
l8110_fin:

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8200:	defw l8200_fin,8200		;b2f4   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b2f8   '●●●● M.S DATA
	defb 000h
l8200_fin:

; リークル: 600 puntos, ataque 1540, defensa 1580, falla el 40 %
l8210:	defw l8210_fin,8210		;b309   8210
	defb 084h,020h,030h,02ch,036h,030h,030h,02ch,031h,035h,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,031h,035h	;b30d   DATA 0,600,1540,0,0,0,10,1580,0,20,1,0,0,40,        56,63,6
	defb 038h,030h,02ch,030h,02ch,032h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,020h	;b325
	defb 020h,035h,036h,02ch,036h,033h,02ch,036h	;b33d
	defb 000h
l8210_fin:

; スネーク: 660 puntos, ataque 1780, defensa 1500, falla el 32 %
l8220:	defw l8220_fin,8220		;b346   8220
	defb 084h,020h,030h,02ch,036h,036h,030h,02ch,031h,037h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,032h,02ch,031h,035h	;b34a   DATA 0,660,1780,0,0,0,32,1500,100,0,1,0,0,32,       59,63,6
	defb 030h,030h,02ch,031h,030h,030h,02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,032h,02ch,020h,020h,020h,020h,020h,020h	;b362
	defb 020h,035h,039h,02ch,036h,033h,02ch,036h	;b37a
	defb 000h
l8220_fin:

; ヒータンZ: 620 puntos, ataque 1800, defensa 1700, falla el 10 %
l8230:	defw l8230_fin,8230		;b383   8230
	defb 084h,020h,030h,02ch,036h,032h,030h,02ch,031h,038h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,031h,037h	;b387   DATA 0,620,1800,0,0,0,30,1700,0,-100,1,0,0,10,      65,78,4
	defb 030h,030h,02ch,030h,02ch,02dh,031h,030h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,020h,020h,020h,020h,020h	;b39f
	defb 020h,036h,035h,02ch,037h,038h,02ch,034h	;b3b7
	defb 000h
l8230_fin:

; Los nombres de los tres enemigos
l8240:	defw l8240_fin,8240		;b3c0   8240
	defb 084h,020h,0d8h,0b0h,0b8h,0deh,0d9h,02ch,0bdh,0c8h,0b0h,0b8h,02ch,0cbh,0dfh,0b0h,0c0h,0ddh,05ah	;b3c4   DATA リーク゛ル,スネーク,ヒ゜ータンZ
	defb 000h
l8240_fin:
;     Riigeru
;     Snake
;     Pitan Z

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b3d8   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b3dc   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b3ef   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b3f3   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b40b
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b415   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b419   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b42b   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b42f   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b43f   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b443   FOR I=1 TO 600:
	defb 083h	;b44f   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b451   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b455   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b45c   8340
	defb 08eh	;b460   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b462
