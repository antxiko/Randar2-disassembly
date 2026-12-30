; RANDAR II - MSX2 (COMPILE, 1989) - OTO-F.BAS: el campo de Otto, 436 lineas
; Es el fichero OTO-F.BAS. El mismo programa, solo en texto: src/oto_f.bas. Generado por tools/programa.py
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


; El campo del planeta Otto
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ OTO-F.BAS ]
	defb 05bh,020h,04fh,054h,04fh,02dh,046h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-3.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;807c   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8080   _BIRON(3,0,1,0)
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;8090   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8094   SETPAGE,3:
	defb 09fh,03ah	;809c   CLS:
	defb 0cfh,020h,022h,046h,02dh,04fh,054h,04fh,02eh,043h,04fh,04dh,022h,02ch,053h	;809e   BLOAD "F-OTO.COM",S
	defb 000h
l50_fin:
l51:	defw l51_fin,51		;80ae   51
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80b2   _BIRON(3,0,2,0)
	defb 000h
l51_fin:

; Los disparos y los menus
l55:	defw l55_fin,55		;80c2   55
	defb 0d6h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;80c6   COPY"WAPON.BG" TO (0,0),3
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;80dc   60
	defb 0d6h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;80e0   COPY"F-COM.BG" TO (192,48),2
	defb 000h
l60_fin:

; El mapa, y el codigo que lo mueve
l65:	defw l65_fin,65		;80f8   65
	defb 0cfh,020h,022h,046h,02dh,04fh,054h,04fh,02eh,04dh,041h,050h,022h	;80fc   BLOAD "F-OTO.MAP"
	defb 000h
l65_fin:
l66:	defw l66_fin,66		;810a   66
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;810e   BLOAD "HM1.BIN"
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;811a   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;811e   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8126   80
	defb 0cdh,0b7h,0efh,013h,03ah	;812a   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;812f   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;813d   90
	defb 08dh,020h,00eh,0e0h,015h	;8141   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;8147   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;814b   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8159   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;815d   DEFUSR 1=&HCA20
	defb 000h
l110_fin:
l115:	defw l115_fin,115		;8166   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh,03ah	;816a   DEFUSR 0=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;8173   A=USR(0)
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;817a   116
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;817e   A=RND(-TIME)
	defb 000h
l116_fin:

; Desde que casilla se pinta el mapa
l120:	defw l120_fin,120		;8187   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;818b   '●●●● SCROOL DATA
	defb 000h
l120_fin:
l125:	defw l125_fin,125		;819f   125
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;81a3   XY=XY+50*7
	defb 000h
l125_fin:
l130:	defw l130_fin,130		;81ae   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;81b2   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;81ca
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;81cc   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;81d0   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;81e8
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;81ea   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;81ee   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;81f6   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;820e
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;8217   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;821b   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;8233
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;8239   161
	defb 041h,0efh,013h,03ah	;823d   A=2:
	defb 042h,0efh,019h,03ah	;8241   B=8:
	defb 089h,020h,00eh,0aah,000h	;8245   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;824b   162
	defb 041h,0efh,015h,03ah	;824f   A=4:
	defb 042h,0efh,015h,03ah	;8253   B=4:
	defb 089h,020h,00eh,0aah,000h	;8257   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;825d   163
	defb 041h,0efh,019h,03ah	;8261   A=8:
	defb 042h,0efh,013h,03ah	;8265   B=2:
	defb 089h,020h,00eh,0aah,000h	;8269   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;826f   164
	defb 041h,0efh,00fh,010h,03ah	;8273   A=16:
	defb 042h,0efh,012h	;8278   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;827c   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;8280   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8288   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;82a0
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;82a8   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;82ac   POKE &HCA14,B:
	defb 050h,0efh,012h	;82b4   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;82b8   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;82bc   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;82ce   210
	defb 08ch,020h,00eh,040h,01fh	;82d2   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;82d8   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;82dc   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;82e7   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;82ef   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;82f3   COLOR=(I,A,B,C):
	defb 083h	;82ff   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;8301   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8305   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8318   250
	defb 08ch,020h,00eh,05eh,01fh	;831c   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;8322   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;8326   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;8330   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;8336   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;833a   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;8345   265
	defb 087h,020h,041h,024h,03ah	;8349   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;834e   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8364   270
	defb 083h,03ah	;8368   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;836a   SPRITE$(J)=B$:
	defb 083h	;8373   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;8375   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;8379   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;8383   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;8389   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;838d   FOR I=1 TO 16:
	defb 087h,020h,041h	;8398   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;839c   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;83a0   A$=A$+CHR$(A):
	defb 083h	;83ac   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;83ae   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;83b2   COLORSPRITE$(J)=A$:
	defb 083h	;83bc   NEXT
	defb 000h
l274_fin:

; La musica del campo
l275:	defw l275_fin,275		;83be   275
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;83c2   _SOUT(8,0)
	defb 000h
l275_fin:

; Ensenia el mapa subiendo siete filas
l280:	defw l280_fin,280		;83cd   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,050h,055h,054h	;83d1   '●●●● MAP PUT
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;83e1   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;83e5   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;83ef   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;83f9   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;83fd   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;8406   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;840e   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;8416   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;841a   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8424   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;842d   XY=XY-50
	defb 000h
l295_fin:
l300:	defw l300_fin,300		;8436   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;843a   C=USR1(0):
	defb 083h,03ah	;8442   NEXT:
	defb 089h,020h,00eh,040h,001h	;8444   GOTO 320
	defb 000h
l300_fin:

; Lo mismo hacia abajo. No se llega nunca
l305:	defw l305_fin,305		;844a   305   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;844e   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8458   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8461   XY=XY+50
	defb 000h
l305_fin:
l310:	defw l310_fin,310		;846a   310   (no se llega nunca)
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;846e   C=USR1(0):
	defb 083h	;8476   NEXT
	defb 000h
l310_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;8478   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;847c   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;8484   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;848c   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;8490   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;84a0   340
	defb 089h,020h,00eh,0bch,002h	;84a4   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;84aa   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;84ae   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;84c3   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;84c7   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;84df
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;84e6   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;84ea   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8502
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8509   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;850d   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8523   390
	defb 059h,0efh,012h,03ah	;8527   Y=1:
	defb 059h,031h,0efh,013h,03ah	;852b   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8530   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;8547   BA=0
	defb 000h
l390_fin:

; Se elige
l420:	defw l420_fin,420		;854c   420
	defb 08dh,020h,00eh,02ah,008h	;8550   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8556   430
	defb 08dh,020h,00eh,0eeh,007h	;855a   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8560   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8564   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8573   450
	defb 089h,020h,00eh,0a4h,001h	;8577   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;857d   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8581   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;8587   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;858d   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8591   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;85a3   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;85a7   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;85b3   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85b7   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;85cf
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;85d6   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;85da   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;85f0   510
	defb 08eh	;85f4   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;85f6   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;85fa   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;860c   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8610   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8628
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;862f   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8633   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;864b
	defb 059h,0efh,012h	;8652   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8656   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;865a   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8671   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8675   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8686   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;868a   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8698    Y=1:
	defb 089h,020h,00eh,026h,002h	;869d   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;86a3   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;86a7   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;86b5    Y=2:
	defb 089h,020h,00eh,026h,002h	;86ba   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;86c0   590
	defb 08dh,020h,00eh,0eeh,007h	;86c4   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;86ca   600
	defb 08bh,020h,054h,033h,020h,0dah	;86ce   IF T3 THEN
	defb 020h,08eh	;86d4    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;86d7   610
	defb 089h,020h,00eh,030h,002h	;86db   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;86e1   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;86e5   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;86f6   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;86fa   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8706   640
	defb 08dh,020h,00eh,0d6h,001h	;870a   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8710   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8714   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8722   660
	defb 089h,020h,00eh,094h,002h	;8726   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;872c   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;8730   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;873e   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8742   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8752   720
	defb 08bh,020h,053h,020h,0dah	;8756   IF S THEN
	defb 020h,00eh,020h,003h	;875b    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8760   730
	defb 08dh,020h,00eh,0eeh,007h	;8764   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;876a   740
	defb 08bh,020h,054h,033h,020h,0dah	;876e   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8774    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8779   750
	defb 089h,020h,00eh,0bch,002h	;877d   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8783   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8787   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;878f   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;8793   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;87ab
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;87b9   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;87bd   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;87c7   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;87cb   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;87d7   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;87dd   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;87e1   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;87ea   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;87f3   850
	defb 089h,020h,00eh,01ah,004h	;87f7   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;87fd   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8801   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;880e   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8812   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;881d   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8823   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8827   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8830   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8838   890
	defb 089h,020h,00eh,01ah,004h	;883c   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8842   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8846   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8852   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8856   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8862   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8868   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;886c   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8875   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;887e   930
	defb 089h,020h,00eh,01ah,004h	;8882   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8888   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;888c   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8898   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;889c   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;88a7   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;88ad   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;88b1   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;88ba   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;88c2   970
	defb 089h,020h,00eh,01ah,004h	;88c6   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;88cc   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;88d0   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;88e3   1010
	defb 08bh,020h,041h,0efh,00fh,027h,020h,0f7h,020h,041h,0efh,00fh,028h,020h,0dah	;88e7   IF A=39 OR A=40 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;88f6    RETURN 700
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;88fd   1020
	defb 08eh	;8901   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8903   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8907   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8919   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;891d   A=USR1(0)
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8925   1070
	defb 08bh,020h,058h,059h,0efh,00ch,044h,0d3h,020h,0f7h,020h,058h,059h,0efh,00ch,058h,0d8h,020h,0dah	;8929   IF XY=&HD344 OR XY=&HD858 THEN
	defb 020h,00eh,044h,016h	;893c    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;8941   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8945   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8956   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;895d    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8962   1090
	defb 089h,020h,00eh,0bch,002h	;8966   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;896c   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8970   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:
l1170:	defw l1170_fin,1170		;897e   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,02ch,020h,0dah	;8982   IF PEEK(XY)=44 THEN
	defb 020h,00eh,000h,005h	;898f    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8994   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8998   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;89a1   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.
l1190:	defw l1190_fin,1190		;89b8   1190
	defb 03ah,08fh,0e6h	;89bc   '
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;89c0   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;89c4   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;89d5    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;89da   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;89de   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;89ef    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;89f4   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;89f8   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8a0c    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8a11   1230
	defb 089h,020h,00eh,0b0h,004h	;8a15   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8a1b   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8a1f   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;8a35   1250
	defb 03ah,08fh,0e6h	;8a39   '
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8a3d   1260
	defb 089h,020h,00eh,0bch,002h	;8a41   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8a47   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a4b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8a54   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8a68   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8a6c   _SOUT(&H22)
	defb 000h
l1285_fin:
l1290:	defw l1290_fin,1290		;8a77   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8a7b   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8a93
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8a98   1300
	defb 098h,020h,058h,059h,02ch,011h	;8a9c   POKE XY,0
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8aa3   1310
	defb 08bh,020h,058h,059h,0efh,00ch,061h,0d2h,020h,0dah	;8aa7   IF XY=&HD261 THEN
	defb 020h,00eh,078h,005h	;8ab1    1400
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8ab6   1320
	defb 08bh,020h,058h,059h,0efh,00ch,0aeh,0d1h,020h,0dah	;8aba   IF XY=&HD1AE THEN
	defb 020h,041h,0efh,00fh,028h,03ah	;8ac4    A=40:
	defb 089h,020h,00eh,03ch,005h	;8aca   GOTO 1340
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8ad0   1330
	defb 041h,0efh,00fh,050h	;8ad4   A=80
	defb 000h
l1330_fin:

; Dinero
l1340:	defw l1340_fin,1340		;8ad9   1340
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8add   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,047h,04fh,04ch,044h,091h	;8ae6   PRINT#1,MID$(STR$(A),2,3)+"GOLDありました。"
	defb 0f8h,0efh,09ch,0e0h,0a1h,022h	;8afe
	defb 000h
l1340_fin:
;     GOLD habia.
l1350:	defw l1350_fin,1350		;8b05   1350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8b09   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,08fh,0e3h,095h,097h,0efh,09dh,0a1h,022h	;8b12   PRINT#1,"ひろっておきます。"
	defb 000h
l1350_fin:
;     Te lo llevas.
l1360:	defw l1360_fin,1360		;8b22   1360
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,041h,03ah	;8b26   H(13)=H(13)+A:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8b34   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8b43    H(13)=99990
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8b50   1370
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8b54   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8b5d   PRINT#1,USING"#####";H(13)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8b70   1380
	defb 089h,020h,00eh,0a6h,004h	;8b74   GOTO 1190
	defb 000h
l1380_fin:

; Sugunaoru: cura todo el danio, y desaparece
l1400:	defw l1400_fin,1400		;8b7a   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b7e   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8b87   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8b9d   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8ba1   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8bac   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8bbc   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8bc0   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8bca    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8bcf   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8bd3   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8bdf   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8be3   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8bed    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8bf5   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8bfb   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8c02   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8c06   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8c0f   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8c27
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8c2c   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8c30   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8c39   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8c51
	defb 089h,020h,00eh,0a6h,004h	;8c52   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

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

; Cual de los tres, y sus numeros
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
l2230:	defw l2230_fin,2230		;8e26   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;8e2a   ON B GOTO 2240,2250,2260
	defb 000h
l2230_fin:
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
l2260:	defw l2260_fin,2260		;8e5c   2260
	defb 08ch,020h,00eh,026h,020h	;8e60   RESTORE 8230
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8e66   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8e6a   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8e75   READ E(I):
	defb 083h,03ah	;8e7c   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;8e7e   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;8e89   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;8e8d   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;8ea1   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;8eb3   2290
	defb 08dh,020h,00eh,0f4h,001h	;8eb7   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;8ebd   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;8ec1   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;8ecc   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8ed0   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;8ed9   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;8ef0   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8ef4   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;8efd   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;8f12   2320
	defb 042h,0efh,042h,0f2h,012h	;8f16   B=B-1
	defb 000h
l2320_fin:
l2325:	defw l2325_fin,2325		;8f1c   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8f20   PUTSPRITE 1,(0,215)
	defb 000h
l2325_fin:
l2330:	defw l2330_fin,2330		;8f2c   2330
	defb 041h,0efh,0ddh,028h,011h,029h	;8f30   A=USR(0)
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;8f37   2340
	defb 0d6h,028h,042h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,042h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,04fh,029h,02ch,012h	;8f3b   COPY(B*64,0)-(B*64+63,79),1 TO (40,48),0
	defb 020h,0d9h,020h,028h,00fh,028h,02ch,00fh,030h,029h,02ch,011h	;8f53
	defb 000h
l2340_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;8f60   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8f64   FOR I=1 TO 100:
	defb 083h	;8f6f   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;8f71   2370
	defb 054h,053h,0efh,011h,03ah	;8f75   TS=0:
	defb 053h,031h,0efh,012h,03ah	;8f7a   S1=1:
	defb 053h,032h,0efh,012h,03ah	;8f7f   S2=1:
	defb 042h,041h,0efh,012h	;8f84   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;8f89   2380
	defb 03ah,08fh,0e6h	;8f8d   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;8f91   2390
	defb 03ah,08fh,0e6h	;8f95   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;8f99   2430
	defb 08dh,020h,00eh,0f4h,001h	;8f9d   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;8fa3   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8fa7   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8fbf
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;8fc6   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8fca   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8fe2
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;8fe9   2460
	defb 059h,0efh,012h,03ah	;8fed   Y=1:
	defb 059h,031h,0efh,015h,03ah	;8ff1   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8ff6   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;900d   2470
	defb 03ah,08fh,0e6h	;9011   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9015   2480
	defb 08dh,020h,00eh,02ah,008h	;9019   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;901f   2490
	defb 08dh,020h,00eh,0eeh,007h	;9023   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;9029   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;902d   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9042   2510
	defb 08dh,020h,00eh,0d6h,001h	;9046   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;904c   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;9050   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9066   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;906a   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9075   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9079   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;908a   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;908e   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;909e    2570
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;90a3   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90a7   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;90b0   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 044h,0efh,011h,03ah	;90c7   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;90cb   GOTO 4080
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;90d1   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;90d5   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90dc   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;90e5   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;90fc   2575
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;9100   _SOUT(4,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;910b   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;910f   FOR I=1 TO 100:
	defb 083h	;911a   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;911c   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9120   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;9136   2590
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;913a   XY=XY+50*7
	defb 000h
l2590_fin:
l2591:	defw l2591_fin,2591		;9145   2591
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;9149   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;9161
	defb 000h
l2591_fin:
l2592:	defw l2592_fin,2592		;9163   2592
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;9167   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;917f
	defb 000h
l2592_fin:
l2593:	defw l2593_fin,2593		;9181   2593
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;9185   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;918d   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;91a5
	defb 000h
l2593_fin:
l2595:	defw l2595_fin,2595		;91ae   2595
	defb 089h,020h,00eh,018h,001h	;91b2   GOTO 280
	defb 000h
l2595_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;91b8   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;91bc   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;91c6   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;91ca   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;91d3   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;91e6   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;91ea   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;91f5   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;91f9   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9211
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9218   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;921c   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9226   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;922a   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9242
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9253   2650
	defb 083h,03ah	;9257   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;9259   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9271
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9283   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9287   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9291   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9295   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;92ad
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;92c5
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;92d2   2680
	defb 083h	;92d6   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;92d8   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;92dc   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;92e6   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;92ea   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9302
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9309   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;930d   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9325
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;9339   2730
	defb 083h	;933d   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;933f   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9343   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;935b
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9362   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9366   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;936e   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9376   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;937e   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9384   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9388   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9393   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9397   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;93a0    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;93a5   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93a9   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;93b2   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;93c7   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;93cd   3030
	defb 08ch,020h,00eh,03ah,020h	;93d1   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;93d7   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;93db   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;93e9   READ V:
	defb 083h	;93ed   NEXT
	defb 000h
l3040_fin:
l3041:	defw l3041_fin,3041		;93ef   3041
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;93f3   _SOUT(&H25)
	defb 000h
l3041_fin:
l3045:	defw l3045_fin,3045		;93fe   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9402   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;940b   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!
l3050:	defw l3050_fin,3050		;941e   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9422   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;943a
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9441   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9445   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;945d
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;946e   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9472   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;948a
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9491   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9495   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;94ad
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;94be   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;94c2   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;94da
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;94e1   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;94e5   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;94fd
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;950e   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9512   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;952a
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9534   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9538   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9550
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9557   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;955b   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9573
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;957a   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;957e   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9596
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;95a0   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;95a4   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;95bc
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;95c3   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;95c7   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;95d0   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;95d8   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;95e0   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;95e6   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;95ea   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;95fc   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9600   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;960b   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;960f   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9627
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9632   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9636   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;964e
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9653   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9657   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;966f
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;967b   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;967f   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9697
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;969c   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;96a0   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;96b8
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;96c0   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;96c4   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;96dc
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;96e1   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;96e5   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;96f0   3520
	defb 08eh	;96f4   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;96f6   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;96fa   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;970b   3540
	defb 03ah,08fh,0e6h	;970f   '
	defb 000h
l3540_fin:
l3590:	defw l3590_fin,3590		;9713   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9717   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9720   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!
l3600:	defw l3600_fin,3600		;9733   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9737   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3610:	defw l3610_fin,3610		;9743   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9747   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;975f
	defb 000h
l3610_fin:
l3615:	defw l3615_fin,3615		;9769   3615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;976d   _SOUT(&H24)
	defb 000h
l3615_fin:
l3620:	defw l3620_fin,3620		;9778   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;977c   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9786   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;978a   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;97a2
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;97b2   3640
	defb 083h	;97b6   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;97b8   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;97bc   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;97c6   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;97ca   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;97e2
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;97e9   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;97ed   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9805
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9815   3680
	defb 083h	;9819   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;981b   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;981f   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;982a   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;982e   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9846
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9856   3710
	defb 083h	;985a   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;985c   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9860   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;986f   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9873   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;988b
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;98a1   3740
	defb 083h	;98a5   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;98a7   3750
	defb 089h,020h,00eh,09ah,010h	;98ab   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;98b1   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;98b5   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;98c3   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;98c7   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;98d2   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;98d6   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;98e6   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;98f5   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;98f9   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9911
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9928   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;992c   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9935   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;993e   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;9944   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9948   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9959    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;995e   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9962   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;996b    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9970   3940
	defb 083h	;9974   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;9976   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;997a   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;9985   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;998c   3970
	defb 08eh	;9990   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9992   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9996   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;99ac   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;99b0   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;99c1   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;99c5   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;99d2    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;99d7   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;99db   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;99e4   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;99fc
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;99fe   4020
	defb 044h,0efh,011h,03ah	;9a02   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9a06   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9a0c   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9a10   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9a1b   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9a1f   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9a37   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9a3f    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9a45   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9a49   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9a61   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9a65   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9a6e    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9a73   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9a79   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9a7d   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9a94   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9a98   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9aa0    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9aa6   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9aaa   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9ab3   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9acb
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9ad1   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ad5   FOR I=1 TO 100:
	defb 083h	;9ae0   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9ae2   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9ae6   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9af2   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9af6   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9b01    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9b06   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9b0a   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9b20   4120
	defb 089h,020h,00eh,0cah,00dh	;9b24   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9b2a   4130
	defb 08dh,020h,00eh,01eh,00fh	;9b2e   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9b34   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9b38   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9b41   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;9b53   4145
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9b57   _SOUT(8,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;9b62   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9b66   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9b6f   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9b87
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9b8d   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9b91   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9ba2   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;9bb1    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;9bbe   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9bc2   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9bcb   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;9bde   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9be2   FOR I=1 TO 100:
	defb 083h	;9bed   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;9bef   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9bf3   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4185:	defw l4185_fin,4185		;9c09   4185
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9c0d   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;9c1e   IF A>5 THEN
	defb 020h,00eh,01eh,00ah	;9c25    2590
	defb 000h
l4185_fin:
l4200:	defw l4200_fin,4200		;9c2a   4200
	defb 042h,041h,0efh,013h,03ah	;9c2e   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9c33   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;9c3c   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;9c54
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;9c57   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9c5b   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;9c6c   IF A<=E(12) THEN
	defb 020h,00eh,0f2h,012h	;9c78    4850
	defb 000h
l4205_fin:
l4210:	defw l4210_fin,4210		;9c7d   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9c81   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;9c8a   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;9ca2
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;9caa   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;9cae   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;9cb4   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;9cba   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9cbe   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9ccc    2590
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;9cd1   4240
	defb 089h,020h,00eh,0a2h,012h	;9cd5   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;9cdb   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;9cdf   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9cf6   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9cfa   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;9d0b   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;9d0f   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;9d1a    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;9d1f   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9d23   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;9d2c   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;9d44   4290
	defb 089h,020h,00eh,008h,011h	;9d48   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;9d4e   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9d52   _SOUT(&H2D)
	defb 000h
l4300_fin:
l4305:	defw l4305_fin,4305		;9d5d   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9d61   D2=INT((E(3)-H(10)*RND(1))/10)
	defb 0f4h,00fh,00ah,029h	;9d79
	defb 000h
l4305_fin:
l4310:	defw l4310_fin,4310		;9d7e   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9d82   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9d8b    D=1:
	defb 089h,020h,00eh,0eah,010h	;9d90   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9d96   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9d9a   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9db2
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9db6   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9dbe    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9dc4   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9dc8   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9dd1   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9de9
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;9def   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9df3   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9dff   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9e0a    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9e0f   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9e13   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9e1c   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9e2c   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9e30   FOR I=1 TO 100:
	defb 083h	;9e3b   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;9e3d   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9e41   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;9e57   4380
	defb 089h,020h,00eh,056h,009h	;9e5b   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;9e61   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;9e65   '●●●● RANDAR USE OPTION
	defb 04eh	;9e7d
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;9e7f   4400
	defb 08dh,020h,00eh,0d6h,001h	;9e83   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;9e89   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;9e8d   IF H(9) THEN
	defb 020h,00eh,076h,011h	;9e95    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;9e9a   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e9e   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;9ea7   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;9ebd   4430
	defb 08bh,020h,042h,041h,020h,0dah	;9ec1   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;9ec7    4360 
	defb 03ah,0a1h,020h,00eh,0a6h,004h	;9ecc   ELSE 1190
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;9ed3   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9ed7   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;9ee0   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;9ef5   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ef9   FOR I=1 TO 100:
	defb 083h	;9f04   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;9f06   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;9f0a   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;9f16   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;9f20    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;9f25   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;9f29   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;9f32   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;9f41   4510
	defb 089h,020h,00eh,0a2h,012h	;9f45   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;9f4b   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;9f4f   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;9f65   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;9f6e   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;9f77   4530
	defb 089h,020h,00eh,09eh,011h	;9f7b   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;9f81   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f85   FOR I=1 TO 100:
	defb 083h,03ah	;9f90   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;9f92   GOTO 1190
	defb 000h
l4540_fin:

; Naoruze: baja el danio de cinco en cinco hasta cero
l4770:	defw l4770_fin,4770		;9f98   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;9f9c   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;9faa   4780
	defb 041h,0efh,048h,028h,013h,029h	;9fae   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;9fb5   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;9fb9   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;9fc3    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;9fc8   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;9fcc   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;9fd8   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;9fe2    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;9fea   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;9fee   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;9ff9   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a009   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a00f   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a013   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a01c   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a034
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a040   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a044   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a04c    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a051   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a057   4840
	defb 08bh,020h,042h,041h,0efh,013h,020h,0dah	;a05b   IF BA=2 THEN
	defb 020h,00eh,014h,00ah,020h	;a063    2580 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a068   ELSE 4540
	defb 000h
l4840_fin:

; Un arma entre los restos: si se acepta, cambia por la que se lleva
l4850:	defw l4850_fin,4850		;a06f   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;a073   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4850_fin:
l4855:	defw l4855_fin,4855		;a087   4855
	defb 08bh,020h,045h,028h,00fh,00dh,029h,0efh,012h,020h,0dah	;a08b   IF E(13)=1 THEN
	defb 020h,041h,024h,0efh,022h,0dah,0b0h,0bbh,0deh,0b0h,0d7h,0b2h,0cch,0d9h,022h,020h	;a096    A$="レーサ゛ーライフル" 
	defb 03ah,0a1h,020h,041h,024h,0efh,022h,0cbh,0b0h,0c4h,0b6h,0afh,0c0h,0b0h,022h	;a0a6   ELSE A$="ヒートカッター"
	defb 000h
l4855_fin:
;     Laser Rifle
;     Heat Cutter
l4860:	defw l4860_fin,4860		;a0b6   4860
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a0ba   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,09fh,093h,0ebh,0deh,09ch,0efh,09dh	;a0c3   PRINT#1,A$+"のようて゛すか゛ そうひ゛しますか?"
	defb 096h,03fh,022h	;a0db
	defb 000h
l4860_fin:
;     . Te lo pones?
l4890:	defw l4890_fin,4890		;a0df   4890
	defb 08dh,020h,00eh,008h,002h,03ah	;a0e3   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a0e9   GOSUB 470
	defb 000h
l4890_fin:
l4895:	defw l4895_fin,4895		;a0ef   4895
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a0f3   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;a101    2590
	defb 000h
l4895_fin:
l4900:	defw l4900_fin,4900		;a106   4900
	defb 08bh,020h,045h,028h,00fh,00dh,029h,0efh,012h,020h,0dah	;a10a   IF E(13)=1 THEN
	defb 020h,0c2h,028h,00fh,0a0h,02ch,00fh,038h,029h,03ah	;a115    PSET(160,56):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a11f   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,02eh,013h	;a135   GOTO 4910
	defb 000h
l4900_fin:
l4905:	defw l4905_fin,4905		;a13b   4905
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;a13f   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h,03ah	;a148   PRINT#1,USING"&         &";A$:
	defb 089h,020h,00eh,038h,013h	;a15e   GOTO 4920
	defb 000h
l4905_fin:
l4910:	defw l4910_fin,4910		;a164   4910
	defb 048h,028h,00fh,012h,029h,0efh,015h,03ah	;a168   H(18)=4:
	defb 048h,028h,015h,029h,0efh,01ch,0a4h,001h,03ah	;a170   H(4)=420:
	defb 048h,028h,016h,029h,0efh,011h,03ah	;a179   H(5)=0:
	defb 089h,020h,00eh,042h,013h	;a180   GOTO 4930
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;a186   4920
	defb 048h,028h,00fh,013h,029h,0efh,017h,03ah	;a18a   H(19)=6:
	defb 048h,028h,017h,029h,0efh,01ch,0feh,001h,03ah	;a192   H(6)=510:
	defb 048h,028h,018h,029h,0efh,00fh,064h	;a19b   H(7)=100
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a1a3   4930
	defb 089h,020h,00eh,014h,00ah	;a1a7   GOTO 2580
	defb 000h
l4930_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a1ad   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a1b1   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a1c7   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a1cb   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a1d4   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a1df   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a1e3   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a1ef   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a1fc   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a200   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a20b   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a20f   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a21e   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;a22d   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a231   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a249
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;a260   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a264   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a26d   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a276   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a27c   5170
	defb 083h	;a280   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a282   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a286   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a291   FOR I=1 TO 2000:
	defb 083h	;a29d   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a29f   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a2a3   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a2aa   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a2ae   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a2bb   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a2bf   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a2d5   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;a2d9   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a2f1
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;a2f3   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a2f7   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a2ff   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a303   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a31b
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a334   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a338   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;a350
	defb 00fh,011h,029h	;a368
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a36c   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a370   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a388
	defb 00fh,019h,029h	;a3a0
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a3a4   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a3a8   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a3c0
	defb 00fh,021h,029h	;a3d8
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;a3dc   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;a3e0   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;a3ed   5580
	defb 0b4h,020h,023h,013h	;a3f1   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;a3f6   5590
	defb 08eh	;a3fa   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a3fc   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a400   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a416   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a41a   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a433   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a437   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a43f   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a443   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a45b
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a474   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a478   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;a490
	defb 00fh,011h,029h	;a4a8
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a4ac   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a4b0   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a4c8
	defb 00fh,019h,029h	;a4e0
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a4e4   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a4e8   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a500
	defb 00fh,021h,029h	;a518
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;a51c   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;a520   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;a530   5680
	defb 0b4h,020h,023h,013h	;a534   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a539   5690
	defb 08eh	;a53d   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;a53f   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;a543   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:
l5710:	defw l5710_fin,5710		;a559   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;a55d   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,07ch,015h	;a569   GOSUB 5500
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;a56f   5715
	defb 08dh,020h,00eh,06ch,020h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;a573   GOSUB 8300 '♦♦♦♦
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;a581   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a585   ON ERROR GOTO 5800
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;a58f   5730
	defb 08bh,020h,058h,059h,0efh,00ch,058h,0d8h,020h,0dah	;a593   IF XY=&HD858 THEN
	defb 020h,08ah,020h,022h,04fh,054h,04fh,02dh,043h,02eh,042h,041h,053h,022h	;a59d    RUN "OTO-C.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;a5ac   5740
	defb 08ah,020h,022h,04fh,054h,04fh,02dh,054h,02eh,042h,041h,053h,022h	;a5b0   RUN "OTO-T.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;a5be   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;a5c2   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;a5d3   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a5d7   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;a5e0   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;a5f5   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a5f9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;a602   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;a61b   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a61f   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;a628   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;a640   5840
	defb 0a7h,020h,00eh,0dah,016h	;a644   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;a64a   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a64e   FOR I=1 TO 100:
	defb 083h	;a659   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;a65b   5860
	defb 041h,024h,0efh,0ech	;a65f   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;a664   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a668   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;a675    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;a67a   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;a681   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a685   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;a68e    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a693   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a697   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;a6ad   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a6b1   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;a6bb   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a6c1   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;a6c5   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a6d8   8010
	defb 084h,020h,034h,02ch,037h,02ch,031h,02ch,020h,032h,02ch,034h,02ch,030h,02ch,020h,032h,02ch,031h,02ch,030h,02ch,020h,031h	;a6dc   DATA 4,7,1, 2,4,0, 2,1,0, 1,3,5, 7,7,7, 5,0,0, 7,6,0, 7,6,5
	defb 02ch,033h,02ch,035h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;a6f4
	defb 030h,02ch,020h,037h,02ch,036h,02ch,035h	;a70c
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a715   8020
	defb 084h,020h,035h,02ch,037h,02ch,037h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a719   DATA 5,7,7, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a731
	defb 030h	;a749
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;a74b   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a74f   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;a763   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a767   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a77f
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;a790   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;a794   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a7ac
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;a7b6   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;a7ba   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;a7d2
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;a7eb   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;a7ef   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;a807
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a820   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;a824   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;a83c
	defb 043h	;a854
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;a856   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;a85a   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;a872
	defb 046h	;a88a
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;a88c   8090
	defb 03ah,08fh,0e6h	;a890   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;a894   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a898   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a8b0
	defb 034h	;a8c8
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;a8ca   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;a8ce   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;a8e6
	defb 035h	;a8fe
	defb 000h
l8110_fin:

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8200:	defw l8200_fin,8200		;a900   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;a904   '●●●● M.S DATA
	defb 000h
l8200_fin:

; ノスルス: 60 puntos, ataque 100, defensa 120, falla el 20 %; de lo que deja, el 5 % es un arma
l8210:	defw l8210_fin,8210		;a915   8210
	defb 084h,020h,030h,02ch,036h,030h,02ch,031h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,031h,032h,030h,02ch	;a919   DATA 0,60,100,0,0,0,80,120,10,-20,0,5,1,20,        64,54,7
	defb 031h,030h,02ch,02dh,032h,030h,02ch,030h,02ch,035h,02ch,031h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;a931
	defb 036h,034h,02ch,035h,034h,02ch,037h	;a949
	defb 000h
l8210_fin:

; レットストーン: 100 puntos, ataque 130, defensa 250, falla el 24 %; de lo que deja, el 2 % es un arma
l8220:	defw l8220_fin,8220		;a951   8220
	defb 084h,020h,030h,02ch,031h,030h,030h,02ch,031h,033h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,032h,035h,030h	;a955   DATA 0,100,130,0,0,0,80,250,0,0,1,2,2,24,         50,72,5
	defb 02ch,030h,02ch,030h,02ch,031h,02ch,032h,02ch,032h,02ch,032h,034h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,035h	;a96d
	defb 030h,02ch,037h,032h,02ch,035h	;a985
	defb 000h
l8220_fin:

; モスラス: 95 puntos, ataque 118, defensa 200, falla el 30 %
l8230:	defw l8230_fin,8230		;a98c   8230
	defb 084h,020h,030h,02ch,039h,035h,02ch,031h,031h,038h,02ch,030h,02ch,030h,02ch,030h,02ch,037h,030h,02ch,032h,030h,030h,02ch	;a990   DATA 0,95,118,0,0,0,70,200,-20,50,1,0,0,30,         64,80,4
	defb 02dh,032h,030h,02ch,035h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;a9a8
	defb 020h,036h,034h,02ch,038h,030h,02ch,034h	;a9c0
	defb 000h
l8230_fin:

; Y sus nombres
l8240:	defw l8240_fin,8240		;a9c9   8240
	defb 084h,020h,0c9h,0bdh,0deh,0d9h,0bdh,02ch,0dah,0afh,0c4h,0deh,0bdh,0c4h,0b0h,0ddh,02ch,0d3h,0bdh,0d7h,0bdh	;a9cd   DATA ノス゛ルス,レット゛ストーン,モスラス
	defb 000h
l8240_fin:
;     Nozurusu
;     Red Stone
;     Mosurasu

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;a9e3   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;a9e7   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;a9fa   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;a9fe   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;aa16
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;aa20   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;aa24   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;aa36   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;aa3a   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;aa4a   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;aa4e   FOR I=1 TO 600:
	defb 083h	;aa5a   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;aa5c   8330
	defb 05fh,043h,04ch,052h,053h,044h	;aa60   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;aa67   8340
	defb 08eh	;aa6b   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;aa6d
