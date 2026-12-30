; RANDAR II - MSX2 (COMPILE, 1989) - MIK-C.BAS: la cueva de Mikan, 549 lineas
; Es el fichero MIK-C.BAS. El mismo programa, solo en texto: src/mik_c.bas. Generado por tools/programa.py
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
;   KK    la tecla, en numero
;   KK$   la tecla
;   LY    lo que tarda en llegar el rayo hasta el enemigo
;   M4    el planeta en el que se esta
;   MM$   lo que se va tecleando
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


; La cueva del planeta Mikan
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ MIK-C.BAS ]
	defb 05bh,020h,04dh,049h,04bh,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;80a0   BLOAD "E-2.COM",S
	defb 000h
l42_fin:
l43:	defw l43_fin,43		;80ae   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80b2   _BIRON(3,0,2,0):
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,07fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,080h,02ch	;80c2   COPY(0,72)-(63,127),2 TO (128,0),1
	defb 011h,029h,02ch,012h	;80da
	defb 000h
l43_fin:
l44:	defw l44_fin,44		;80df   44
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e3   SETPAGE,3:
	defb 09fh,03ah	;80eb   CLS:
	defb 0cfh,020h,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h	;80ed   BLOAD "E-5.COM",S
	defb 000h
l44_fin:
l45:	defw l45_fin,45		;80fb   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80ff   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,00fh	;810f   COPY(64,0)-(127,79),2 TO (0,64),1
	defb 040h,029h,02ch,012h	;8127
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;812c   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8130   SETPAGE,3:
	defb 09fh,03ah	;8138   CLS:
	defb 0cfh,020h,022h,043h,02dh,04dh,049h,04bh,02eh,043h,04fh,04dh,022h,02ch,053h	;813a   BLOAD "C-MIK.COM",S
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;814a   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;814e   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;815e   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;8162   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l61:	defw l61_fin,61		;8179   61
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;817d   COPY "F-COM.BG" TO (192,48),2
	defb 000h
l61_fin:

; El mapa
l65:	defw l65_fin,65		;8196   65
	defb 0cfh,020h,022h,043h,02dh,04dh,049h,04bh,02eh,04dh,041h,050h,022h	;819a   BLOAD "C-MIK.MAP"
	defb 000h
l65_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81a8   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81ac   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81b4   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81b8   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81bd   DIM H(35),E(15)
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;81cb   85
	defb 08dh,020h,00eh,0e0h,015h	;81cf   GOSUB 5600
	defb 000h
l85_fin:

; Sin la Dark Light entra la rutina que pinta a oscuras; con ella, la normal
l90:	defw l90_fin,90		;81d5   90
	defb 08bh,020h,048h,028h,00fh,015h,029h,0efh,011h,020h,0dah	;81d9   IF H(21)=0 THEN
	defb 020h,0cfh,020h,022h,044h,04eh,031h,02eh,042h,049h,04eh,022h,03ah	;81e4    BLOAD "DN1.BIN":
	defb 089h,020h,00eh,064h,000h	;81f1   GOTO 100
	defb 000h
l90_fin:
l95:	defw l95_fin,95		;81f7   95
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;81fb   BLOAD "HM1.BIN"
	defb 000h
l95_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;8207   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;820b   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8219   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;821d   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;8226   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;822a   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;8233   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8237   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;823e   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;8247   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;824b   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;825f   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;8263   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;827b
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;827d   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;8281   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8299
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;829b   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;829f   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;82a7   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;82bf
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;82c8   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;82cc   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;82e4
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;82ea   161
	defb 041h,0efh,013h,03ah	;82ee   A=2:
	defb 042h,0efh,019h,03ah	;82f2   B=8:
	defb 089h,020h,00eh,0aah,000h	;82f6   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;82fc   162
	defb 041h,0efh,015h,03ah	;8300   A=4:
	defb 042h,0efh,015h,03ah	;8304   B=4:
	defb 089h,020h,00eh,0aah,000h	;8308   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;830e   163
	defb 041h,0efh,019h,03ah	;8312   A=8:
	defb 042h,0efh,013h,03ah	;8316   B=2:
	defb 089h,020h,00eh,0aah,000h	;831a   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;8320   164
	defb 041h,0efh,00fh,010h,03ah	;8324   A=16:
	defb 042h,0efh,012h	;8329   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;832d   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8331   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8339   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;8351
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8359   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;835d   POKE &HCA14,B:
	defb 050h,0efh,012h	;8365   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8369   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;836d   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;837f   210
	defb 08ch,020h,00eh,040h,01fh	;8383   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8389   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;838d   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8398   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;83a0   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;83a4   COLOR=(I,A,B,C):
	defb 083h	;83b0   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;83b2   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;83b6   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;83c9   250
	defb 08ch,020h,00eh,05eh,01fh	;83cd   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;83d3   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;83d7   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;83e1   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;83e7   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;83eb   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;83f6   265
	defb 087h,020h,041h,024h,03ah	;83fa   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;83ff   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8415   270
	defb 083h,03ah	;8419   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;841b   SPRITE$(J)=B$:
	defb 083h	;8424   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8426   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;842a   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8434   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;843a   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;843e   FOR I=1 TO 16:
	defb 087h,020h,041h	;8449   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;844d   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;8451   A$=A$+CHR$(A):
	defb 083h	;845d   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;845f   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;8463   COLORSPRITE$(J)=A$:
	defb 083h	;846d   NEXT
	defb 000h
l274_fin:

; La musica de las cuevas
l275:	defw l275_fin,275		;846f   275
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;8473   _SOUT(&HB,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;8480   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;8484   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;8494   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;8498   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;84a3   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;84a7   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;84bf
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;84c1   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;84c5   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;84dd
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;84df   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;84e3   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;84eb   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;8503
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;850c   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;8510   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;851a   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;8524   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;8528   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;8531   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;8539   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;8541   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8545   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;854f   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8558   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;8561   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;8565   C=USR1(0):
	defb 083h	;856d   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;856f   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8573   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;857b   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8583   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;8587   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8597   340
	defb 089h,020h,00eh,0bch,002h	;859b   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;85a1   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;85a5   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;85ba   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;85be   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;85d6
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;85dd   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85e1   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;85f9
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8600   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8604   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;861a   390
	defb 059h,0efh,012h,03ah	;861e   Y=1:
	defb 059h,031h,0efh,013h,03ah	;8622   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8627   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;863e   BA=0
	defb 000h
l390_fin:

; Al menu
l410:	defw l410_fin,410		;8643   410
	defb 03ah,08fh,0e6h	;8647   '
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;864b   420
	defb 08dh,020h,00eh,02ah,008h	;864f   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8655   430
	defb 08dh,020h,00eh,0eeh,007h	;8659   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;865f   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8663   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8672   450
	defb 089h,020h,00eh,0a4h,001h	;8676   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;867c   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8680   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;8686   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;868c   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8690   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;86a2   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;86a6   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;86b2   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;86b6   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;86ce
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;86d5   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;86d9   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;86ef   510
	defb 08eh	;86f3   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;86f5   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;86f9   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;870b   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;870f   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8727
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;872e   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8732   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;874a
	defb 059h,0efh,012h	;8751   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8755   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8759   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8770   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8774   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8785   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8789   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8797    Y=1:
	defb 089h,020h,00eh,026h,002h	;879c   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;87a2   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;87a6   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;87b4    Y=2:
	defb 089h,020h,00eh,026h,002h	;87b9   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;87bf   590
	defb 08dh,020h,00eh,0eeh,007h	;87c3   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;87c9   600
	defb 08bh,020h,054h,033h,020h,0dah	;87cd   IF T3 THEN
	defb 020h,08eh	;87d3    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;87d6   610
	defb 089h,020h,00eh,030h,002h	;87da   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;87e0   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;87e4   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;87f5   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87f9   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8805   640
	defb 08dh,020h,00eh,0d6h,001h	;8809   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;880f   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8813   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8821   660
	defb 089h,020h,00eh,094h,002h	;8825   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;882b   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;882f   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;883d   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8841   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8851   720
	defb 08bh,020h,053h,020h,0dah	;8855   IF S THEN
	defb 020h,00eh,020h,003h	;885a    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;885f   730
	defb 08dh,020h,00eh,0eeh,007h	;8863   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8869   740
	defb 08bh,020h,054h,033h,020h,0dah	;886d   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8873    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8878   750
	defb 089h,020h,00eh,0bch,002h	;887c   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8882   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8886   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;888e   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;8892   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;88aa
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;88b8   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;88bc   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;88c6   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;88ca   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;88d6   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;88dc   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;88e0   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;88e9   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;88f2   850
	defb 089h,020h,00eh,01ah,004h	;88f6   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;88fc   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8900   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;890d   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8911   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;891c   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8922   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8926   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;892f   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8937   890
	defb 089h,020h,00eh,01ah,004h	;893b   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8941   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8945   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8951   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8955   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8961   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8967   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;896b   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8974   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;897d   930
	defb 089h,020h,00eh,01ah,004h	;8981   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8987   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;898b   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8997   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;899b   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;89a6   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;89ac   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;89b0   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;89b9   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;89c1   970
	defb 089h,020h,00eh,01ah,004h	;89c5   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;89cb   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;89cf   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; Las paredes no dejan pasar
l1010:	defw l1010_fin,1010		;89e2   1010
	defb 08bh,020h,041h,0eeh,011h,020h,0f6h,020h,041h,0f0h,00fh,00ah,020h,0f7h,020h,041h,0efh,00fh,00bh,020h,0dah	;89e6   IF A>0 AND A<10 OR A=11 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;89fb    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8a02   1020
	defb 08eh	;8a06   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8a08   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8a0c   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8a1e   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8a22   A=USR1(0)
	defb 000h
l1060_fin:

; La salida y el pueblo
l1061:	defw l1061_fin,1061		;8a2a   1061
	defb 08bh,020h,058h,059h,0efh,00ch,0b4h,0d7h,020h,0f7h,020h,058h,059h,0efh,00ch,0a4h,0d0h,020h,0dah	;8a2e   IF XY=&HD7B4 OR XY=&HD0A4 THEN
	defb 020h,00eh,044h,016h	;8a41    5700
	defb 000h
l1061_fin:

; La casilla de delante de la barrera
l1062:	defw l1062_fin,1062		;8a46   1062
	defb 08bh,020h,058h,059h,0efh,00ch,0bah,0d1h,020h,0f6h,020h,048h,028h,00fh,018h,029h,0f0h,0eeh,012h,020h,0f6h,020h,0ffh,097h	;8a4a   IF XY=&HD1BA AND H(24)<>1 AND PEEK(XY-50)=11 THEN
	defb 028h,058h,059h,0f2h,00fh,032h,029h,0efh,00fh,00bh,020h,0dah	;8a62
	defb 020h,00eh,040h,006h	;8a6e    1600
	defb 000h
l1062_fin:

; Escaleras: 14 y 16 bajan, 13 y 15 suben
l1070:	defw l1070_fin,1070		;8a73   1070
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,010h,020h,0f7h,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00eh,020h	;8a77   IF PEEK(XY)=16 OR PEEK(XY)=14 THEN
	defb 0dah	;8a8f
	defb 020h,00eh,056h,004h	;8a90    1110
	defb 000h
l1070_fin:
l1075:	defw l1075_fin,1075		;8a95   1075
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00fh,020h,0f7h,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00dh,020h	;8a99   IF PEEK(XY)=15 OR PEEK(XY)=13 THEN
	defb 0dah	;8ab1
	defb 020h,00eh,06ah,004h	;8ab2    1130
	defb 000h
l1075_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;8ab7   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8abb   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8acc   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8ad3    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8ad8   1090
	defb 089h,020h,00eh,0bch,002h	;8adc   GOTO 700
	defb 000h
l1090_fin:

; Cada escalera, a su pareja
l1100:	defw l1100_fin,1100		;8ae2   1100   (no se llega nunca)
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8ae6   PUTSPRITE 1,(0,215):
	defb 042h,0efh,0ddh,028h,011h,029h	;8af2   B=USR(0)
	defb 000h
l1100_fin:

; Bajar: quince escaleras, una a una
l1110:	defw l1110_fin,1110		;8af9   1110
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0c0h,0c6h,020h,0b5h,0d8h,0d9h	;8afd   '●●●● シタニ オリル
	defb 000h
l1110_fin:
l1111:	defw l1111_fin,1111		;8b0d   1111
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8b11   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8b1d   A=USR(0)
	defb 000h
l1111_fin:
l1112:	defw l1112_fin,1112		;8b24   1112
	defb 08bh,020h,058h,059h,0efh,00ch,0adh,0d8h,020h,0dah	;8b28   IF XY=&HD8AD THEN
	defb 020h,058h,059h,0efh,00ch,0cah,0d2h,03ah	;8b32    XY=&HD2CA:
	defb 089h,020h,00eh,018h,001h	;8b3a   GOTO 280
	defb 000h
l1112_fin:
l1113:	defw l1113_fin,1113		;8b40   1113
	defb 08bh,020h,058h,059h,0efh,00ch,02bh,0d8h,020h,0dah	;8b44   IF XY=&HD82B THEN
	defb 020h,058h,059h,0efh,00ch,0e1h,0d2h,03ah	;8b4e    XY=&HD2E1:
	defb 089h,020h,00eh,018h,001h	;8b56   GOTO 280
	defb 000h
l1113_fin:
l1114:	defw l1114_fin,1114		;8b5c   1114
	defb 08bh,020h,058h,059h,0efh,00ch,03bh,0d8h,020h,0dah	;8b60   IF XY=&HD83B THEN
	defb 020h,058h,059h,0efh,00ch,0ceh,0d2h,03ah	;8b6a    XY=&HD2CE:
	defb 089h,020h,00eh,018h,001h	;8b72   GOTO 280
	defb 000h
l1114_fin:
l1115:	defw l1115_fin,1115		;8b78   1115
	defb 08bh,020h,058h,059h,0efh,00ch,073h,0d5h,020h,0dah	;8b7c   IF XY=&HD573 THEN
	defb 020h,058h,059h,0efh,00ch,041h,0d4h,03ah	;8b86    XY=&HD441:
	defb 089h,020h,00eh,018h,001h	;8b8e   GOTO 280
	defb 000h
l1115_fin:
l1116:	defw l1116_fin,1116		;8b94   1116
	defb 08bh,020h,058h,059h,0efh,00ch,02ch,0d5h,020h,0dah	;8b98   IF XY=&HD52C THEN
	defb 020h,058h,059h,0efh,00ch,0d3h,0d3h,03ah	;8ba2    XY=&HD3D3:
	defb 089h,020h,00eh,018h,001h	;8baa   GOTO 280
	defb 000h
l1116_fin:
l1117:	defw l1117_fin,1117		;8bb0   1117
	defb 08bh,020h,058h,059h,0efh,00ch,045h,0d6h,020h,0dah	;8bb4   IF XY=&HD645 THEN
	defb 020h,058h,059h,0efh,00ch,08ch,0d3h,03ah	;8bbe    XY=&HD38C:
	defb 089h,020h,00eh,018h,001h	;8bc6   GOTO 280
	defb 000h
l1117_fin:
l1118:	defw l1118_fin,1118		;8bcc   1118
	defb 08bh,020h,058h,059h,0efh,00ch,04fh,0d4h,020h,0dah	;8bd0   IF XY=&HD44F THEN
	defb 020h,058h,059h,0efh,00ch,0d0h,0d1h,03ah	;8bda    XY=&HD1D0:
	defb 089h,020h,00eh,018h,001h	;8be2   GOTO 280
	defb 000h
l1118_fin:
l1119:	defw l1119_fin,1119		;8be8   1119
	defb 08bh,020h,058h,059h,0efh,00ch,05ah,0d4h,020h,0dah	;8bec   IF XY=&HD45A THEN
	defb 020h,058h,059h,0efh,00ch,0e0h,0d1h,03ah	;8bf6    XY=&HD1E0:
	defb 089h,020h,00eh,018h,001h	;8bfe   GOTO 280
	defb 000h
l1119_fin:
l1120:	defw l1120_fin,1120		;8c04   1120
	defb 08bh,020h,058h,059h,0efh,00ch,05eh,0d4h,020h,0dah	;8c08   IF XY=&HD45E THEN
	defb 020h,058h,059h,0efh,00ch,09eh,0d0h,03ah	;8c12    XY=&HD09E:
	defb 089h,020h,00eh,018h,001h	;8c1a   GOTO 280
	defb 000h
l1120_fin:
l1121:	defw l1121_fin,1121		;8c20   1121
	defb 08bh,020h,058h,059h,0efh,00ch,069h,0d4h,020h,0dah	;8c24   IF XY=&HD469 THEN
	defb 020h,058h,059h,0efh,00ch,0d8h,0d1h,03ah	;8c2e    XY=&HD1D8:
	defb 089h,020h,00eh,018h,001h	;8c36   GOTO 280
	defb 000h
l1121_fin:
l1122:	defw l1122_fin,1122		;8c3c   1122
	defb 08bh,020h,058h,059h,0efh,00ch,009h,0d4h,020h,0dah	;8c40   IF XY=&HD409 THEN
	defb 020h,058h,059h,0efh,00ch,0b8h,0d0h,03ah	;8c4a    XY=&HD0B8:
	defb 089h,020h,00eh,018h,001h	;8c52   GOTO 280
	defb 000h
l1122_fin:
l1123:	defw l1123_fin,1123		;8c58   1123
	defb 08bh,020h,058h,059h,0efh,00ch,0e4h,0d3h,020h,0dah	;8c5c   IF XY=&HD3E4 THEN
	defb 020h,058h,059h,0efh,00ch,022h,0d2h,03ah	;8c66    XY=&HD222:
	defb 089h,020h,00eh,018h,001h	;8c6e   GOTO 280
	defb 000h
l1123_fin:
l1124:	defw l1124_fin,1124		;8c74   1124
	defb 08bh,020h,058h,059h,0efh,00ch,018h,0d3h,020h,0dah	;8c78   IF XY=&HD318 THEN
	defb 020h,058h,059h,0efh,00ch,0cch,0d1h,03ah	;8c82    XY=&HD1CC:
	defb 089h,020h,00eh,018h,001h	;8c8a   GOTO 280
	defb 000h
l1124_fin:
l1125:	defw l1125_fin,1125		;8c90   1125
	defb 08bh,020h,058h,059h,0efh,00ch,0d1h,0d2h,020h,0dah	;8c94   IF XY=&HD2D1 THEN
	defb 020h,058h,059h,0efh,00ch,0b0h,0d0h,03ah	;8c9e    XY=&HD0B0:
	defb 089h,020h,00eh,018h,001h	;8ca6   GOTO 280
	defb 000h
l1125_fin:
l1126:	defw l1126_fin,1126		;8cac   1126
	defb 08bh,020h,058h,059h,0efh,00ch,0bfh,0d2h,020h,0dah	;8cb0   IF XY=&HD2BF THEN
	defb 020h,058h,059h,0efh,00ch,09bh,0d0h,03ah	;8cba    XY=&HD09B:
	defb 089h,020h,00eh,018h,001h	;8cc2   GOTO 280
	defb 000h
l1126_fin:

; Subir: las mismas, al reves
l1130:	defw l1130_fin,1130		;8cc8   1130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b3h,0b4h,0c6h,020h,0b1h,0b6h,0deh,0d9h	;8ccc   '●●●● ウエニ アカ゛ル
	defb 000h
l1130_fin:
l1131:	defw l1131_fin,1131		;8cdd   1131
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8ce1   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8ced   A=USR(0)
	defb 000h
l1131_fin:
l1132:	defw l1132_fin,1132		;8cf4   1132
	defb 08bh,020h,058h,059h,0efh,00ch,0cah,0d2h,020h,0dah	;8cf8   IF XY=&HD2CA THEN
	defb 020h,058h,059h,0efh,00ch,0adh,0d8h,03ah	;8d02    XY=&HD8AD:
	defb 089h,020h,00eh,018h,001h	;8d0a   GOTO 280
	defb 000h
l1132_fin:
l1133:	defw l1133_fin,1133		;8d10   1133
	defb 08bh,020h,058h,059h,0efh,00ch,0e1h,0d2h,020h,0dah	;8d14   IF XY=&HD2E1 THEN
	defb 020h,058h,059h,0efh,00ch,02bh,0d8h,03ah	;8d1e    XY=&HD82B:
	defb 089h,020h,00eh,018h,001h	;8d26   GOTO 280
	defb 000h
l1133_fin:
l1134:	defw l1134_fin,1134		;8d2c   1134
	defb 08bh,020h,058h,059h,0efh,00ch,0ceh,0d2h,020h,0dah	;8d30   IF XY=&HD2CE THEN
	defb 020h,058h,059h,0efh,00ch,03bh,0d8h,03ah	;8d3a    XY=&HD83B:
	defb 089h,020h,00eh,018h,001h	;8d42   GOTO 280
	defb 000h
l1134_fin:
l1135:	defw l1135_fin,1135		;8d48   1135
	defb 08bh,020h,058h,059h,0efh,00ch,041h,0d4h,020h,0dah	;8d4c   IF XY=&HD441 THEN
	defb 020h,058h,059h,0efh,00ch,073h,0d5h,03ah	;8d56    XY=&HD573:
	defb 089h,020h,00eh,018h,001h	;8d5e   GOTO 280
	defb 000h
l1135_fin:
l1136:	defw l1136_fin,1136		;8d64   1136
	defb 08bh,020h,058h,059h,0efh,00ch,0d3h,0d3h,020h,0dah	;8d68   IF XY=&HD3D3 THEN
	defb 020h,058h,059h,0efh,00ch,02ch,0d5h,03ah	;8d72    XY=&HD52C:
	defb 089h,020h,00eh,018h,001h	;8d7a   GOTO 280
	defb 000h
l1136_fin:
l1137:	defw l1137_fin,1137		;8d80   1137
	defb 08bh,020h,058h,059h,0efh,00ch,08ch,0d3h,020h,0dah	;8d84   IF XY=&HD38C THEN
	defb 020h,058h,059h,0efh,00ch,045h,0d6h,03ah	;8d8e    XY=&HD645:
	defb 089h,020h,00eh,018h,001h	;8d96   GOTO 280
	defb 000h
l1137_fin:
l1138:	defw l1138_fin,1138		;8d9c   1138
	defb 08bh,020h,058h,059h,0efh,00ch,0d0h,0d1h,020h,0dah	;8da0   IF XY=&HD1D0 THEN
	defb 020h,058h,059h,0efh,00ch,04fh,0d4h,03ah	;8daa    XY=&HD44F:
	defb 089h,020h,00eh,018h,001h	;8db2   GOTO 280
	defb 000h
l1138_fin:
l1139:	defw l1139_fin,1139		;8db8   1139
	defb 08bh,020h,058h,059h,0efh,00ch,0e0h,0d1h,020h,0dah	;8dbc   IF XY=&HD1E0 THEN
	defb 020h,058h,059h,0efh,00ch,05ah,0d4h,03ah	;8dc6    XY=&HD45A:
	defb 089h,020h,00eh,018h,001h	;8dce   GOTO 280
	defb 000h
l1139_fin:
l1140:	defw l1140_fin,1140		;8dd4   1140
	defb 08bh,020h,058h,059h,0efh,00ch,09eh,0d0h,020h,0dah	;8dd8   IF XY=&HD09E THEN
	defb 020h,058h,059h,0efh,00ch,05eh,0d4h,03ah	;8de2    XY=&HD45E:
	defb 089h,020h,00eh,018h,001h	;8dea   GOTO 280
	defb 000h
l1140_fin:
l1141:	defw l1141_fin,1141		;8df0   1141
	defb 08bh,020h,058h,059h,0efh,00ch,0d8h,0d1h,020h,0dah	;8df4   IF XY=&HD1D8 THEN
	defb 020h,058h,059h,0efh,00ch,069h,0d4h,03ah	;8dfe    XY=&HD469:
	defb 089h,020h,00eh,018h,001h	;8e06   GOTO 280
	defb 000h
l1141_fin:
l1142:	defw l1142_fin,1142		;8e0c   1142
	defb 08bh,020h,058h,059h,0efh,00ch,0b8h,0d0h,020h,0dah	;8e10   IF XY=&HD0B8 THEN
	defb 020h,058h,059h,0efh,00ch,009h,0d4h,03ah	;8e1a    XY=&HD409:
	defb 089h,020h,00eh,018h,001h	;8e22   GOTO 280
	defb 000h
l1142_fin:
l1143:	defw l1143_fin,1143		;8e28   1143
	defb 08bh,020h,058h,059h,0efh,00ch,022h,0d2h,020h,0dah	;8e2c   IF XY=&HD222 THEN
	defb 020h,058h,059h,0efh,00ch,0e4h,0d3h,03ah	;8e36    XY=&HD3E4:
	defb 089h,020h,00eh,018h,001h	;8e3e   GOTO 280
	defb 000h
l1143_fin:
l1144:	defw l1144_fin,1144		;8e44   1144
	defb 08bh,020h,058h,059h,0efh,00ch,0cch,0d1h,020h,0dah	;8e48   IF XY=&HD1CC THEN
	defb 020h,058h,059h,0efh,00ch,018h,0d3h,03ah	;8e52    XY=&HD318:
	defb 089h,020h,00eh,018h,001h	;8e5a   GOTO 280
	defb 000h
l1144_fin:
l1145:	defw l1145_fin,1145		;8e60   1145
	defb 08bh,020h,058h,059h,0efh,00ch,0b0h,0d0h,020h,0dah	;8e64   IF XY=&HD0B0 THEN
	defb 020h,058h,059h,0efh,00ch,0d1h,0d2h,03ah	;8e6e    XY=&HD2D1:
	defb 089h,020h,00eh,018h,001h	;8e76   GOTO 280
	defb 000h
l1145_fin:
l1146:	defw l1146_fin,1146		;8e7c   1146
	defb 08bh,020h,058h,059h,0efh,00ch,09bh,0d0h,020h,0dah	;8e80   IF XY=&HD09B THEN
	defb 020h,058h,059h,0efh,00ch,0bfh,0d2h,03ah	;8e8a    XY=&HD2BF:
	defb 089h,020h,00eh,018h,001h	;8e92   GOTO 280
	defb 000h
l1146_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8e98   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8e9c   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 0
l1170:	defw l1170_fin,1170		;8eaa   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,00ch,020h,0dah	;8eae   IF PEEK(XY)=12 THEN
	defb 020h,00eh,000h,005h	;8ebb    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8ec0   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8ec4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8ecd   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa
l1190:	defw l1190_fin,1190		;8ee4   1190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8ee8   FOR I=1 TO 100:
	defb 083h	;8ef3   NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8ef5   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8ef9   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8f0a    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8f0f   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8f13   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8f24    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8f29   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8f2d   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8f41    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8f46   1230
	defb 089h,020h,00eh,0b0h,004h	;8f4a   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8f50   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8f54   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8f6a   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8f6e   FOR I=1 TO 100:
	defb 083h	;8f79   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8f7b   1260
	defb 089h,020h,00eh,0bch,002h	;8f7f   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8f85   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8f89   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8f92   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8fa6   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8faa   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre: que lleva
l1290:	defw l1290_fin,1290		;8fb5   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8fb9   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8fd1
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8fd6   1300
	defb 098h,020h,058h,059h,02ch,011h	;8fda   POKE XY,0
	defb 000h
l1300_fin:

; El cofre del Sasanishiki
l1310:	defw l1310_fin,1310		;8fe1   1310
	defb 08bh,020h,048h,028h,00fh,018h,029h,0f0h,0eeh,012h,020h,0dah	;8fe5   IF H(24)<>1 THEN
	defb 020h,00eh,032h,005h	;8ff1    1330
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8ff6   1320
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8ffa   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,09ch,096h,09ch,020h,0e5h,096h,0eah,020h,096h,0f7h,08fh,0eeh,0dfh,0e0h,0deh,08fh,0e0h,0a1h,022h	;9003   PRINT#1,"しかし なかは からっほ゜た゛った。":
	defb 03ah	;901b
	defb 089h,020h,00eh,0a6h,004h	;901c   GOTO 1190
	defb 000h
l1320_fin:
;     Pero estaba vacio.
l1330:	defw l1330_fin,1330		;9022   1330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9026   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bbh,0bbh,0c6h,0bch,0b7h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;902f   PRINT#1,"ササニシキを みつけました。"
	defb 000h
l1330_fin:
;     Has encontrado Sasanishiki.
l1340:	defw l1340_fin,1340		;9044   1340
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,080h,029h,02ch,014h	;9048   COPY "ITEM.BG" TO (0,128),3
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;905f   1350
	defb 0d6h,028h,00fh,040h,02ch,00fh,080h,029h,0f2h,028h,00fh,04fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,0a8h	;9063   COPY(64,128)-(79,143),3 TO (168,128),0
	defb 02ch,00fh,080h,029h,02ch,011h	;907b
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;9082   1360
	defb 048h,028h,00fh,018h,029h,0efh,012h,03ah	;9086   H(24)=1:
	defb 089h,020h,00eh,0a6h,004h	;908e   GOTO 1190
	defb 000h
l1360_fin:

; La barrera pide la palabra
l1600:	defw l1600_fin,1600		;9094   1600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0d9h,0cah,0deh,0d8h,0b1h	;9098   '●●●● スヘ゜ルハ゛リア
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;90a9   1610
	defb 042h,024h,0efh,022h,0dch,0c0h,0bch,0cah,020h,0bbh,0bbh,0c6h,0bch,0b7h,0a6h,0cfh,0d3h,0afh,0c3h,0b2h,0d9h,020h,0bdh,0cdh	;90ad   B$="ワタシハ ササニシキヲマモッテイル スヘ゜ルハ゛リア。Rササニシキヲ トリタカッタラ、スヘ゜ルヲRニュウリョクシナサイ。E"
	defb 0dfh,0d9h,0cah,0deh,0d8h,0b1h,0a1h,052h,0bbh,0bbh,0c6h,0bch,0b7h,0a6h,020h,0c4h,0d8h,0c0h,0b6h,0afh,0c0h,0d7h,0a4h,0bdh	;90c5
	defb 0cdh,0dfh,0d9h,0a6h,052h,0c6h,0adh,0b3h,0d8h,0aeh,0b8h,0bch,0c5h,0bbh,0b2h,0a1h,045h,022h	;90dd
	defb 000h
l1610_fin:
;     SOY LA BARRERA DE HECHIZO QUE PROTEGE / EL SASANISHIKI. SI LO QUIERES, / ESCRIBE LA PALABRA.
l1620:	defw l1620_fin,1620		;90f0   1620
	defb 08dh,020h,00eh,06ch,007h	;90f4   GOSUB 1900
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;90fa   1630
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;90fe   FOR I=1 TO 500:
	defb 083h	;910a   NEXT
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;910c   1640
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9110   LINE(16,161)-(239,192),0,BF
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9126   1650
	defb 042h,024h,0efh,022h,0b1h,0ddh,0dbh,0afh,0b8h,0bdh,0cdh,0dfh,0d9h,0cah,03fh,045h,022h,03ah	;912a   B$="アンロックスヘ゜ルハ?E":
	defb 08dh,020h,00eh,06ch,007h	;913c   GOSUB 1900
	defb 000h
l1650_fin:
;     LA PALABRA?

; Se teclea, hasta ocho letras
l1660:	defw l1660_fin,1660		;9142   1660
	defb 04dh,04dh,024h,0efh,022h,022h	;9146   MM$=""
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;914d   1670
	defb 04bh,04bh,024h,0efh,0ech,03ah	;9151   KK$=INKEY$:
	defb 08bh,020h,04bh,04bh,024h,0efh,022h,022h,020h,0dah	;9157   IF KK$="" THEN
	defb 020h,00eh,086h,006h	;9161    1670
	defb 000h
l1670_fin:
l1675:	defw l1675_fin,1675		;9166   1675
	defb 04bh,04bh,0efh,0ffh,095h,028h,04bh,04bh,024h,029h,03ah	;916a   KK=ASC(KK$):
	defb 08bh,020h,04bh,04bh,0efh,00fh,00dh,020h,0dah	;9175   IF KK=13 THEN
	defb 020h,00eh,0a4h,006h	;917e    1700
	defb 000h
l1675_fin:
l1680:	defw l1680_fin,1680		;9183   1680
	defb 08bh,020h,04bh,04bh,0efh,019h,020h,0f6h,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0eeh,011h,020h,0dah	;9187   IF KK=8 AND LEN(MM$)>0 THEN
	defb 020h,04dh,04dh,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,02ch,0ffh,092h,028h,04dh,04dh,024h,029h,0f2h,012h,029h,03ah	;919b    MM$=LEFT$(MM$,LEN(MM$)-1):
	defb 089h,020h,00eh,09ah,006h	;91b2   GOTO 1690
	defb 000h
l1680_fin:
l1685:	defw l1685_fin,1685		;91b8   1685
	defb 08bh,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0f0h,019h,020h,0f6h,020h,04bh,04bh,0eeh,00fh,020h,020h,0dah	;91bc   IF LEN(MM$)<8 AND KK>32 THEN
	defb 020h,04dh,04dh,024h,0efh,04dh,04dh,024h,0f1h,04bh,04bh,024h	;91d1    MM$=MM$+KK$
	defb 000h
l1685_fin:
l1690:	defw l1690_fin,1690		;91de   1690
	defb 041h,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,0f1h,022h,020h,020h,020h,020h,020h,020h,020h,020h,022h,02ch,019h,029h	;91e2   A$=LEFT$(MM$+"        ",8)
	defb 000h
l1690_fin:
l1695:	defw l1695_fin,1695		;91fa   1695
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,02ch,011h,03ah	;91fe   PSET(16,169),0:
	defb 091h,020h,023h,012h,02ch,041h,024h,03ah	;9209   PRINT #1,A$:
	defb 089h,020h,00eh,086h,006h	;9211   GOTO 1670
	defb 000h
l1695_fin:
l1700:	defw l1700_fin,1700		;9217   1700
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;921b   LINE(16,161)-(239,192),0,BF
	defb 000h
l1700_fin:

; BABIBABI, en mayusculas o en minusculas
l1710:	defw l1710_fin,1710		;9231   1710
	defb 08bh,020h,041h,024h,0efh,022h,042h,041h,042h,049h,042h,041h,042h,049h,022h,020h,0f7h,020h,041h,024h,0efh,022h,062h,061h	;9235   IF A$="BABIBABI" OR A$="babibabi" THEN
	defb 062h,069h,062h,061h,062h,069h,022h,020h,0dah	;924d
	defb 020h,00eh,0cch,006h	;9256    1740
	defb 000h
l1710_fin:

; Mal: un pitido y a la calle
l1720:	defw l1720_fin,1720		;925b   1720
	defb 042h,024h,0efh,022h,0cch,0deh,0b0h,0b0h,0b0h,0b0h,0b0h,0afh,021h,021h,052h,0bdh,0cdh,0dfh,0d9h,0b6h,0deh,020h,0b1h,0afh	;925f   B$="フ゛ーーーーーッ!!Rスヘ゜ルカ゛ アッテイマセン。Rカエッテクタ゛サイ。 カエッテ、カエッテヨ!!E"
	defb 0c3h,0b2h,0cfh,0beh,0ddh,0a1h,052h,0b6h,0b4h,0afh,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,020h,0b6h,0b4h,0afh,0c3h,0a4h,0b6h	;9277
	defb 0b4h,0afh,0c3h,0d6h,021h,021h,045h,022h	;928f
	defb 000h
l1720_fin:
;     MEEEC!! / ESA NO ES. / MARCHESE. QUE SE MARCHE!
l1730:	defw l1730_fin,1730		;9298   1730
	defb 08dh,020h,00eh,06ch,007h,03ah	;929c   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;92a2   GOTO 1190
	defb 000h
l1730_fin:

; Bien: la barrera desaparece del mapa
l1740:	defw l1740_fin,1740		;92a8   1740
	defb 042h,024h,0efh,022h,0cah,0deh,0d8h,0b1h,020h,0b6h,0b2h,0bch,0deh,0aeh,0a1h,052h,0c4h,0deh,0b3h,0bfh,0deh,0a4h,0c4h,0b5h	;92ac   B$="ハ゛リア カイシ゛ョ。Rト゛ウソ゛、トオッテクタ゛サイ。E"
	defb 0afh,0c3h,0b8h,0c0h,0deh,0bbh,0b2h,0a1h,045h,022h	;92c4
	defb 000h
l1740_fin:
;     BARRERA QUITADA. / PASE, PASE.
l1750:	defw l1750_fin,1750		;92cf   1750
	defb 08dh,020h,00eh,06ch,007h	;92d3   GOSUB 1900
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;92d9   1760
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;92dd   COPY(0,0)-(15,15),2 TO (64,56),0
	defb 038h,029h,02ch,011h	;92f5
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;92fa   1770
	defb 098h,020h,058h,059h,0f2h,00fh,032h,02ch,011h,03ah	;92fe   POKE XY-50,0:
	defb 089h,020h,00eh,0a6h,004h	;9308   GOTO 1190
	defb 000h
l1770_fin:

; Dice una frase
l1900:	defw l1900_fin,1900		;930e   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0bch,0deh,0d3h,0bch,0deh,020h,0b8h,0ddh	;9312   '●●●● モシ゛モシ゛ クン
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9324   1910
	defb 051h,0efh,012h,03ah	;9328   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;932c   X=16:
	defb 059h,0efh,00fh,0a1h	;9331   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;9336   1920
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;933a   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9348   1930
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;934c   IF A$="E" THEN
	defb 020h,08eh	;9356    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;9359   1940
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;935d   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;9367    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;936e   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;9373   Y=Y+8:
	defb 089h,020h,00eh,080h,007h	;9379   GOTO 1920
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;937f   1950
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9383   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;938c   PRINT#1,A$
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9393   1960
	defb 058h,0efh,058h,0f1h,019h,03ah	;9397   X=X+8:
	defb 051h,0efh,051h,0f1h,012h,03ah	;939d   Q=Q+1:
	defb 089h,020h,00eh,080h,007h	;93a3   GOTO 1920
	defb 000h
l1960_fin:

; Los botones
l2030:	defw l2030_fin,2030		;93a9   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;93ad   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;93c4   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;93c8   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;93da    T3=1:
	defb 089h,020h,00eh,016h,008h	;93e0   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;93e6   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;93ea   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;93ff    T3=2:
	defb 089h,020h,00eh,016h,008h	;9405   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;940b   2060
	defb 054h,033h,0efh,011h,03ah	;940f   T3=0:
	defb 08eh	;9414   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;9416   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;941a   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;9423    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9428   2080
	defb 08eh	;942c   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;942e   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9432   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;944a
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9450   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;9454   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;9465   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9469   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;9472    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9477   2120
	defb 08eh	;947b   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;947d   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9481   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;948f    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;9496   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;949c   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;94a0   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;94af    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;94b6   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;94bc   2150
	defb 08eh	;94c0   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;94c2   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;94c6   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;94dd   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;94e1   FOR I=1 TO 10:
	defb 083h,03ah	;94ec   NEXT:
	defb 08eh	;94ee   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;94f0   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;94f4   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;94f8   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;94fc   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;950b   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;950f   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;9519   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;951d   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;9529   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;9535   COLOR=(5,7,7,7):
	defb 083h	;9541   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;9543   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;9547   B=INT(RND(1)*5+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9557   2210
	defb 08ch,020h,00eh,030h,020h	;955b   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;9561   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;9565   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;956f   READ MS$:
	defb 083h	;9575   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9577   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;957b   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;9593
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9595   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;9599   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;959f   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;95a5   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;95a9   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;95af   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;95b5   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;95b9   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;95bf   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;95c5   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;95c9   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;95cf   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;95d5   2265
	defb 08ch,020h,00eh,028h,020h	;95d9   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;95df   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;95e3   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;95ee   READ E(I):
	defb 083h,03ah	;95f5   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;95f7   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9602   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;9606   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;961a   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;962c   2290
	defb 08dh,020h,00eh,0f4h,001h	;9630   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;9636   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;963a   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;9645   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9649   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;9652   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9669   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;966d   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;9676   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;968b   2320
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;968f   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;969b   A=USR(0)
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;96a2   2330
	defb 095h,020h,042h,020h,089h,020h,00eh,01bh,009h,02ch,00eh,01ch,009h,02ch,00eh,01dh,009h,02ch,00eh,01eh,009h,02ch,00eh,01fh	;96a6   ON B GOTO 2331,2332,2333,2334,2335
	defb 009h	;96be
	defb 000h
l2330_fin:
l2331:	defw l2331_fin,2331		;96c0   2331
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;96c4   COPY(0,0)-(63,63),1 TO (40,44),0:
	defb 02ch,029h,02ch,011h,03ah	;96dc
	defb 089h,020h,00eh,038h,009h	;96e1   GOTO 2360
	defb 000h
l2331_fin:
l2332:	defw l2332_fin,2332		;96e7   2332
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;96eb   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;9703
	defb 089h,020h,00eh,038h,009h	;9709   GOTO 2360
	defb 000h
l2332_fin:
l2333:	defw l2333_fin,2333		;970f   2333
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9713   COPY(128,0)-(191,63),1 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;972b
	defb 089h,020h,00eh,038h,009h	;9731   GOTO 2360
	defb 000h
l2333_fin:
l2334:	defw l2334_fin,2334		;9737   2334
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;973b   COPY(0,72)-(63,143),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;9753
	defb 089h,020h,00eh,038h,009h	;9759   GOTO 2360
	defb 000h
l2334_fin:
l2335:	defw l2335_fin,2335		;975f   2335
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,022h	;9763   COPY(64,64)-(143,127),1 TO (34,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;977b
	defb 000h
l2335_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;9782   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9786   FOR I=1 TO 100:
	defb 083h	;9791   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;9793   2370
	defb 054h,053h,0efh,011h,03ah	;9797   TS=0:
	defb 053h,031h,0efh,012h,03ah	;979c   S1=1:
	defb 053h,032h,0efh,012h,03ah	;97a1   S2=1:
	defb 042h,041h,0efh,012h	;97a6   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;97ab   2380
	defb 03ah,08fh,0e6h	;97af   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;97b3   2390
	defb 03ah,08fh,0e6h	;97b7   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;97bb   2430
	defb 08dh,020h,00eh,0f4h,001h	;97bf   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;97c5   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;97c9   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;97e1
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;97e8   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;97ec   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9804
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;980b   2460
	defb 059h,0efh,012h,03ah	;980f   Y=1:
	defb 059h,031h,0efh,015h,03ah	;9813   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9818   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;982f   2470
	defb 03ah,08fh,0e6h	;9833   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9837   2480
	defb 08dh,020h,00eh,02ah,008h	;983b   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9841   2490
	defb 08dh,020h,00eh,0eeh,007h	;9845   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;984b   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;984f   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9864   2510
	defb 08dh,020h,00eh,0d6h,001h	;9868   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;986e   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;9872   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9888   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;988c   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9897   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;989b   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;98ac   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;98b0   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;98c0    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;98c5   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;98c9   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;98d2   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;98e9   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;98ef   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;98f3   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;98fa   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;9903   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica de la cueva otra vez
l2575:	defw l2575_fin,2575		;991a   2575
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;991e   _SOUT(&HB,0)
	defb 000h
l2575_fin:

; Ha escapado: otra vez al mapa
l2580:	defw l2580_fin,2580		;992b   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;992f   FOR I=1 TO 100:
	defb 083h	;993a   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;993c   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9940   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;9956   2590
	defb 089h,020h,00eh,018h,001h	;995a   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;9960   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;9964   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;996e   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9972   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;997b   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;998e   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9992   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;999d   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;99a1   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;99b9
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;99c0   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;99c4   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;99ce   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;99d2   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;99ea
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;99fb   2650
	defb 083h,03ah	;99ff   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;9a01   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9a19
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9a2b   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9a2f   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9a39   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9a3d   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;9a55
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9a6d
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9a7a   2680
	defb 083h	;9a7e   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9a80   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9a84   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9a8e   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a92   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9aaa
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9ab1   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9ab5   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9acd
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;9ae1   2730
	defb 083h	;9ae5   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9ae7   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9aeb   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9b03
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9b0a   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9b0e   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9b16   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9b1e   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9b26   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9b2c   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9b30   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9b3b   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9b3f   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9b48    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9b4d   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9b51   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9b5a   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9b6f   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;9b75   3030
	defb 08ch,020h,00eh,03ah,020h	;9b79   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9b7f   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9b83   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9b91   READ V:
	defb 083h	;9b95   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;9b97   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9b9b   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9ba4   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;9bb7   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9bbb   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;9bc6   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9bca   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9be2
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9be9   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9bed   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9c05
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9c16   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9c1a   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9c32
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9c39   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9c3d   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c55
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9c66   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9c6a   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c82
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9c89   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9c8d   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9ca5
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9cb6   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9cba   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9cd2
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9cdc   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9ce0   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9cf8
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9cff   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9d03   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9d1b
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9d22   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9d26   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9d3e
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9d48   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9d4c   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9d64
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9d6b   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9d6f   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9d78   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9d80   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9d88   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9d8e   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9d92   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9da4   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9da8   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9db3   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9db7   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9dcf
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9dda   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9dde   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9df6
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9dfb   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9dff   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9e17
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9e23   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9e27   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9e3f
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9e44   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9e48   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9e60
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9e68   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9e6c   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9e84
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;9e89   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e8d   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9e98   3520
	defb 08eh	;9e9c   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9e9e   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9ea2   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9eb3   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9eb7   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9ec0   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El One Base ataca con un calambrazo
l3545:	defw l3545_fin,3545		;9ed3   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0dch,0ddh,0cdh,0deh,0b0h,0bdh,022h,020h,0dah	;9ed7   IF MS$="ワンヘ゛ース" THEN
	defb 020h,00eh,0f2h,012h	;9ee7    4850
	defb 000h
l3545_fin:
;     One Base

; Los que tienen espada la usan tres veces de cada diez
l3550:	defw l3550_fin,3550		;9eec   3550
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;9ef0   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;9efa    3600
	defb 000h
l3550_fin:
l3560:	defw l3560_fin,3560		;9eff   3560
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;9f03   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;9f14   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;9f27    3760
	defb 000h
l3560_fin:

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9f2c   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9f30   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9f3c   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9f40   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9f4b   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9f4f   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9f67
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9f71   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9f75   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9f7f   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9f83   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9f9b
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9fab   3640
	defb 083h	;9faf   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9fb1   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9fb5   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9fbf   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9fc3   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9fdb
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9fe2   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9fe6   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9ffe
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;a00e   3680
	defb 083h	;a012   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;a014   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;a018   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;a023   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;a027   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a03f
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;a04f   3710
	defb 083h	;a053   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;a055   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;a059   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;a068   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a06c   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;a084
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;a09a   3740
	defb 083h	;a09e   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;a0a0   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;a0a4   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;a0ac   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;a0b2   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;a0b6   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;a0c1   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;a0c5   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;a0d0   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a0d4   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a0ec
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;a0f3   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;a0f7   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;a10f
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;a119   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;a11d   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;a135
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;a13c   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;a140   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a158
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;a162   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a166   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a17e
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;a185   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;a189   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;a1a1
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;a1ab   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;a1af   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a1c7
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;a1d1   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;a1d5   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;a1ed
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;a1f4   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a1f8   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a210
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;a217   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;a21b   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a233
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;a23d   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a241   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a259
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;a260   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;a264   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;a26c   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;a272   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;a276   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;a284   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;a288   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a293   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a297   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a2a7   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;a2b6   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a2ba   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a2d2
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a2e9   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a2ed   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a2f6   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a2ff   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a305   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a309   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a31a    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a31f   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a323   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a32c    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a331   3940
	defb 083h	;a335   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a337   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a33b   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a346   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;a34d   3970
	defb 08eh	;a351   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a353   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a357   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a36d   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a371   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a382   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a386   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a393    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a398   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a39c   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a3a5   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a3bd
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a3bf   4020
	defb 044h,0efh,011h,03ah	;a3c3   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a3c7   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a3cd   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a3d1   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;a3dc   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a3e0   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a3f8   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a400    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;a406   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a40a   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a422   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a426   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a42f    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a434   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a43a   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a43e   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a455   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a459   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a461    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a467   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a46b   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a474   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a48c
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a492   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a496   FOR I=1 TO 100:
	defb 083h	;a4a1   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a4a3   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a4a7   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a4b3   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a4b7   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a4c2    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a4c7   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a4cb   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a4e1   4120
	defb 089h,020h,00eh,0cah,00dh	;a4e5   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a4eb   4130
	defb 08dh,020h,00eh,01eh,00fh	;a4ef   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a4f5   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a4f9   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a502   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica de la cueva otra vez
l4145:	defw l4145_fin,4145		;a514   4145
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h	;a518   _SOUT(&HB,0)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;a525   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a529   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a532   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a54a
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a550   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a554   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a565   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a574    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a581   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a585   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a58e   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a5a1   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a5a5   FOR I=1 TO 100:
	defb 083h	;a5b0   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a5b2   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a5b6   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Lo que suelta
l4190:	defw l4190_fin,4190		;a5cc   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a5d0   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a5e1   IF A>5 THEN
	defb 020h,00eh,018h,001h	;a5e8    280
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a5ed   4200
	defb 042h,041h,0efh,013h,03ah	;a5f1   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a5f6   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a5ff   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a617
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;a61a   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a61e   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;a62f   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;a63b    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a640   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a644   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a64d   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a665
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a66d   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a671   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a677   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a67d   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a681   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a68f    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a694   4240
	defb 089h,020h,00eh,0a2h,012h	;a698   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a69e   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a6a2   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a6b9   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a6bd   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a6ce   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a6d2   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a6dd    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a6e2   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a6e6   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a6ef   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a707   4290
	defb 089h,020h,00eh,008h,011h	;a70b   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a711   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a715   _SOUT(&H2D)
	defb 000h
l4300_fin:

; El danio: el ataque del enemigo menos la defensa por un numero al azar, entre diez
l4305:	defw l4305_fin,4305		;a720   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a724   D2=INT((EG-H(10)*RND(1))/10)
	defb 00ah,029h	;a73c
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a73f   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a743   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a74c    D=1:
	defb 089h,020h,00eh,0eah,010h	;a751   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a757   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a75b   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a773
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a777   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a77f    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a785   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a789   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a792   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a7aa
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a7b0   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a7b4   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a7c0   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a7cb    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a7d0   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a7d4   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a7dd   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a7ed   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a7f1   FOR I=1 TO 100:
	defb 083h	;a7fc   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a7fe   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a802   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a818   4380
	defb 089h,020h,00eh,056h,009h	;a81c   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a822   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a826   '●●●● RANDAR USE OPTION
	defb 04eh	;a83e
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a840   4400
	defb 08dh,020h,00eh,0d6h,001h	;a844   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a84a   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a84e   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a856    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a85b   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a85f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a868   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a87e   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a882   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a888    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a88d   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a894   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a898   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a89e    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a8a3   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a8aa   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a8ae   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a8bd    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a8c2   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a8c9   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a8cd   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a8de    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a8e3   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a8ea   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a8ee   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a8f7   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a90c   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a910   FOR I=1 TO 100:
	defb 083h	;a91b   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a91d   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a921   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a92d   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a937    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a93c   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a940   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a949   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a958   4510
	defb 089h,020h,00eh,0a2h,012h	;a95c   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a962   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a966   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a97c   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a985   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a98e   4530
	defb 089h,020h,00eh,09eh,011h	;a992   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a998   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a99c   FOR I=1 TO 100:
	defb 083h,03ah	;a9a7   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a9a9   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a9af   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a9b3   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a9bc   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a9d0   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a9d6   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a9da   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a9e7   4780
	defb 041h,0efh,048h,028h,013h,029h	;a9eb   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a9f2   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a9f6   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;aa00    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;aa05   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;aa09   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;aa15   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;aa1f    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;aa27   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;aa2b   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;aa36   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;aa46   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;aa4c   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;aa50   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;aa59   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;aa71
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;aa7d   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;aa81   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;aa89    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;aa8e   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;aa94   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;aa98   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;aaa0    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;aaa5   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;aaac   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;aab0   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;aac2   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;aac6   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;aad1   4855
	defb 0d6h,028h,00fh,034h,02ch,00fh,040h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;aad5   COPY(52,64)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;aaed
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;aaf4   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;aaf8   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;ab02   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;ab0c   4865
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;ab10   COPY(184,80+I*16)-(219,95+I*16),1 TO (52,64),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,034h,02ch,00fh,040h,029h,02ch,011h,02ch,054h,0c2h	;ab28
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;ab3c   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,034h	;ab40   COPY(112,80)-(143,95),3 TO (52,64),0:
	defb 02ch,00fh,040h,029h,02ch,011h,03ah	;ab58
	defb 083h,020h,049h,02ch,04bh	;ab5f   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;ab65   4871
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,034h	;ab69   COPY(184,112)-(219,127),1 TO (52,64),0,TPSET
	defb 02ch,00fh,040h,029h,02ch,011h,02ch,054h,0c2h	;ab81
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;ab8b   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;ab8f   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,098h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;ab99   COPY(152+I*16,128)-(167+I*16,143),1 TO (59,64),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03bh,02ch,00fh,040h,029h,02ch,011h,02ch,054h,0c2h	;abb1
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;abc5   4873
	defb 083h	;abc9   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;abcb   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,034h	;abcf   COPY(112,80)-(143,95),3 TO (52,64),0
	defb 02ch,00fh,040h,029h,02ch,011h	;abe7
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;abee   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;abf2   FOR I=0 TO 1
	defb 000h
l4880_fin:
l4881:	defw l4881_fin,4881		;abfc   4881
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,067h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03bh	;ac00   COPY(152,80)-(167,103),1 TO (59,68+I*24),0,TPSET
	defb 02ch,00fh,044h,0f1h,049h,0f3h,00fh,018h,029h,02ch,011h,02ch,054h,0c2h	;ac18
	defb 000h
l4881_fin:
l4885:	defw l4885_fin,4885		;ac27   4885
	defb 083h	;ac2b   NEXT
	defb 000h
l4885_fin:
l4890:	defw l4890_fin,4890		;ac2d   4890
	defb 0d6h,028h,00fh,098h,02ch,00fh,068h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03bh	;ac31   COPY(152,104)-(167,127),1 TO (59,112),0,TPSET
	defb 02ch,00fh,070h,029h,02ch,011h,02ch,054h,0c2h	;ac49
	defb 000h
l4890_fin:
l4910:	defw l4910_fin,4910		;ac53   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,018h	;ac57   FOR I=0 TO 7
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;ac61   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;ac65   COPY(112,80+I*8)-(143,95+I*8),3 TO (52,64+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,034h,02ch,00fh,040h,0f1h,049h,0f3h,019h,029h,02ch,011h	;ac7d
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;ac90   4930
	defb 083h	;ac94   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;ac96   4940
	defb 089h,020h,00eh,0a6h,00eh	;ac9a   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;aca0   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;aca4   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:

; Un arma entre los restos
l4960:	defw l4960_fin,4960		;acb8   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h,02ch,00eh,063h,013h,02ch,00eh,064h	;acbc   ON E(13) GOTO 4961,4962,4963,4964
	defb 013h	;acd4
	defb 000h
l4960_fin:
l4961:	defw l4961_fin,4961		;acd6   4961
	defb 041h,024h,0efh,022h,0cbh,0deh,0afh,0b8h,0deh,0cah,0ddh,0c4h,0deh,022h,03ah	;acda   A$="ヒ゛ック゛ハント゛":
	defb 089h,020h,00eh,06ah,013h	;ace9   GOTO 4970
	defb 000h
l4961_fin:
;     Big Hand
l4962:	defw l4962_fin,4962		;acef   4962
	defb 041h,024h,0efh,022h,0d0h,0bdh,0c3h,0d8h,0b0h,0bch,0afh,0b8h,0d9h,022h,03ah	;acf3   A$="ミステリーシックル":
	defb 089h,020h,00eh,06ah,013h	;ad02   GOTO 4970
	defb 000h
l4962_fin:
;     Mystery Sickle
l4963:	defw l4963_fin,4963		;ad08   4963
	defb 041h,024h,0efh,022h,0cch,0d7h,0afh,0bch,0adh,0cch,0a8h,0ddh,0b6h,0deh,0b0h,022h,03ah	;ad0c   A$="フラッシュフィンカ゛ー":
	defb 089h,020h,00eh,06ah,013h	;ad1d   GOTO 4970
	defb 000h
l4963_fin:
;     Flash Finger
l4964:	defw l4964_fin,4964		;ad23   4964
	defb 041h,024h,0efh,022h,0bdh,0cfh,0b0h,0c4h,0ceh,0deh,0ddh,0cah,0deh,0b0h,022h	;ad27   A$="スマートホ゛ンハ゛ー"
	defb 000h
l4964_fin:
;     Smart Bomber
l4970:	defw l4970_fin,4970		;ad37   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;ad3b   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;ad44   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;ad57   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;ad5b   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;ad64   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;ad74   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;ad78   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;ad7e   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;ad84   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;ad88   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;ad96    280
	defb 000h
l4980_fin:
l4985:	defw l4985_fin,4985		;ad9b   4985
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07ah,013h,02ch,00eh,07bh,013h,02ch,00eh,07ah,013h,02ch,00eh,07ah	;ad9f   ON E(13) GOTO 4986,4987,4986,4986
	defb 013h	;adb7
	defb 000h
l4985_fin:
l4986:	defw l4986_fin,4986		;adb9   4986
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;adbd   PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;adc6   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,07eh,013h	;addc   GOTO 4990
	defb 000h
l4986_fin:
l4987:	defw l4987_fin,4987		;ade2   4987
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;ade6   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;adef   PRINT#1,USING"&         &";A$
	defb 000h
l4987_fin:
l4990:	defw l4990_fin,4990		;ae05   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h,02ch,00eh,081h,013h,02ch,00eh,082h	;ae09   ON E(13) GOTO 4991,4992,4993,4994
	defb 013h	;ae21
	defb 000h
l4990_fin:
l4991:	defw l4991_fin,4991		;ae23   4991
	defb 048h,028h,00fh,012h,029h,0efh,00fh,00dh,03ah	;ae27   H(18)=13:
	defb 048h,028h,015h,029h,0efh,01ch,004h,006h,03ah	;ae30   H(4)=1540:
	defb 048h,028h,016h,029h,0efh,00fh,0a0h,03ah	;ae39   H(5)=160:
	defb 089h,020h,00eh,018h,001h	;ae41   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;ae47   4992
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00ch,03ah	;ae4b   H(19)=12:
	defb 048h,028h,017h,029h,0efh,01ch,078h,005h,03ah	;ae54   H(6)=1400:
	defb 048h,028h,018h,029h,0efh,00fh,096h,03ah	;ae5d   H(7)=150:
	defb 089h,020h,00eh,018h,001h	;ae65   GOTO 280
	defb 000h
l4992_fin:
l4993:	defw l4993_fin,4993		;ae6b   4993
	defb 048h,028h,00fh,012h,029h,0efh,00fh,00bh,03ah	;ae6f   H(18)=11:
	defb 048h,028h,015h,029h,0efh,01ch,050h,005h,03ah	;ae78   H(4)=1360:
	defb 048h,028h,016h,029h,0efh,00fh,096h,03ah	;ae81   H(5)=150:
	defb 089h,020h,00eh,018h,001h	;ae89   GOTO 280
	defb 000h
l4993_fin:
l4994:	defw l4994_fin,4994		;ae8f   4994
	defb 048h,028h,00fh,012h,029h,0efh,01ah,03ah	;ae93   H(18)=9:
	defb 048h,028h,015h,029h,0efh,01ch,0e8h,003h,03ah	;ae9b   H(4)=1000:
	defb 048h,028h,016h,029h,0efh,011h,03ah	;aea4   H(5)=0:
	defb 089h,020h,00eh,018h,001h	;aeab   GOTO 280
	defb 000h
l4994_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;aeb1   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;aeb5   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;aecb   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;aecf   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;aed8   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;aee3   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;aee7   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;aef3   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;af00   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;af04   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;af0f   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;af13   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;af22   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;af31   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;af35   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;af4d
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;af64   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;af68   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;af71   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;af7a   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;af80   5170
	defb 083h	;af84   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;af86   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;af8a   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;af95   FOR I=1 TO 2000:
	defb 083h	;afa1   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;afa3   5176
	defb 05fh,043h,04ch,052h,053h,044h	;afa7   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;afae   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;afb2   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;afbf   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;afc3   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;afd9   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;afdd   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;aff5
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;aff7   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;affb   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;b003   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;b007   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;b01f
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;b038   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;b03c   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;b054
	defb 00fh,011h,029h	;b06c
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;b070   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;b074   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;b08c
	defb 00fh,019h,029h	;b0a4
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;b0a8   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;b0ac   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;b0c4
	defb 00fh,021h,029h	;b0dc
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;b0e0   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;b0e4   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;b0f1   5580
	defb 0b4h,020h,023h,013h	;b0f5   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;b0fa   5590
	defb 08eh	;b0fe   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;b100   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;b104   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;b11a   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;b11e   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;b137   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;b13b   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;b143   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;b147   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;b15f
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;b178   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;b17c   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;b194
	defb 00fh,011h,029h	;b1ac
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;b1b0   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;b1b4   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;b1cc
	defb 00fh,019h,029h	;b1e4
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;b1e8   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;b1ec   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;b204
	defb 00fh,021h,029h	;b21c
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;b220   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;b224   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;b234   5680
	defb 0b4h,020h,023h,013h	;b238   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;b23d   5690
	defb 08eh	;b241   RETURN
	defb 000h
l5690_fin:

; Al espacio o al pueblo
l5700:	defw l5700_fin,5700		;b243   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;b247   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:
l5710:	defw l5710_fin,5710		;b25d   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b261   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,06ch,020h	;b26d   GOSUB 8300
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;b273   5715
	defb 08dh,020h,00eh,07ch,015h	;b277   GOSUB 5500
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;b27d   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;b281   ON ERROR GOTO 5800
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;b28b   5730
	defb 08bh,020h,058h,059h,0efh,00ch,0b4h,0d7h,020h,0dah	;b28f   IF XY=&HD7B4 THEN
	defb 020h,08ah,020h,022h,053h,050h,041h,043h,045h,032h,02eh,042h,041h,053h,022h	;b299    RUN "SPACE2.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;b2a9   5740
	defb 08ah,020h,022h,04dh,049h,04bh,02dh,054h,02eh,042h,041h,053h,022h	;b2ad   RUN "MIK-T.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;b2bb   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;b2bf   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;b2d0   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;b2d4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;b2dd   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;b2f2   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;b2f6   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;b2ff   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;b318   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;b31c   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;b325   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;b33d   5840
	defb 0a7h,020h,00eh,0dah,016h	;b341   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;b347   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b34b   FOR I=1 TO 100:
	defb 083h	;b356   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;b358   5860
	defb 041h,024h,0efh,0ech	;b35c   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;b361   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b365   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;b372    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;b377   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;b37e   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;b382   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;b38b    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;b390   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b394   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;b3aa   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;b3ae   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;b3b8   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;b3be   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;b3c2   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;b3d5   8010
	defb 084h,020h,033h,02ch,031h,02ch,030h,02ch,020h,030h,02ch,033h,02ch,030h,02ch,020h,032h,02ch,035h,02ch,030h,02ch,020h,033h	;b3d9   DATA 3,1,0, 0,3,0, 2,5,0, 3,4,7, 7,7,7, 5,0,0, 7,6,0, 0,0,2
	defb 02ch,034h,02ch,037h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;b3f1
	defb 030h,02ch,020h,030h,02ch,030h,02ch,032h	;b409
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b412   8020
	defb 084h,020h,030h,02ch,032h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;b416   DATA 0,2,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;b42e
	defb 030h	;b446
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;b448   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b44c   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b460   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b464   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b47c
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;b48d   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;b491   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b4a9
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;b4b3   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;b4b7   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;b4cf
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b4e8   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;b4ec   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;b504
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b51d   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;b521   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;b539
	defb 043h	;b551
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;b553   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;b557   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;b56f
	defb 046h	;b587
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;b589   8090
	defb 03ah,08fh,0e6h	;b58d   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;b591   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b595   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b5ad
	defb 034h	;b5c5
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;b5c7   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;b5cb   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;b5e3
	defb 035h	;b5fb
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;b5fd   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b601   '●●●● M.S DATA
	defb 000h
l8200_fin:

; ファルコン: 700 puntos, ataque 680, defensa 820, falla el 32 %; de lo que deja, el 3 % es un arma
l8210:	defw l8210_fin,8210		;b612   8210
	defb 084h,020h,030h,02ch,037h,030h,030h,02ch,036h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,038h,032h,030h	;b616   DATA 0,700,680,0,0,0,60,820,30,60,1,3,1,32,      56,63,6
	defb 02ch,033h,030h,02ch,036h,030h,02ch,031h,02ch,033h,02ch,031h,02ch,033h,032h,02ch,020h,020h,020h,020h,020h,020h,035h,036h	;b62e
	defb 02ch,036h,033h,02ch,036h	;b646
	defb 000h
l8210_fin:

; コッフラー: 380 puntos, ataque 590, defensa 900, falla el 36 %; de lo que deja, el 3 % es un arma
l8220:	defw l8220_fin,8220		;b64c   8220
	defb 084h,020h,030h,02ch,033h,038h,030h,02ch,035h,039h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,030h,02ch,039h,030h,030h	;b650   DATA 0,380,590,0,0,0,50,900,40,0,1,3,2,36,       59,63,6
	defb 02ch,034h,030h,02ch,030h,02ch,031h,02ch,033h,02ch,032h,02ch,033h,036h,02ch,020h,020h,020h,020h,020h,020h,020h,035h,039h	;b668
	defb 02ch,036h,033h,02ch,036h	;b680
	defb 000h
l8220_fin:

; スハイラー: 450 puntos, ataque 630, defensa 750, falla el 10 %
l8230:	defw l8230_fin,8230		;b686   8230
	defb 084h,020h,030h,02ch,034h,035h,030h,02ch,036h,033h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,037h,035h,030h	;b68a   DATA 0,450,630,0,0,0,30,750,0,-50,0,0,0,10,      64,86,3
	defb 02ch,030h,02ch,02dh,035h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,020h,020h,020h,020h,020h,020h,036h,034h	;b6a2
	defb 02ch,038h,036h,02ch,033h	;b6ba
	defb 000h
l8230_fin:

; フリチャート: 560 puntos, ataque 500 y 580, defensa 800, falla el 40 %; de lo que deja, el 2 % es un arma
l8231:	defw l8231_fin,8231		;b6c0   8231
	defb 084h,020h,030h,02ch,035h,036h,030h,02ch,035h,030h,030h,02ch,035h,038h,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,038h	;b6c4   DATA 0,560,500,580,0,0,40,800,0,0,1,2,3,40,      69,71,5
	defb 030h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,032h,02ch,033h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,036h,039h	;b6dc
	defb 02ch,037h,031h,02ch,035h	;b6f4
	defb 000h
l8231_fin:

; ワンヘース: 300 puntos, ataque 560, defensa 860, falla el 30 %; de lo que deja, el 5 % es un arma
l8232:	defw l8232_fin,8232		;b6fa   8232
	defb 084h,020h,030h,02ch,033h,030h,030h,02ch,035h,036h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,038h,036h,030h	;b6fe   DATA 0,300,560,0,0,0,10,860,-20,40,1,5,4,30,     64,88,3
	defb 02ch,02dh,032h,030h,02ch,034h,030h,02ch,031h,02ch,035h,02ch,034h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,036h,034h	;b716
	defb 02ch,038h,038h,02ch,033h	;b72e
	defb 000h
l8232_fin:

; Los nombres de los cinco enemigos
l8240:	defw l8240_fin,8240		;b734   8240
	defb 084h,020h,0cch,0a7h,0d9h,0bah,0ddh,02ch,0bah,0afh,0cch,0deh,0d7h,0b0h,02ch,0bdh,0cah,0dfh,0b2h,0d7h,0b0h,02ch,0cch,0deh	;b738   DATA ファルコン,コッフ゛ラー,スハ゜イラー,フ゛リチャート゛,ワンヘ゛ース
	defb 0d8h,0c1h,0ach,0b0h,0c4h,0deh,02ch,0dch,0ddh,0cdh,0deh,0b0h,0bdh	;b750
	defb 000h
l8240_fin:
;     Falcon
;     Cobbler
;     Spiler
;     Burichaado
;     One Base

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b75e   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b762   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b775   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b779   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b791
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b79b   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b79f   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b7b1   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b7b5   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b7c5   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b7c9   FOR I=1 TO 600:
	defb 083h	;b7d5   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b7d7   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b7db   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b7e2   8340
	defb 08eh	;b7e6   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b7e8
