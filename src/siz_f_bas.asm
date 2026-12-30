; RANDAR II - MSX2 (COMPILE, 1989) - SIZ-F.BAS: el campo de Shizukani, 426 lineas
; Es el fichero SIZ-F.BAS. El mismo programa, solo en texto: src/siz_f.bas. Generado por tools/programa.py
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


; El campo del planeta Shizukani
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ SIZ-F.BAS ]
	defb 05bh,020h,053h,049h,05ah,02dh,046h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;806e   BLOAD "E-1.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;807c   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8080   _BIRON(3,0,1,0)
	defb 000h
l45_fin:

; El dibujo del suelo
l50:	defw l50_fin,50		;8090   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8094   SETPAGE,3:
	defb 09fh,03ah	;809c   CLS:
	defb 0cfh,020h,022h,046h,02dh,053h,049h,05ah,02eh,043h,04fh,04dh,022h,02ch,053h	;809e   BLOAD "F-SIZ.COM",S
	defb 000h
l50_fin:

; Los dibujos de los enemigos y del suelo, comprimidos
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

; El mapa
l65:	defw l65_fin,65		;80f8   65
	defb 0cfh,020h,022h,046h,02dh,053h,049h,05ah,02eh,04dh,041h,050h,022h	;80fc   BLOAD "F-SIZ.MAP"
	defb 000h
l65_fin:

; El mapa, y el codigo que lo mueve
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
	defb 05fh,053h,04fh,055h,054h,028h,019h,029h	;83c2   _SOUT(8)
	defb 000h
l275_fin:

; Ensenia el mapa subiendo siete filas
l280:	defw l280_fin,280		;83cb   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,050h,055h,054h	;83cf   '●●●● MAP PUT
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;83df   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;83e3   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;83ed   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;83f7   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;83fb   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;8404   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;840c   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;8414   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;8418   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;8422   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;842b   XY=XY-50
	defb 000h
l295_fin:
l300:	defw l300_fin,300		;8434   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;8438   C=USR1(0):
	defb 083h,03ah	;8440   NEXT:
	defb 089h,020h,00eh,040h,001h	;8442   GOTO 320
	defb 000h
l300_fin:

; Lo mismo hacia abajo. No se llega nunca
l305:	defw l305_fin,305		;8448   305   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;844c   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8456   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;845f   XY=XY+50
	defb 000h
l305_fin:
l310:	defw l310_fin,310		;8468   310   (no se llega nunca)
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;846c   C=USR1(0):
	defb 083h	;8474   NEXT
	defb 000h
l310_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;8476   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;847a   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;8482   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;848a   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;848e   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;849e   340
	defb 089h,020h,00eh,0bch,002h	;84a2   GOTO 700
	defb 000h
l340_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;84a8   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;84ac   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;84c1   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;84c5   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;84dd
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;84e4   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;84e8   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8500
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8507   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;850b   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8521   390
	defb 059h,0efh,012h,03ah	;8525   Y=1:
	defb 059h,031h,0efh,013h,03ah	;8529   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;852e   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;8545   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;854a   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;854e   FOR I=1 TO 50:
	defb 083h	;8559   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;855b   420
	defb 08dh,020h,00eh,02ah,008h	;855f   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8565   430
	defb 08dh,020h,00eh,0eeh,007h	;8569   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;856f   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8573   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8582   450
	defb 089h,020h,00eh,0a4h,001h	;8586   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;858c   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8590   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;8596   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;859c   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;85a0   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;85b2   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;85b6   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;85c2   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;85c6   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;85de
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;85e5   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;85e9   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;85ff   510
	defb 08eh	;8603   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;8605   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8609   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;861b   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;861f   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8637
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;863e   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8642   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;865a
	defb 059h,0efh,012h	;8661   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8665   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8669   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8680   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8684   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8695   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8699   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;86a7    Y=1:
	defb 089h,020h,00eh,026h,002h	;86ac   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;86b2   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;86b6   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;86c4    Y=2:
	defb 089h,020h,00eh,026h,002h	;86c9   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;86cf   590
	defb 08dh,020h,00eh,0eeh,007h	;86d3   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;86d9   600
	defb 08bh,020h,054h,033h,020h,0dah	;86dd   IF T3 THEN
	defb 020h,08eh	;86e3    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;86e6   610
	defb 089h,020h,00eh,030h,002h	;86ea   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;86f0   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;86f4   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8705   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8709   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8715   640
	defb 08dh,020h,00eh,0d6h,001h	;8719   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;871f   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8723   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8731   660
	defb 089h,020h,00eh,094h,002h	;8735   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;873b   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;873f   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;874d   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8751   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8761   720
	defb 08bh,020h,053h,020h,0dah	;8765   IF S THEN
	defb 020h,00eh,020h,003h	;876a    800
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;876f   730
	defb 08dh,020h,00eh,0eeh,007h	;8773   GOSUB 2030
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8779   740
	defb 08bh,020h,054h,033h,020h,0dah	;877d   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8783    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8788   750
	defb 089h,020h,00eh,0bch,002h	;878c   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8792   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8796   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;879e   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;87a2   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;87ba
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;87c8   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;87cc   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;87d6   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;87da   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;87e6   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;87ec   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;87f0   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;87f9   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8802   850
	defb 089h,020h,00eh,01ah,004h	;8806   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;880c   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8810   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;881d   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8821   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;882c   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8832   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8836   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;883f   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8847   890
	defb 089h,020h,00eh,01ah,004h	;884b   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8851   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8855   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8861   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8865   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8871   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8877   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;887b   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8884   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;888d   930
	defb 089h,020h,00eh,01ah,004h	;8891   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8897   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;889b   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;88a7   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;88ab   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;88b6   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;88bc   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;88c0   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;88c9   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;88d1   970
	defb 089h,020h,00eh,01ah,004h	;88d5   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;88db   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;88df   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; El mar y las montanias no dejan pasar
l1010:	defw l1010_fin,1010		;88f2   1010
	defb 08bh,020h,041h,0efh,00fh,00fh,020h,0f7h,020h,041h,0efh,00fh,01ah,020h,0f7h,020h,041h,0efh,00fh,01bh,020h,0dah	;88f6   IF A=15 OR A=26 OR A=27 THEN
	defb 020h,08eh,020h,00eh,0bch,002h	;890c    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8913   1020
	defb 08eh	;8917   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8919   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;891d   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;892f   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8933   A=USR1(0)
	defb 000h
l1060_fin:

; El pueblo y la cueva
l1070:	defw l1070_fin,1070		;893b   1070
	defb 08bh,020h,058h,059h,0efh,00ch,062h,0d5h,020h,0f7h,020h,058h,059h,0efh,00ch,077h,0d1h,020h,0dah	;893f   IF XY=&HD562 OR XY=&HD177 THEN
	defb 020h,00eh,044h,016h	;8952    5700
	defb 000h
l1070_fin:

; Una vez de cada veinte, un enemigo
l1080:	defw l1080_fin,1080		;8957   1080
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;895b   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;896c   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8973    2190
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;8978   1090
	defb 089h,020h,00eh,0bch,002h	;897c   GOTO 700
	defb 000h
l1090_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8982   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8986   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:
l1170:	defw l1170_fin,1170		;8994   1170
	defb 08bh,020h,0ffh,097h,028h,058h,059h,029h,0efh,00fh,01eh,020h,0dah	;8998   IF PEEK(XY)=30 THEN
	defb 020h,00eh,000h,005h	;89a5    1280
	defb 000h
l1170_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;89aa   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;89ae   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;89b7   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.
l1190:	defw l1190_fin,1190		;89ce   1190
	defb 03ah,08fh,0e6h	;89d2   '
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;89d6   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;89da   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;89eb    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;89f0   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;89f4   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8a05    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8a0a   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8a0e   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8a22    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8a27   1230
	defb 089h,020h,00eh,0b0h,004h	;8a2b   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8a31   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8a35   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8a4b   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8a4f   FOR I=1 TO 100:
	defb 083h	;8a5a   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8a5c   1260
	defb 089h,020h,00eh,0bch,002h	;8a60   GOTO 700
	defb 000h
l1260_fin:

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l1280:	defw l1280_fin,1280		;8a66   1280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a6a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e0h,096h,0f7h,0eah,0deh,09ah,086h,020h,0f0h,0e2h,099h,0e0h,021h,022h	;8a73   PRINT#1,"たからは゛こを みつけた!"
	defb 000h
l1280_fin:
;     Has encontrado un cofre!
l1285:	defw l1285_fin,1285		;8a87   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;8a8b   _SOUT(&H22)
	defb 000h
l1285_fin:
l1290:	defw l1290_fin,1290		;8a96   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh	;8a9a   COPY(0,0)-(15,15),2 TO (64,72),0
	defb 048h,029h,02ch,011h	;8ab2
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8ab7   1300
	defb 098h,020h,058h,059h,02ch,011h	;8abb   POKE XY,0
	defb 000h
l1300_fin:

; Tres cofres: el Sugunaoru, 100 GOLD y 200 GOLD
l1310:	defw l1310_fin,1310		;8ac2   1310
	defb 08bh,020h,058h,059h,0efh,00ch,0cbh,0d7h,020h,0dah	;8ac6   IF XY=&HD7CB THEN
	defb 020h,00eh,078h,005h	;8ad0    1400
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8ad5   1320
	defb 08bh,020h,058h,059h,0efh,00ch,013h,0d6h,020h,0dah	;8ad9   IF XY=&HD613 THEN
	defb 020h,041h,0efh,00fh,064h,03ah	;8ae3    A=100:
	defb 089h,020h,00eh,03ch,005h	;8ae9   GOTO 1340
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8aef   1330
	defb 041h,0efh,00fh,0c8h	;8af3   A=200
	defb 000h
l1330_fin:

; Dinero
l1340:	defw l1340_fin,1340		;8af8   1340
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8afc   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,047h,04fh,04ch,044h,091h	;8b05   PRINT#1,MID$(STR$(A),2,3)+"GOLDありました。"
	defb 0f8h,0efh,09ch,0e0h,0a1h,022h	;8b1d
	defb 000h
l1340_fin:
;     GOLD habia.
l1350:	defw l1350_fin,1350		;8b24   1350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8b28   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,08fh,0e3h,095h,097h,0efh,09dh,0a1h,022h	;8b31   PRINT#1,"ひろっておきます。"
	defb 000h
l1350_fin:
;     Te lo llevas.
l1360:	defw l1360_fin,1360		;8b41   1360
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,041h,03ah	;8b45   H(13)=H(13)+A:
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8b53   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8b62    H(13)=99990
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8b6f   1370
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8b73   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8b7c   PRINT#1,USING"#####";H(13)
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8b8f   1380
	defb 089h,020h,00eh,0a6h,004h	;8b93   GOTO 1190
	defb 000h
l1380_fin:

; Sugunaoru: cura todo el danio, y desaparece
l1400:	defw l1400_fin,1400		;8b99   1400
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8b9d   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,096h,0deh,020h,091h,0f8h,0efh,09ch,0e0h,0a1h,022h	;8ba6   PRINT#1,"スク゛ナオルか゛ ありました。"
	defb 000h
l1400_fin:
;     Habia un Sugunaoru ("se cura al momento").
l1410:	defw l1410_fin,1410		;8bbc   1410
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;8bc0   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8bcb   PRINT#1,USING"##%";H(2)
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8bdb   1420
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8bdf   IF H(2)<1 THEN
	defb 020h,00eh,0aah,005h	;8be9    1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8bee   1430
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h	;8bf2   H(2)=H(2)-5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8bfe   1440
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8c02   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h,03ah	;8c0c    H(2)=0:
	defb 089h,020h,00eh,082h,005h,020h	;8c14   GOTO 1410 
	defb 03ah,0a1h,020h,00eh,082h,005h	;8c1a   ELSE 1410
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8c21   1450
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;8c25   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0ebh,0fbh,093h,0e4h,097h,0e6h,020h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0eah,097h,094h,0efh,09ch,0e0h	;8c2e   PRINT#1,"ひろうときに スク゛ナオルはきえましたか゛、"
	defb 096h,0deh,0a4h,022h	;8c46
	defb 000h
l1450_fin:
;     Al cogerlo, el Sugunaoru ha desaparecido,
l1455:	defw l1455_fin,1455		;8c4b   1455
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;8c4f   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0c0h,0deh,0d2h,0b0h,0bch,0deh,096h,0deh,020h,096h,092h,0ech,098h,09ch,0efh,09ch,0e0h,0a1h,022h	;8c58   PRINT#1,"タ゛メーシ゛か゛ かいふくしました。":
	defb 03ah	;8c70
	defb 089h,020h,00eh,0a6h,004h	;8c71   GOTO 1190
	defb 000h
l1455_fin:
;     pero te ha quitado el danio.

; Los botones
l2030:	defw l2030_fin,2030		;8c77   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8c7b   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8c92   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8c96   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8ca8    T3=1:
	defb 089h,020h,00eh,016h,008h	;8cae   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8cb4   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8cb8   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8ccd    T3=2:
	defb 089h,020h,00eh,016h,008h	;8cd3   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8cd9   2060
	defb 054h,033h,0efh,011h,03ah	;8cdd   T3=0:
	defb 08eh	;8ce2   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8ce4   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8ce8   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8cf1    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8cf6   2080
	defb 08eh	;8cfa   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8cfc   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8d00   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8d18
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8d1e   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d22   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8d33   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8d37   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8d40    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8d45   2120
	defb 08eh	;8d49   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8d4b   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8d4f   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8d5d    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8d64   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8d6a   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;8d6e   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8d7d    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8d84   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8d8a   2150
	defb 08eh	;8d8e   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8d90   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8d94   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8dab   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8daf   FOR I=1 TO 10:
	defb 083h,03ah	;8dba   NEXT:
	defb 08eh	;8dbc   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8dbe   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8dc2   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8dc6   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8dca   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;8dd9   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;8ddd   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;8de7   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;8deb   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;8df7   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;8e03   COLOR=(5,7,7,7):
	defb 083h	;8e0f   NEXT
	defb 000h
l2196_fin:

; Cual de los tres, y sus numeros
l2200:	defw l2200_fin,2200		;8e11   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;8e15   B=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8e25   2210
	defb 08ch,020h,00eh,030h,020h	;8e29   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8e2f   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;8e33   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;8e3d   READ MS$:
	defb 083h	;8e43   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;8e45   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;8e49   ON B GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;8e5b   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;8e5f   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;8e65   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;8e6b   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;8e6f   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;8e75   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;8e7b   2260
	defb 08ch,020h,00eh,026h,020h	;8e7f   RESTORE 8230
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8e85   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8e89   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8e94   READ E(I):
	defb 083h,03ah	;8e9b   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;8e9d   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;8ea8   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;8eac   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;8ec0   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;8ed2   2290
	defb 08dh,020h,00eh,0f4h,001h	;8ed6   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;8edc   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;8ee0   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;8eeb   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8eef   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;8ef8   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;8f0f   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8f13   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;8f1c   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;8f31   2320
	defb 042h,0efh,042h,0f2h,012h	;8f35   B=B-1
	defb 000h
l2320_fin:
l2325:	defw l2325_fin,2325		;8f3b   2325
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8f3f   PUTSPRITE 1,(0,215)
	defb 000h
l2325_fin:
l2330:	defw l2330_fin,2330		;8f4b   2330
	defb 041h,0efh,0ddh,028h,011h,029h	;8f4f   A=USR(0)
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;8f56   2340
	defb 0d6h,028h,042h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,042h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h	;8f5a   COPY(B*64,0)-(B*64+63,63),1 TO (40,48),0
	defb 020h,0d9h,020h,028h,00fh,028h,02ch,00fh,030h,029h,02ch,011h	;8f72
	defb 000h
l2340_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;8f7f   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8f83   FOR I=1 TO 100:
	defb 083h	;8f8e   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;8f90   2370
	defb 054h,053h,0efh,011h,03ah	;8f94   TS=0:
	defb 053h,031h,0efh,012h,03ah	;8f99   S1=1:
	defb 053h,032h,0efh,012h,03ah	;8f9e   S2=1:
	defb 042h,041h,0efh,012h	;8fa3   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;8fa8   2380
	defb 03ah,08fh,0e6h	;8fac   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;8fb0   2390
	defb 03ah,08fh,0e6h	;8fb4   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;8fb8   2430
	defb 08dh,020h,00eh,0f4h,001h	;8fbc   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;8fc2   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8fc6   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;8fde
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;8fe5   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8fe9   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9001
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9008   2460
	defb 059h,0efh,012h,03ah	;900c   Y=1:
	defb 059h,031h,0efh,015h,03ah	;9010   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9015   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;902c   2470
	defb 03ah,08fh,0e6h	;9030   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9034   2480
	defb 08dh,020h,00eh,02ah,008h	;9038   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;903e   2490
	defb 08dh,020h,00eh,0eeh,007h	;9042   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;9048   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;904c   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9061   2510
	defb 08dh,020h,00eh,0d6h,001h	;9065   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;906b   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;906f   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9085   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;9089   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9094   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9098   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;90a9   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;90ad   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;90bd    2570
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;90c2   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90c6   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;90cf   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 044h,0efh,011h,03ah	;90e6   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;90ea   GOTO 4080
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;90f0   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;90f4   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;90fb   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;9104   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2580:	defw l2580_fin,2580		;911b   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;911f   FOR I=1 TO 100:
	defb 083h	;912a   NEXT
	defb 000h
l2580_fin:

; La musica del campo otra vez
l2581:	defw l2581_fin,2581		;912c   2581
	defb 05fh,053h,04fh,055h,054h,028h,019h,02ch,011h,029h	;9130   _SOUT(8,0)
	defb 000h
l2581_fin:

; Ha escapado: otra vez al mapa
l2585:	defw l2585_fin,2585		;913b   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;913f   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;9155   2590
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;9159   XY=XY+50*7
	defb 000h
l2590_fin:
l2591:	defw l2591_fin,2591		;9164   2591
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;9168   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;9180
	defb 000h
l2591_fin:
l2592:	defw l2592_fin,2592		;9182   2592
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;9186   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;919e
	defb 000h
l2592_fin:
l2593:	defw l2593_fin,2593		;91a0   2593
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;91a4   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;91ac   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;91c4
	defb 000h
l2593_fin:
l2595:	defw l2595_fin,2595		;91cd   2595
	defb 089h,020h,00eh,018h,001h	;91d1   GOTO 280
	defb 000h
l2595_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;91d7   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;91db   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;91e5   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;91e9   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;91f2   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;9205   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9209   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;9214   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9218   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9230
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9237   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;923b   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9245   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9249   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9261
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9272   2650
	defb 083h,03ah	;9276   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;9278   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9290
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;92a2   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;92a6   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;92b0   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;92b4   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;92cc
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;92e4
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;92f1   2680
	defb 083h	;92f5   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;92f7   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;92fb   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9305   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9309   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9321
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9328   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;932c   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9344
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;9358   2730
	defb 083h	;935c   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;935e   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9362   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;937a
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9381   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9385   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;938d   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9395   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;939d   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;93a3   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;93a7   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;93b2   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;93b6   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;93bf    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;93c4   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;93c8   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;93d1   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;93e6   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;93ec   3030
	defb 08ch,020h,00eh,03ah,020h	;93f0   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;93f6   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;93fa   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9408   READ V:
	defb 083h	;940c   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;940e   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9412   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;941b   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;942e   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9432   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3050:	defw l3050_fin,3050		;943d   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9441   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9459
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9460   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9464   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;947c
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;948d   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9491   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;94a9
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;94b0   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;94b4   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;94cc
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;94dd   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;94e1   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;94f9
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9500   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9504   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;951c
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;952d   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9531   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9549
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9553   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9557   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;956f
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9576   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;957a   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9592
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9599   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;959d   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;95b5
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;95bf   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;95c3   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;95db
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;95e2   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;95e6   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;95ef   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;95f7   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;95ff   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9605   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9609   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;961b   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;961f   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;962a   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;962e   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9646
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9651   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9655   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;966d
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9672   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9676   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;968e
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;969a   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;969e   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;96b6
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;96bb   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;96bf   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;96d7
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;96df   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;96e3   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;96fb
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;9700   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9704   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;970f   3520
	defb 08eh	;9713   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9715   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9719   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3590:	defw l3590_fin,3590		;972a   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;972e   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9737   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!
l3600:	defw l3600_fin,3600		;974a   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;974e   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;975a   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;975e   _SOUT(&H24)
	defb 000h
l3605_fin:

; Guarda lo que hay debajo del rayo
l3610:	defw l3610_fin,3610		;9769   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;976d   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9785
	defb 000h
l3610_fin:

; Le toca al enemigo: un rayo que baja
l3620:	defw l3620_fin,3620		;978f   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9793   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;979d   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;97a1   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;97b9
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;97c9   3640
	defb 083h	;97cd   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;97cf   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;97d3   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;97dd   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;97e1   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;97f9
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9800   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9804   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;981c
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;982c   3680
	defb 083h	;9830   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9832   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9836   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9841   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9845   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;985d
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;986d   3710
	defb 083h	;9871   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9873   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9877   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9886   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;988a   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;98a2
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;98b8   3740
	defb 083h	;98bc   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;98be   3750
	defb 089h,020h,00eh,09ah,010h	;98c2   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;98c8   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;98cc   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;98da   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;98de   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;98e9   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;98ed   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;98fd   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;990c   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9910   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9928
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;993f   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9943   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;994c   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9955   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;995b   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;995f   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9970    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9975   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;9979   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9982    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9987   3940
	defb 083h	;998b   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;998d   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9991   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;999c   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;99a3   3970
	defb 08eh	;99a7   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;99a9   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;99ad   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;99c3   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;99c7   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;99d8   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;99dc   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;99e9    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;99ee   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;99f2   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;99fb   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;9a13
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;9a15   4020
	defb 044h,0efh,011h,03ah	;9a19   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9a1d   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;9a23   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9a27   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;9a32   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9a36   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9a4e   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9a56    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9a5c   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;9a60   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9a78   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9a7c   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9a85    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9a8a   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;9a90   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9a94   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;9aab   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9aaf   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9ab7    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;9abd   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9ac1   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9aca   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9ae2
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;9ae8   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9aec   FOR I=1 TO 100:
	defb 083h	;9af7   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;9af9   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;9afd   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;9b09   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9b0d   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;9b18    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9b1d   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9b21   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;9b37   4120
	defb 089h,020h,00eh,0cah,00dh	;9b3b   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9b41   4130
	defb 08dh,020h,00eh,01eh,00fh	;9b45   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9b4b   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9b4f   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;9b58   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica del campo otra vez
l4145:	defw l4145_fin,4145		;9b6a   4145
	defb 05fh,053h,04fh,055h,054h,028h,019h,029h	;9b6e   _SOUT(8)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;9b77   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9b7b   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;9b84   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9b9c
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;9ba2   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;9ba6   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9bb7   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;9bc6    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;9bd3   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9bd7   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9be0   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;9bf3   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9bf7   FOR I=1 TO 100:
	defb 083h	;9c02   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;9c04   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9c08   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4185:	defw l4185_fin,4185		;9c1e   4185
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9c22   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;9c33   IF A>5 THEN
	defb 020h,00eh,01eh,00ah	;9c3a    2590
	defb 000h
l4185_fin:
l4200:	defw l4200_fin,4200		;9c3f   4200
	defb 042h,041h,0efh,013h,03ah	;9c43   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9c48   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;9c51   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;9c69
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4210:	defw l4210_fin,4210		;9c6c   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9c70   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;9c79   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;9c91
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;9c99   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;9c9d   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;9ca3   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;9ca9   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9cad   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9cbb    2590
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;9cc0   4240
	defb 089h,020h,00eh,0a2h,012h	;9cc4   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;9cca   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;9cce   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9ce5   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9ce9   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;9cfa   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;9cfe   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;9d09    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;9d0e   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9d12   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;9d1b   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;9d33   4290
	defb 089h,020h,00eh,008h,011h	;9d37   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;9d3d   4300
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9d41   D2=INT((E(3)-H(10)*RND(1))/10)
	defb 0f4h,00fh,00ah,029h	;9d59
	defb 000h
l4300_fin:

; Ruido del golpe
l4305:	defw l4305_fin,4305		;9d5e   4305
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9d62   _SOUT(&H2D)
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;9d6d   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9d71   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9d7a    D=1:
	defb 089h,020h,00eh,0eah,010h	;9d7f   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9d85   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9d89   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9da1
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9da5   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9dad    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9db3   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9db7   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9dc0   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9dd8
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;9dde   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9de2   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9dee   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9df9    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9dfe   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9e02   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9e0b   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9e1b   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9e1f   FOR I=1 TO 100:
	defb 083h	;9e2a   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;9e2c   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9e30   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;9e46   4380
	defb 089h,020h,00eh,056h,009h	;9e4a   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;9e50   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;9e54   '●●●● RANDAR USE OPTION
	defb 04eh	;9e6c
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;9e6e   4400
	defb 08dh,020h,00eh,0d6h,001h	;9e72   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;9e78   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;9e7c   IF H(9) THEN
	defb 020h,00eh,076h,011h	;9e84    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;9e89   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e8d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;9e96   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;9eac   4430
	defb 08bh,020h,042h,041h,020h,0dah	;9eb0   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;9eb6    4360 
	defb 03ah,0a1h,020h,00eh,0a6h,004h	;9ebb   ELSE 1190
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;9ec2   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9ec6   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;9ecf   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;9ee4   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ee8   FOR I=1 TO 100:
	defb 083h	;9ef3   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;9ef5   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;9ef9   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;9f05   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;9f0f    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;9f14   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;9f18   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;9f21   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;9f30   4510
	defb 089h,020h,00eh,0a2h,012h	;9f34   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;9f3a   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;9f3e   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;9f54   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;9f5d   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;9f66   4530
	defb 089h,020h,00eh,09eh,011h	;9f6a   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;9f70   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f74   FOR I=1 TO 100:
	defb 083h,03ah	;9f7f   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;9f81   GOTO 1190
	defb 000h
l4540_fin:

; Naoruze: baja el danio de cinco en cinco hasta cero
l4770:	defw l4770_fin,4770		;9f87   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;9f8b   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;9f99   4780
	defb 041h,0efh,048h,028h,013h,029h	;9f9d   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;9fa4   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;9fa8   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;9fb2    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;9fb7   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;9fbb   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;9fc7   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;9fd1    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;9fd9   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;9fdd   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;9fe8   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;9ff8   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;9ffe   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a002   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a00b   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a023
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a02f   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a033   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a03b    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a040   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a046   4840
	defb 08bh,020h,042h,041h,0efh,013h,020h,0dah	;a04a   IF BA=2 THEN
	defb 020h,00eh,014h,00ah,020h	;a052    2580 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a057   ELSE 4540
	defb 000h
l4840_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a05e   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a062   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a078   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a07c   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a085   PRINT#1,"100%"
	defb 000h
l5110_fin:

; El fondo se pone azul
l5120:	defw l5120_fin,5120		;a090   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h	;a094   COLOR=(0,5,0,0)
	defb 000h
l5120_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5130:	defw l5130_fin,5130		;a0a0   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a0a4   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a0af   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a0b3   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a0c2   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;a0d1   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a0d5   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a0ed
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;a104   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a108   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a111   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a11a   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a120   5170
	defb 083h	;a124   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a126   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a12a   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;a135   FOR I=1 TO 2000:
	defb 083h	;a141   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;a143   5176
	defb 05fh,043h,04ch,052h,053h,044h	;a147   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;a14e   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;a152   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;a15f   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a163   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;a179   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;a17d   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a195
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;a197   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a19b   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a1a3   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a1a7   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a1bf
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a1d8   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a1dc   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;a1f4
	defb 00fh,011h,029h	;a20c
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a210   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a214   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a22c
	defb 00fh,019h,029h	;a244
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a248   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a24c   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a264
	defb 00fh,021h,029h	;a27c
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;a280   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;a284   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;a291   5580
	defb 0b4h,020h,023h,013h	;a295   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;a29a   5590
	defb 08eh	;a29e   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a2a0   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a2a4   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a2ba   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a2be   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a2d7   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a2db   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a2e3   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a2e7   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a2ff
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a318   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a31c   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;a334
	defb 00fh,011h,029h	;a34c
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a350   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a354   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a36c
	defb 00fh,019h,029h	;a384
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a388   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a38c   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a3a4
	defb 00fh,021h,029h	;a3bc
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;a3c0   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h,02ch,058h,059h	;a3c4   INPUT#2,T1,T2,M4,XY
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;a3d4   5680
	defb 0b4h,020h,023h,013h	;a3d8   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a3dd   5690
	defb 08eh	;a3e1   RETURN
	defb 000h
l5690_fin:

; Ha llegado al pueblo o a la cueva
l5700:	defw l5700_fin,5700		;a3e3   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;a3e7   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:

; Quita el sprite, baja la musica y guarda la partida
l5705:	defw l5705_fin,5705		;a3fd   5705
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;a401   PUTSPRITE 1,(0,215)
	defb 000h
l5705_fin:
l5710:	defw l5710_fin,5710		;a40d   5710
	defb 08dh,020h,00eh,06ch,020h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;a411   GOSUB 8300 '♦♦♦♦
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;a41f   5715
	defb 08dh,020h,00eh,07ch,015h	;a423   GOSUB 5500
	defb 000h
l5715_fin:

; Ha llegado al pueblo o a la cueva
l5720:	defw l5720_fin,5720		;a429   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a42d   ON ERROR GOTO 5800
	defb 000h
l5720_fin:

; En la casilla D177 esta la cueva
l5730:	defw l5730_fin,5730		;a437   5730
	defb 08bh,020h,058h,059h,0efh,00ch,077h,0d1h,020h,0dah	;a43b   IF XY=&HD177 THEN
	defb 020h,08ah,020h,022h,053h,049h,05ah,02dh,043h,02eh,042h,041h,053h,022h	;a445    RUN "SIZ-C.BAS"
	defb 000h
l5730_fin:

; En las demas, el pueblo
l5740:	defw l5740_fin,5740		;a454   5740
	defb 08ah,020h,022h,053h,049h,05ah,02dh,054h,02eh,042h,041h,053h,022h	;a458   RUN "SIZ-T.BAS"
	defb 000h
l5740_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;a466   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;a46a   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;a47b   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a47f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;a488   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;a49d   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a4a1   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;a4aa   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;a4c3   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a4c7   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;a4d0   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;a4e8   5840
	defb 0a7h,020h,00eh,0dah,016h	;a4ec   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;a4f2   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a4f6   FOR I=1 TO 100:
	defb 083h	;a501   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;a503   5860
	defb 041h,024h,0efh,0ech	;a507   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;a50c   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a510   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;a51d    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;a522   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;a529   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a52d   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;a536    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a53b   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a53f   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;a555   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a559   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;a563   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a569   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;a56d   '●●●● PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a580   8010
	defb 084h,020h,034h,02ch,037h,02ch,032h,02ch,020h,032h,02ch,034h,02ch,030h,02ch,020h,033h,02ch,031h,02ch,030h,02ch,020h,035h	;a584   DATA 4,7,2, 2,4,0, 3,1,0, 5,3,1, 7,7,7, 5,0,0, 7,6,0, 5,4,3
	defb 02ch,033h,02ch,031h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;a59c
	defb 030h,02ch,020h,035h,02ch,034h,02ch,033h	;a5b4
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a5bd   8020
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a5c1   DATA 5,5,5, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a5d9
	defb 030h	;a5f1
	defb 000h
l8020_fin:

; El cursor y los dos sprites de Randar
l8030:	defw l8030_fin,8030		;a5f3   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a5f7   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;a60b   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a60f   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a627
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;a638   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;a63c   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a654
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;a65e   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;a662   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;a67a
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;a693   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;a697   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;a6af
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a6c8   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;a6cc   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;a6e4
	defb 043h	;a6fc
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;a6fe   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;a702   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;a71a
	defb 046h	;a732
	defb 000h
l8080_fin:

; Tablas de dibujo
l8090:	defw l8090_fin,8090		;a734   8090
	defb 03ah,08fh,0e6h	;a738   '
	defb 000h
l8090_fin:

; Sus colores, linea a linea. El segundo esta escrito en hexadecimal sin decirlo: 69 y 70 son numeros normales
l8100:	defw l8100_fin,8100		;a73c   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a740   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;a758
	defb 034h	;a770
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;a772   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;a776   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;a78e
	defb 035h	;a7a6
	defb 000h
l8110_fin:

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8200:	defw l8200_fin,8200		;a7a8   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;a7ac   '●●●● M.S DATA
	defb 000h
l8200_fin:

; モスラーヤ: 32 puntos, ataque 40, defensa 50, falla el 40 %
l8210:	defw l8210_fin,8210		;a7bd   8210
	defb 084h,020h,030h,02ch,033h,032h,02ch,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,035h,030h,02ch,020h	;a7c1   DATA 0,32,40,0,0,0,100,50, 0,20, 1,0,0,40,        64,80,4
	defb 030h,02ch,032h,030h,02ch,020h,031h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,036h	;a7d9
	defb 034h,02ch,038h,030h,02ch,034h	;a7f1
	defb 000h
l8210_fin:

; アイスル: 40 puntos, ataque 56, defensa 68, falla el 45 %
l8220:	defw l8220_fin,8220		;a7f8   8220
	defb 084h,020h,030h,02ch,034h,030h,02ch,035h,036h,02ch,030h,02ch,030h,02ch,030h,02ch,020h,039h,038h,02ch,036h,038h,02ch,020h	;a7fc   DATA 0,40,56,0,0,0, 98,68, 2, 0,1,0,0,45,         64,80,4
	defb 032h,02ch,020h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,034h,035h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h	;a814
	defb 034h,02ch,038h,030h,02ch,034h	;a82c
	defb 000h
l8220_fin:

; オクトハス・ミニ: 56 puntos, ataque 72, defensa 85, falla el 15 %
l8230:	defw l8230_fin,8230		;a833   8230
	defb 084h,020h,030h,02ch,035h,036h,02ch,037h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,020h,039h,035h,02ch,038h,035h,02ch,02dh	;a837   DATA 0,56,72,0,0,0, 95,85,-5,15,1,0,0,15,         64,72,5
	defb 035h,02ch,031h,035h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,035h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h,036h	;a84f
	defb 034h,02ch,037h,032h,02ch,035h	;a867
	defb 000h
l8230_fin:

; Los nombres de los tres enemigos
l8240:	defw l8240_fin,8240		;a86e   8240
	defb 084h,020h,0d3h,0bdh,0d7h,0b0h,0d4h,02ch,0b1h,0b2h,0bdh,0d9h,02ch,0b5h,0b8h,0c4h,0cah,0dfh,0bdh,0a5h,0d0h,0c6h	;a872   DATA モスラーヤ,アイスル,オクトハ゜ス・ミニ
	defb 000h
l8240_fin:
;     Mosuraaya
;     Aisuru
;     Octopus Mini

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;a889   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;a88d   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;a8a0   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;a8a4   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;a8bc
	defb 000h
l8260_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;a8c6   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;a8ca   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;a8dc   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;a8e0   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;a8f0   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;a8f4   FOR I=1 TO 600:
	defb 083h	;a900   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;a902   8330
	defb 05fh,043h,04ch,052h,053h,044h	;a906   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;a90d   8340
	defb 08eh	;a911   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;a913
