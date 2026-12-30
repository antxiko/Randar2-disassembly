; RANDAR II - MSX2 (COMPILE, 1989) - NAN-F.BAS: el campo de Nantoka, 473 lineas
; Es el fichero NAN-F.BAS. El mismo programa, solo en texto: src/nan_f.bas. Generado por tools/programa.py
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


; El campo del planeta Nantoka
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ NAN-F.BAS ]
	defb 05bh,020h,04eh,041h,04eh,02dh,046h,02eh,042h,041h,053h,020h,05dh	;804a
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h	;805c   '
	defb 000h
l30_fin:

; Dibujos de enemigos
l40:	defw l40_fin,40		;8060   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8064   SETPAGE,3:
	defb 09fh,03ah	;806c   CLS:
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-URA.COM",S
	defb 000h
l40_fin:

; Los enemigos, el suelo, los disparos y el mapa
l41:	defw l41_fin,41		;807e   41
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8082   _BIRON(3,0,1,0)
	defb 000h
l41_fin:

; Los enemigos y el suelo
l42:	defw l42_fin,42		;8092   42
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8096   SETPAGE,3:
	defb 09fh,03ah	;809e   CLS:
	defb 0cfh,020h,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h	;80a0   BLOAD "E-5.COM",S
	defb 000h
l42_fin:
l43:	defw l43_fin,43		;80ae   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80b2   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;80c2   COPY(128,0)-(191,79),2 TO (64,0),1
	defb 011h,029h,02ch,012h	;80da
	defb 000h
l43_fin:
l50:	defw l50_fin,50		;80df   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e3   SETPAGE,3:
	defb 09fh,03ah	;80eb   CLS:
	defb 0cfh,020h,022h,046h,02dh,04eh,041h,04eh,02eh,043h,04fh,04dh,022h,02ch,053h	;80ed   BLOAD "F-NAN.COM",S
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;80fd   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8101   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;8111   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;8115   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l61:	defw l61_fin,61		;812c   61
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;8130   COPY "F-COM.BG" TO (192,48),2
	defb 000h
l61_fin:

; El mapa
l65:	defw l65_fin,65		;8149   65
	defb 0cfh,020h,022h,046h,02dh,04eh,041h,04eh,02eh,04dh,041h,050h,022h	;814d   BLOAD "F-NAN.MAP"
	defb 000h
l65_fin:

; El mapa, y el codigo que lo mueve
l66:	defw l66_fin,66		;815b   66
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;815f   BLOAD "HM1.BIN"
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;816b   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;816f   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8177   80
	defb 0cdh,0b7h,0efh,013h,03ah	;817b   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;8180   DIM H(35),E(15)
	defb 000h
l80_fin:

; La entrada
l85:	defw l85_fin,85		;818e   85
	defb 08dh,020h,00eh,0e0h,015h,03ah	;8192   GOSUB 5600:
	defb 058h,059h,0efh,00ch,08dh,0d8h	;8198   XY=&HD88D
	defb 000h
l85_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;819f   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;81a3   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;81b1   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;81b5   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;81be   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;81c2   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;81cb   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;81cf   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;81d6   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;81df   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;81e3   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;81f7   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;81fb   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;8213
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8215   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;8219   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8231
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8233   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;8237   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;823f   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;8257
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;8260   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;8264   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;827c
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;8282   161
	defb 041h,0efh,013h,03ah	;8286   A=2:
	defb 042h,0efh,019h,03ah	;828a   B=8:
	defb 089h,020h,00eh,0aah,000h	;828e   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;8294   162
	defb 041h,0efh,015h,03ah	;8298   A=4:
	defb 042h,0efh,015h,03ah	;829c   B=4:
	defb 089h,020h,00eh,0aah,000h	;82a0   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;82a6   163
	defb 041h,0efh,019h,03ah	;82aa   A=8:
	defb 042h,0efh,013h,03ah	;82ae   B=2:
	defb 089h,020h,00eh,0aah,000h	;82b2   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;82b8   164
	defb 041h,0efh,00fh,010h,03ah	;82bc   A=16:
	defb 042h,0efh,012h	;82c1   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;82c5   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;82c9   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;82d1   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;82e9
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;82f1   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;82f5   POKE &HCA14,B:
	defb 050h,0efh,012h	;82fd   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;8301   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8305   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8317   210
	defb 08ch,020h,00eh,040h,01fh	;831b   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8321   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;8325   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8330   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8338   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;833c   COLOR=(I,A,B,C):
	defb 083h	;8348   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;834a   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;834e   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8361   250
	defb 08ch,020h,00eh,05eh,01fh	;8365   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;836b   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;836f   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;8379   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;837f   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;8383   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;838e   265
	defb 087h,020h,041h,024h,03ah	;8392   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;8397   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;83ad   270
	defb 083h,03ah	;83b1   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;83b3   SPRITE$(J)=B$:
	defb 083h	;83bc   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;83be   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;83c2   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;83cc   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;83d2   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;83d6   FOR I=1 TO 16:
	defb 087h,020h,041h	;83e1   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;83e5   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;83e9   A$=A$+CHR$(A):
	defb 083h	;83f5   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;83f7   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;83fb   COLORSPRITE$(J)=A$:
	defb 083h	;8405   NEXT
	defb 000h
l274_fin:

; La musica del campo
l275:	defw l275_fin,275		;8407   275
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;840b   _SOUT(8,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;8416   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;841a   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;842a   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;842e   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;8439   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;843d   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;8455
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;8457   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;845b   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8473
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;8475   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;8479   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8481   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;8499
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;84a2   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;84a6   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;84b0   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;84ba   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;84be   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;84c7   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;84cf   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;84d7   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;84db   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;84e5   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;84ee   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;84f7   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;84fb   C=USR1(0):
	defb 083h	;8503   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;8505   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8509   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;8511   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8519   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;851d   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;852d   340
	defb 089h,020h,00eh,0bch,002h	;8531   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;8537   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;853b   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8550   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8554   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;856c
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8573   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8577   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;858f
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8596   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;859a   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;85b0   390
	defb 059h,0efh,012h,03ah	;85b4   Y=1:
	defb 059h,031h,0efh,013h,03ah	;85b8   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;85bd   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;85d4   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;85d9   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;85dd   FOR I=1 TO 50:
	defb 083h	;85e8   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;85ea   420
	defb 08dh,020h,00eh,02ah,008h	;85ee   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;85f4   430
	defb 08dh,020h,00eh,0eeh,007h	;85f8   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;85fe   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8602   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8611   450
	defb 089h,020h,00eh,0a4h,001h	;8615   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;861b   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;861f   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;8625   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;862b   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;862f   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8641   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8645   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8651   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8655   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;866d
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8674   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8678   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;868e   510
	defb 08eh	;8692   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;8694   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8698   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;86aa   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;86ae   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;86c6
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;86cd   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;86d1   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;86e9
	defb 059h,0efh,012h	;86f0   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;86f4   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;86f8   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;870f   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8713   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8724   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8728   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8736    Y=1:
	defb 089h,020h,00eh,026h,002h	;873b   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8741   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8745   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8753    Y=2:
	defb 089h,020h,00eh,026h,002h	;8758   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;875e   590
	defb 08dh,020h,00eh,0eeh,007h	;8762   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8768   600
	defb 08bh,020h,054h,033h,020h,0dah	;876c   IF T3 THEN
	defb 020h,08eh	;8772    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8775   610
	defb 089h,020h,00eh,030h,002h	;8779   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;877f   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;8783   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8794   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8798   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;87a4   640
	defb 08dh,020h,00eh,0d6h,001h	;87a8   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;87ae   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;87b2   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;87c0   660
	defb 089h,020h,00eh,094h,002h	;87c4   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;87ca   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;87ce   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;87dc   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;87e0   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;87f0   720
	defb 08bh,020h,053h,020h,0dah	;87f4   IF S THEN
	defb 020h,00eh,020h,003h	;87f9    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;87fe   730
	defb 08dh,020h,00eh,0eeh,007h	;8802   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8808   740
	defb 08bh,020h,054h,033h,020h,0dah	;880c   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8812    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8817   750
	defb 089h,020h,00eh,0bch,002h	;881b   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8821   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8825   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;882d   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;8831   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;8849
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;8857   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;885b   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8865   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;8869   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;8875   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;887b   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;887f   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;8888   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8891   850
	defb 089h,020h,00eh,01ah,004h	;8895   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;889b   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;889f   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;88ac   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;88b0   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;88bb   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;88c1   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;88c5   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;88ce   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;88d6   890
	defb 089h,020h,00eh,01ah,004h	;88da   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;88e0   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;88e4   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;88f0   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;88f4   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8900   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8906   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;890a   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8913   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;891c   930
	defb 089h,020h,00eh,01ah,004h	;8920   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8926   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;892a   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8936   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;893a   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;8945   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;894b   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;894f   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;8958   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8960   970
	defb 089h,020h,00eh,01ah,004h	;8964   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;896a   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;896e   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; La casilla 5 no deja pasar
l1010:	defw l1010_fin,1010		;8981   1010
	defb 08bh,020h,041h,0efh,016h,020h,0dah	;8985   IF A=5 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;898c    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8993   1020
	defb 08eh	;8997   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8999   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;899d   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;89af   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;89b3   A=USR1(0)
	defb 000h
l1060_fin:

; El pueblo
l1061:	defw l1061_fin,1061		;89bb   1061
	defb 08bh,020h,058h,059h,0efh,00ch,08eh,0d8h,020h,0dah	;89bf   IF XY=&HD88E THEN
	defb 020h,00eh,044h,016h	;89c9    5700
	defb 000h
l1061_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;89ce   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;89d2   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;89e3   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;89ea    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;89ef   1090
	defb 089h,020h,00eh,0bch,002h	;89f3   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;89f9   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;89fd   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; El suelo con cofre es el 19
l1170:	defw l1170_fin,1170		;8a0b   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,013h,020h,0dah	;8a0f   IF PEEK(XY)=19 THEN
	defb 020h,00eh,000h,005h	;8a1c    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8a21   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a25   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8a2e   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.
l1190:	defw l1190_fin,1190		;8a45   1190
	defb 03ah,08fh,0e6h	;8a49   '
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8a4d   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8a51   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8a62    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8a67   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8a6b   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8a7c    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8a81   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8a85   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8a99    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8a9e   1230
	defb 089h,020h,00eh,0b0h,004h	;8aa2   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8aa8   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8aac   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8ac2   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8ac6   FOR I=1 TO 100:
	defb 083h	;8ad1   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8ad3   1260
	defb 089h,020h,00eh,0bch,002h	;8ad7   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8add   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8ae1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8aea   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8afe   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8b02   _SOUT(&H22)
	defb 000h
l1285_fin:

; Un cofre: que lleva
l1290:	defw l1290_fin,1290		;8b0d   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8b11   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8b29
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8b2e   1300
	defb 098h,020h,058h,059h,02ch,011h	;8b32   POKE XY,0
	defb 000h
l1300_fin:

; El cofre: 40.000 GOLD
l1400:	defw l1400_fin,1400		;8b39   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b3d   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,034h,030h,030h,030h,030h,047h,04fh,04ch,044h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8b46   PRINT#1,"40000GOLDか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia 40.000 GOLD.
l1410:	defw l1410_fin,1410		;8b5f   1410
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,01dh,045h,040h,000h,000h,03ah	;8b63   H(13)=H(13)+40000:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8b75   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,090h	;8b84    H(13)=99999
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8b91   1420
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,02ch,011h,03ah	;8b95   PSET(200,48),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8ba0   PRINT#1,USING"#####";H(13)
	defb 000h
l1420_fin:

; Dinero
l1430:	defw l1430_fin,1430		;8bb3   1430
	defb 089h,020h,00eh,0a6h,004h	;8bb7   GOTO 1190
	defb 000h
l1430_fin:

; Dice una frase
l1900:	defw l1900_fin,1900		;8bbd   1900   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0bch,0deh,0d3h,0bch,0deh,020h,0b8h,0ddh	;8bc1   '●●●● モシ゛モシ゛ クン
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8bd3   1910   (no se llega nunca)
	defb 051h,0efh,012h,03ah	;8bd7   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;8bdb   X=16:
	defb 059h,0efh,00fh,0a1h	;8be0   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;8be5   1920   (no se llega nunca)
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;8be9   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;8bf7   1930   (no se llega nunca)
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8bfb   IF A$="E" THEN
	defb 020h,08eh	;8c05    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;8c08   1940   (no se llega nunca)
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8c0c   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8c16    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;8c1d   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;8c22   Y=Y+8:
	defb 089h,020h,00eh,080h,007h	;8c28   GOTO 1920
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;8c2e   1950   (no se llega nunca)
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;8c32   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;8c3b   PRINT#1,A$
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;8c42   1960   (no se llega nunca)
	defb 058h,0efh,058h,0f1h,019h,03ah	;8c46   X=X+8:
	defb 051h,0efh,051h,0f1h,012h,03ah	;8c4c   Q=Q+1:
	defb 089h,020h,00eh,080h,007h	;8c52   GOTO 1920
	defb 000h
l1960_fin:

; Los botones
l2030:	defw l2030_fin,2030		;8c58   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8c5c   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8c73   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8c77   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8c89    T3=1:
	defb 089h,020h,00eh,016h,008h	;8c8f   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8c95   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8c99   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8cae    T3=2:
	defb 089h,020h,00eh,016h,008h	;8cb4   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8cba   2060
	defb 054h,033h,0efh,011h,03ah	;8cbe   T3=0:
	defb 08eh	;8cc3   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8cc5   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8cc9   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8cd2    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8cd7   2080
	defb 08eh	;8cdb   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8cdd   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8ce1   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8cf9
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8cff   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d03   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8d14   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8d18   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8d21    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8d26   2120
	defb 08eh	;8d2a   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8d2c   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8d30   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8d3e    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8d45   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8d4b   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8d4f   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8d5e    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8d65   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8d6b   2150
	defb 08eh	;8d6f   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8d71   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8d75   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8d8c   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8d90   FOR I=1 TO 10:
	defb 083h,03ah	;8d9b   NEXT:
	defb 08eh	;8d9d   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8d9f   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8da3   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8da7   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8dab   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8dba   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8dbe   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8dc8   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8dcc   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8dd8   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8de4   COLOR=(5,7,7,7):
	defb 083h	;8df0   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;8df2   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;8df6   B=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8e06   2210
	defb 08ch,020h,00eh,030h,020h	;8e0a   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8e10   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8e14   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;8e1e   READ MS$:
	defb 083h	;8e24   NEXT
	defb 000h
l2220_fin:

; Cual de los tres, y sus numeros
l2230:	defw l2230_fin,2230		;8e26   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h	;8e2a   ON B GOTO 2240,2250,2255
	defb 000h
l2230_fin:

; Uno de cinco enemigos
l2240:	defw l2240_fin,2240		;8e3c   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;8e40   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;8e46   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;8e4c   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;8e50   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;8e56   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;8e5c   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;8e60   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;8e66   GOTO 2270
	defb 000h
l2255_fin:
l2270:	defw l2270_fin,2270		;8e6c   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8e70   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8e7b   READ E(I):
	defb 083h,03ah	;8e82   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;8e84   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;8e8f   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;8e93   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;8ea7   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; El enemigo especial sale entero
l2285:	defw l2285_fin,2285		;8eb9   2285
	defb 08bh,020h,042h,0efh,016h,020h,0dah	;8ebd   IF B=5 THEN
	defb 020h,045h,028h,012h,029h,0efh,011h	;8ec4    E(1)=0
	defb 000h
l2285_fin:

; Uno de cinco enemigos
l2290:	defw l2290_fin,2290		;8ecc   2290
	defb 08dh,020h,00eh,0f4h,001h	;8ed0   GOSUB 500
	defb 000h
l2290_fin:

; La musica del combate
l2295:	defw l2295_fin,2295		;8ed6   2295
	defb 05fh,053h,04fh,055h,054h,028h,00ch,004h,000h,02ch,011h,029h	;8eda   _SOUT(&H4,0)
	defb 000h
l2295_fin:

; Uno de cinco enemigos
l2300:	defw l2300_fin,2300		;8ee7   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8eeb   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;8ef4   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;8f0b   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8f0f   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;8f18   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .

; Quita el sprite y borra la ventana
l2320:	defw l2320_fin,2320		;8f2d   2320
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8f31   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;8f3d   A=USR(0)
	defb 000h
l2320_fin:

; Dibuja al enemigo
l2330:	defw l2330_fin,2330		;8f44   2330
	defb 095h,020h,042h,020h,089h,020h,00eh,01bh,009h,02ch,00eh,01ch,009h,02ch,00eh,01dh,009h	;8f48   ON B GOTO 2331,2332,2333
	defb 000h
l2330_fin:
l2331:	defw l2331_fin,2331		;8f5a   2331
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;8f5e   COPY(0,0)-(63,63),1 TO (40,44),0:
	defb 02ch,029h,02ch,011h,03ah	;8f76
	defb 089h,020h,00eh,038h,009h	;8f7b   GOTO 2360
	defb 000h
l2331_fin:
l2332:	defw l2332_fin,2332		;8f81   2332
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;8f85   COPY(64,0)-(127,79),1 TO (40,40),0:
	defb 00fh,028h,029h,02ch,011h,03ah	;8f9d
	defb 089h,020h,00eh,038h,009h	;8fa3   GOTO 2360
	defb 000h
l2332_fin:
l2333:	defw l2333_fin,2333		;8fa9   2333
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;8fad   COPY(128,0)-(191,63),1 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;8fc5
	defb 089h,020h,00eh,038h,009h	;8fcb   GOTO 2360
	defb 000h
l2333_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;8fd1   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8fd5   FOR I=1 TO 100:
	defb 083h	;8fe0   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;8fe2   2370
	defb 054h,053h,0efh,011h,03ah	;8fe6   TS=0:
	defb 053h,031h,0efh,012h,03ah	;8feb   S1=1:
	defb 053h,032h,0efh,012h,03ah	;8ff0   S2=1:
	defb 042h,041h,0efh,012h	;8ff5   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;8ffa   2380
	defb 03ah,08fh,0e6h	;8ffe   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;9002   2390
	defb 03ah,08fh,0e6h	;9006   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;900a   2430
	defb 08dh,020h,00eh,0f4h,001h	;900e   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;9014   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;9018   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;9030
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9037   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;903b   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9053
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;905a   2460
	defb 059h,0efh,012h,03ah	;905e   Y=1:
	defb 059h,031h,0efh,015h,03ah	;9062   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9067   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;907e   2470
	defb 03ah,08fh,0e6h	;9082   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9086   2480
	defb 08dh,020h,00eh,02ah,008h	;908a   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9090   2490
	defb 08dh,020h,00eh,0eeh,007h	;9094   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;909a   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;909e   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;90b3   2510
	defb 08dh,020h,00eh,0d6h,001h	;90b7   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;90bd   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;90c1   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;90d7   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;90db   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;90e6   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;90ea   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;90fb   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;90ff   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;910f    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;9114   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9118   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;9121   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;9138   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;913e   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;9142   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9149   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;9152   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;9169   2575
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;916d   _SOUT(8,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;9178   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;917c   FOR I=1 TO 100:
	defb 083h	;9187   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9189   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;918d   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;91a3   2590
	defb 089h,020h,00eh,018h,001h	;91a7   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;91ad   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;91b1   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;91bb   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;91bf   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;91c8   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;91db   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;91df   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;91ea   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;91ee   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9206
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;920d   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9211   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;921b   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;921f   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9237
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9248   2650
	defb 083h,03ah	;924c   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;924e   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9266
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9278   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;927c   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9286   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;928a   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;92a2
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;92ba
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;92c7   2680
	defb 083h	;92cb   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;92cd   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;92d1   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;92db   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;92df   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;92f7
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;92fe   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9302   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;931a
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;932e   2730
	defb 083h	;9332   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9334   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9338   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9350
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9357   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;935b   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9363   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;936b   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9373   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9379   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;937d   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9388   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;938c   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9395    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;939a   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;939e   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;93a7   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;93bc   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;93c2   3030
	defb 08ch,020h,00eh,03ah,020h	;93c6   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;93cc   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;93d0   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;93de   READ V:
	defb 083h	;93e2   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;93e4   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93e8   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;93f1   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;9404   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9408   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;9413   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9417   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;942f
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9436   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;943a   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9452
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9463   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9467   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;947f
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9486   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;948a   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;94a2
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;94b3   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;94b7   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;94cf
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;94d6   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;94da   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;94f2
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9503   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9507   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;951f
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9529   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;952d   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9545
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;954c   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9550   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9568
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;956f   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9573   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;958b
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9595   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9599   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;95b1
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;95b8   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;95bc   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;95c5   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;95cd   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;95d5   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;95db   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;95df   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;95f1   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;95f5   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9600   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9604   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;961c
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9627   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;962b   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9643
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9648   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;964c   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9664
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9670   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9674   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;968c
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9691   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9695   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;96ad
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;96b5   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;96b9   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;96d1
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;96d6   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;96da   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;96e5   3520
	defb 08eh	;96e9   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;96eb   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;96ef   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9700   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9704   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;970d   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Gaikosu ataca con un calambrazo
l3550:	defw l3550_fin,3550		;9720   3550
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0b6h,0deh,0b2h,0bah,0bdh,022h,020h,0dah	;9724   IF MS$="カ゛イコス" THEN
	defb 020h,00eh,0f2h,012h	;9733    4850
	defb 000h
l3550_fin:
;     Gaikos ("Calavera")

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9738   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;973c   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9748   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;974c   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9757   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;975b   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9773
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;977d   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9781   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;978b   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;978f   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;97a7
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;97b7   3640
	defb 083h	;97bb   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;97bd   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;97c1   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;97cb   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;97cf   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;97e7
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;97ee   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;97f2   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;980a
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;981a   3680
	defb 083h	;981e   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9820   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9824   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;982f   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9833   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;984b
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;985b   3710
	defb 083h	;985f   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9861   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9865   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9874   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9878   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9890
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;98a6   3740
	defb 083h	;98aa   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;98ac   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;98b0   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;98b8   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;98be   3760   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;98c2   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;98cd   3765   (no se llega nunca)
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;98d1   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;98dc   3770   (no se llega nunca)
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;98e0   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;98f8
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;98ff   3775   (no se llega nunca)
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9903   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;991b
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9925   3785   (no se llega nunca)
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9929   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9941
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9948   3790   (no se llega nunca)
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;994c   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9964
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;996e   3800   (no se llega nunca)
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9972   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;998a
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9991   3805   (no se llega nunca)
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9995   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;99ad
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;99b7   3810   (no se llega nunca)
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;99bb   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;99d3
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;99dd   3820   (no se llega nunca)
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;99e1   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;99f9
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;9a00   3830   (no se llega nunca)
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a04   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a1c
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;9a23   3840   (no se llega nunca)
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9a27   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a3f
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9a49   3850   (no se llega nunca)
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a4d   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a65
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9a6c   3860   (no se llega nunca)
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;9a70   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;9a78   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9a7e   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9a82   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9a90   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9a94   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9a9f   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9aa3   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;9ab3   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;9ac2   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9ac6   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9ade
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9af5   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9af9   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9b02   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9b0b   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9b11   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9b15   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9b26    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9b2b   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9b2f   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9b38    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9b3d   3940
	defb 083h	;9b41   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9b43   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9b47   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9b52   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;9b59   3970
	defb 08eh	;9b5d   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9b5f   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9b63   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9b79   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9b7d   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;9b8e   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;9b92   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;9b9f    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;9ba4   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ba8   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;9bb1   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9bc9
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9bcb   4020
	defb 044h,0efh,011h,03ah	;9bcf   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9bd3   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9bd9   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9bdd   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9be8   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9bec   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9c04   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9c0c    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9c12   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9c16   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9c2e   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9c32   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9c3b    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9c40   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9c46   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9c4a   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9c61   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9c65   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9c6d    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9c73   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9c77   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9c80   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9c98
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9c9e   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ca2   FOR I=1 TO 100:
	defb 083h	;9cad   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9caf   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9cb3   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9cbf   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9cc3   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9cce    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9cd3   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9cd7   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9ced   4120
	defb 089h,020h,00eh,0cah,00dh	;9cf1   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9cf7   4130
	defb 08dh,020h,00eh,01eh,00fh	;9cfb   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9d01   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9d05   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9d0e   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;9d20   4145
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9d24   _SOUT(8,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;9d2f   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9d33   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9d3c   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9d54
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9d5a   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9d5e   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9d6f   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;9d7e    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;9d8b   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9d8f   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9d98   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;9dab   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9daf   FOR I=1 TO 100:
	defb 083h	;9dba   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;9dbc   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9dc0   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Suelta algo una vez de cada diez
l4190:	defw l4190_fin,4190		;9dd6   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9dda   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,00fh,00ah,020h,0dah	;9deb   IF A>10 THEN
	defb 020h,00eh,018h,001h	;9df3    280
	defb 000h
l4190_fin:

; Lo que suelta
l4200:	defw l4200_fin,4200		;9df8   4200
	defb 042h,041h,0efh,013h,03ah	;9dfc   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e01   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;9e0a   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;9e22
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;9e25   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9e29   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;9e3a   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;9e46    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;9e4b   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9e4f   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;9e58   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;9e70
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;9e78   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;9e7c   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;9e82   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;9e88   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9e8c   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;9e9a    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;9e9f   4240
	defb 089h,020h,00eh,0a2h,012h	;9ea3   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;9ea9   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;9ead   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9ec4   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9ec8   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;9ed9   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;9edd   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;9ee8    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;9eed   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ef1   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;9efa   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;9f12   4290
	defb 089h,020h,00eh,008h,011h	;9f16   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;9f1c   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9f20   _SOUT(&H2D)
	defb 000h
l4300_fin:

; Aqui el danio se parte entre 35
l4305:	defw l4305_fin,4305		;9f2b   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;9f2f   D2=INT((EG-H(10)*RND(1))/35)
	defb 023h,029h	;9f47
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;9f4a   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9f4e   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9f57    D=1:
	defb 089h,020h,00eh,0eah,010h	;9f5c   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9f62   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9f66   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9f7e
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9f82   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9f8a    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9f90   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9f94   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9f9d   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9fb5
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;9fbb   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9fbf   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9fcb   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9fd6    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9fdb   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9fdf   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9fe8   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9ff8   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ffc   FOR I=1 TO 100:
	defb 083h	;a007   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a009   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a00d   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a023   4380
	defb 089h,020h,00eh,056h,009h	;a027   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a02d   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a031   '●●●● RANDAR USE OPTION
	defb 04eh	;a049
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a04b   4400
	defb 08dh,020h,00eh,0d6h,001h	;a04f   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: el Naoruze solo vale fuera de la pelea
l4410:	defw l4410_fin,4410		;a055   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a059   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a061    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a066   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a06a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a073   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a089   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a08d   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a093    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a098   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a09f   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a0a3   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a0a9    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a0ae   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a0b5   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a0b9   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a0c8    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a0cd   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a0d4   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a0d8   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a0e9    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a0ee   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a0f5   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a0f9   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a102   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a117   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a11b   FOR I=1 TO 100:
	defb 083h	;a126   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a128   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a12c   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a138   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a142    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a147   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a14b   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a154   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a163   4510
	defb 089h,020h,00eh,0a2h,012h	;a167   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a16d   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a171   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a187   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a190   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a199   4530
	defb 089h,020h,00eh,09eh,011h	;a19d   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a1a3   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a1a7   FOR I=1 TO 100:
	defb 083h,03ah	;a1b2   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a1b4   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a1ba   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a1be   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a1c7   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,04eh,011h	;a1db   GOTO 4430
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a1e1   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a1e5   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a1f2   4780
	defb 041h,0efh,048h,028h,013h,029h	;a1f6   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a1fd   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a201   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a20b    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a210   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a214   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a220   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a22a    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a232   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a236   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a241   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a251   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a257   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a25b   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a264   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a27c
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a288   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a28c   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a294    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a299   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a29f   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a2a3   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a2ab    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a2b0   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;a2b7   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a2bb   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a2cd   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a2d1   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a2dc   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a2e0   COPY(56,68)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a2f8
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a2ff   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a303   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a30d   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a317   4865
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a31b   COPY(184,80+I*16)-(219,95+I*16),1 TO (56,68),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a333
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a347   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a34b   COPY(112,80)-(143,95),3 TO (56,68),0:
	defb 02ch,00fh,044h,029h,02ch,011h,03ah	;a363
	defb 083h,020h,049h,02ch,04bh	;a36a   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a370   4871
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a374   COPY(184,112)-(219,127),1 TO (56,68),0,TPSET
	defb 02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a38c
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a396   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a39a   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,098h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a3a4   COPY(152+I*16,128)-(167+I*16,143),1 TO (63,68),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03fh,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a3bc
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a3d0   4873
	defb 083h	;a3d4   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a3d6   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a3da   COPY(112,80)-(143,95),3 TO (56,68),0
	defb 02ch,00fh,044h,029h,02ch,011h	;a3f2
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a3f9   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;a3fd   FOR I=0 TO 5
	defb 000h
l4880_fin:
l4890:	defw l4890_fin,4890		;a407   4890
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,057h,0f1h,049h,0f3h,019h,029h	;a40b   COPY(152,80+I*8)-(183,87+I*8),1 TO (56,80+I*8),0,TPSET
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;a423
	defb 000h
l4890_fin:
l4900:	defw l4900_fin,4900		;a439   4900
	defb 083h	;a43d   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a43f   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h	;a443   FOR I=0 TO 6
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a44d   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;a451   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,68+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,0f1h,049h,0f3h,019h,029h,02ch,011h	;a469
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a47c   4930
	defb 083h	;a480   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a482   4940
	defb 089h,020h,00eh,0a6h,00eh	;a486   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;a48c   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;a490   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:

; Un arma entre los restos
l4960:	defw l4960_fin,4960		;a4a4   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h,02ch,00eh,0a4h,006h	;a4a8   ON E(13) GOTO 4961,4962,1700
	defb 000h
l4960_fin:
l4961:	defw l4961_fin,4961		;a4be   4961
	defb 041h,024h,0efh,022h,0b4h,0dah,0b8h,0c4h,0dbh,0d7h,0b2h,0cch,0d9h,022h,03ah	;a4c2   A$="エレクトロライフル":
	defb 089h,020h,00eh,06ah,013h	;a4d1   GOTO 4970
	defb 000h
l4961_fin:
;     Electro Rifle
l4962:	defw l4962_fin,4962		;a4d7   4962
	defb 041h,024h,0efh,022h,0b4h,0dah,0b8h,0c4h,0d8h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,022h,03ah	;a4db   A$="エレクトリックカッター":
	defb 089h,020h,00eh,06ah,013h	;a4ec   GOTO 4970
	defb 000h
l4962_fin:
;     Electric Cutter
l4970:	defw l4970_fin,4970		;a4f2   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a4f6   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;a4ff   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;a512   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a516   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;a51f   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;a52f   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;a533   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a539   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;a53f   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a543   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a551    280
	defb 000h
l4980_fin:
l4985:	defw l4985_fin,4985		;a556   4985
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07ah,013h,02ch,00eh,07bh,013h	;a55a   ON E(13) GOTO 4986,4987
	defb 000h
l4985_fin:
l4986:	defw l4986_fin,4986		;a56c   4986
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;a570   PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a579   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,07eh,013h	;a58f   GOTO 4990
	defb 000h
l4986_fin:
l4987:	defw l4987_fin,4987		;a595   4987
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;a599   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;a5a2   PRINT#1,USING"&         &";A$
	defb 000h
l4987_fin:
l4990:	defw l4990_fin,4990		;a5b8   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h	;a5bc   ON E(13) GOTO 4991,4992
	defb 000h
l4990_fin:
l4991:	defw l4991_fin,4991		;a5ce   4991
	defb 048h,028h,00fh,012h,029h,0efh,00fh,00ah,03ah	;a5d2   H(18)=10:
	defb 048h,028h,015h,029h,0efh,01ch,0d8h,004h,03ah	;a5db   H(4)=1240:
	defb 048h,028h,016h,029h,0efh,00fh,064h,03ah	;a5e4   H(5)=100:
	defb 089h,020h,00eh,018h,001h	;a5ec   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;a5f2   4992
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00bh,03ah	;a5f6   H(19)=11:
	defb 048h,028h,017h,029h,0efh,01ch,046h,005h,03ah	;a5ff   H(6)=1350:
	defb 048h,028h,018h,029h,0efh,00fh,064h,03ah	;a608   H(7)=100:
	defb 089h,020h,00eh,018h,001h	;a610   GOTO 280
	defb 000h
l4992_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a616   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a61a   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a630   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a634   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a63d   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a648   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a64c   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a658   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a665   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a669   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a674   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a678   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a687   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;a696   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a69a   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a6b2
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;a6c9   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a6cd   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a6d6   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a6df   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a6e5   5170
	defb 083h	;a6e9   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a6eb   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a6ef   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a6fa   FOR I=1 TO 2000:
	defb 083h	;a706   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a708   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a70c   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a713   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a717   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a724   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a728   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a73e   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;a742   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a75a
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;a75c   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a760   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a768   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a76c   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a784
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a79d   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a7a1   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;a7b9
	defb 00fh,011h,029h	;a7d1
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a7d5   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a7d9   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a7f1
	defb 00fh,019h,029h	;a809
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a80d   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a811   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a829
	defb 00fh,021h,029h	;a841
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;a845   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;a849   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;a856   5580
	defb 0b4h,020h,023h,013h	;a85a   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;a85f   5590
	defb 08eh	;a863   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a865   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a869   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a87f   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a883   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a89c   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a8a0   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a8a8   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a8ac   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a8c4
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a8dd   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a8e1   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;a8f9
	defb 00fh,011h,029h	;a911
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a915   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a919   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a931
	defb 00fh,019h,029h	;a949
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a94d   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a951   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a969
	defb 00fh,021h,029h	;a981
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;a985   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;a989   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;a996   5680
	defb 0b4h,020h,023h,013h	;a99a   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a99f   5690
	defb 08eh	;a9a3   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;a9a5   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;a9a9   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Quita el sprite y baja la musica
l5710:	defw l5710_fin,5710		;a9bf   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;a9c3   PUTSPRITE 1,(0,215)
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;a9cf   5715
	defb 08dh,020h,00eh,06ch,020h	;a9d3   GOSUB 8300
	defb 000h
l5715_fin:

; Al campo
l5716:	defw l5716_fin,5716		;a9d9   5716
	defb 08dh,020h,00eh,07ch,015h	;a9dd   GOSUB 5500
	defb 000h
l5716_fin:
l5720:	defw l5720_fin,5720		;a9e3   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a9e7   ON ERROR GOTO 5800
	defb 000h
l5720_fin:

; Entra en el pueblo de Nantoka
l5730:	defw l5730_fin,5730		;a9f1   5730
	defb 08ah,020h,022h,04eh,041h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;a9f5   RUN "NAN-T.BAS"
	defb 000h
l5730_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;aa03   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;aa07   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;aa18   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;aa1c   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;aa25   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;aa3a   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;aa3e   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;aa47   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;aa60   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;aa64   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;aa6d   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;aa85   5840
	defb 0a7h,020h,00eh,0dah,016h	;aa89   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;aa8f   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;aa93   FOR I=1 TO 100:
	defb 083h	;aa9e   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;aaa0   5860
	defb 041h,024h,0efh,0ech	;aaa4   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;aaa9   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;aaad   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;aaba    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;aabf   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;aac6   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;aaca   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;aad3    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;aad8   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;aadc   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;aaf2   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;aaf6   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;ab00   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;ab06   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;ab0a   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;ab1d   8010
	defb 084h,020h,033h,02ch,031h,02ch,030h,02ch,020h,032h,02ch,031h,02ch,032h,02ch,020h,032h,02ch,030h,02ch,031h,02ch,020h,034h	;ab21   DATA 3,1,0, 2,1,2, 2,0,1, 4,0,0, 7,7,7, 5,0,0, 7,6,0, 2,0,3
	defb 02ch,030h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;ab39
	defb 030h,02ch,020h,032h,02ch,030h,02ch,033h	;ab51
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;ab5a   8020
	defb 084h,020h,034h,02ch,032h,02ch,036h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;ab5e   DATA 4,2,6, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;ab76
	defb 030h	;ab8e
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;ab90   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;ab94   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;aba8   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;abac   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;abc4
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;abd5   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;abd9   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;abf1
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;abfb   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;abff   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;ac17
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;ac30   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;ac34   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;ac4c
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;ac65   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;ac69   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;ac81
	defb 043h	;ac99
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;ac9b   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;ac9f   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;acb7
	defb 046h	;accf
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;acd1   8090
	defb 03ah,08fh,0e6h	;acd5   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;acd9   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;acdd   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;acf5
	defb 034h	;ad0d
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;ad0f   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;ad13   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;ad2b
	defb 035h	;ad43
	defb 000h
l8110_fin:

; Los cinco enemigos
l8200:	defw l8200_fin,8200		;ad45   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;ad49   '●●●● M.S DATA
	defb 000h
l8200_fin:

; ファントム: 870 puntos, ataque 2020, defensa 1720, falla el 30 %
l8210:	defw l8210_fin,8210		;ad5a   8210
	defb 084h,020h,030h,02ch,038h,037h,030h,02ch,032h,030h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,031h,037h	;ad5e   DATA 0,870,2020,0,0,0,20,1720,0,40,1,0,0,30,     54,63,6
	defb 032h,030h,02ch,030h,02ch,034h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,035h,034h	;ad76
	defb 02ch,036h,033h,02ch,036h	;ad8e
	defb 000h
l8210_fin:

; フシトーリ: 920 puntos, ataque 2060, defensa 1900, falla el 20 %
l8220:	defw l8220_fin,8220		;ad94   8220
	defb 084h,020h,030h,02ch,039h,032h,030h,02ch,032h,030h,036h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,031h,039h	;ad98   DATA 0,920,2060,0,0,0,20,1900,0,-100,1,0,0,20,   34,87,3
	defb 030h,030h,02ch,030h,02ch,02dh,031h,030h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,033h,034h	;adb0
	defb 02ch,038h,037h,02ch,033h	;adc8
	defb 000h
l8220_fin:

; カイコス: 588 puntos, ataque 1820, defensa 1660, falla el 21 %
l8230:	defw l8230_fin,8230		;adce   8230
	defb 084h,020h,030h,02ch,035h,038h,038h,02ch,031h,038h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,036h,036h	;add2   DATA 0,588,1820,0,0,0,0,1660,0,40,1,0,0,21,      64,86,3
	defb 030h,02ch,030h,02ch,034h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,031h,02ch,020h,020h,020h,020h,020h,020h,036h,034h	;adea
	defb 02ch,038h,036h,02ch,033h	;ae02
	defb 000h
l8230_fin:

; Los nombres de los tres enemigos
l8240:	defw l8240_fin,8240		;ae08   8240
	defb 084h,020h,0cch,0a7h,0ddh,0c4h,0d1h,02ch,0cch,0bch,0c4h,0b0h,0d8h,02ch,0b6h,0deh,0b2h,0bah,0bdh	;ae0c   DATA ファントム,フシトーリ,カ゛イコス
	defb 000h
l8240_fin:
;     Phantom
;     Fushitori ("Fenix")
;     Gaikos ("Calavera")

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;ae20   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;ae24   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;ae37   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;ae3b   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;ae53
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;ae5d   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;ae61   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;ae73   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;ae77   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;ae87   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;ae8b   FOR I=1 TO 600:
	defb 083h	;ae97   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;ae99   8330
	defb 05fh,043h,04ch,052h,053h,044h	;ae9d   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;aea4   8340
	defb 08eh	;aea8   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;aeaa
