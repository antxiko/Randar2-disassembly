; RANDAR II - MSX2 (COMPILE, 1989) - ANK-C.BAS: la base del Planeta Oscuro, 649 lineas
; Es el fichero ANK-C.BAS. El mismo programa, solo en texto: src/ank_c.bas. Generado por tools/programa.py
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
;   TJ    si la frase se escribe de golpe o letra a letra
;   TM    los segundos que quedan para salir de Ankoku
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


; La base del Planeta Oscuro
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●            1989   RANDAR  2
	defb 031h,039h,038h,039h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●●●●●●            [ ANK-C.BAS ]
	defb 05bh,020h,041h,04eh,04bh,02dh,043h,02eh,042h,041h,053h,020h,05dh	;804a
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
	defb 0cfh,020h,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h	;80a0   BLOAD "E-5.COM",S
	defb 000h
l42_fin:

; Los enemigos y los retratos de Curry, Josephine y Randar
l43:	defw l43_fin,43		;80ae   43
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80b2   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch	;80c2   COPY(64,0)-(127,79),2 TO (64,64),1
	defb 00fh,040h,029h,02ch,012h	;80da
	defb 000h
l43_fin:
l45:	defw l45_fin,45		;80e0   45
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e4   SETPAGE,3:
	defb 09fh,03ah	;80ec   CLS:
	defb 0cfh,020h,022h,043h,02dh,041h,04eh,04bh,02eh,043h,04fh,04dh,022h,02ch,053h	;80ee   BLOAD "C-ANK.COM",S
	defb 000h
l45_fin:
l46:	defw l46_fin,46		;80fe   46
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8102   _BIRON(3,0,2,0)
	defb 000h
l46_fin:
l50:	defw l50_fin,50		;8112   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8116   SETPAGE,3:
	defb 09fh,03ah	;811e   CLS:
	defb 0cfh,020h,022h,04bh,052h,04ah,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,041h	;8120   BLOAD "KRJ.COM",S,&H4100
	defb 000h
l50_fin:
l51:	defw l51_fin,51		;8132   51
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,041h,02ch,014h,02ch,011h,029h,03ah	;8136   _BIRON(3,&H4100,3,0):
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0c0h,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,011h,02ch,00fh	;8148   COPY(128,0)-(192,63),3 TO (0,144),1
	defb 090h,029h,02ch,012h	;8160
	defb 000h
l51_fin:
l52:	defw l52_fin,52		;8165   52
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,080h,02ch	;8169   COPY(64,0)-(127,79),3 TO (128,0),3
	defb 011h,029h,02ch,014h	;8181
	defb 000h
l52_fin:
l56:	defw l56_fin,56		;8186   56
	defb 0d2h,050h,041h,047h,045h,02ch,013h	;818a   SETPAGE,2
	defb 000h
l56_fin:
l57:	defw l57_fin,57		;8192   57
	defb 0d6h,028h,00fh,070h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,0b0h	;8196   COPY(112,16)-(127,31),2 TO (176,16),2
	defb 02ch,00fh,010h,029h,02ch,013h	;81ae
	defb 000h
l57_fin:
l58:	defw l58_fin,58		;81b5   58
	defb 0afh,028h,00fh,0b2h,02ch,00fh,012h,029h,0f2h,028h,00fh,0bch,02ch,00fh,01ch,029h,02ch,011h,02ch,042h,046h	;81b9   LINE(178,18)-(188,28),0,BF
	defb 000h
l58_fin:
l60:	defw l60_fin,60		;81cf   60
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,014h	;81d3   COPY "WAPON.BG" TO (0,0),3
	defb 000h
l60_fin:
l61:	defw l61_fin,61		;81ea   61
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,0c0h,02ch,00fh,030h,029h,02ch,013h	;81ee   COPY "F-COM.BG" TO (192,48),2
	defb 000h
l61_fin:
l62:	defw l62_fin,62		;8207   62
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,020h,029h,02ch,014h	;820b   COPY "ITEM.BG" TO (0,32),3
	defb 000h
l62_fin:

; El mapa
l65:	defw l65_fin,65		;8222   65
	defb 0cfh,020h,022h,043h,02dh,041h,04eh,04bh,02eh,04dh,041h,050h,022h	;8226   BLOAD "C-ANK.MAP"
	defb 000h
l65_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;8234   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8238   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8240   80
	defb 0cdh,0b7h,0efh,013h,03ah	;8244   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;8249   DIM H(35),E(15)
	defb 000h
l80_fin:

; Lee la partida; la entrada esta abierta
l85:	defw l85_fin,85		;8257   85
	defb 08dh,020h,00eh,0e0h,015h,03ah	;825b   GOSUB 5600:
	defb 058h,059h,0efh,00ch,040h,0d8h	;8261   XY=&HD840
	defb 000h
l85_fin:
l86:	defw l86_fin,86		;8268   86
	defb 098h,020h,00ch,00eh,0d8h,02ch,00fh,01bh	;826c   POKE &HD80E,27
	defb 000h
l86_fin:

; Sin la Dark Light entra la rutina que pinta a oscuras; con ella, la normal
l90:	defw l90_fin,90		;8275   90
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;8279   BLOAD "HM1.BIN"
	defb 000h
l90_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;8285   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8289   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Las dos rutinas en codigo maquina, y el azar
l110:	defw l110_fin,110		;8297   110
	defb 097h,0ddh,020h,012h,0efh,00ch,020h,0cah	;829b   DEFUSR 1=&HCA20
	defb 000h
l110_fin:

; Las rutinas y la entrada
l115:	defw l115_fin,115		;82a4   115
	defb 097h,0ddh,020h,011h,0efh,00ch,050h,0cdh	;82a8   DEFUSR 0=&HCD50
	defb 000h
l115_fin:
l116:	defw l116_fin,116		;82b1   116
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;82b5   A=USR(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;82bc   A=RND(-TIME)
	defb 000h
l116_fin:
l120:	defw l120_fin,120		;82c5   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,043h,052h,04fh,04fh,04ch,020h,044h,041h,054h,041h	;82c9   '●●●● SCROOL DATA
	defb 000h
l120_fin:

; Desde que casilla se pinta el mapa
l130:	defw l130_fin,130		;82dd   130
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;82e1   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;82f9
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;82fb   140
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;82ff   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8317
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8319   150
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;831d   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8325   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;833d
	defb 000h
l150_fin:

; El motor decide lo deprisa que se anda: de 2 a 16 puntos por paso
l160:	defw l160_fin,160		;8346   160
	defb 095h,020h,048h,028h,00fh,00fh,029h,020h,089h,020h,00eh,0a1h,000h,02ch,00eh,0a1h,000h,02ch,00eh,0a2h,000h,02ch,00eh,0a3h	;834a   ON H(15) GOTO 161,161,162,163,164
	defb 000h,02ch,00eh,0a4h,000h	;8362
	defb 000h
l160_fin:
l161:	defw l161_fin,161		;8368   161
	defb 041h,0efh,013h,03ah	;836c   A=2:
	defb 042h,0efh,019h,03ah	;8370   B=8:
	defb 089h,020h,00eh,0aah,000h	;8374   GOTO 170
	defb 000h
l161_fin:
l162:	defw l162_fin,162		;837a   162
	defb 041h,0efh,015h,03ah	;837e   A=4:
	defb 042h,0efh,015h,03ah	;8382   B=4:
	defb 089h,020h,00eh,0aah,000h	;8386   GOTO 170
	defb 000h
l162_fin:
l163:	defw l163_fin,163		;838c   163
	defb 041h,0efh,019h,03ah	;8390   A=8:
	defb 042h,0efh,013h,03ah	;8394   B=2:
	defb 089h,020h,00eh,0aah,000h	;8398   GOTO 170
	defb 000h
l163_fin:
l164:	defw l164_fin,164		;839e   164
	defb 041h,0efh,00fh,010h,03ah	;83a2   A=16:
	defb 042h,0efh,012h	;83a7   B=1
	defb 000h
l164_fin:
l170:	defw l170_fin,170		;83ab   170
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;83af   POKE &HCA12,A:
	defb 098h,020h,00ch,013h,0cah,02ch,011h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;83b7   POKE &HCA13,0         'スクロール スヒ゜ート゛
	defb 020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh	;83cf
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;83d7   180
	defb 098h,020h,00ch,014h,0cah,02ch,042h,03ah	;83db   POKE &HCA14,B:
	defb 050h,0efh,012h	;83e3   P=1
	defb 000h
l180_fin:

; Los colores
l200:	defw l200_fin,200		;83e7   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;83eb   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;83fd   210
	defb 08ch,020h,00eh,040h,01fh	;8401   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8407   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;840b   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;8416   READ A,B,C
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;841e   230
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;8422   COLOR=(I,A,B,C):
	defb 083h	;842e   NEXT
	defb 000h
l230_fin:

; Los tres sprites: el cursor y Randar, en dos colores por linea
l240:	defw l240_fin,240		;8430   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8434   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8447   250
	defb 08ch,020h,00eh,05eh,01fh	;844b   RESTORE 8030
	defb 000h
l250_fin:
l255:	defw l255_fin,255		;8451   255
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;8455   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;845f   B$=""
	defb 000h
l255_fin:
l260:	defw l260_fin,260		;8465   260
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;8469   FOR I=1 TO 32
	defb 000h
l260_fin:
l265:	defw l265_fin,265		;8474   265
	defb 087h,020h,041h,024h,03ah	;8478   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;847d   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l265_fin:
l270:	defw l270_fin,270		;8493   270
	defb 083h,03ah	;8497   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;8499   SPRITE$(J)=B$:
	defb 083h	;84a2   NEXT
	defb 000h
l270_fin:
l271:	defw l271_fin,271		;84a4   271
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,013h,03ah	;84a8   FOR J=1 TO 2:
	defb 041h,024h,0efh,022h,022h	;84b2   A$=""
	defb 000h
l271_fin:
l272:	defw l272_fin,272		;84b8   272
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;84bc   FOR I=1 TO 16:
	defb 087h,020h,041h	;84c7   READ A
	defb 000h
l272_fin:
l273:	defw l273_fin,273		;84cb   273
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;84cf   A$=A$+CHR$(A):
	defb 083h	;84db   NEXT
	defb 000h
l273_fin:
l274:	defw l274_fin,274		;84dd   274
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;84e1   COLORSPRITE$(J)=A$:
	defb 083h	;84eb   NEXT
	defb 000h
l274_fin:

; La musica del campo
l275:	defw l275_fin,275		;84ed   275
	defb 05fh,053h,04fh,055h,054h,028h,01ah,02ch,011h,029h	;84f1   _SOUT(9,0)
	defb 000h
l275_fin:

; Le dice a la rutina de pintar el mapa desde que casilla empieza
l280:	defw l280_fin,280		;84fc   280
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;8500   '●●●● PUT MAP
	defb 000h
l280_fin:
l281:	defw l281_fin,281		;8510   281
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h,0f3h,018h	;8514   XY=XY+50*7
	defb 000h
l281_fin:
l282:	defw l282_fin,282		;851f   282
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,012h,02ch,013h,029h	;8523   A=VAL("&H"+MID$(HEX$(XY),1,2))
	defb 029h	;853b
	defb 000h
l282_fin:
l283:	defw l283_fin,283		;853d   283
	defb 042h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,083h,028h,0ffh,09bh,028h,058h,059h,029h,02ch,014h,02ch,013h,029h	;8541   B=VAL("&H"+MID$(HEX$(XY),3,2))
	defb 029h	;8559
	defb 000h
l283_fin:
l284:	defw l284_fin,284		;855b   284
	defb 098h,020h,00ch,006h,0cah,02ch,042h,03ah	;855f   POKE &HCA06,B:
	defb 098h,020h,00ch,007h,0cah,02ch,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,03ah,08fh,0e6h,0bdh,0b8h,0dbh,0b0h,0d9h	;8567   POKE &HCA07,A         'スクロール カイシ チテン
	defb 020h,0b6h,0b2h,0bch,020h,0c1h,0c3h,0ddh	;857f
	defb 000h
l284_fin:

; Ensenia el mapa subiendo siete filas
l285:	defw l285_fin,285		;8588   285
	defb 041h,0efh,0ffh,097h,028h,00ch,012h,0cah,029h,03ah	;858c   A=PEEK(&HCA12):
	defb 042h,0efh,0ffh,097h,028h,00ch,014h,0cah,029h	;8596   B=PEEK(&HCA14)
	defb 000h
l285_fin:
l290:	defw l290_fin,290		;85a0   290
	defb 098h,020h,00ch,012h,0cah,02ch,00fh,010h,03ah	;85a4   POKE &HCA12,16:
	defb 098h,020h,00ch,014h,0cah,02ch,012h,03ah	;85ad   POKE &HCA14,1:
	defb 098h,020h,00ch,00fh,0cah,02ch,012h	;85b5   POKE &HCA0F,1
	defb 000h
l290_fin:
l295:	defw l295_fin,295		;85bd   295
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,018h,03ah	;85c1   FOR I=1 TO 7:
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;85cb   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;85d4   XY=XY-50
	defb 000h
l295_fin:

; Lo mismo hacia abajo. No se llega nunca
l300:	defw l300_fin,300		;85dd   300
	defb 043h,0efh,0ddh,012h,028h,011h,029h,03ah	;85e1   C=USR1(0):
	defb 083h	;85e9   NEXT
	defb 000h
l300_fin:

; Pone a Randar en medio
l320:	defw l320_fin,320		;85eb   320
	defb 098h,020h,00ch,012h,0cah,02ch,041h,03ah	;85ef   POKE &HCA12,A:
	defb 098h,020h,00ch,014h,0cah,02ch,042h	;85f7   POKE &HCA14,B
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;85ff   330
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,047h,029h,02ch,02ch,012h	;8603   PUTSPRITE 1,(64,71),,1
	defb 000h
l330_fin:

; Al entrar baja la persiana: no se puede salir
l335:	defw l335_fin,335		;8613   335
	defb 08bh,020h,054h,04ah,020h,0dah	;8617   IF TJ THEN
	defb 020h,00eh,0bch,002h	;861d    700
	defb 000h
l335_fin:
l336:	defw l336_fin,336		;8622   336
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;8626   FOR I=1 TO 200:
	defb 083h	;8631   NEXT
	defb 000h
l336_fin:
l340:	defw l340_fin,340		;8633   340
	defb 0d6h,028h,00fh,070h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;8637   COPY(112,16)-(127,31),2 TO (64,56),0:
	defb 02ch,00fh,038h,029h,02ch,011h,03ah	;864f
	defb 098h,020h,00ch,00eh,0d8h,02ch,00fh,017h	;8656   POKE &HD80E,23
	defb 000h
l340_fin:
l341:	defw l341_fin,341		;865f   341
	defb 042h,024h,0efh,022h,0bch,0ach,0afh,0c0h,0b0h,096h,0deh,020h,0e4h,09ch,0deh,0e0h,0e9h,0e3h,0deh,052h,0e0h,0deh,08fh,09ch	;8663   B$="シャッターか゛ とし゛たのて゛Rた゛っしゅつて゛きません。E"
	defb 08dh,0e2h,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h,045h,022h	;867b
	defb 000h
l341_fin:
;     La persiana se ha cerrado: / no hay salida.
l345:	defw l345_fin,345		;8687   345
	defb 08dh,020h,00eh,06ch,007h,03ah	;868b   GOSUB 1900:
	defb 054h,04ah,0efh,012h,03ah	;8691   TJ=1:
	defb 089h,020h,00eh,0a6h,004h	;8696   GOTO 1190
	defb 000h
l345_fin:

; El menu: mirar y curarse
l350:	defw l350_fin,350		;869c   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;86a0   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;86b5   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;86b9   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;86d1
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;86d8   370
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;86dc   COPY(192,48)-(255,71),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;86f4
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;86fb   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;86ff   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8715   390
	defb 059h,0efh,012h,03ah	;8719   Y=1:
	defb 059h,031h,0efh,013h,03ah	;871d   Y1=2:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;8722   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;8739   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;873e   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8742   FOR I=1 TO 50:
	defb 083h	;874d   NEXT
	defb 000h
l410_fin:

; Se elige
l420:	defw l420_fin,420		;874f   420
	defb 08dh,020h,00eh,02ah,008h	;8753   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8759   430
	defb 08dh,020h,00eh,0eeh,007h	;875d   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8763   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;8767   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8776   450
	defb 089h,020h,00eh,0a4h,001h	;877a   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8780   460
	defb 08dh,020h,00eh,0d6h,001h,03ah	;8784   GOSUB 470:
	defb 089h,020h,00eh,0bch,002h	;878a   GOTO 700
	defb 000h
l460_fin:

; Cierra el menu
l470:	defw l470_fin,470		;8790   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8794   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;87a6   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87aa   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;87b6   490
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;87ba   COPY(192,144)-(255,207),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;87d2
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;87d9   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;87dd   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;87f3   510
	defb 08eh	;87f7   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;87f9   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;87fd   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;880f   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;8813   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;882b
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8832   540
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,04ch	;8836   COPY(192,112)-(231,135),2 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;884e
	defb 059h,0efh,012h	;8855   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8859   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;885d   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8874   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8878   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8889   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;888d   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;889b    Y=1:
	defb 089h,020h,00eh,026h,002h	;88a0   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;88a6   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;88aa   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;88b8    Y=2:
	defb 089h,020h,00eh,026h,002h	;88bd   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;88c3   590
	defb 08dh,020h,00eh,0eeh,007h	;88c7   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;88cd   600
	defb 08bh,020h,054h,033h,020h,0dah	;88d1   IF T3 THEN
	defb 020h,08eh	;88d7    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;88da   610
	defb 089h,020h,00eh,030h,002h	;88de   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;88e4   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;88e8   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;88f9   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;88fd   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8909   640
	defb 08dh,020h,00eh,0d6h,001h	;890d   GOSUB 470
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8913   650
	defb 095h,020h,059h,020h,089h,020h,00eh,07eh,004h,02ch,00eh,026h,011h	;8917   ON Y GOTO 1150,4390
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8925   660
	defb 089h,020h,00eh,094h,002h	;8929   GOTO 660
	defb 000h
l660_fin:

; Los cursores andan; el boton abre el menu
l700:	defw l700_fin,700		;892f   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh	;8933   '●●●● STICK
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8941   710
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8945   S=STICK(0) OR STICK(1)
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;8955   720
	defb 08bh,020h,053h,020h,0dah	;8959   IF S THEN
	defb 020h,00eh,020h,003h	;895e    800
	defb 000h
l720_fin:

; Con la cuenta atras en marcha no se abre el menu
l730:	defw l730_fin,730		;8963   730
	defb 08bh,020h,054h,04ah,0f0h,0eeh,013h,020h,0dah	;8967   IF TJ<>2 THEN
	defb 020h,08dh,020h,00eh,0eeh,007h	;8970    GOSUB 2030
	defb 000h
l730_fin:

; Los cursores andan; el boton abre el menu
l740:	defw l740_fin,740		;8977   740
	defb 08bh,020h,054h,033h,020h,0dah	;897b   IF T3 THEN
	defb 020h,00eh,05eh,001h	;8981    350
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8986   750
	defb 089h,020h,00eh,0bch,002h	;898a   GOTO 700
	defb 000h
l750_fin:

; Hacia que lado
l800:	defw l800_fin,800		;8990   800
	defb 098h,020h,00ch,00fh,0cah,02ch,053h	;8994   POKE &HCA0F,S
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;899c   810
	defb 095h,020h,053h,020h,089h,020h,00eh,034h,003h,02ch,00eh,0bch,002h,02ch,00eh,05ch,003h,02ch,00eh,0bch,002h,02ch,00eh,084h	;89a0   ON S GOTO 820,700,860,700,900,700,940,700
	defb 003h,02ch,00eh,0bch,002h,02ch,00eh,0ach,003h,02ch,00eh,0bch,002h	;89b8
	defb 000h
l810_fin:

; Mira la casilla de al lado y se mueve: cada fila del mapa son 50 casillas
l820:	defw l820_fin,820		;89c6   820
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,055h,050h	;89ca   '♦♦  UP
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;89d4   830
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,00fh,032h,029h,03ah	;89d8   A=PEEK(XY-50):
	defb 08dh,020h,00eh,0e8h,003h	;89e4   GOSUB 1000
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;89ea   840
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0cbh,03ah	;89ee   MP=XY-203:
	defb 058h,059h,0efh,058h,059h,0f2h,00fh,032h	;89f7   XY=XY-50
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8a00   850
	defb 089h,020h,00eh,01ah,004h	;8a04   GOTO 1050
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8a0a   860
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,052h,049h,047h,048h,054h	;8a0e   '♦♦  RIGHT
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8a1b   870
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,012h,029h,03ah	;8a1f   A=PEEK(XY+1):
	defb 08dh,020h,00eh,0e8h,003h	;8a2a   GOSUB 1000
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;8a30   880
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,092h,03ah	;8a34   MP=XY-146:
	defb 058h,059h,0efh,058h,059h,0f1h,012h	;8a3d   XY=XY+1
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;8a45   890
	defb 089h,020h,00eh,01ah,004h	;8a49   GOTO 1050
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8a4f   900
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,044h,04fh,057h,04eh	;8a53   '♦♦  DOWN
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8a5f   910
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f1h,00fh,032h,029h,03ah	;8a63   A=PEEK(XY+50):
	defb 08dh,020h,00eh,0e8h,003h	;8a6f   GOSUB 1000
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8a75   920
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,0c5h,03ah	;8a79   MP=XY-197:
	defb 058h,059h,0efh,058h,059h,0f1h,00fh,032h	;8a82   XY=XY+50
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8a8b   930
	defb 089h,020h,00eh,01ah,004h	;8a8f   GOTO 1050
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8a95   940
	defb 03ah,08fh,0e6h,083h,083h,020h,020h,04ch,045h,046h,054h	;8a99   '♦♦  LEFT
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8aa5   950
	defb 041h,0efh,0ffh,097h,028h,058h,059h,0f2h,012h,029h,03ah	;8aa9   A=PEEK(XY-1):
	defb 08dh,020h,00eh,0e8h,003h	;8ab4   GOSUB 1000
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8aba   960
	defb 04dh,050h,0efh,058h,059h,0f2h,00fh,09ah,03ah	;8abe   MP=XY-154:
	defb 058h,059h,0efh,058h,059h,0f2h,012h	;8ac7   XY=XY-1
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8acf   970
	defb 089h,020h,00eh,01ah,004h	;8ad3   GOTO 1050
	defb 000h
l970_fin:

; Por donde no se pasa
l1000:	defw l1000_fin,1000		;8ad9   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0b2h,0c4h,0deh,0b3h,020h,0cah,0ddh,0c3h,0b2h	;8add   '●●●●  イト゛ウ ハンテイ
	defb 000h
l1000_fin:

; Solo se pisan los dibujos 19, 26 y 27
l1010:	defw l1010_fin,1010		;8af0   1010
	defb 08bh,020h,041h,0f0h,0eeh,00fh,013h,020h,0f6h,020h,041h,0f0h,0eeh,00fh,01ah,020h,0f6h,020h,041h,0f0h,0eeh,00fh,01bh,020h	;8af4   IF A<>19 AND A<>26 AND A<>27 THEN
	defb 0dah	;8b0c
	defb 020h,08eh,020h,00eh,0bch,002h	;8b0d    RETURN 700
	defb 000h
l1010_fin:

; Por donde no se pasa
l1020:	defw l1020_fin,1020		;8b14   1020
	defb 08eh	;8b18   RETURN
	defb 000h
l1020_fin:

; Mueve el mapa, y mira si se ha llegado al pueblo o a la cueva
l1050:	defw l1050_fin,1050		;8b1a   1050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0b8h,0dbh,0b0h,0d9h,020h,0bch,0cfh,0bdh	;8b1e   '●●●● スクロール シマス
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8b30   1060
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;8b34   A=USR1(0)
	defb 000h
l1060_fin:

; La persiana
l1061:	defw l1061_fin,1061		;8b3c   1061
	defb 08bh,020h,058h,059h,0efh,00ch,0f8h,0d8h,020h,0dah	;8b40   IF XY=&HD8F8 THEN
	defb 020h,00eh,050h,014h	;8b4a    5200
	defb 000h
l1061_fin:

; El acorazado gigante
l1062:	defw l1062_fin,1062		;8b4f   1062
	defb 08bh,020h,058h,059h,0efh,00ch,0d0h,0d8h,020h,0dah	;8b53   IF XY=&HD8D0 THEN
	defb 020h,00eh,040h,006h	;8b5d    1600
	defb 000h
l1062_fin:

; La celda del doctor Curry
l1070:	defw l1070_fin,1070		;8b62   1070
	defb 08bh,020h,058h,059h,0efh,00ch,04ch,0d1h,020h,0dah	;8b66   IF XY=&HD14C THEN
	defb 020h,00eh,028h,023h	;8b70    9000
	defb 000h
l1070_fin:

; La celda de las mujeres
l1075:	defw l1075_fin,1075		;8b75   1075
	defb 08bh,020h,058h,059h,0efh,00ch,030h,0d1h,020h,0dah	;8b79   IF XY=&HD130 THEN
	defb 020h,00eh,0b8h,024h	;8b83    9400
	defb 000h
l1075_fin:

; El ordenador central
l1080:	defw l1080_fin,1080		;8b88   1080
	defb 08bh,020h,058h,059h,0efh,00ch,090h,0d5h,020h,0dah	;8b8c   IF XY=&HD590 THEN
	defb 020h,00eh,0a6h,027h	;8b96    10150
	defb 000h
l1080_fin:

; La salida
l1081:	defw l1081_fin,1081		;8b9b   1081
	defb 08bh,020h,058h,059h,0efh,00ch,0c6h,0d8h,020h,0dah	;8b9f   IF XY=&HD8C6 THEN
	defb 020h,00eh,044h,016h	;8ba9    5700
	defb 000h
l1081_fin:

; Con la cuenta atras, o con la Sadameja puesta, no salen enemigos
l1082:	defw l1082_fin,1082		;8bae   1082
	defb 08bh,020h,054h,04ah,0efh,013h,020h,0dah	;8bb2   IF TJ=2 THEN
	defb 020h,00eh,0bch,002h	;8bba    700
	defb 000h
l1082_fin:
l1083:	defw l1083_fin,1083		;8bbf   1083
	defb 08bh,020h,048h,028h,019h,029h,0efh,00fh,00ah,020h,0dah	;8bc3   IF H(8)=10 THEN
	defb 020h,00eh,0bch,002h	;8bce    700
	defb 000h
l1083_fin:

; Dos escaleras
l1085:	defw l1085_fin,1085		;8bd3   1085
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,0f1h,012h,029h,03ah	;8bd7   A=INT(RND(1)*20+1):
	defb 08bh,020h,041h,0f0h,013h,020h,0dah	;8be8   IF A<2 THEN
	defb 020h,00eh,08eh,008h	;8bef    2190
	defb 000h
l1085_fin:
l1090:	defw l1090_fin,1090		;8bf4   1090
	defb 089h,020h,00eh,0bch,002h	;8bf8   GOTO 700
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8bfe   1100   (no se llega nunca)
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8c02   PUTSPRITE 1,(0,215):
	defb 042h,0efh,0ddh,028h,011h,029h	;8c0e   B=USR(0)
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8c15   1110   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0c0h,0c6h,020h,0b5h,0d8h,0d9h	;8c19   '●●●● シタニ オリル
	defb 000h
l1110_fin:

; Mirar: hay un cofre debajo?
l1150:	defw l1150_fin,1150		;8c29   1150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bch,0d7h,0cdh,0deh,0d9h	;8c2d   '●●●● シラヘ゛ル
	defb 000h
l1150_fin:

; No hay nada
l1180:	defw l1180_fin,1180		;8c3b   1180
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8c3f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e5h,0e6h,0f3h,020h,0f0h,0e2h,096h,0f8h,0efh,09eh,0fdh,0e3h,0deh,09ch,0e0h,0a1h,022h	;8c48   PRINT#1,"なにも みつかりませんて゛した。"
	defb 000h
l1180_fin:
;     No has encontrado nada.

; Una pausa que quitaron
l1190:	defw l1190_fin,1190		;8c5f   1190
	defb 03ah,08fh,0e6h,046h,04fh,052h,020h,049h,03dh,031h,020h,054h,04fh,020h,031h,030h,030h,03ah,04eh,045h,058h,054h	;8c63   'FOR I=1 TO 100:NEXT
	defb 000h
l1190_fin:

; No hay nada
l1200:	defw l1200_fin,1200		;8c7a   1200
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8c7e   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0d8h,004h	;8c8f    1240
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8c94   1210
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8c98   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0d8h,004h	;8ca9    1240
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8cae   1220
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;8cb2   IF INKEY$=CHR$(13) OR STRIG(3) THEN
	defb 020h,00eh,0d8h,004h	;8cc6    1240
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8ccb   1230
	defb 089h,020h,00eh,0b0h,004h	;8ccf   GOTO 1200
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8cd5   1240
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8cd9   LINE(16,161)-(239,192),0,BF
	defb 000h
l1240_fin:

; Una pausa y al menu
l1250:	defw l1250_fin,1250		;8cef   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8cf3   FOR I=1 TO 100:
	defb 083h	;8cfe   NEXT
	defb 000h
l1250_fin:

; No hay nada
l1260:	defw l1260_fin,1260		;8d00   1260
	defb 089h,020h,00eh,0bch,002h	;8d04   GOTO 700
	defb 000h
l1260_fin:

; El acorazado, antes de rescatar a nadie
l1600:	defw l1600_fin,1600		;8d0a   1600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b7h,0aeh,0c0h,0deh,0b2h,0beh,0ddh,0b6h,0ddh	;8d0e   '●●●● キョタ゛イセンカン
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;8d20   1605
	defb 08bh,020h,04ah,054h,0efh,012h,020h,0dah	;8d24   IF JT=1 THEN
	defb 020h,00eh,072h,006h	;8d2c    1650
	defb 000h
l1605_fin:
l1610:	defw l1610_fin,1610		;8d31   1610
	defb 08bh,020h,04ah,054h,0efh,013h,020h,0dah	;8d35   IF JT=2 THEN
	defb 020h,00eh,0bch,002h	;8d3d    700
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8d42   1620
	defb 042h,024h,0efh,022h,097h,08eh,0e0h,0deh,092h,09eh,0fdh,096h,0fdh,0e3h,0deh,09dh,096h,0deh,0a4h,0e0h,0deh,0fah,0f3h,052h	;8d46   B$="きょた゛いせんかんて゛すか゛、た゛れもRのっていません。E"
	defb 0e9h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,045h,022h	;8d5e
	defb 000h
l1620_fin:
;     Es la nave de guerra enorme, pero no hay / nadie a bordo.
l1630:	defw l1630_fin,1630		;8d69   1630
	defb 08dh,020h,00eh,06ch,007h,03ah	;8d6d   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;8d73   GOTO 1190
	defb 000h
l1630_fin:

; Curry lo va a pilotar, y las mujeres suben
l1650:	defw l1650_fin,1650		;8d79   1650
	defb 0d6h,028h,019h,02ch,00fh,02ah,029h,0f2h,028h,00fh,08bh,02ch,00fh,079h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch,00fh	;8d7d   COPY(8,42)-(139,121),0 TO (0,80),3
	defb 050h,029h,02ch,014h	;8d95
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;8d9a   1660
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8d9e   PUTSPRITE 1,(0,215)
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;8daa   1670
	defb 08dh,020h,00eh,0ach,026h,03ah	;8dae   GOSUB 9900:
	defb 08dh,020h,00eh,048h,026h	;8db4   GOSUB 9800
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;8dba   1680
	defb 042h,024h,0efh,022h,09bh,091h,0a4h,0f0h,0fdh,0e5h,020h,09eh,0fdh,096h,0fdh,0e6h,0e9h,0f9h,0fdh,0e0h,0deh,021h,052h,0b6h	;8dbe   B$="さあ、みんな せんかんにのるんた゛!Rカリーはかせ! あなたは せんかんをそうし゛ゅうして、Rここから た゛っしゅつしてくれ!E"
	defb 0d8h,0b0h,0eah,096h,09eh,021h,020h,091h,0e5h,0e0h,0eah,020h,09eh,0fdh,096h,0fdh,086h,09fh,093h,09ch,0deh,08dh,093h,09ch	;8dd6
	defb 0e3h,0a4h,052h,09ah,09ah,096h,0f7h,020h,0e0h,0deh,08fh,09ch,08dh,0e2h,09ch,0e3h,098h,0fah,021h,045h,022h	;8dee
	defb 000h
l1680_fin:
;     Todos a la nave de guerra! / Profesor Curry! Pilotela usted / y salgan de aqui.
l1690:	defw l1690_fin,1690		;8e04   1690
	defb 08dh,020h,00eh,06ch,007h,03ah	;8e08   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8e0e   GOSUB 9500
	defb 000h
l1690_fin:

; Tu te quedas a acabar con Dead Randar. Romper el ordenador central destruira el planeta
l1700:	defw l1700_fin,1700		;8e14   1700
	defb 042h,024h,0efh,022h,097h,0f0h,0eah,020h,0e4h,0deh,093h,09dh,0f9h,0fdh,0e0h,0deh,03fh,045h,022h,03ah	;8e18   B$="きみは と゛うするんた゛?E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;8e2c   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8e32   GOSUB 9500
	defb 000h
l1700_fin:
;     Y tu que vas a hacer?
l1710:	defw l1710_fin,1710		;8e38   1710
	defb 042h,024h,0efh,022h,095h,0fah,0eah,0a4h,0c3h,0deh,0afh,0c4h,0deh,0d7h,0ddh,0c0h,0deh,0b0h,086h,0e0h,095h,09dh,021h,045h	;8e3c   B$="おれは、テ゛ット゛ランタ゛ーをたおす!E":
	defb 022h,03ah	;8e54
	defb 08dh,020h,00eh,06ch,007h,03ah	;8e56   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8e5c   GOSUB 9500
	defb 000h
l1710_fin:
;     Yo voy a acabar con Dead Randar!
l1720:	defw l1720_fin,1720		;8e62   1720
	defb 042h,024h,0efh,022h,0a5h,0a5h,0a5h,0e1h,08dh,093h,09ch,0fdh,0e6h,091h,0f9h,0bah,0ddh,0cbh,0dfh,0adh,0b0h,0c0h,0b0h,086h	;8e66   B$="・・・ちゅうしんにあるコンヒ゜ューターを こわせは゛、Rアンコクセイを はかいて゛きるた゛ろう。E"
	defb 020h,09ah,0fch,09eh,0eah,0deh,0a4h,052h,0b1h,0ddh,0bah,0b8h,0beh,0b2h,086h,020h,0eah,096h,092h,0e3h,0deh,097h,0f9h,0e0h	;8e7e
	defb 0deh,0fbh,093h,0a1h,045h,022h	;8e96
	defb 000h
l1720_fin:
;     ...Si destrozas el ordenador del centro, / puedes destruir Ankoku.
l1730:	defw l1730_fin,1730		;8e9d   1730
	defb 08dh,020h,00eh,06ch,007h,03ah	;8ea1   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8ea7   GOSUB 9500
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;8ead   1740
	defb 042h,024h,0efh,022h,091h,0f8h,096h,0deh,0e4h,093h,0a4h,0eah,096h,09eh,0a1h,020h,095h,0fdh,0e6h,097h,0f9h,0f6h,0a1h,052h	;8eb1   B$="ありか゛とう、はかせ。 おんにきるよ。Rそれし゛ゃあ、いくせ゛!!E"
	defb 09fh,0fah,09ch,0deh,08ch,091h,0a4h,092h,098h,09eh,0deh,021h,021h,045h,022h	;8ec9
	defb 000h
l1740_fin:
;     Gracias, profesor. Le debo una. / Pues alla voy!
l1750:	defw l1750_fin,1750		;8ed9   1750
	defb 08dh,020h,00eh,06ch,007h,03ah	;8edd   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8ee3   GOSUB 9500
	defb 000h
l1750_fin:

; Josephine te da su amuleto
l1760:	defw l1760_fin,1760		;8ee9   1760
	defb 042h,024h,0efh,022h,0efh,08fh,0e3h,0a4h,022h,0f1h,04eh,041h,024h,0f1h,022h,045h,022h,03ah	;8eed   B$="まって、"+NA$+"E":
	defb 08dh,020h,00eh,06ch,007h	;8eff   GOSUB 1900
	defb 000h
l1760_fin:
;     Espera,
l1765:	defw l1765_fin,1765		;8f05   1765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,02ch,011h,029h	;8f09   _SOUT(&HE,0)
	defb 000h
l1765_fin:
l1770:	defw l1770_fin,1770		;8f16   1770
	defb 08dh,020h,00eh,0deh,026h,03ah	;8f1a   GOSUB 9950:
	defb 08dh,020h,00eh,01ch,025h	;8f20   GOSUB 9500
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;8f26   1780
	defb 042h,024h,0efh,022h,09ah,0fah,086h,0a4h,09ah,0e9h,095h,0efh,0f3h,0f8h,086h,020h,0f3h,08fh,0e3h,092h,08fh,0e3h,021h,045h	;8f2a   B$="これを、このおまもりを もっていって!E":
	defb 022h,03ah	;8f42
	defb 08dh,020h,00eh,06ch,007h	;8f44   GOSUB 1900
	defb 000h
l1780_fin:
;     Llevate esto, este amuleto!
l1790:	defw l1790_fin,1790		;8f4a   1790
	defb 0d6h,028h,00fh,070h,02ch,00fh,020h,029h,0f2h,028h,00fh,07fh,02ch,00fh,02fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,0d8h	;8f4e   COPY(112,32)-(127,47),3 TO (216,128),0:
	defb 02ch,00fh,080h,029h,02ch,011h,03ah	;8f66
	defb 08dh,020h,00eh,01ch,025h	;8f6d   GOSUB 9500
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;8f73   1800
	defb 042h,024h,0efh,022h,0bch,0deh,0aeh,0beh,0cch,0a8h,0b0h,0c7h,0a5h,0a5h,0a5h,0a4h,091h,0f8h,096h,0deh,0e4h,093h,0a1h,052h	;8f77   B$="シ゛ョセフィーヌ・・・、ありか゛とう。Rはた゛みはなさす゛もっておくよ。E"
	defb 0eah,0e0h,0deh,0f0h,0eah,0e5h,09bh,09dh,0deh,0f3h,08fh,0e3h,095h,098h,0f6h,0a1h,045h,022h	;8f8f
	defb 000h
l1800_fin:
;     Josephine... Gracias. / No me separare de el.

; Escribe la frase y espera un boton
l1805:	defw l1805_fin,1805		;8fa2   1805
	defb 08dh,020h,00eh,06ch,007h,03ah	;8fa6   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8fac   GOSUB 9500
	defb 000h
l1805_fin:

; La despedida
l1810:	defw l1810_fin,1810		;8fb2   1810
	defb 042h,024h,0efh,022h,095h,0e8h,096h,0deh,092h,0a5h,0a5h,0a5h,0a1h,052h,09eh,0deh,08fh,0e0h,092h,0e6h,0a4h,092h,097h,0e3h	;8fb6   B$="おねか゛い・・・。Rせ゛ったいに、いきてかえってきて・・・。E"
	defb 096h,094h,08fh,0e3h,097h,0e3h,0a5h,0a5h,0a5h,0a1h,045h,022h	;8fce
	defb 000h
l1810_fin:
;     Por favor... / Vuelve con vida...
l1815:	defw l1815_fin,1815		;8fdb   1815
	defb 08dh,020h,00eh,06ch,007h,03ah	;8fdf   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;8fe5   GOSUB 9500
	defb 000h
l1815_fin:
l1820:	defw l1820_fin,1820		;8feb   1820
	defb 042h,024h,0efh,022h,091h,091h,0a4h,0f4h,098h,09fh,098h,0e0h,0deh,0a1h,052h,09bh,091h,0a4h,0bch,0deh,0aeh,0beh,0cch,0a8h	;8fef   B$="ああ、やくそくた゛。Rさあ、シ゛ョセフィーヌも はやくのるんた゛。E"
	defb 0b0h,0c7h,0f3h,020h,0eah,0f4h,098h,0e9h,0f9h,0fdh,0e0h,0deh,0a1h,045h,022h	;9007
	defb 000h
l1820_fin:
;     Si, te lo prometo. / Venga, Josephine, sube tu tambien.
l1825:	defw l1825_fin,1825		;9017   1825
	defb 08dh,020h,00eh,06ch,007h,03ah	;901b   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;9021   GOSUB 9500
	defb 000h
l1825_fin:
l1830:	defw l1830_fin,1830		;9027   1830
	defb 042h,024h,0efh,022h,0a5h,0a5h,0a5h,0a5h,0a5h,045h,022h,03ah	;902b   B$="・・・・・E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;9037   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;903d   GOSUB 9500
	defb 000h
l1830_fin:
l1835:	defw l1835_fin,1835		;9043   1835
	defb 042h,024h,0efh,022h,099h,0deh,0fdh,097h,0e3h,0deh,0e5h,0a1h,045h,022h,03ah	;9047   B$="け゛んきて゛な。E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;9056   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;905c   GOSUB 9500
	defb 000h
l1835_fin:
;     Cuidate.
l1840:	defw l1840_fin,1840		;9062   1840
	defb 042h,024h,0efh,022h,0a5h,0a5h,0a5h,0a4h,093h,0fdh,021h,045h,022h,03ah	;9066   B$="・・・、うん!E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;9074   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;907a   GOSUB 9500
	defb 000h
l1840_fin:
;     ...Si!

; El acorazado se va
l1844:	defw l1844_fin,1844		;9080   1844
	defb 08dh,020h,00eh,048h,026h	;9084   GOSUB 9800
	defb 000h
l1844_fin:
l1845:	defw l1845_fin,1845		;908a   1845
	defb 042h,024h,0efh,022h,09ah,0e9h,0ebh,0e4h,0e0h,0e1h,0eah,020h,092h,0e9h,0e1h,0e6h,096h,094h,0e3h,0f3h,020h,0efh,0f3h,08fh	;908e   B$="このひとたちは いのちにかえても まもってみせるから、Rあんしんしてくれ。Rそれし゛ゃあ、た゛っしゅつするそ゛!E"
	defb 0e3h,0f0h,09eh,0f9h,096h,0f7h,0a4h,052h,091h,0fdh,09ch,0fdh,09ch,0e3h,098h,0fah,0a1h,052h,09fh,0fah,09ch,0deh,08ch,091h	;90a6
	defb 0a4h,0e0h,0deh,08fh,09ch,08dh,0e2h,09dh,0f9h,09fh,0deh,021h,045h,022h	;90be
	defb 000h
l1845_fin:
;     Las protegere con mi vida, / no te preocupes. / Pues nos vamos!
l1850:	defw l1850_fin,1850		;90cd   1850
	defb 08dh,020h,00eh,06ch,007h,03ah	;90d1   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;90d7   GOSUB 9500
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;90dd   1860
	defb 089h,020h,00eh,010h,027h	;90e1   GOTO 10000
	defb 000h
l1860_fin:

; Dice una frase
l1900:	defw l1900_fin,1900		;90e7   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0bch,0deh,0d3h,0bch,0deh,020h,0b8h,0ddh	;90eb   '●●●● モシ゛モシ゛ クン
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;90fd   1910
	defb 051h,0efh,012h,03ah	;9101   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;9105   X=16:
	defb 059h,0efh,00fh,0a1h	;910a   Y=161
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;910f   1920
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;9113   A$=MID$(B$,Q,1)
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;9121   1930
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;9125   IF A$="E" THEN
	defb 020h,08eh	;912f    RETURN
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;9132   1940
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;9136   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;9140    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;9147   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;914c   Y=Y+8:
	defb 089h,020h,00eh,080h,007h	;9152   GOTO 1920
	defb 000h
l1940_fin:

; En los puntos suspensivos se para un poco mas
l1945:	defw l1945_fin,1945		;9158   1945
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;915c   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9166    FOR I=1 TO 100:
	defb 083h	;9172   NEXT
	defb 000h
l1945_fin:

; Dice una frase
l1950:	defw l1950_fin,1950		;9174   1950
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;9178   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;9181   PRINT#1,A$
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9188   1960
	defb 058h,0efh,058h,0f1h,019h,03ah	;918c   X=X+8:
	defb 051h,0efh,051h,0f1h,012h,03ah	;9192   Q=Q+1:
	defb 089h,020h,00eh,080h,007h	;9198   GOTO 1920
	defb 000h
l1960_fin:

; Los botones
l2030:	defw l2030_fin,2030		;919e   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;91a2   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;91b9   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;91bd   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;91cf    T3=1:
	defb 089h,020h,00eh,016h,008h	;91d5   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;91db   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;91df   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;91f4    T3=2:
	defb 089h,020h,00eh,016h,008h	;91fa   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;9200   2060
	defb 054h,033h,0efh,011h,03ah	;9204   T3=0:
	defb 08eh	;9209   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;920b   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;920f   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;9218    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;921d   2080
	defb 08eh	;9221   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;9223   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9227   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;923f
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9245   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;9249   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;925a   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;925e   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;9267    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;926c   2120
	defb 08eh	;9270   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9272   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9276   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9284    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;928b   GOTO 2160
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;9291   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,059h,031h,020h,0dah	;9295   IF ST=5 AND Y<Y1 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;92a4    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;92ab   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;92b1   2150
	defb 08eh	;92b5   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;92b7   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;92bb   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;92d2   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;92d6   FOR I=1 TO 10:
	defb 083h,03ah	;92e1   NEXT:
	defb 08eh	;92e3   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;92e5   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;92e9   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;92ed   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;92f1   '●●●● BATTLE
	defb 000h
l2190_fin:
l2195:	defw l2195_fin,2195		;9300   2195
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;9304   FOR I=1 TO 5
	defb 000h
l2195_fin:
l2196:	defw l2196_fin,2196		;930e   2196
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;9312   COLOR=(5,7,0,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,011h,029h,03ah	;931e   COLOR=(5,7,7,0):
	defb 0bdh,0efh,028h,016h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;932a   COLOR=(5,7,7,7):
	defb 083h	;9336   NEXT
	defb 000h
l2196_fin:

; Uno de cinco enemigos
l2200:	defw l2200_fin,2200		;9338   2200
	defb 042h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;933c   B=INT(RND(1)*5+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;934c   2210
	defb 08ch,020h,00eh,030h,020h	;9350   RESTORE 8240
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;9356   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,042h,03ah	;935a   FOR I=1 TO B:
	defb 087h,020h,04dh,053h,024h,03ah	;9364   READ MS$:
	defb 083h	;936a   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;936c   2230
	defb 095h,020h,042h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0cfh,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h	;9370   ON B GOTO 2240,2250,2255,2260,2265
	defb 008h	;9388
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;938a   2240
	defb 08ch,020h,00eh,012h,020h,03ah	;938e   RESTORE 8210:
	defb 089h,020h,00eh,0deh,008h	;9394   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;939a   2250
	defb 08ch,020h,00eh,01ch,020h,03ah	;939e   RESTORE 8220:
	defb 089h,020h,00eh,0deh,008h	;93a4   GOTO 2270
	defb 000h
l2250_fin:
l2255:	defw l2255_fin,2255		;93aa   2255
	defb 08ch,020h,00eh,026h,020h,03ah	;93ae   RESTORE 8230:
	defb 089h,020h,00eh,0deh,008h	;93b4   GOTO 2270
	defb 000h
l2255_fin:
l2260:	defw l2260_fin,2260		;93ba   2260
	defb 08ch,020h,00eh,027h,020h,03ah	;93be   RESTORE 8231:
	defb 089h,020h,00eh,0deh,008h	;93c4   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;93ca   2265
	defb 08ch,020h,00eh,028h,020h	;93ce   RESTORE 8232
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;93d4   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;93d8   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;93e3   READ E(I):
	defb 083h,03ah	;93ea   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;93ec   READ XL,YL,LY
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;93f7   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;93fb   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;940f   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; El enemigo especial sale entero
l2285:	defw l2285_fin,2285		;9421   2285
	defb 08bh,020h,042h,0efh,016h,020h,0dah	;9425   IF B=5 THEN
	defb 020h,045h,028h,012h,029h,0efh,011h	;942c    E(1)=0
	defb 000h
l2285_fin:

; Uno de cinco enemigos
l2290:	defw l2290_fin,2290		;9434   2290
	defb 08dh,020h,00eh,0f4h,001h	;9438   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;943e   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;9442   _SOUT(4,0)
	defb 000h
l2295_fin:
l2300:	defw l2300_fin,2300		;944d   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9451   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;945a   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9471   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9475   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;947e   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;9493   2320
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;9497   PUTSPRITE 1,(0,215):
	defb 041h,0efh,0ddh,028h,011h,029h	;94a3   A=USR(0)
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;94aa   2330
	defb 095h,020h,042h,020h,089h,020h,00eh,01bh,009h,02ch,00eh,01ch,009h,02ch,00eh,01dh,009h,02ch,00eh,01eh,009h,02ch,00eh,01fh	;94ae   ON B GOTO 2331,2332,2333,2334,2335
	defb 009h	;94c6
	defb 000h
l2330_fin:
l2331:	defw l2331_fin,2331		;94c8   2331
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;94cc   COPY(0,0)-(63,63),1 TO (40,44),0:
	defb 02ch,029h,02ch,011h,03ah	;94e4
	defb 089h,020h,00eh,038h,009h	;94e9   GOTO 2360
	defb 000h
l2331_fin:
l2332:	defw l2332_fin,2332		;94ef   2332
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;94f3   COPY(64,0)-(127,63),1 TO (40,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;950b
	defb 089h,020h,00eh,038h,009h	;9511   GOTO 2360
	defb 000h
l2332_fin:
l2333:	defw l2333_fin,2333		;9517   2333
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;951b   COPY(128,0)-(191,63),1 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;9533
	defb 089h,020h,00eh,038h,009h	;9539   GOTO 2360
	defb 000h
l2333_fin:
l2334:	defw l2334_fin,2334		;953f   2334
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;9543   COPY(0,72)-(63,143),1 TO (40,44),0:
	defb 00fh,02ch,029h,02ch,011h,03ah	;955b
	defb 089h,020h,00eh,038h,009h	;9561   GOTO 2360
	defb 000h
l2334_fin:
l2335:	defw l2335_fin,2335		;9567   2335
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,07fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;956b   COPY(64,72)-(127,143),1 TO (40,42),0
	defb 02ch,00fh,02ah,029h,02ch,011h	;9583
	defb 000h
l2335_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2360:	defw l2360_fin,2360		;958a   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;958e   FOR I=1 TO 100:
	defb 083h	;9599   NEXT
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;959b   2370
	defb 054h,053h,0efh,011h,03ah	;959f   TS=0:
	defb 053h,031h,0efh,012h,03ah	;95a4   S1=1:
	defb 053h,032h,0efh,012h,03ah	;95a9   S2=1:
	defb 042h,041h,0efh,012h	;95ae   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;95b3   2380
	defb 03ah,08fh,0e6h	;95b7   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;95bb   2390
	defb 03ah,08fh,0e6h	;95bf   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;95c3   2430
	defb 08dh,020h,00eh,0f4h,001h	;95c7   GOSUB 500
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;95cd   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0c0h	;95d1   COPY(72,16)-(135,79),0 TO (192,144),2
	defb 02ch,00fh,090h,029h,02ch,013h	;95e9
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;95f0   2450
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;95f4   COPY(192,72)-(255,111),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;960c
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9613   2460
	defb 059h,0efh,012h,03ah	;9617   Y=1:
	defb 059h,031h,0efh,015h,03ah	;961b   Y1=4:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9620   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;9637   2470
	defb 03ah,08fh,0e6h	;963b   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;963f   2480
	defb 08dh,020h,00eh,02ah,008h	;9643   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9649   2490
	defb 08dh,020h,00eh,0eeh,007h	;964d   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;9653   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;9657   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;966c   2510
	defb 08dh,020h,00eh,0d6h,001h	;9670   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;9676   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;967a   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;9690   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;9694   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;969f   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;96a3   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;96b4   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;96b8   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;96c8    2570
	defb 000h
l2550_fin:

; Aqui no siempre se puede huir
l2560:	defw l2560_fin,2560		;96cd   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;96d1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;96da   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0deh,012h	;96f1   GOTO 4830
	defb 000h
l2560_fin:
;     No puedes huir!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;96f7   2570
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;96fb   A=USR(0):
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9702   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;970b   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;9722   2575
	defb 05fh,053h,04fh,055h,054h,028h,01ah,02ch,011h,029h	;9726   _SOUT(9,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;9731   2580
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9735   FOR I=1 TO 100:
	defb 083h	;9740   NEXT
	defb 000h
l2580_fin:
l2585:	defw l2585_fin,2585		;9742   2585
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9746   LINE(16,161)-(239,192),0,BF
	defb 000h
l2585_fin:
l2590:	defw l2590_fin,2590		;975c   2590
	defb 089h,020h,00eh,018h,001h	;9760   GOTO 280
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;9766   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;976a   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;9774   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9778   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9781   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;9794   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;9798   _SOUT(&H23)
	defb 000h
l2615_fin:

; El disparo, guardando el fondo en otra pagina
l2620:	defw l2620_fin,2620		;97a3   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;97a7   COPY(64,72)-(129,137),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;97bf
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;97c6   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;97ca   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;97d4   2640
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,00fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h	;97d8   COPY(0,16)-(15,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;97f0
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9801   2650
	defb 083h,03ah	;9805   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h	;9807   COPY(16,16)-(31,31),3 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;981f
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9831   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9835   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;983f   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9843   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),3 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;985b
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;9873
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9880   2680
	defb 083h	;9884   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9886   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;988a   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9894   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9898   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;98b0
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;98b7   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;98bb   COPY(32+I*16,16)-(47+I*16,31),3 TO (64,72),0,TPSET
	defb 01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;98d3
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;98e7   2730
	defb 083h	;98eb   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;98ed   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;98f1   COPY(112,80)-(127,95),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9909
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9910   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9914   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;991c   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9924   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;992c   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9932   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9936   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9941   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9945   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;994e    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9953   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9957   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9960   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9975   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo: segun cual se lleve, un dibujo u otro
l3030:	defw l3030_fin,3030		;997b   3030
	defb 08ch,020h,00eh,03ah,020h	;997f   RESTORE 8250
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9985   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9989   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9997   READ V:
	defb 083h	;999b   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;999d   3045
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;99a1   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;99aa   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3045_fin:
;     ataca!

; Ruido de la espada
l3046:	defw l3046_fin,3046		;99bd   3046
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;99c1   _SOUT(&H26)
	defb 000h
l3046_fin:

; El espadazo, guardando el fondo en otra pagina
l3050:	defw l3050_fin,3050		;99cc   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;99d0   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;99e8
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;99ef   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;99f3   COPY(192,V*16)-(207,V*16+15),1 TO (80,56),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9a0b
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9a1c   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9a20   COPY(144,80)-(159,95),3 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9a38
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9a3f   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a43   COPY(208,V*16)-(223,V*16+15),1 TO (64,72),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a5b
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9a6c   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9a70   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a88
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9a8f   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a93   COPY(224,V*16)-(239,V*16+15),1 TO (48,88),0,TPSET
	defb 012h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9aab
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9abc   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9ac0   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9ad8
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9ae2   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9ae6   COPY(112,112)-(127,127),3 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9afe
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9b05   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9b09   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9b21
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9b28   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9b2c   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9b44
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;9b4e   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9b52   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9b6a
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9b71   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9b75   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9b7e   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9b86   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9b8e   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9b94   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9b98   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9baa   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9bae   _SOUT(&H2E)
	defb 000h
l3425_fin:
l3430:	defw l3430_fin,3430		;9bb9   3430
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,00fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h,019h	;9bbd   COPY(0,48)-(15,63),3 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9bd5
	defb 000h
l3430_fin:

; La explosion, guardando el fondo en otra pagina
l3450:	defw l3450_fin,3450		;9be0   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9be4   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9bfc
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9c01   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,058h,0f1h	;9c05   COPY(16,48)-(39,71),3 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9c1d
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9c29   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9c2d   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c45
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9c4a   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9c4e   COPY(40,48)-(71,79),3 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9c66
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9c6e   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,02ch	;9c72   COPY(112,80)-(143,111),3 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c8a
	defb 000h
l3510_fin:

; Una explosion, en tres dibujos
l3515:	defw l3515_fin,3515		;9c8f   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9c93   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9c9e   3520
	defb 08eh	;9ca2   RETURN
	defb 000h
l3520_fin:

; Le toca al enemigo: un rayo que baja
l3530:	defw l3530_fin,3530		;9ca4   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9ca8   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9cb9   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9cbd   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9cc6   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; El Zugai ataca con descargas
l3545:	defw l3545_fin,3545		;9cd9   3545
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0bdh,0deh,0b6h,0deh,0b2h,022h,020h,0dah	;9cdd   IF MS$="ス゛カ゛イ" THEN
	defb 020h,00eh,0f2h,012h	;9cec    4850
	defb 000h
l3545_fin:
;     Zugai ("Craneo")

; El Ikooga, siempre con la espada
l3550:	defw l3550_fin,3550		;9cf1   3550
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0b2h,0bah,0b0h,0b6h,0deh,022h,020h,0dah	;9cf5   IF MS$="イコーカ゛" THEN
	defb 020h,00eh,0b0h,00eh	;9d04    3760
	defb 000h
l3550_fin:
;     Ikooga

; Los que tienen espada la usan tres veces de cada diez
l3560:	defw l3560_fin,3560		;9d09   3560
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;9d0d   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;9d17    3600
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;9d1c   3570
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h,03ah	;9d20   A=INT(RND(1)*10+1):
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;9d31   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;9d44    3760
	defb 000h
l3570_fin:

; Le toca al enemigo: un rayo que baja
l3600:	defw l3600_fin,3600		;9d49   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9d4d   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9d59   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9d5d   _SOUT(&H24)
	defb 000h
l3605_fin:

; El rayo del enemigo
l3610:	defw l3610_fin,3610		;9d68   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9d6c   COPY(XL,YL)-(XL+15,151),0 TO (112,80),3
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;9d84
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9d8e   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9d92   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9d9c   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9da0   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9db8
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9dc8   3640
	defb 083h	;9dcc   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9dce   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9dd2   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9ddc   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch	;9de0   COPY(112,80)-(127,95),3 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9df8
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9dff   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,014h	;9e03   COPY(I*16,0)-(I*16+15,15),3 TO (XL,YL),0,TPSET
	defb 020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9e1b
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9e2b   3680
	defb 083h	;9e2f   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9e31   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9e35   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9e40   3700
	defb 0d6h,028h,00fh,050h,02ch,019h,029h,0f2h,028h,00fh,05fh,02ch,00fh,00fh,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch	;9e44   COPY(80,8)-(95,15),3 TO (XL,I*8+YL+16),0,TPSET
	defb 049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9e5c
	defb 000h
l3700_fin:
l3710:	defw l3710_fin,3710		;9e6c   3710
	defb 083h	;9e70   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9e72   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9e76   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9e85   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9e89   COPY(112,80+I*16)-(127,95+I*16),3 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,014h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9ea1
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9eb7   3740
	defb 083h	;9ebb   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9ebd   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9ec1   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9ec9   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;9ecf   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9ed3   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;9ede   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;9ee2   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9eed   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9ef1   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;9f09
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;9f10   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9f14   COPY(192,64)-(207,79),1 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9f2c
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9f36   3785
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;9f3a   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9f52
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9f59   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9f5d   COPY(208,64)-(223,79),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9f75
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;9f7f   3800
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9f83   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9f9b
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;9fa2   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9fa6   COPY(224,64)-(239,79),1 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9fbe
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;9fc8   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9fcc   COPY(192,48)-(207,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9fe4
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;9fee   3820
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;9ff2   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;a00a
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;a011   3830
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a015   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a02d
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;a034   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;a038   COPY(208,48)-(223,63),1 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a050
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;a05a   3850
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a05e   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a076
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;a07d   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;a081   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;a089   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;a08f   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;a093   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;a0a1   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;a0a5   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a0b0   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a0b4   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a0c4   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:

; Cae
l3900:	defw l3900_fin,3900		;a0d3   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a0d7   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;a0ef
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a106   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a10a   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a113   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a11c   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a122   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a126   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a137    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a13c   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a140   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a149    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a14e   3940
	defb 083h	;a152   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a154   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a158   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a163   A=USR(0)
	defb 000h
l3950_fin:
l3970:	defw l3970_fin,3970		;a16a   3970
	defb 08eh	;a16e   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a170   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a174   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a18a   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a18e   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a19f   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a1a3   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a1b0    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a1b5   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1b9   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a1c2   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a1da
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a1dc   4020
	defb 044h,0efh,011h,03ah	;a1e0   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a1e4   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a1ea   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a1ee   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;a1f9   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a1fd   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a215   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a21d    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;a223   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a227   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a23f   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a243   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a24c    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a251   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a257   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a25b   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a272   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a276   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a27e    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a284   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a288   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a291   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a2a9
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a2af   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a2b3   FOR I=1 TO 100:
	defb 083h	;a2be   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a2c0   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a2c4   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a2d0   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a2d4   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a2df    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a2e4   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a2e8   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a2fe   4120
	defb 089h,020h,00eh,0cah,00dh	;a302   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a308   4130
	defb 08dh,020h,00eh,01eh,00fh	;a30c   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a312   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a316   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a31f   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;a331   4145
	defb 05fh,053h,04fh,055h,054h,028h,01ah,02ch,011h,029h	;a335   _SOUT(9,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;a340   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a344   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a34d   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a365
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a36b   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a36f   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a380   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a38f    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a39c   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a3a0   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a3a9   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a3bc   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a3c0   FOR I=1 TO 100:
	defb 083h	;a3cb   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a3cd   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a3d1   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Suelta algo una vez de cada diez
l4190:	defw l4190_fin,4190		;a3e7   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a3eb   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a3fc   IF A>5 THEN
	defb 020h,00eh,018h,001h	;a403    280
	defb 000h
l4190_fin:

; Lo que suelta
l4200:	defw l4200_fin,4200		;a408   4200
	defb 042h,041h,0efh,013h,03ah	;a40c   BA=2:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a411   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a41a   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a432
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4205:	defw l4205_fin,4205		;a435   4205
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a439   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0f0h,0efh,045h,028h,00fh,00ch,029h,020h,0dah	;a44a   IF A<=E(12) THEN
	defb 020h,00eh,056h,013h	;a456    4950
	defb 000h
l4205_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4210:	defw l4210_fin,4210		;a45b   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a45f   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0bdh,0b8h,0deh,0c5h,0b5h,0d9h,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh	;a468   PRINT#1,"スク゛ナオルのようて゛すか゛ かいしゅうしますか?"
	defb 093h,09ch,0efh,09dh,096h,03fh,022h	;a480
	defb 000h
l4210_fin:
;     Parece un Sugunaoru. Lo coges?
l4220:	defw l4220_fin,4220		;a488   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a48c   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a492   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a498   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a49c   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;a4aa    280
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a4af   4240
	defb 089h,020h,00eh,0a2h,012h	;a4b3   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a4b9   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a4bd   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a4d4   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a4d8   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a4e9   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a4ed   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a4f8    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a4fd   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a501   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a50a   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a522   4290
	defb 089h,020h,00eh,008h,011h	;a526   GOTO 4360
	defb 000h
l4290_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4300:	defw l4300_fin,4300		;a52c   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a530   _SOUT(&H2D)
	defb 000h
l4300_fin:

; Aqui el danio se parte entre 35
l4305:	defw l4305_fin,4305		;a53b   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a53f   D2=INT((EG-H(10)*RND(1))/35)
	defb 023h,029h	;a557
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a55a   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a55e   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a567    D=1:
	defb 089h,020h,00eh,0eah,010h	;a56c   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a572   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a576   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a58e
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a592   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a59a    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a5a0   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a5a4   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a5ad   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a5c5
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a5cb   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a5cf   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a5db   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a5e6    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a5eb   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a5ef   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a5f8   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a608   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a60c   FOR I=1 TO 100:
	defb 083h	;a617   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a619   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a61d   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a633   4380
	defb 089h,020h,00eh,056h,009h	;a637   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a63d   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a641   '●●●● RANDAR USE OPTION
	defb 04eh	;a659
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a65b   4400
	defb 08dh,020h,00eh,0d6h,001h	;a65f   GOSUB 470
	defb 000h
l4400_fin:

; El objeto: la Sadameja no se puede usar aqui
l4405:	defw l4405_fin,4405		;a665   4405
	defb 08bh,020h,048h,028h,019h,029h,0efh,00fh,00ah,020h,0dah	;a669   IF H(8)=10 THEN
	defb 020h,00eh,0c6h,011h	;a674    4550
	defb 000h
l4405_fin:
l4410:	defw l4410_fin,4410		;a679   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a67d   IF H(9) THEN
	defb 020h,00eh,058h,011h	;a685    4440
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a68a   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a68e   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a697   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a6ad   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a6b1   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a6b7    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a6bc   ELSE 4540
	defb 000h
l4430_fin:
l4440:	defw l4440_fin,4440		;a6c3   4440
	defb 08bh,020h,042h,041h,020h,0dah	;a6c7   IF BA THEN
	defb 020h,00eh,062h,011h,020h	;a6cd    4450 
	defb 03ah,0a1h,020h,00eh,06ch,011h	;a6d2   ELSE 4460
	defb 000h
l4440_fin:
l4450:	defw l4450_fin,4450		;a6d9   4450
	defb 08bh,020h,042h,041h,020h,0f6h,020h,048h,028h,019h,029h,0eeh,016h,020h,0dah	;a6dd   IF BA AND H(8)>5 THEN
	defb 020h,00eh,0c6h,011h,020h	;a6ec    4550 
	defb 03ah,0a1h,020h,00eh,076h,011h	;a6f1   ELSE 4470
	defb 000h
l4450_fin:
l4460:	defw l4460_fin,4460		;a6f8   4460
	defb 08bh,020h,042h,041h,0efh,011h,020h,0f6h,020h,048h,028h,019h,029h,0efh,016h,020h,0dah	;a6fc   IF BA=0 AND H(8)=5 THEN
	defb 020h,00eh,076h,011h,020h	;a70d    4470 
	defb 03ah,0a1h,020h,00eh,0c6h,011h	;a712   ELSE 4550
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;a719   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a71d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a726   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a73b   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a73f   FOR I=1 TO 100:
	defb 083h	;a74a   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a74c   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a750   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a75c   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a766    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a76b   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a76f   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a778   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a787   4510
	defb 089h,020h,00eh,0a2h,012h	;a78b   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a791   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a795   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a7ab   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a7b4   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a7bd   4530
	defb 089h,020h,00eh,09eh,011h	;a7c1   GOTO 4510
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;a7c7   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a7cb   FOR I=1 TO 100:
	defb 083h,03ah	;a7d6   NEXT:
	defb 089h,020h,00eh,0a6h,004h	;a7d8   GOTO 1190
	defb 000h
l4540_fin:
l4550:	defw l4550_fin,4550		;a7de   4550
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a7e2   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0eah,020h,0e2h,096h,094h,0efh,09eh,0fdh,0a1h,022h,03ah	;a7eb   PRINT#1,"ここて゛は つかえません。":
	defb 089h,020h,00eh,0bch,011h	;a7ff   GOTO 4540
	defb 000h
l4550_fin:
;     Aqui no se puede usar.

; Cura
l4770:	defw l4770_fin,4770		;a805   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h	;a809   '●● ナオルセ゛!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a816   4780
	defb 041h,0efh,048h,028h,013h,029h	;a81a   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a821   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a825   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a82f    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a834   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a838   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a844   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a84e    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a856   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a85a   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a865   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a875   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a87b   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a87f   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a888   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a8a0
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a8ac   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a8b0   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a8b8    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a8bd   GOTO 4080
	defb 000h
l4830_fin:
l4831:	defw l4831_fin,4831		;a8c3   4831
	defb 08bh,020h,042h,041h,0efh,011h,020h,0dah	;a8c7   IF BA=0 THEN
	defb 020h,00eh,0bch,011h,020h	;a8cf    4540 
	defb 03ah,0a1h,020h,00eh,014h,00ah	;a8d4   ELSE 2580
	defb 000h
l4831_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;a8db   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a8df   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a8f1   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a8f5   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a900   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,044h,029h,0f2h,028h,00fh,057h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a904   COPY(56,68)-(87,135),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a91c
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a923   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a927   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a931   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a93b   4865
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a93f   COPY(184,80+I*16)-(219,95+I*16),1 TO (56,68),0,TPSET
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a957
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a96b   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a96f   COPY(112,80)-(143,95),3 TO (56,68),0:
	defb 02ch,00fh,044h,029h,02ch,011h,03ah	;a987
	defb 083h,020h,049h,02ch,04bh	;a98e   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a994   4871
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0dbh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a998   COPY(184,112)-(219,127),1 TO (56,68),0,TPSET
	defb 02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a9b0
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a9ba   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a9be   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,098h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,0a7h,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a9c8   COPY(152+I*16,128)-(167+I*16,143),1 TO (63,68),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,03fh,02ch,00fh,044h,029h,02ch,011h,02ch,054h,0c2h	;a9e0
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a9f4   4873
	defb 083h	;a9f8   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a9fa   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;a9fe   COPY(112,80)-(143,95),3 TO (56,68),0
	defb 02ch,00fh,044h,029h,02ch,011h	;aa16
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;aa1d   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;aa21   FOR I=0 TO 5
	defb 000h
l4880_fin:

; El calambrazo: baja por la pantalla
l4890:	defw l4890_fin,4890		;aa2b   4890
	defb 0d6h,028h,00fh,098h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,057h,0f1h,049h,0f3h,019h,029h	;aa2f   COPY(152,80+I*8)-(183,87+I*8),1 TO (56,80+I*8),0,TPSET
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;aa47
	defb 000h
l4890_fin:

; El calambrazo
l4900:	defw l4900_fin,4900		;aa5d   4900
	defb 083h	;aa61   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;aa63   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,017h	;aa67   FOR I=0 TO 6
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;aa71   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,019h,029h	;aa75   COPY(112,80+I*8)-(143,95+I*8),3 TO (56,68+I*8),0
	defb 02ch,014h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,044h,0f1h,049h,0f3h,019h,029h,02ch,011h	;aa8d
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;aaa0   4930
	defb 083h	;aaa4   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;aaa6   4940
	defb 089h,020h,00eh,0a6h,00eh	;aaaa   GOTO 3750
	defb 000h
l4940_fin:

; Un arma entre los restos: cual es, y si se queda
l4950:	defw l4950_fin,4950		;aab0   4950
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0deh,0b7h,0a6h,020h,0cbh,0dbh,0afh,0c0h,021h,021h	;aab4   '●●●● フ゛キヲ ヒロッタ!!
	defb 000h
l4950_fin:

; Un arma entre los restos
l4960:	defw l4960_fin,4960		;aac8   4960
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,061h,013h,02ch,00eh,062h,013h,02ch,00eh,063h,013h	;aacc   ON E(13) GOTO 4961,4962,4963
	defb 000h
l4960_fin:
l4961:	defw l4961_fin,4961		;aae2   4961
	defb 041h,024h,0efh,022h,0b3h,0aah,0b0h,0cch,0deh,0b6h,0afh,0c0h,0b0h,022h,03ah	;aae6   A$="ウェーフ゛カッター":
	defb 089h,020h,00eh,06ah,013h	;aaf5   GOTO 4970
	defb 000h
l4961_fin:
;     Wave Cutter
l4962:	defw l4962_fin,4962		;aafb   4962
	defb 041h,024h,0efh,022h,0cfh,0bch,0deh,0b6h,0d9h,0beh,0b2h,0cah,0deh,0b0h,022h,03ah	;aaff   A$="マシ゛カルセイハ゛ー":
	defb 089h,020h,00eh,06ah,013h	;ab0f   GOTO 4970
	defb 000h
l4962_fin:
;     Magical Saber
l4963:	defw l4963_fin,4963		;ab15   4963
	defb 041h,024h,0efh,022h,0cah,0dfh,0dch,0cch,0d9h,0c4h,0cfh,0ceh,0b0h,0b8h,022h,03ah	;ab19   A$="ハ゜ワフルトマホーク":
	defb 089h,020h,00eh,06ah,013h	;ab29   GOTO 4970
	defb 000h
l4963_fin:
;     Powerful Tomahawk
l4970:	defw l4970_fin,4970		;ab2f   4970
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;ab33   PSET(16,169):
	defb 091h,023h,012h,02ch,041h,024h,0f1h,022h,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;ab3c   PRINT#1,A$+"を みつけました。"
	defb 000h
l4970_fin:
;     : lo has encontrado.
l4971:	defw l4971_fin,4971		;ab4f   4971
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;ab53   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,093h,0ebh,0deh,09ch,0efh,09dh,096h,03fh,022h	;ab5c   PRINT#1,"そうひ゛しますか?"
	defb 000h
l4971_fin:
;     Te lo pones?
l4975:	defw l4975_fin,4975		;ab6c   4975
	defb 08dh,020h,00eh,008h,002h,03ah	;ab70   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;ab76   GOSUB 470
	defb 000h
l4975_fin:
l4980:	defw l4980_fin,4980		;ab7c   4980
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;ab80   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,018h,001h	;ab8e    280
	defb 000h
l4980_fin:
l4985:	defw l4985_fin,4985		;ab93   4985
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,040h,029h,03ah	;ab97   PSET(160,64):
	defb 091h,023h,012h,02ch,0e4h,022h,026h,020h,020h,020h,020h,020h,020h,020h,020h,020h,026h,022h,03bh,041h,024h	;aba0   PRINT#1,USING"&         &";A$
	defb 000h
l4985_fin:
l4990:	defw l4990_fin,4990		;abb6   4990
	defb 095h,020h,045h,028h,00fh,00dh,029h,020h,089h,020h,00eh,07fh,013h,02ch,00eh,080h,013h,02ch,00eh,081h,013h	;abba   ON E(13) GOTO 4991,4992,4993
	defb 000h
l4990_fin:
l4991:	defw l4991_fin,4991		;abd0   4991
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00eh,03ah	;abd4   H(19)=14:
	defb 048h,028h,017h,029h,0efh,01ch,040h,006h,03ah	;abdd   H(6)=1600:
	defb 048h,028h,018h,029h,0efh,00fh,096h,03ah	;abe6   H(7)=150:
	defb 089h,020h,00eh,018h,001h	;abee   GOTO 280
	defb 000h
l4991_fin:
l4992:	defw l4992_fin,4992		;abf4   4992
	defb 048h,028h,00fh,013h,029h,0efh,00fh,010h,03ah	;abf8   H(19)=16:
	defb 048h,028h,017h,029h,0efh,01ch,058h,007h,03ah	;ac01   H(6)=1880:
	defb 048h,028h,018h,029h,0efh,00fh,078h,03ah	;ac0a   H(7)=120:
	defb 089h,020h,00eh,018h,001h	;ac12   GOTO 280
	defb 000h
l4992_fin:
l4993:	defw l4993_fin,4993		;ac18   4993
	defb 048h,028h,00fh,013h,029h,0efh,00fh,00fh,03ah	;ac1c   H(19)=15:
	defb 048h,028h,017h,029h,0efh,01ch,0b8h,006h,03ah	;ac25   H(6)=1720:
	defb 048h,028h,018h,029h,0efh,00fh,0b4h,03ah	;ac2e   H(7)=180:
	defb 089h,020h,00eh,018h,001h	;ac36   GOTO 280
	defb 000h
l4993_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;ac3c   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;ac40   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;ac56   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;ac5a   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;ac63   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;ac6e   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;ac72   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;ac7e   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:

; Quita el sprite del heroe
l5125:	defw l5125_fin,5125		;ac8b   5125
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;ac8f   PUTSPRITE 1,(0,215)
	defb 000h
l5125_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5130:	defw l5130_fin,5130		;ac9b   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;ac9f   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;acaa   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;acae   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;acbd   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:

; Una explosion al morir
l5150:	defw l5150_fin,5150		;accc   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;acd0   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),3
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,014h	;ace8
	defb 000h
l5150_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5160:	defw l5160_fin,5160		;acff   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;ad03   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;ad0c   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;ad15   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;ad1b   5170
	defb 083h	;ad1f   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;ad21   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;ad25   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;ad30   FOR I=1 TO 2000:
	defb 083h	;ad3c   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;ad3e   5176
	defb 05fh,043h,04ch,052h,053h,044h	;ad42   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;ad49   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;ad4d   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La persiana esta cerrada
l5200:	defw l5200_fin,5200		;ad5a   5200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c0h,0deh,0afh,0bch,0adh,0c2h,0cch,0c9h,0b3h,021h,021h	;ad5e   '●●●● タ゛ッシュツフノウ!!
	defb 000h
l5200_fin:
l5210:	defw l5210_fin,5210		;ad72   5210
	defb 08bh,020h,054h,04ah,0efh,013h,020h,0dah	;ad76   IF TJ=2 THEN
	defb 020h,00eh,0bch,002h	;ad7e    700
	defb 000h
l5210_fin:
l5220:	defw l5220_fin,5220		;ad83   5220
	defb 042h,024h,0efh,022h,0bch,0ach,0afh,0c0h,0b0h,096h,0deh,020h,09ch,0efh,08fh,0e3h,092h,0f9h,0e9h,0e3h,0deh,0a4h,09fh,0e4h	;ad87   B$="シャッターか゛ しまっているのて゛、そとにて゛ることか゛Rて゛きません。E"
	defb 0e6h,0e3h,0deh,0f9h,09ah,0e4h,096h,0deh,052h,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h,045h,022h	;ad9f
	defb 000h
l5220_fin:
;     La persiana esta cerrada: no se puede / salir.
l5230:	defw l5230_fin,5230		;adb2   5230
	defb 08dh,020h,00eh,06ch,007h,03ah	;adb6   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;adbc   GOTO 1190
	defb 000h
l5230_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;adc2   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;adc6   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;addc   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ade0   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;adf8
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;adfa   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;adfe   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ae06   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ae0a   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ae22
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ae3b   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ae3f   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ae57
	defb 00fh,011h,029h	;ae6f
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;ae73   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;ae77   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;ae8f
	defb 00fh,019h,029h	;aea7
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;aeab   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;aeaf   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;aec7
	defb 00fh,021h,029h	;aedf
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;aee3   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;aee7   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;aef4   5580
	defb 0b4h,020h,023h,013h	;aef8   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;aefd   5590
	defb 08eh	;af01   RETURN
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;af03   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;af07   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;af1d   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;af21   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;af3a   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;af3e   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;af46   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;af4a   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;af62
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;af7b   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;af7f   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;af97
	defb 00fh,011h,029h	;afaf
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;afb3   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;afb7   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;afcf
	defb 00fh,019h,029h	;afe7
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;afeb   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;afef   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;b007
	defb 00fh,021h,029h	;b01f
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;b023   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;b027   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;b034   5680
	defb 0b4h,020h,023h,013h	;b038   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;b03d   5690
	defb 08eh	;b041   RETURN
	defb 000h
l5690_fin:

; A la pelea final
l5700:	defw l5700_fin,5700		;b043   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,020h,04fh,052h,020h,0c0h,0deh,0ddh,0bch,0deh,0aeh,0ddh	;b047   '●●●● マチ OR タ゛ンシ゛ョン
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;b05d   5705
	defb 0ffh,085h,045h,052h,0ffh,094h,020h,0ebh	;b061   INTERVAL OFF
	defb 000h
l5705_fin:
l5710:	defw l5710_fin,5710		;b06a   5710
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;b06e   PUTSPRITE 1,(0,215)
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;b07a   5715
	defb 08dh,020h,00eh,004h,029h,03ah	;b07e   GOSUB 10500:
	defb 08dh,020h,00eh,07ch,015h	;b084   GOSUB 5500
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;b08a   5720
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;b08e   ON ERROR GOTO 5800
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;b098   5730
	defb 08ah,020h,022h,042h,041h,054h,054h,04ch,045h,02eh,042h,041h,053h,022h	;b09c   RUN "BATTLE.BAS"
	defb 000h
l5730_fin:

; Fallo del disco: espera a que se meta
l5800:	defw l5800_fin,5800		;b0ab   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h	;b0af   '●●●● テ゛ィスクエラー
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;b0c0   5810
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;b0c4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;b0cd   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l5810_fin:
;     Error de disco!
l5820:	defw l5820_fin,5820		;b0e2   5820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;b0e6   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,022h	;b0ef   PRINT#1,"テ゛ィスクを ト゛ライフ゛1にいれて"
	defb 000h
l5820_fin:
;     Mete el disco en la unidad 1
l5830:	defw l5830_fin,5830		;b108   5830
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;b10c   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;b115   PRINT#1,"リターンキーを おしてくた゛さい。"
	defb 000h
l5830_fin:
;     y pulsa RETURN.
l5840:	defw l5840_fin,5840		;b12d   5840
	defb 0a7h,020h,00eh,0dah,016h	;b131   RESUME 5850
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;b137   5850
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b13b   FOR I=1 TO 100:
	defb 083h	;b146   NEXT
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;b148   5860
	defb 041h,024h,0efh,0ech	;b14c   A$=INKEY$
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;b151   5870
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b155   IF A$=CHR$(13) THEN
	defb 020h,00eh,0f8h,016h,020h	;b162    5880 
	defb 03ah,0a1h,020h,00eh,0e4h,016h	;b167   ELSE 5860
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;b16e   5880
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;b172   IF INKEY$<>"" THEN
	defb 020h,00eh,0f8h,016h	;b17b    5880
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;b180   5890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b184   LINE(16,161)-(239,192),0,BF
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;b19a   5900
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;b19e   ON ERROR GOTO 0:
	defb 089h,020h,00eh,058h,016h	;b1a8   GOTO 5720
	defb 000h
l5900_fin:

; Los colores
l8000:	defw l8000_fin,8000		;b1ae   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;b1b2   '●●●● PALET DATA
	defb 000h
l8000_fin:

; Colores y los cinco enemigos
l8010:	defw l8010_fin,8010		;b1c5   8010
	defb 084h,020h,034h,02ch,030h,02ch,030h,02ch,020h,032h,02ch,030h,02ch,032h,02ch,020h,034h,02ch,032h,02ch,037h,02ch,020h,035h	;b1c9   DATA 4,0,0, 2,0,2, 4,2,7, 5,5,5, 7,7,7, 5,0,0, 7,6,0, 7,4,0
	defb 02ch,035h,02ch,035h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;b1e1
	defb 030h,02ch,020h,037h,02ch,034h,02ch,030h	;b1f9
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b202   8020
	defb 084h,020h,036h,02ch,032h,02ch,030h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;b206   DATA 6,2,0, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;b21e
	defb 030h	;b236
	defb 000h
l8020_fin:
l8030:	defw l8030_fin,8030		;b238   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b23c   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b250   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b254   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b26c
	defb 000h
l8040_fin:
l8045:	defw l8045_fin,8045		;b27d   8045
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;b281   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;b299
	defb 000h
l8045_fin:
l8050:	defw l8050_fin,8050		;b2a3   8050
	defb 084h,020h,030h,020h,02ch,031h,020h,02ch,037h,020h,02ch,046h,020h,02ch,031h,039h,02ch,031h,030h,02ch,033h,031h,02ch,033h	;b2a7   DATA 0 ,1 ,7 ,F ,19,10,31,31,30,39,5F,5C,6E,67,11,8
	defb 031h,02ch,033h,030h,02ch,033h,039h,02ch,035h,046h,02ch,035h,043h,02ch,036h,045h,02ch,036h,037h,02ch,031h,031h,02ch,038h	;b2bf
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b2d8   8060
	defb 084h,020h,030h,020h,02ch,043h,030h,02ch,046h,030h,02ch,046h,038h,02ch,043h,043h,02ch,038h,034h,02ch,043h,036h,02ch,043h	;b2dc   DATA 0 ,C0,F0,F8,CC,84,C6,C6,86,CE,FD,1D,3B,73,C4,8
	defb 036h,02ch,038h,036h,02ch,043h,045h,02ch,046h,044h,02ch,031h,044h,02ch,033h,042h,02ch,037h,033h,02ch,043h,034h,02ch,038h	;b2f4
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b30d   8070
	defb 084h,020h,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,030h,020h,02ch,020h,036h,02ch,020h,046h,02ch,020h,046h,02ch,020h	;b311   DATA 0 ,0 ,0 ,0 , 6, F, F, F, F, 6,20,23, 1, 8,1C,7C
	defb 046h,02ch,020h,046h,02ch,020h,036h,02ch,032h,030h,02ch,032h,033h,02ch,020h,031h,02ch,020h,038h,02ch,031h,043h,02ch,037h	;b329
	defb 043h	;b341
	defb 000h
l8070_fin:
l8080:	defw l8080_fin,8080		;b343   8080
	defb 084h,020h,032h,020h,02ch,032h,020h,02ch,032h,020h,02ch,030h,020h,02ch,033h,032h,02ch,037h,041h,02ch,037h,041h,02ch,037h	;b347   DATA 2 ,2 ,2 ,0 ,32,7A,7A,78,78,30, 2,E2,C0,88,1C,1F
	defb 038h,02ch,037h,038h,02ch,033h,030h,02ch,020h,032h,02ch,045h,032h,02ch,043h,030h,02ch,038h,038h,02ch,031h,043h,02ch,031h	;b35f
	defb 046h	;b377
	defb 000h
l8080_fin:
l8090:	defw l8090_fin,8090		;b379   8090
	defb 03ah,08fh,0e6h	;b37d   '
	defb 000h
l8090_fin:
l8100:	defw l8100_fin,8100		;b381   8100
	defb 084h,020h,020h,030h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b385   DATA  0,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14
	defb 034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h,034h,02ch,031h	;b39d
	defb 034h	;b3b5
	defb 000h
l8100_fin:
l8110:	defw l8110_fin,8110		;b3b7   8110
	defb 084h,020h,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,036h	;b3bb   DATA 69,69,69,69,69,69,69,69,69,69,69,70,70,70,75,75
	defb 039h,02ch,036h,039h,02ch,036h,039h,02ch,036h,039h,02ch,037h,030h,02ch,037h,030h,02ch,037h,030h,02ch,037h,035h,02ch,037h	;b3d3
	defb 035h	;b3eb
	defb 000h
l8110_fin:
l8200:	defw l8200_fin,8200		;b3ed   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b3f1   '●●●● M.S DATA
	defb 000h
l8200_fin:

; F-171: 1080 puntos, ataque 2180, defensa 1860, falla el 14 %
l8210:	defw l8210_fin,8210		;b402   8210
	defb 084h,020h,030h,02ch,031h,030h,038h,030h,02ch,032h,031h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,031h	;b406   DATA 0,1080,2180,0,0,0,40,1860,-40,60,1,0,0,14,  55,63,6
	defb 038h,036h,030h,02ch,02dh,034h,030h,02ch,036h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,034h,02ch,020h,020h,035h,035h	;b41e
	defb 02ch,036h,033h,02ch,036h	;b436
	defb 000h
l8210_fin:

; ハイ・コッフラー: 685 puntos, ataque 2040, defensa 1750, falla el 40 %
l8220:	defw l8220_fin,8220		;b43c   8220
	defb 084h,020h,030h,02ch,036h,038h,035h,02ch,032h,030h,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,031h,037h	;b440   DATA 0,685,2040,0,0,0,60,1750,150,0,1,0,0,40,    59,63,6
	defb 035h,030h,02ch,031h,035h,030h,02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,020h,020h,020h,020h,035h,039h	;b458
	defb 02ch,036h,033h,02ch,036h	;b470
	defb 000h
l8220_fin:

; スカイ: 990 puntos, ataque 2100, defensa 1860, falla el 15 %; de lo que deja, el 5 % es un arma
l8230:	defw l8230_fin,8230		;b476   8230
	defb 084h,020h,030h,02ch,039h,039h,030h,02ch,032h,031h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,031h,038h	;b47a   DATA 0,990,2100,0,0,0,80,1860,-40,50,1,5,1,15,   64,86,3
	defb 036h,030h,02ch,02dh,034h,030h,02ch,035h,030h,02ch,031h,02ch,035h,02ch,031h,02ch,031h,035h,02ch,020h,020h,020h,036h,034h	;b492
	defb 02ch,038h,036h,02ch,033h	;b4aa
	defb 000h
l8230_fin:

; イコーカ: 1200 puntos, ataque 2200 y 2275, defensa 1800, falla el 5 %; de lo que deja, el 5 % es un arma
l8231:	defw l8231_fin,8231		;b4b0   8231
	defb 084h,020h,030h,02ch,031h,032h,030h,030h,02ch,032h,032h,030h,030h,02ch,032h,032h,037h,035h,02ch,030h,02ch,030h,02ch,033h	;b4b4   DATA 0,1200,2200,2275,0,0,30,1800,0,-80,1,5,2,5, 69,71,5
	defb 030h,02ch,031h,038h,030h,030h,02ch,030h,02ch,02dh,038h,030h,02ch,031h,02ch,035h,02ch,032h,02ch,035h,02ch,020h,036h,039h	;b4cc
	defb 02ch,037h,031h,02ch,035h	;b4e4
	defb 000h
l8231_fin:

; キャラク: 800 puntos, ataque 2030 y 2080, defensa 1900, falla el 20 %; de lo que deja, el 4 % es un arma
l8232:	defw l8232_fin,8232		;b4ea   8232
	defb 084h,020h,030h,02ch,038h,030h,030h,02ch,032h,030h,033h,030h,02ch,032h,030h,038h,030h,02ch,030h,02ch,030h,02ch,032h,030h	;b4ee   DATA 0,800,2030,2080,0,0,20,1900,0,0,1,4,3,20,   69,71,5
	defb 02ch,031h,039h,030h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,034h,02ch,033h,02ch,032h,030h,02ch,020h,020h,020h,036h,039h	;b506
	defb 02ch,037h,031h,02ch,035h	;b51e
	defb 000h
l8232_fin:

; Colores y los cinco enemigos
l8240:	defw l8240_fin,8240		;b524   8240
	defb 084h,020h,046h,02dh,031h,037h,031h,02ch,0cah,0b2h,0a5h,0bah,0afh,0cch,0deh,0d7h,0b0h,02ch,0bdh,0deh,0b6h,0deh,0b2h,02ch	;b528   DATA F-171,ハイ・コッフ゛ラー,ス゛カ゛イ,イコーカ゛,キャラク
	defb 0b2h,0bah,0b0h,0b6h,0deh,02ch,0b7h,0ach,0d7h,0b8h	;b540
	defb 000h
l8240_fin:
;     High Cobbler
;     Zugai ("Craneo")
;     Ikooga
;     Kyaraku

; Que dibujo tiene cada espada
l8250:	defw l8250_fin,8250		;b54b   8250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b54f   '●●●● ソート゛ ノ カタチ
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;b562   8260
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b566   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b57e
	defb 000h
l8260_fin:

; El doctor Curry, preso: fabrica armas para ellos a la fuerza
l9000:	defw l9000_fin,9000		;b588   9000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b6h,0d8h,0b0h,0cah,0b6h,0beh	;b58c   '●●●● カリーハカセ
	defb 000h
l9000_fin:
l9010:	defw l9010_fin,9010		;b59b   9010
	defb 08bh,020h,0ffh,097h,028h,058h,059h,0f2h,012h,029h,0efh,00fh,013h,020h,0dah	;b59f   IF PEEK(XY-1)=19 THEN
	defb 020h,00eh,0bch,002h	;b5ae    700
	defb 000h
l9010_fin:
l9015:	defw l9015_fin,9015		;b5b3   9015
	defb 0d6h,028h,00fh,028h,02ch,00fh,02ah,029h,0f2h,028h,00fh,067h,02ch,00fh,07bh,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;b5b7   COPY(40,42)-(103,123),0 TO (0,80),3
	defb 00fh,050h,029h,02ch,014h	;b5cf
	defb 000h
l9015_fin:
l9020:	defw l9020_fin,9020		;b5d5   9020
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;b5d9   PUTSPRITE 1,(0,215):
	defb 08dh,020h,00eh,080h,025h	;b5e5   GOSUB 9600
	defb 000h
l9020_fin:
l9100:	defw l9100_fin,9100		;b5eb   9100
	defb 042h,024h,0efh,022h,095h,095h,0a4h,09ch,0fdh,0e6h,08dh,093h,09ch,08ch,0e4h,0eah,020h,097h,0f0h,0e0h,0deh,08fh,0e0h,0e9h	;b5ef   B$="おお、しんにゅうしゃとは きみた゛ったのか!Rやつらは ひっしになって、きみをさか゛している。Rわしは ウェホ゜ンのかいはつのために、ここへRつれてこられたんた゛。E"
	defb 096h,021h,052h,0f4h,0e2h,0f7h,0eah,020h,0ebh,08fh,09ch,0e6h,0e5h,08fh,0e3h,0a4h,097h,0f0h,086h,09bh,096h,0deh,09ch,0e3h	;b607
	defb 092h,0f9h,0a1h,052h,0fch,09ch,0eah,020h,0b3h,0aah,0ceh,0dfh,0ddh,0e9h,096h,092h,0eah,0e2h,0e9h,0e0h,0f2h,0e6h,0a4h,09ah	;b61f
	defb 09ah,0edh,052h,0e2h,0fah,0e3h,09ah,0f7h,0fah,0e0h,0fdh,0e0h,0deh,0a1h,045h,022h	;b637
	defb 000h
l9100_fin:
;     Anda, el intruso eras tu! / Te estan buscando como locos. / A mi me han traido aqui para / inventarles un arma.
l9110:	defw l9110_fin,9110		;b648   9110
	defb 08dh,020h,00eh,06ch,007h,03ah	;b64c   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b652   GOSUB 9500
	defb 000h
l9110_fin:

; La Sadameja: el arma mas fuerte, sin acabar. Si se usa, destroza la armadura
l9120:	defw l9120_fin,9120		;b658   9120
	defb 042h,024h,0efh,022h,0b1h,0ddh,0bah,0b8h,09eh,092h,0e9h,0ceh,0deh,0bdh,0e9h,0c3h,0deh,0afh,0c4h,0deh,0d7h,0ddh,0c0h,0deh	;b65c   B$="アンコクせいのホ゛スのテ゛ット゛ランタ゛ーは、とてもRつよいやつた゛と きいている。Rきみて゛も かてるかと゛うか、わからない。Rこいつさえ かんせいすれは゛いいのた゛か゛・・・E"
	defb 0b0h,0eah,0a4h,0e4h,0e3h,0f3h,052h,0e2h,0f6h,092h,0f4h,0e2h,0e0h,0deh,0e4h,020h,097h,092h,0e3h,092h,0f9h,0a1h,052h,097h	;b674
	defb 0f0h,0e3h,0deh,0f3h,020h,096h,0e3h,0f9h,096h,0e4h,0deh,093h,096h,0a4h,0fch,096h,0f7h,0e5h,092h,0a1h,052h,09ah,092h,0e2h	;b68c
	defb 09bh,094h,020h,096h,0fdh,09eh,092h,09dh,0fah,0eah,0deh,092h,092h,0e9h,0e0h,0deh,096h,0deh,0a5h,0a5h,0a5h,045h,022h	;b6a4
	defb 000h
l9120_fin:
;     Dicen que Dead Randar, el jefe de Ankoku, / es muy fuerte. / No se si podras ganarle ni tu. / Si pudiera acabar esto...
l9130:	defw l9130_fin,9130		;b6bc   9130
	defb 08dh,020h,00eh,06ch,007h,03ah	;b6c0   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b6c6   GOSUB 9500
	defb 000h
l9130_fin:
l9140:	defw l9140_fin,9140		;b6cc   9140
	defb 042h,024h,0efh,022h,09fh,0fah,0eah,020h,092h,08fh,0e0h,092h,03fh,045h,022h,03ah	;b6d0   B$="それは いったい?E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;b6e0   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b6e6   GOSUB 9500
	defb 000h
l9140_fin:
;     Y eso que es?
l9150:	defw l9150_fin,9150		;b6ec   9150
	defb 042h,024h,0efh,022h,09ah,0fah,0eah,020h,0bbh,0c0h,0deh,0d2h,0bch,0deh,0ach,0e4h,092h,08fh,0e3h,0a4h,09bh,092h,097h,08eh	;b6f0   B$="これは サタ゛メシ゛ャといって、さいきょうのRウェホ゜ンなんた゛か゛、また゛ かいはつちゅうた゛からRおおきすき゛て オフ゜ションとしてしか そうひ゛か゛Rて゛きないし・・・E"
	defb 093h,0e9h,052h,0b3h,0aah,0ceh,0dfh,0ddh,0e5h,0fdh,0e0h,0deh,096h,0deh,0a4h,0efh,0e0h,0deh,020h,096h,092h,0eah,0e2h,0e1h	;b708
	defb 08dh,093h,0e0h,0deh,096h,0f7h,052h,095h,095h,097h,09dh,097h,0deh,0e3h,020h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,0e4h,09ch,0e3h	;b720
	defb 09ch,096h,020h,09fh,093h,0ebh,0deh,096h,0deh,052h,0e3h,0deh,097h,0e5h,092h,09ch,0a5h,0a5h,0a5h,045h,022h	;b738
	defb 000h
l9150_fin:
;     Se llama Sadameja ("es el destino") y es el arma / mas fuerte, pero esta a medio hacer: / es tan grande que solo se puede llevar / como opcion, y...
l9160:	defw l9160_fin,9160		;b74e   9160
	defb 08dh,020h,00eh,06ch,007h,03ah	;b752   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b758   GOSUB 9500
	defb 000h
l9160_fin:
l9170:	defw l9170_fin,9170		;b75e   9170
	defb 042h,024h,0efh,022h,0e3h,0deh,097h,0e5h,092h,09ch,03fh,045h,022h,03ah	;b762   B$="て゛きないし?E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;b770   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b776   GOSUB 9500
	defb 000h
l9170_fin:
;     Y...?
l9180:	defw l9180_fin,9180		;b77c   9180
	defb 042h,024h,0efh,022h,092h,0efh,0e9h,0efh,0efh,0e3h,0deh,020h,09ch,0f6h,093h,09dh,0f9h,0e4h,0a4h,09fh,093h,0ebh,0deh,09ch	;b780   B$="いまのままて゛ しようすると、そうひ゛したメカはRホ゛ロホ゛ロになってしまうた゛ろう。E"
	defb 0e0h,0d2h,0b6h,0eah,052h,0ceh,0deh,0dbh,0ceh,0deh,0dbh,0e6h,0e5h,08fh,0e3h,09ch,0efh,093h,0e0h,0deh,0fbh,093h,0a1h,045h	;b798
	defb 022h	;b7b0
	defb 000h
l9180_fin:
;     Si se usa como esta, el robot que / la lleve quedara hecho polvo.
l9190:	defw l9190_fin,9190		;b7b2   9190
	defb 08dh,020h,00eh,06ch,007h,03ah	;b7b6   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b7bc   GOSUB 9500
	defb 000h
l9190_fin:

; Le pides que te la ponga
l9200:	defw l9200_fin,9200		;b7c2   9200
	defb 042h,024h,0efh,022h,0a5h,0a5h,0a5h,0a4h,0eah,096h,09eh,0a1h,052h,09fh,0e9h,0bbh,0c0h,0deh,0d2h,0bch,0deh,0ach,086h,0a4h	;b7c6   B$="・・・、はかせ。Rそのサタ゛メシ゛ャを、おれのメカに つけてくれないか?E"
	defb 095h,0fah,0e9h,0d2h,0b6h,0e6h,020h,0e2h,099h,0e3h,098h,0fah,0e5h,092h,096h,03fh,045h,022h	;b7de
	defb 000h
l9200_fin:
;     ..., profesor. / Me pone la Sadameja en mi robot?
l9210:	defw l9210_fin,9210		;b7f1   9210
	defb 08dh,020h,00eh,06ch,007h,03ah	;b7f5   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b7fb   GOSUB 9500
	defb 000h
l9210_fin:
l9220:	defw l9220_fin,9220		;b801   9220
	defb 042h,024h,0efh,022h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,08fh,0e3h,021h,03fh,052h,0f3h,09ch,096h,09ch,0e0h,0f7h,020h,09ch,0e7h	;b805   B$="な、なんた゛って!?Rもしかしたら しぬかもしれないんた゛そ゛!E"
	defb 096h,0f3h,09ch,0fah,0e5h,092h,0fdh,0e0h,0deh,09fh,0deh,021h,045h,022h	;b81d
	defb 000h
l9220_fin:
;     Q-que dices!? / Que te puedes matar!
l9230:	defw l9230_fin,9230		;b82c   9230
	defb 08dh,020h,00eh,06ch,007h,03ah	;b830   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b836   GOSUB 9500
	defb 000h
l9230_fin:
l9240:	defw l9240_fin,9240		;b83c   9240
	defb 042h,024h,0efh,022h,09ch,096h,09ch,0a4h,09ah,0fah,09ch,096h,0eeh,093h,0eeh,093h,096h,0deh,020h,0e5h,092h,0fdh,0e0h,0deh	;b840   B$="しかし、これしかほうほうか゛ ないんた゛。Rたのむ、はかせ。 やってくれ!E"
	defb 0a1h,052h,0e0h,0e9h,0f1h,0a4h,0eah,096h,09eh,0a1h,020h,0f4h,08fh,0e3h,098h,0fah,021h,045h,022h	;b858
	defb 000h
l9240_fin:
;     No hay otra manera. / Se lo ruego, profesor. Hagalo!
l9250:	defw l9250_fin,9250		;b86c   9250
	defb 08dh,020h,00eh,06ch,007h,03ah	;b870   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b876   GOSUB 9500
	defb 000h
l9250_fin:
l9260:	defw l9260_fin,9260		;b87c   9260
	defb 042h,024h,0efh,022h,0a5h,0a5h,0a5h,0fch,096h,08fh,0e0h,0a1h,020h,0f3h,093h,0a4h,0e5h,0e6h,0f3h,092h,093h,0efh,092h,0a1h	;b880   B$="・・・わかった。 もう、なにもいうまい。Rそれし゛ゃあ サタ゛メシ゛ャをつけるそ゛!E"
	defb 052h,09fh,0fah,09ch,0deh,08ch,091h,020h,0bbh,0c0h,0deh,0d2h,0bch,0deh,0ach,086h,0e2h,099h,0f9h,09fh,0deh,021h,045h,022h	;b898
	defb 000h
l9260_fin:
;     ...De acuerdo. No digo nada mas. / Vamos a poner la Sadameja!
l9270:	defw l9270_fin,9270		;b8b1   9270
	defb 08dh,020h,00eh,06ch,007h,03ah	;b8b5   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b8bb   GOSUB 9500
	defb 000h
l9270_fin:
l9275:	defw l9275_fin,9275		;b8c1   9275
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h	;b8c5   LINE(160,96)-(239,103),0,BF
	defb 000h
l9275_fin:
l9280:	defw l9280_fin,9280		;b8db   9280
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;b8df   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0bbh,0c0h,0deh,0d2h,0bch,0deh,0ach,022h,03ah	;b8e8   PRINT#1,"サタ゛メシ゛ャ":
	defb 048h,028h,019h,029h,0efh,00fh,00ah	;b8f6   H(8)=10
	defb 000h
l9280_fin:
;     Sadameja ("es el destino")
l9290:	defw l9290_fin,9290		;b8fe   9290
	defb 08dh,020h,00eh,01ch,025h	;b902   GOSUB 9500
	defb 000h
l9290_fin:

; Y que no la uses si puedes evitarlo
l9300:	defw l9300_fin,9300		;b908   9300
	defb 042h,024h,0efh,022h,0f6h,09ch,0a4h,09ch,0deh,08dh,0fdh,0ebh,0deh,04fh,04bh,0e0h,0deh,021h,052h,0e0h,0e0h,0deh,09ch,0a4h	;b90c   B$="よし、し゛ゅんひ゛OKた゛!Rたた゛し、て゛きることなら つかうんし゛ゃないそ゛。E"
	defb 0e3h,0deh,097h,0f9h,09ah,0e4h,0e5h,0f7h,020h,0e2h,096h,093h,0fdh,09ch,0deh,08ch,0e5h,092h,09fh,0deh,0a1h,045h,022h	;b924
	defb 000h
l9300_fin:
;     Lista! / Pero si puedes, no la uses.
l9320:	defw l9320_fin,9320		;b93c   9320
	defb 08dh,020h,00eh,06ch,007h,03ah	;b940   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b946   GOSUB 9500
	defb 000h
l9320_fin:
l9330:	defw l9330_fin,9330		;b94c   9330
	defb 042h,024h,0efh,022h,091h,091h,0a4h,0fch,096h,08fh,0e3h,092h,0f9h,0a1h,045h,022h,03ah	;b950   B$="ああ、わかっている。E":
	defb 08dh,020h,00eh,06ch,007h,03ah	;b961   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b967   GOSUB 9500
	defb 000h
l9330_fin:
;     Si, ya lo se.
l9340:	defw l9340_fin,9340		;b96d   9340
	defb 042h,024h,0efh,022h,09ah,0e9h,095h,098h,0e6h,0a4h,097h,0f0h,0e9h,09bh,096h,0deh,09ch,0e3h,092h,0f9h,020h,0ebh,0e4h,0e0h	;b971   B$="このおくに、きみのさか゛している ひとたちか゛Rいるはす゛た゛。 はやくたすけて にけ゛よう。E"
	defb 0e1h,096h,0deh,052h,092h,0f9h,0eah,09dh,0deh,0e0h,0deh,0a1h,020h,0eah,0f4h,098h,0e0h,09dh,099h,0e3h,020h,0e6h,099h,0deh	;b989
	defb 0f6h,093h,0a1h,045h,022h	;b9a1
	defb 000h
l9340_fin:
;     Al fondo tiene que estar la gente / que buscas. Rescatalos y huyamos.
l9350:	defw l9350_fin,9350		;b9a7   9350
	defb 08dh,020h,00eh,06ch,007h,03ah	;b9ab   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;b9b1   GOSUB 9500
	defb 000h
l9350_fin:
l9355:	defw l9355_fin,9355		;b9b7   9355
	defb 08dh,020h,00eh,0e4h,025h	;b9bb   GOSUB 9700
	defb 000h
l9355_fin:
l9360:	defw l9360_fin,9360		;b9c1   9360
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,030h	;b9c5   COPY(48,16)-(63,31),2 TO (48,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;b9dd
	defb 000h
l9360_fin:
l9370:	defw l9370_fin,9370		;b9e4   9370
	defb 098h,020h,058h,059h,0f2h,012h,02ch,00fh,013h	;b9e8   POKE XY-1,19
	defb 000h
l9370_fin:
l9380:	defw l9380_fin,9380		;b9f2   9380
	defb 089h,020h,00eh,0a6h,004h	;b9f6   GOTO 1190
	defb 000h
l9380_fin:

; Josephine y las demas, libres. Hay que encontrar el acorazado
l9400:	defw l9400_fin,9400		;b9fc   9400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b7h,0adh,0b3h,0bch,0adh,0c2h	;ba00   '●●●● キュウシュツ
	defb 000h
l9400_fin:
l9410:	defw l9410_fin,9410		;ba0f   9410
	defb 08bh,020h,04ah,054h,0eeh,011h,020h,0dah	;ba13   IF JT>0 THEN
	defb 020h,00eh,0bch,002h	;ba1b    700
	defb 000h
l9410_fin:
l9420:	defw l9420_fin,9420		;ba20   9420
	defb 042h,024h,0efh,022h,0bch,0deh,0aeh,0beh,0cch,0a8h,0b0h,0c7h,0a4h,0e0h,09dh,099h,0e6h,097h,0e0h,0f6h,021h,052h,09bh,091h	;ba24   B$="シ゛ョセフィーヌ、たすけにきたよ!Rさあ、みんな! はやく ここからて゛るんた゛!E"
	defb 0a4h,0f0h,0fdh,0e5h,021h,020h,0eah,0f4h,098h,020h,09ah,09ah,096h,0f7h,0e3h,0deh,0f9h,0fdh,0e0h,0deh,021h,045h,022h	;ba3c
	defb 000h
l9420_fin:
;     Josephine, he venido a rescatarte! / Venga, todos fuera de aqui!
l9430:	defw l9430_fin,9430		;ba54   9430
	defb 08dh,020h,00eh,06ch,007h,03ah	;ba58   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;ba5e   GOSUB 9500
	defb 000h
l9430_fin:
l9440:	defw l9440_fin,9440		;ba64   9440
	defb 042h,024h,0efh,022h,0eah,0f4h,098h,020h,097h,08eh,0e0h,0deh,092h,09eh,0fdh,096h,0fdh,086h,0f0h,0e2h,099h,0e3h,0a4h,052h	;ba68   B$="はやく きょた゛いせんかんをみつけて、Rた゛っしゅつさせよう。E"
	defb 0e0h,0deh,08fh,09ch,08dh,0e2h,09bh,09eh,0f6h,093h,0a1h,045h,022h	;ba80
	defb 000h
l9440_fin:
;     Busquemos la nave de guerra / y que escapen en ella.
l9450:	defw l9450_fin,9450		;ba8e   9450
	defb 08dh,020h,00eh,06ch,007h,03ah	;ba92   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;ba98   GOSUB 9500
	defb 000h
l9450_fin:
l9460:	defw l9460_fin,9460		;ba9e   9460
	defb 04ah,054h,0efh,012h,03ah	;baa2   JT=1:
	defb 089h,020h,00eh,0a6h,004h	;baa7   GOTO 1190
	defb 000h
l9460_fin:

; Espera un boton
l9500:	defw l9500_fin,9500		;baad   9500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,057h,041h,049h,054h	;bab1   '●●●● WAIT
	defb 000h
l9500_fin:
l9510:	defw l9510_fin,9510		;babe   9510
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h	;bac2   FOR I=1 TO 300
	defb 000h
l9510_fin:
l9520:	defw l9520_fin,9520		;bace   9520
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;bad2   IF STRIG(0) OR STRIG(1) OR STRIG(3) THEN
	defb 0dah	;baea
	defb 020h,00eh,044h,025h	;baeb    9540
	defb 000h
l9520_fin:
l9530:	defw l9530_fin,9530		;baf0   9530
	defb 083h	;baf4   NEXT
	defb 000h
l9530_fin:
l9540:	defw l9540_fin,9540		;baf6   9540
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;bafa   LINE(16,161)-(239,192),0,BF
	defb 000h
l9540_fin:

; Espera un boton, o unos segundos, y borra la ventana
l9550:	defw l9550_fin,9550		;bb10   9550
	defb 08eh	;bb14   RETURN
	defb 000h
l9550_fin:

; Aparece Curry, a la izquierda
l9600:	defw l9600_fin,9600		;bb16   9600
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,0b6h,0d8h,0b0h,020h,050h,055h,054h,020h,031h	;bb1a   '●●● カリー PUT 1
	defb 000h
l9600_fin:
l9630:	defw l9630_fin,9630		;bb2b   9630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,027h	;bb2f   FOR I=0 TO 39
	defb 000h
l9630_fin:
l9640:	defw l9640_fin,9640		;bb3a   9640
	defb 0d6h,028h,00fh,080h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0bfh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;bb3e   COPY(128,I*2)-(191,I*2+1),3 TO (40,42+I*2),0
	defb 020h,028h,00fh,028h,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bb56
	defb 000h
l9640_fin:
l9650:	defw l9650_fin,9650		;bb65   9650
	defb 083h	;bb69   NEXT
	defb 000h
l9650_fin:

; Curry, dibujado de arriba abajo
l9660:	defw l9660_fin,9660		;bb6b   9660
	defb 08eh	;bb6f   RETURN
	defb 000h
l9660_fin:

; Se cierra la ventana
l9700:	defw l9700_fin,9700		;bb71   9700
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,050h,055h,054h,020h,043h,055h,054h,020h,031h	;bb75   '●●● PUT CUT 1
	defb 000h
l9700_fin:
l9730:	defw l9730_fin,9730		;bb86   9730
	defb 082h,020h,049h,0efh,00fh,027h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;bb8a   FOR I=39 TO 0 STEP-1
	defb 000h
l9730_fin:
l9740:	defw l9740_fin,9740		;bb99   9740
	defb 0d6h,028h,011h,02ch,00fh,050h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,03fh,02ch,00fh,050h,0f1h,049h,0f3h,013h,0f1h,012h	;bb9d   COPY(0,80+I*2)-(63,80+I*2+1),3 TO (40,42+I*2),0
	defb 029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bbb5
	defb 000h
l9740_fin:
l9750:	defw l9750_fin,9750		;bbc9   9750
	defb 083h,03ah	;bbcd   NEXT:
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h	;bbcf   PUTSPRITE 1,(64,72),,1
	defb 000h
l9750_fin:

; Quita la figura, de abajo arriba
l9760:	defw l9760_fin,9760		;bbdf   9760
	defb 08eh	;bbe3   RETURN
	defb 000h
l9760_fin:

; Aparece Curry, a la derecha
l9800:	defw l9800_fin,9800		;bbe5   9800
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,0b6h,0d8h,0b0h,020h,050h,055h,054h,020h,032h	;bbe9   '●●● カリー PUT 2
	defb 000h
l9800_fin:
l9810:	defw l9810_fin,9810		;bbfa   9810
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,027h	;bbfe   FOR I=0 TO 39
	defb 000h
l9810_fin:
l9820:	defw l9820_fin,9820		;bc09   9820
	defb 0d6h,028h,00fh,080h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0bfh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;bc0d   COPY(128,I*2)-(191,I*2+1),3 TO (74,42+I*2),0
	defb 020h,028h,00fh,04ah,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bc25
	defb 000h
l9820_fin:
l9830:	defw l9830_fin,9830		;bc34   9830
	defb 083h	;bc38   NEXT
	defb 000h
l9830_fin:

; Curry, mas a la derecha
l9840:	defw l9840_fin,9840		;bc3a   9840
	defb 08eh	;bc3e   RETURN
	defb 000h
l9840_fin:

; Aparece Randar
l9900:	defw l9900_fin,9900		;bc40   9900
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,0d7h,0ddh,0c0h,0deh,0b0h,020h,050h,055h,054h,020h,031h	;bc44   '●●● ランタ゛ー PUT 1
	defb 000h
l9900_fin:
l9910:	defw l9910_fin,9910		;bc57   9910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;bc5b   FOR I=0 TO 31
	defb 000h
l9910_fin:
l9920:	defw l9920_fin,9920		;bc66   9920
	defb 0d6h,028h,011h,02ch,00fh,090h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,03fh,02ch,00fh,090h,0f1h,049h,0f3h,013h,0f1h,012h	;bc6a   COPY(0,144+I*2)-(63,144+I*2+1),1 TO (8,42+I*2),0
	defb 029h,02ch,012h,020h,0d9h,020h,028h,019h,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bc82
	defb 000h
l9920_fin:
l9930:	defw l9930_fin,9930		;bc95   9930
	defb 083h	;bc99   NEXT
	defb 000h
l9930_fin:

; El heroe, dibujado de arriba abajo
l9940:	defw l9940_fin,9940		;bc9b   9940
	defb 08eh	;bc9f   RETURN
	defb 000h
l9940_fin:

; Aparece Josephine
l9950:	defw l9950_fin,9950		;bca1   9950
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,0bch,0deh,0aeh,0beh,020h,050h,055h,054h,020h,031h	;bca5   '●●● シ゛ョセ PUT 1
	defb 000h
l9950_fin:
l9960:	defw l9960_fin,9960		;bcb7   9960
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,027h	;bcbb   FOR I=0 TO 39
	defb 000h
l9960_fin:
l9970:	defw l9970_fin,9970		;bcc6   9970
	defb 0d6h,028h,00fh,0c0h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;bcca   COPY(192,I*2)-(255,I*2+1),3 TO (74,42+I*2),0
	defb 020h,028h,00fh,04ah,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bce2
	defb 000h
l9970_fin:
l9980:	defw l9980_fin,9980		;bcf1   9980
	defb 083h	;bcf5   NEXT
	defb 000h
l9980_fin:

; Josephine, dibujada de arriba abajo
l9990:	defw l9990_fin,9990		;bcf7   9990
	defb 08eh	;bcfb   RETURN
	defb 000h
l9990_fin:

; Se cierra la ventana
l10000:	defw l10000_fin,10000		;bcfd   10000
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,050h,055h,054h,020h,043h,055h,054h,020h,032h	;bd01   '●●● PUT CUT 2
	defb 000h
l10000_fin:
l10010:	defw l10010_fin,10010		;bd12   10010
	defb 082h,020h,049h,0efh,00fh,027h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;bd16   FOR I=39 TO 0 STEP-1
	defb 000h
l10010_fin:
l10020:	defw l10020_fin,10020		;bd25   10020
	defb 0d6h,028h,011h,02ch,00fh,050h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,083h,02ch,00fh,050h,0f1h,049h,0f3h,013h,0f1h,012h	;bd29   COPY(0,80+I*2)-(131,80+I*2+1),3 TO (8,42+I*2),0
	defb 029h,02ch,014h,020h,0d9h,020h,028h,019h,02ch,00fh,02ah,0f1h,049h,0f3h,013h,029h,02ch,011h	;bd41
	defb 000h
l10020_fin:
l10030:	defw l10030_fin,10030		;bd54   10030
	defb 083h,03ah	;bd58   NEXT:
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,040h,02ch,00fh,048h,029h,02ch,02ch,012h	;bd5a   PUTSPRITE 1,(64,72),,1
	defb 000h
l10030_fin:
l10040:	defw l10040_fin,10040		;bd6a   10040
	defb 08dh,020h,00eh,004h,029h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;bd6e   GOSUB 10500 '♦♦♦♦
	defb 000h
l10040_fin:

; El acorazado despega y sale por el hangar
l10050:	defw l10050_fin,10050		;bd7c   10050
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,0c0h,0deh,0afh,0bch,0adh,0c2h	;bd80   '●●● タ゛ッシュツ
	defb 000h
l10050_fin:
l10055:	defw l10055_fin,10055		;bd8e   10055
	defb 082h,020h,049h,0efh,018h,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;bd92   FOR I=7 TO 0 STEP-1
	defb 000h
l10055_fin:
l10060:	defw l10060_fin,10060		;bda0   10060
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0afh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;bda4   COPY(160,16)-(175,31),2 TO (64,56+I*2),0:
	defb 02ch,00fh,038h,0f1h,049h,0f3h,013h,029h,02ch,011h,03ah	;bdbc
	defb 083h	;bdc7   NEXT
	defb 000h
l10060_fin:
l10065:	defw l10065_fin,10065		;bdc9   10065
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;bdcd   COPY(48,16)-(63,31),2 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;bde5
	defb 000h
l10065_fin:
l10080:	defw l10080_fin,10080		;bdec   10080
	defb 082h,020h,049h,0efh,00fh,00fh,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;bdf0   FOR I=15 TO 0 STEP-1
	defb 000h
l10080_fin:
l10090:	defw l10090_fin,10090		;bdff   10090
	defb 0d6h,028h,00fh,0a0h,0f1h,049h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a0h,0f1h,049h,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h	;be03   COPY(160+I,16)-(160+I,31),2 TO (80+(I*-1),56),0
	defb 020h,028h,00fh,050h,0f1h,028h,049h,0f3h,0f2h,012h,029h,02ch,00fh,038h,029h,02ch,011h	;be1b
	defb 000h
l10090_fin:
l10100:	defw l10100_fin,10100		;be2d   10100
	defb 083h,03ah	;be31   NEXT:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;be33   _SOUT(&H29)
	defb 000h
l10100_fin:
l10105:	defw l10105_fin,10105		;be3e   10105
	defb 0d6h,028h,00fh,040h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,047h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h	;be42   COPY(64,56)-(79,71),0 TO (160,16),2
	defb 02ch,00fh,010h,029h,02ch,013h	;be5a
	defb 000h
l10105_fin:
l10106:	defw l10106_fin,10106		;be61   10106
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;be65   COPY(48,16)-(63,31),2 TO (64,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;be7d
	defb 000h
l10106_fin:
l10110:	defw l10110_fin,10110		;be84   10110
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,014h	;be88   FOR I=1 TO 3
	defb 000h
l10110_fin:
l10120:	defw l10120_fin,10120		;be92   10120
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0afh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;be96   COPY(160,16)-(175,31),2 TO (64+I*16,56),0
	defb 0f1h,049h,0f3h,00fh,010h,02ch,00fh,038h,029h,02ch,011h	;beae
	defb 000h
l10120_fin:
l10125:	defw l10125_fin,10125		;beba   10125
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;bebe   FOR J=1 TO 50:
	defb 083h	;bec9   NEXT
	defb 000h
l10125_fin:
l10130:	defw l10130_fin,10130		;becb   10130
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;becf   COPY(48,16)-(63,31),2 TO (64+I*16,56),0:
	defb 0f1h,049h,0f3h,00fh,010h,02ch,00fh,038h,029h,02ch,011h,03ah	;bee7
	defb 083h	;bef3   NEXT
	defb 000h
l10130_fin:
l10140:	defw l10140_fin,10140		;bef5   10140
	defb 098h,020h,058h,059h,02ch,00fh,013h,03ah	;bef9   POKE XY,19:
	defb 04ah,054h,0efh,013h	;bf01   JT=2
	defb 000h
l10140_fin:
l10141:	defw l10141_fin,10141		;bf06   10141
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;bf0a   FOR I=1 TO 600:
	defb 083h	;bf16   NEXT
	defb 000h
l10141_fin:
l10145:	defw l10145_fin,10145		;bf18   10145
	defb 05fh,053h,04fh,055h,054h,028h,01ah,02ch,011h,029h,03ah	;bf1c   _SOUT(9,0):
	defb 089h,020h,00eh,0a6h,004h	;bf27   GOTO 1190
	defb 000h
l10145_fin:

; El ordenador central, antes de tiempo
l10150:	defw l10150_fin,10150		;bf2d   10150
	defb 03ah,08fh,0e6h	;bf31   '
	defb 000h
l10150_fin:
l10160:	defw l10160_fin,10160		;bf35   10160
	defb 08bh,020h,04ah,054h,0efh,013h,020h,0dah	;bf39   IF JT=2 THEN
	defb 020h,00eh,0e2h,027h	;bf41    10210
	defb 000h
l10160_fin:
l10170:	defw l10170_fin,10170		;bf46   10170
	defb 042h,024h,0efh,022h,0e1h,08dh,093h,095h,093h,0bah,0ddh,0cbh,0dfh,0adh,0b0h,0c0h,0b0h,0e9h,0f6h,093h,0e3h,0deh,09dh,0a1h	;bf4a   B$="ちゅうおうコンヒ゜ューターのようて゛す。E":
	defb 045h,022h,03ah	;bf62
	defb 08dh,020h,00eh,06ch,007h,03ah	;bf65   GOSUB 1900:
	defb 089h,020h,00eh,0a6h,004h	;bf6b   GOTO 1190
	defb 000h
l10170_fin:
;     Parece el ordenador central.
l10200:	defw l10200_fin,10200		;bf71   10200   (no se llega nunca)
	defb 04ah,054h,0efh,013h,03ah	;bf75   JT=2:
	defb 089h,020h,00eh,0bch,002h	;bf7a   GOTO 700
	defb 000h
l10200_fin:

; Lo rompes
l10210:	defw l10210_fin,10210		;bf80   10210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h	;bf84   FOR I=1 TO 20
	defb 000h
l10210_fin:
l10220:	defw l10220_fin,10220		;bf8f   10220
	defb 0d6h,028h,00fh,040h,02ch,00fh,010h,029h,0f2h,028h,00fh,04fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;bf93   COPY(64,16)-(79,31),2 TO (64,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;bfab
	defb 000h
l10220_fin:
l10230:	defw l10230_fin,10230		;bfb2   10230
	defb 0d6h,028h,00fh,030h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;bfb6   COPY(48,16)-(63,31),2 TO (64,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;bfce
	defb 000h
l10230_fin:
l10240:	defw l10240_fin,10240		;bfd5   10240
	defb 083h	;bfd9   NEXT
	defb 000h
l10240_fin:
l10250:	defw l10250_fin,10250		;bfdb   10250
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,057h,02ch,00fh,04fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;bfdf   COPY(56,48)-(87,79),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;bff7
	defb 000h
l10250_fin:
l10260:	defw l10260_fin,10260		;bffe   10260
	defb 058h,0efh,00fh,038h,03ah	;c002   X=56:
	defb 059h,0efh,00fh,030h,03ah	;c007   Y=48:
	defb 08dh,020h,00eh,05ch,00dh	;c00c   GOSUB 3420
	defb 000h
l10260_fin:
l10265:	defw l10265_fin,10265		;c012   10265
	defb 054h,04dh,0efh,00fh,028h	;c016   TM=40
	defb 000h
l10265_fin:

; Cuarenta segundos para salir, con el reloj del BASIC
l10270:	defw l10270_fin,10270		;c01c   10270
	defb 042h,024h,0efh,022h,0e0h,08fh,0e0h,092h,0efh,0a4h,0bah,0ddh,0cbh,0dfh,0adh,0b0h,0c0h,0b0h,086h,020h,0eah,096h,092h,09ch	;c020   B$="たったいま、コンヒ゜ューターを はかいしました。Rあと40セコント゛て゛ アンコクせいはRは゛くはつします。Rいっこくもはやく た゛っしゅつしてくた゛さい。E"
	defb 0efh,09ch,0e0h,0a1h,052h,091h,0e4h,034h,030h,0beh,0bah,0ddh,0c4h,0deh,0e3h,0deh,020h,0b1h,0ddh,0bah,0b8h,09eh,092h,0eah	;c038
	defb 052h,0eah,0deh,098h,0eah,0e2h,09ch,0efh,09dh,0a1h,052h,092h,08fh,09ah,098h,0f3h,0eah,0f4h,098h,020h,0e0h,0deh,08fh,09ch	;c050
	defb 08dh,0e2h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;c068
	defb 000h
l10270_fin:
;     El ordenador acaba de ser destruido. / Dentro de 40 segundos el Planeta / Oscuro explotara. / Escape cuanto antes.
l10280:	defw l10280_fin,10280		;c075   10280
	defb 08dh,020h,00eh,06ch,007h,03ah	;c079   GOSUB 1900:
	defb 08dh,020h,00eh,01ch,025h	;c07f   GOSUB 9500
	defb 000h
l10280_fin:
l10285:	defw l10285_fin,10285		;c085   10285
	defb 098h,020h,00ch,0c6h,0d8h,02ch,00fh,01bh	;c089   POKE &HD8C6,27
	defb 000h
l10285_fin:
l10290:	defw l10290_fin,10290		;c092   10290
	defb 095h,020h,0ffh,085h,045h,052h,0ffh,094h,0efh,00fh,03ch,020h,08dh,020h,00eh,06eh,028h	;c096   ON INTERVAL=60 GOSUB 10350
	defb 000h
l10290_fin:
l10300:	defw l10300_fin,10300		;c0a8   10300
	defb 0bdh,020h,018h,03ah	;c0ac   COLOR 7:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;c0b0   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,043h,04fh,055h,04eh,054h,022h	;c0b9   PRINT#1,"COUNT"
	defb 000h
l10300_fin:
l10305:	defw l10305_fin,10305		;c0c5   10305
	defb 0bdh,020h,016h,03ah	;c0c9   COLOR 5:
	defb 0c2h,028h,00fh,040h,02ch,00fh,0a1h,029h,03ah	;c0cd   PSET(64,161):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,054h,04dh	;c0d6   PRINT#1,USING"##";TM
	defb 000h
l10305_fin:
l10310:	defw l10310_fin,10310		;c0e3   10310
	defb 0ffh,085h,045h,052h,0ffh,094h,020h,095h,03ah	;c0e7   INTERVAL ON:
	defb 054h,04ah,0efh,013h,03ah	;c0f0   TJ=2:
	defb 089h,020h,00eh,0bch,002h	;c0f5   GOTO 700
	defb 000h
l10310_fin:

; Un segundo menos; al acabarse, mueres
l10350:	defw l10350_fin,10350		;c0fb   10350
	defb 03ah,08fh,0e6h	;c0ff   '
	defb 000h
l10350_fin:
l10360:	defw l10360_fin,10360		;c103   10360
	defb 054h,04dh,0efh,054h,04dh,0f2h,012h,03ah	;c107   TM=TM-1:
	defb 08bh,020h,054h,04dh,0f0h,011h,020h,0dah	;c10f   IF TM<0 THEN
	defb 020h,00eh,000h,014h	;c117    5120
	defb 000h
l10360_fin:
l10370:	defw l10370_fin,10370		;c11c   10370
	defb 0c2h,028h,00fh,040h,02ch,00fh,0a1h,029h,03ah	;c120   PSET(64,161):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,054h,04dh,03ah	;c129   PRINT#1,USING"##";TM:
	defb 08eh	;c136   RETURN
	defb 000h
l10370_fin:

; Baja la musica poco a poco y la calla
l10500:	defw l10500_fin,10500		;c138   10500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;c13c   '●●●● SOUND OFF
	defb 000h
l10500_fin:
l10510:	defw l10510_fin,10510		;c14e   10510
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;c152   _MGSND(4,128,32)
	defb 000h
l10510_fin:
l10520:	defw l10520_fin,10520		;c162   10520
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;c166   FOR I=1 TO 600:
	defb 083h	;c172   NEXT
	defb 000h
l10520_fin:
l10530:	defw l10530_fin,10530		;c174   10530
	defb 05fh,043h,04ch,052h,053h,044h	;c178   _CLRSD
	defb 000h
l10530_fin:
l10540:	defw l10540_fin,10540		;c17f   10540
	defb 08eh	;c183   RETURN
	defb 000h
l10540_fin:

; No hay mas lineas
	defw 00000h		;c185
