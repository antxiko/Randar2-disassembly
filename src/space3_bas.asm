; RANDAR II - MSX2 (COMPILE, 1989) - SPACE3.BAS: el espacio, lo ultimo del viaje, 522 lineas
; Es el fichero SPACE3.BAS. El mismo programa, solo en texto: src/space3.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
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
;   M$    el nombre del destino
;   M()   anios luz de cada camino; M(9), los que quedan
;   M1    que camino se sigue
;   M2    el destino
;   M3    el destino que habia antes de cambiar de rumbo
;   M4    el planeta en el que se esta
;   MS$   el nombre del enemigo
;   NA$   el nombre del jugador
;   O()   por cada rango, 70, 50, 20 y 0; no la lee nadie
;   Q     por que letra de la frase va, o en que columna
;   Q$    el numero del fichero
;   R()   por cada rango, % de fallar el tiro. Solo se rellena en el espacio: en tierra vale 0
;   RG    la fuerza del arma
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
;   X()   donde esta cada planeta en el mapa: columna
;   XL    donde esta el enemigo: columna
;   Y     donde se pinta: fila; o la opcion elegida
;   Y()   donde esta cada planeta en el mapa: fila
;   YL    donde esta el enemigo: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El espacio de Uru
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ SPACE3.BAS ]
	defb 05bh,020h,053h,050h,041h,043h,045h,033h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8052   30
	defb 03ah,08fh,0e6h	;8056   '
	defb 000h
l30_fin:

; El mapa, los enemigos y los planetas
l40:	defw l40_fin,40		;805a   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;805e   SETPAGE,3:
	defb 09fh,03ah	;8066   CLS:
	defb 0cfh,020h,022h,041h,04dh,041h,050h,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;8068   BLOAD "AMAP1.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;8078   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;807c   _BIRON(3,0,1,0)
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;808c   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8090   SETPAGE,3:
	defb 09fh,03ah	;8098   CLS:
	defb 0cfh,020h,022h,045h,02dh,034h,02eh,043h,04fh,04dh,022h,02ch,053h	;809a   BLOAD "E-4.COM",S
	defb 000h
l50_fin:
l51:	defw l51_fin,51		;80a8   51
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80ac   _BIRON(3,0,2,0)
	defb 000h
l51_fin:
l52:	defw l52_fin,52		;80bc   52
	defb 09fh,03ah	;80c0   CLS:
	defb 0cfh,020h,022h,045h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;80c2   BLOAD "E-3.COM",S,&H4200
	defb 000h
l52_fin:
l53:	defw l53_fin,53		;80d4   53
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,014h,02ch,011h,029h	;80d8   _BIRON(3,&H4200,3,0)
	defb 000h
l53_fin:
l54:	defw l54_fin,54		;80ea   54
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch	;80ee   COPY(128,0)-(191,63),3 TO (64,0),2
	defb 011h,029h,02ch,013h	;8106
	defb 000h
l54_fin:
l55:	defw l55_fin,55		;810b   55
	defb 09fh,03ah	;810f   CLS:
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;8111   BLOAD "E-URA.COM",S,&H4200
	defb 000h
l55_fin:
l56:	defw l56_fin,56		;8125   56
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,014h,02ch,011h,029h	;8129   _BIRON(3,&H4200,3,0)
	defb 000h
l56_fin:
l57:	defw l57_fin,57		;813b   57
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,011h,02ch	;813f   COPY(64,64)-(143,143),3 TO (0,64),2
	defb 00fh,040h,029h,02ch,013h	;8157
	defb 000h
l57_fin:
l58:	defw l58_fin,58		;815d   58
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h,02ch	;8161   COPY(0,64)-(63,143),3 TO (80,64),2
	defb 00fh,040h,029h,02ch,013h	;8179
	defb 000h
l58_fin:
l60:	defw l60_fin,60		;817f   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8183   SETPAGE,3:
	defb 09fh,03ah	;818b   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,032h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,046h	;818d   BLOAD "STAR2.COM",S,&H4600
	defb 000h
l60_fin:

; El mapa de estrellas, los enemigos, los planetas y los disparos
l65:	defw l65_fin,65		;81a1   65
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,046h,02ch,014h,02ch,011h,029h	;81a5   _BIRON(3,&H4600,3,0)
	defb 000h
l65_fin:
l66:	defw l66_fin,66		;81b7   66
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,070h,029h,02ch,012h	;81bb   COPY "WAPON.BG" TO (0,112),1
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81d3   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81d7   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81df   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81e3   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81e8   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;81f6   90
	defb 08dh,020h,00eh,0e0h,015h	;81fa   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;8200   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8204   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; La rutina que borra la ventana
l110:	defw l110_fin,110		;8212   110
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8216   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;821d   A=USR(0)
	defb 000h
l110_fin:

; Los anios luz de cada ruta: 20, 16, 10, 12 y 10
l120:	defw l120_fin,120		;8224   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,041h,054h,041h	;8228   '●●●● DATA
	defb 000h
l120_fin:

; Tres rutas: 20, 15 y 30 anios luz
l130:	defw l130_fin,130		;8235   130
	defb 04dh,028h,012h,029h,0efh,00fh,014h,03ah	;8239   M(1)=20:
	defb 04dh,028h,013h,029h,0efh,00fh,00fh,03ah	;8241   M(2)=15:
	defb 04dh,028h,014h,029h,0efh,00fh,01eh	;8249   M(3)=30
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8251   140
	defb 04dh,028h,015h,029h,0efh,018h,03ah	;8255   M(4)=7:
	defb 04dh,028h,016h,029h,0efh,01ah,03ah	;825c   M(5)=9:
	defb 04dh,031h,0efh,04dh,034h,03ah	;8263   M1=M4:
	defb 04dh,032h,0efh,04dh,034h,03ah	;8269   M2=M4:
	defb 04dh,033h,0efh,04dh,034h	;826f   M3=M4
	defb 000h
l140_fin:

; Lo que falla al disparar y al usar la espada segun el rango: del 30 % al 0 %
l150:	defw l150_fin,150		;8275   150
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;8279   M(9)=0:
	defb 052h,028h,012h,029h,0efh,00fh,01eh,03ah	;8280   R(1)=30:
	defb 052h,028h,013h,029h,0efh,00fh,014h,03ah	;8288   R(2)=20:
	defb 052h,028h,014h,029h,0efh,00fh,00ah,03ah	;8290   R(3)=10:
	defb 052h,028h,015h,029h,0efh,011h	;8298   R(4)=0
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;829f   160
	defb 04fh,028h,012h,029h,0efh,00fh,046h,03ah	;82a3   O(1)=70:
	defb 04fh,028h,013h,029h,0efh,00fh,032h,03ah	;82ab   O(2)=50:
	defb 04fh,028h,014h,029h,0efh,00fh,014h,03ah	;82b3   O(3)=20:
	defb 04fh,028h,015h,029h,0efh,011h	;82bb   O(4)=0
	defb 000h
l160_fin:

; Las dos rutinas en codigo maquina, y el azar
l170:	defw l170_fin,170		;82c2   170
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;82c6   A=RND(-TIME)
	defb 000h
l170_fin:

; Como se llama donde se esta
l180:	defw l180_fin,180		;82cf   180
	defb 08ch,020h,00eh,07ch,01fh	;82d3   RESTORE 8060
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;82d9   190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,04dh,034h,03ah	;82dd   FOR I=1 TO M4:
	defb 087h,020h,04dh,024h,03ah	;82e8   READ M$:
	defb 083h	;82ed   NEXT
	defb 000h
l190_fin:

; Los colores
l200:	defw l200_fin,200		;82ef   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;82f3   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8305   210
	defb 08ch,020h,00eh,040h,01fh	;8309   RESTORE 8000
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;830f   220
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh,03ah	;8313   FOR I=0 TO 31:
	defb 087h,020h,041h,024h	;831e   READ A$
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;8323   230
	defb 041h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,041h,024h,029h,03ah	;8327   A=VAL("&h"+A$):
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;8335   VPOKE &H7680+I,A:
	defb 083h	;833f   NEXT
	defb 000h
l230_fin:
l235:	defw l235_fin,235		;8341   235
	defb 0bdh,0efh,08ch	;8345   COLOR=RESTORE
	defb 000h
l235_fin:

; Colores y sprites
l240:	defw l240_fin,240		;8349   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;834d   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8360   250
	defb 08ch,020h,00eh,05eh,01fh	;8364   RESTORE 8030
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;836a   260
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;836e   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;8378   B$=""
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;837e   270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;8382   FOR I=1 TO 8
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;838c   280
	defb 087h,020h,041h,024h,03ah	;8390   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;8395   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;83ab   290
	defb 083h,03ah	;83af   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;83b1   SPRITE$(J)=B$
	defb 000h
l290_fin:

; Siguiente sprite
l300:	defw l300_fin,300		;83ba   300
	defb 083h	;83be   NEXT
	defb 000h
l300_fin:

; La musica del campo
l305:	defw l305_fin,305		;83c0   305
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;83c4   _SOUT(7,0)
	defb 000h
l305_fin:

; La musica, y a elegir destino
l310:	defw l310_fin,310		;83cf   310
	defb 089h,020h,00eh,0f6h,004h	;83d3   GOTO 1270
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;83d9   320   (no se llega nunca)
	defb 03ah,08fh,0e6h	;83dd   '
	defb 000h
l320_fin:

; Los colores del mapa
l330:	defw l330_fin,330		;83e1   330
	defb 08ch,020h,00eh,040h,01fh	;83e5   RESTORE 8000
	defb 000h
l330_fin:
l335:	defw l335_fin,335		;83eb   335
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh,03ah	;83ef   FOR I=0 TO 31:
	defb 087h,020h,041h,024h	;83fa   READ A$
	defb 000h
l335_fin:
l340:	defw l340_fin,340		;83ff   340
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;8403   A=VAL("&H"+A$):
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;8411   VPOKE &H7680+I,A:
	defb 083h	;841b   NEXT
	defb 000h
l340_fin:
l345:	defw l345_fin,345		;841d   345
	defb 0bdh,0efh,08ch	;8421   COLOR=RESTORE
	defb 000h
l345_fin:

; El menu de la nave
l350:	defw l350_fin,350		;8425   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;8429   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;843e   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8442   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;845a
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8461   370
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,027h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;8465   COPY(112,0)-(175,39),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;847d
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8483   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8487   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;849d   390
	defb 059h,0efh,012h,03ah	;84a1   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;84a5   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;84bc   BA=0
	defb 000h
l390_fin:

; Una pausa corta
l410:	defw l410_fin,410		;84c1   410
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;84c5   FOR I=1 TO 50:
	defb 083h	;84d0   NEXT
	defb 000h
l410_fin:

; El menu de la nave
l420:	defw l420_fin,420		;84d2   420
	defb 08dh,020h,00eh,02ah,008h	;84d6   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;84dc   430
	defb 08dh,020h,00eh,0eeh,007h	;84e0   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;84e6   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;84ea   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;84f9   450
	defb 089h,020h,00eh,0a4h,001h	;84fd   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8503   460
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;8507   IF M(9)=0 THEN
	defb 020h,08dh,020h,00eh,0d6h,001h,03ah	;8511    GOSUB 470:
	defb 089h,020h,00eh,0f2h,003h,020h	;8518   GOTO 1010 
	defb 03ah,0a1h,020h,00eh,0a4h,001h	;851e   ELSE 420
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8525   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8529   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;853b   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;853f   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;854b   490
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;854f   COPY(176,48)-(239,155),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8567
	defb 000h
l490_fin:

; Cierra el menu
l500:	defw l500_fin,500		;856e   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8572   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8588   510
	defb 08eh	;858c   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;858e   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8592   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;85a4   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;85a8   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;85c0
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;85c7   540
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,017h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch,02ch	;85cb   COPY(176,0)-(215,23),1 TO (76,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;85e3
	defb 059h,0efh,012h	;85e9   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;85ed   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;85f1   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8608   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;860c   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;861d   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8621   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;862f    Y=1:
	defb 089h,020h,00eh,026h,002h	;8634   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;863a   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;863e   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;864c    Y=2:
	defb 089h,020h,00eh,026h,002h	;8651   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8657   590
	defb 08dh,020h,00eh,0eeh,007h	;865b   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8661   600
	defb 08bh,020h,054h,033h,020h,0dah	;8665   IF T3 THEN
	defb 020h,08eh	;866b    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;866e   610
	defb 089h,020h,00eh,030h,002h	;8672   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;8678   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;867c   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;868d   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8691   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;869d   640
	defb 08dh,020h,00eh,0d6h,001h	;86a1   GOSUB 470
	defb 000h
l640_fin:

; Warp, rumbo, mapa y objeto
l650:	defw l650_fin,650		;86a7   650
	defb 095h,020h,059h,020h,089h,020h,00eh,084h,003h,02ch,00eh,0f6h,004h,02ch,00eh,09eh,002h,02ch,00eh,026h,011h	;86ab   ON Y GOTO 900,1270,670,4390
	defb 000h
l650_fin:

; A lo elegido
l660:	defw l660_fin,660		;86c1   660
	defb 089h,020h,00eh,094h,002h	;86c5   GOTO 660
	defb 000h
l660_fin:

; El mapa: donde se esta, o cuanto falta
l670:	defw l670_fin,670		;86cb   670
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;86cf   '●●●● PUT MAP
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;86df   680
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;86e3   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;86fb
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8700   690
	defb 043h,0efh,016h,03ah	;8704   C=5:
	defb 08dh,020h,00eh,034h,003h	;8708   GOSUB 820
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;870e   700
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8712   PSET(16,161):
	defb 08bh,020h,04dh,028h,01ah,029h,0eeh,011h,020h,0dah	;871b   IF M(9)>0 THEN
	defb 020h,00eh,0d0h,002h	;8725    720
	defb 000h
l700_fin:

; Donde se esta
l710:	defw l710_fin,710		;872a   710
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,04dh,024h,0f1h,022h,020h,09ch,0deh,08eh,093h,098h,093h	;872e   PRINT#1,NA$+"は "+M$+" し゛ょうくうに います":
	defb 0e6h,020h,092h,0efh,09dh,022h,03ah	;8746
	defb 089h,020h,00eh,0dah,002h	;874d   GOTO 730
	defb 000h
l710_fin:
;     :
;     : estas encima

; El mapa: donde se esta, o cuanto falta
l720:	defw l720_fin,720		;8753   720
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;8757   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;876f
	defb 000h
l720_fin:
;     Hasta
;     quedan anios luz
l730:	defw l730_fin,730		;8784   730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8788   FOR I=1 TO 100:
	defb 083h	;8793   NEXT
	defb 000h
l730_fin:

; Espera un boton
l740:	defw l740_fin,740		;8795   740
	defb 08dh,020h,00eh,0eeh,007h	;8799   GOSUB 2030
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;879f   750
	defb 08bh,020h,054h,033h,020h,0dah	;87a3   IF T3 THEN
	defb 020h,00eh,002h,003h	;87a9    770
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;87ae   760
	defb 089h,020h,00eh,0e4h,002h	;87b2   GOTO 740
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;87b8   770
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87bc   PUTSPRITE 0,(0,215)
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;87c8   780
	defb 041h,0efh,0ddh,028h,011h,029h	;87cc   A=USR(0)
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;87d3   790
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h	;87d7   LINE(16,161)-(239,191),0,BF
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;87ed   800
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;87f1   IF INKEY$<>"" THEN
	defb 020h,00eh,020h,003h	;87fa    800
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;87ff   810
	defb 089h,020h,00eh,05eh,001h	;8803   GOTO 350
	defb 000h
l810_fin:

; Dibuja la ruta
l820:	defw l820_fin,820		;8809   820
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,04ch,049h,04eh,045h	;880d   '●●●● MAP LINE
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;881e   830
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;8822   IF M(9)=0 THEN
	defb 020h,08eh	;882c    RETURN
	defb 000h
l830_fin:

; Las tres rutas
l840:	defw l840_fin,840		;882f   840
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,052h,003h,02ch,00eh,05ch,003h,02ch,00eh,066h,003h	;8833   ON M1 GOTO 850,860,870
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8846   850
	defb 0afh,028h,00fh,030h,02ch,00fh,044h,029h,0f2h,028h,00fh,024h,02ch,00fh,02eh,029h,02ch,043h,03ah	;884a   LINE(48,68)-(36,46),C:
	defb 08eh	;885d   RETURN
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;885f   860
	defb 0afh,028h,00fh,031h,02ch,00fh,04fh,029h,0f2h,028h,00fh,025h,02ch,00fh,06bh,029h,02ch,043h,03ah	;8863   LINE(49,79)-(37,107),C:
	defb 08eh	;8876   RETURN
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;8878   870
	defb 0afh,028h,00fh,022h,02ch,00fh,06ah,029h,0f2h,028h,00fh,020h,02ch,00fh,02fh,029h,02ch,043h,03ah	;887c   LINE(34,106)-(32,47),C:
	defb 08eh	;888f   RETURN
	defb 000h
l870_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l900:	defw l900_fin,900		;8891   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,057h,041h,052h,050h	;8895   '●●●● WARP
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;88a2   910
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,0eeh,011h,020h,0dah	;88a6   IF M(9)<>0 THEN
	defb 020h,00eh,098h,003h	;88b1    920
	defb 000h
l910_fin:
l915:	defw l915_fin,915		;88b6   915
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;88ba   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0dch,0b0h,0cch,0dfh,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h,022h,03ah	;88c3   PRINT#1,"ワーフ゜て゛きません。":
	defb 089h,020h,00eh,0bch,011h	;88d5   GOTO 4540
	defb 000h
l915_fin:
;     No puedes saltar.

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l920:	defw l920_fin,920		;88db   920
	defb 05fh,053h,04fh,055h,054h,028h,00ch,020h,000h,029h	;88df   _SOUT(&H20)
	defb 000h
l920_fin:

; Un fogonazo azul en la ventana de la nave
l921:	defw l921_fin,921		;88ea   921
	defb 0afh,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,07fh,02ch,00fh,087h,029h,02ch,016h,02ch,042h,046h	;88ee   LINE(16,24)-(127,135),5,BF
	defb 000h
l921_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l925:	defw l925_fin,925		;8904   925
	defb 041h,0efh,0ddh,028h,011h,029h	;8908   A=USR(0)
	defb 000h
l925_fin:
l930:	defw l930_fin,930		;890f   930
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,01ah,029h,0f2h,048h,028h,012h,029h	;8913   M(9)=M(9)-H(1)
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8922   940
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h	;8926   PSET(16,161)
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;892f   950
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,012h,020h,0dah	;8933   IF M(9)<1 THEN
	defb 020h,04dh,028h,01ah,029h,0efh,011h,03ah	;893d    M(9)=0:
	defb 04dh,034h,0efh,04dh,032h,03ah	;8945   M4=M2:
	defb 089h,020h,00eh,0f2h,003h	;894b   GOTO 1010
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8951   960
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;8955   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;896d
	defb 000h
l960_fin:
;     Hasta
;     quedan anios luz
l970:	defw l970_fin,970		;8982   970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8986   FOR I=1 TO 100:
	defb 083h	;8991   NEXT
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8993   980
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;8997   A=INT(RND(1)*5+1)
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;89a7   990
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;89ab   IF A=3 THEN
	defb 020h,00eh,084h,008h	;89b2    2180
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;89b7   1000
	defb 089h,020h,00eh,05eh,001h	;89bb   GOTO 350
	defb 000h
l1000_fin:

; Ha llegado
l1010:	defw l1010_fin,1010		;89c1   1010
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,010h,004h	;89c5   ON M4 GOTO 1020,1030,1040
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;89d8   1020
	defb 0d6h,028h,00fh,070h,02ch,00fh,020h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;89dc   COPY(112,32)-(143,63),3 TO (40,40),3:
	defb 02ch,00fh,028h,029h,02ch,014h,03ah	;89f4
	defb 089h,020h,00eh,02eh,004h	;89fb   GOTO 1070
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8a01   1030
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;8a05   COPY(0,112)-(31,143),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;8a1d
	defb 089h,020h,00eh,02eh,004h	;8a23   GOTO 1070
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8a29   1040
	defb 0d6h,028h,00fh,090h,02ch,00fh,020h,029h,0f2h,028h,00fh,0afh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8a2d   COPY(144,32)-(175,63),3 TO (40,40),3
	defb 02ch,00fh,028h,029h,02ch,014h	;8a45
	defb 000h
l1040_fin:

; Repone la ventana de la nave
l1070:	defw l1070_fin,1070		;8a4c   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8a50   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;8a68
	defb 000h
l1070_fin:

; En Uru, con el rango mas alto y sin el Magnetune, llega un SOS
l1075:	defw l1075_fin,1075		;8a6d   1075
	defb 08bh,020h,048h,028h,00fh,01ah,029h,0efh,012h,020h,0dah	;8a71   IF H(26)=1 THEN
	defb 020h,00eh,042h,004h	;8a7c    1090
	defb 000h
l1075_fin:
l1080:	defw l1080_fin,1080		;8a81   1080
	defb 08bh,020h,04dh,034h,0efh,012h,020h,0f6h,020h,048h,028h,014h,029h,0efh,015h,020h,0f6h,020h,048h,028h,00fh,01ah,029h,0efh	;8a85   IF M4=1 AND H(3)=4 AND H(26)=0 THEN
	defb 011h,020h,0dah	;8a9d
	defb 020h,00eh,0a8h,016h	;8aa0    5800
	defb 000h
l1080_fin:

; Y en Nantoka esta quien lo mando
l1085:	defw l1085_fin,1085		;8aa5   1085
	defb 08bh,020h,054h,04ah,0efh,012h,020h,0f6h,020h,048h,028h,00fh,01ah,029h,0efh,011h,020h,0f6h,020h,04dh,034h,0efh,014h,020h	;8aa9   IF TJ=1 AND H(26)=0 AND M4=3 THEN
	defb 0dah	;8ac1
	defb 020h,00eh,0a2h,017h	;8ac2    6050
	defb 000h
l1085_fin:

; Aterrizar?
l1090:	defw l1090_fin,1090		;8ac7   1090
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8acb   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,0e4h,093h,0e1h,08ch,098h,09ch,0efh,09ch,0e0h,022h	;8ad4   PRINT#1,M$+"に とうちゃくしました"
	defb 000h
l1090_fin:
;     : has llegado
l1100:	defw l1100_fin,1100		;8ae9   1100
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8aed   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,092h,097h,0efh,09dh,096h,03fh,022h	;8af6   PRINT#1,M$+"に いきますか?"
	defb 000h
l1100_fin:
;     : bajas?
l1110:	defw l1110_fin,1110		;8b08   1110
	defb 03ah,08fh,0e6h,020h,020h,05bh,059h,02fh,04eh,05dh	;8b0c   '  [Y/N]
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8b17   1120
	defb 08dh,020h,00eh,008h,002h,03ah	;8b1b   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;8b21   GOSUB 470
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8b27   1130
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8b2b   IF Y=2 OR T3=2 THEN
	defb 020h,041h,0efh,0ddh,028h,011h,029h,03ah	;8b39    A=USR(0):
	defb 089h,020h,00eh,05eh,001h	;8b41   GOTO 350
	defb 000h
l1130_fin:

; Ruido del salto
l1135:	defw l1135_fin,1135		;8b47   1135
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;8b4b   _SOUT(&H29)
	defb 000h
l1135_fin:

; La nave baja hacia el planeta
l1140:	defw l1140_fin,1140		;8b56   1140
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8b5a   COPY(112,64)-(167,111),3 TO (40,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b72
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8b7c   1150
	defb 08dh,020h,00eh,0ceh,004h	;8b80   GOSUB 1230
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8b86   1160
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;8b8a   COPY(168,64)-(207,111),3 TO (48,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8ba2
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;8bac   1170
	defb 08dh,020h,00eh,0ceh,004h	;8bb0   GOSUB 1230
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;8bb6   1180
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,057h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;8bba   COPY(208,72)-(231,87),3 TO (56,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8bd2
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;8bdc   1190
	defb 08dh,020h,00eh,0ceh,004h	;8be0   GOSUB 1230
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8be6   1200
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,048h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;8bea   COPY(232,72)-(247,79),3 TO (64,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8c02
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8c0c   1210
	defb 08dh,020h,00eh,0ceh,004h	;8c10   GOSUB 1230
	defb 000h
l1210_fin:

; Si aun queda camino, vuelve
l1215:	defw l1215_fin,1215		;8c16   1215
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,0eeh,011h,020h,0dah	;8c1a   IF M(9)<>0 THEN
	defb 020h,08eh	;8c25    RETURN
	defb 000h
l1215_fin:

; La nave baja hacia el planeta
l1220:	defw l1220_fin,1220		;8c28   1220
	defb 089h,020h,00eh,0e2h,004h	;8c2c   GOTO 1250
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8c32   1230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8c36   FOR I=1 TO 10:
	defb 083h	;8c41   NEXT
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8c43   1240
	defb 0d6h,028h,00fh,018h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8c47   COPY(24,56)-(79,111),3 TO (40,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8c5f
	defb 08eh	;8c66   RETURN
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;8c68   1250
	defb 03ah,08fh,0e6h	;8c6c   '
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8c70   1260
	defb 089h,020h,00eh,07ch,015h	;8c74   GOTO 5500
	defb 000h
l1260_fin:

; Elegir destino: por donde va el cursor
l1270:	defw l1270_fin,1270		;8c7a   1270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0b8h,0cbh,0aeh,0b3h,020h,0cdh,0ddh,0bah,0b3h	;8c7e   '●●●● モクヒョウ ヘンコウ
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;8c91   1280
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8c95   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;8cad
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;8cb2   1290
	defb 043h,0efh,016h,03ah	;8cb6   C=5:
	defb 08dh,020h,00eh,034h,003h	;8cba   GOSUB 820
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8cc0   1300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8cc4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b6h,0b0h,0bfh,0d9h,0e3h,0deh,020h,0f3h,098h,0e3h,097h,0e1h,086h,020h,094h,0f7h,0fdh,0e3h,0deh	;8ccd   PRINT#1,"カーソルて゛ もくてきちを えらんて゛くた゛さい"
	defb 098h,0e0h,0deh,09bh,092h,022h	;8ce5
	defb 000h
l1300_fin:
;     Elige destino con el cursor

; Elegir destino: Uru, el Planeta Oscuro (solo con el Magnetune) o Nantoka
l1310:	defw l1310_fin,1310		;8cec   1310
	defb 058h,028h,013h,029h,0efh,00fh,011h,03ah	;8cf0   X(2)=17:
	defb 059h,028h,013h,029h,0efh,00fh,020h,03ah	;8cf8   Y(2)=32:
	defb 058h,028h,014h,029h,0efh,00fh,016h,03ah	;8d00   X(3)=22:
	defb 059h,028h,014h,029h,0efh,00fh,06ch	;8d08   Y(3)=108
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8d10   1320
	defb 058h,028h,012h,029h,0efh,00fh,028h,03ah	;8d14   X(1)=40:
	defb 059h,028h,012h,029h,0efh,00fh,044h	;8d1c   Y(1)=68
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8d24   1330
	defb 049h,0efh,04dh,032h,03ah	;8d28   I=M2:
	defb 089h,020h,00eh,0dch,005h	;8d2d   GOTO 1500
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8d33   1340
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,028h,049h,029h,02ch,059h,028h,049h,029h,029h,02ch,018h,02ch,011h	;8d37   PUTSPRITE 0,(X(I),Y(I)),7,0
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;8d4c   1350
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8d50   FOR J=1 TO 20:
	defb 083h	;8d5b   NEXT
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8d5d   1360
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d61   ST=STICK(0) OR STICK(1)
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8d72   1370
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8d76   IF ST<>0 THEN
	defb 020h,00eh,078h,005h	;8d7f    1400
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8d84   1380
	defb 08dh,020h,00eh,0eeh,007h	;8d88   GOSUB 2030
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8d8e   1390
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,036h,006h,02ch,00eh,002h,003h	;8d92   ON T3+1 GOTO 1360,1590,770
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8da7   1400
	defb 095h,020h,053h,054h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,082h,005h,02ch,00eh,050h,005h,02ch,00eh,082h,005h	;8dab   ON ST+1 GOTO 1360,1410,1360,1410,1360,1460,1360,1460,1360
	defb 02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h	;8dc3
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8dd8   1410
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,049h,047h,048h,054h	;8ddc   '●●●● RIGHT
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8dea   1420
	defb 049h,0efh,049h,0f1h,012h,03ah	;8dee   I=I+1:
	defb 08bh,020h,049h,0efh,015h,020h,0dah	;8df4   IF I=4 THEN
	defb 020h,049h,0efh,012h	;8dfb    I=1
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8e00   1430
	defb 08bh,020h,049h,0efh,013h,020h,0f6h,020h,048h,028h,00fh,01ah,029h,0efh,011h,020h,0dah	;8e04   IF I=2 AND H(26)=0 THEN
	defb 020h,049h,0efh,014h	;8e15    I=3
	defb 000h
l1430_fin:
l1450:	defw l1450_fin,1450		;8e1a   1450
	defb 089h,020h,00eh,0dch,005h	;8e1e   GOTO 1500
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8e24   1460
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04ch,045h,046h,054h	;8e28   '●●●● LEFT
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;8e35   1470
	defb 049h,0efh,049h,0f2h,012h,03ah	;8e39   I=I-1:
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8e3f   IF I=0 THEN
	defb 020h,049h,0efh,014h	;8e46    I=3
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;8e4b   1480
	defb 08bh,020h,049h,0efh,013h,020h,0f6h,020h,048h,028h,00fh,01ah,029h,0efh,011h,020h,0dah	;8e4f   IF I=2 AND H(26)=0 THEN
	defb 020h,049h,0efh,012h	;8e60    I=1
	defb 000h
l1480_fin:
l1500:	defw l1500_fin,1500		;8e65   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;8e69   '●●●● STAR NAME
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;8e7b   1510
	defb 095h,020h,049h,020h,089h,020h,00eh,0f0h,005h,02ch,00eh,0fah,005h,02ch,00eh,004h,006h	;8e7f   ON I GOTO 1520,1530,1540
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8e91   1520
	defb 051h,024h,0efh,022h,0b3h,0d9h,09eh,092h,022h,03ah	;8e95   Q$="ウルせい":
	defb 089h,020h,00eh,022h,006h	;8e9f   GOTO 1570
	defb 000h
l1520_fin:
;     Uru
l1530:	defw l1530_fin,1530		;8ea5   1530
	defb 051h,024h,0efh,022h,0b1h,0ddh,0bah,0b8h,09eh,092h,022h,03ah	;8ea9   Q$="アンコクせい":
	defb 089h,020h,00eh,022h,006h	;8eb5   GOTO 1570
	defb 000h
l1530_fin:
;     Ankoku ("Oscuridad")
l1540:	defw l1540_fin,1540		;8ebb   1540
	defb 051h,024h,0efh,022h,0c5h,0ddh,0c4h,0b6h,09eh,092h,022h,03ah	;8ebf   Q$="ナントカせい":
	defb 089h,020h,00eh,022h,006h	;8ecb   GOTO 1570
	defb 000h
l1540_fin:
;     Nantoka ("No se que")
l1570:	defw l1570_fin,1570		;8ed1   1570
	defb 0afh,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,047h,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8ed5   LINE(16,169)-(71,177),0,BF:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h	;8eeb   PSET(16,169)
	defb 000h
l1570_fin:

; Los nombres
l1580:	defw l1580_fin,1580		;8ef4   1580
	defb 091h,023h,012h,02ch,051h,024h,03ah	;8ef8   PRINT#1,Q$:
	defb 089h,020h,00eh,03ch,005h	;8eff   GOTO 1340
	defb 000h
l1580_fin:

; En tierra solo se va a los planetas que tienen ruta
l1590:	defw l1590_fin,1590		;8f05   1590
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,031h,020h,028h,0eeh,09ch,0e9h,093h,094h,029h	;8f09   '●●●● CHANGE 1 (ほしのうえ)
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8f22   1600
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0f7h,020h,04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,020h,0dah	;8f26   IF M(9)=0 OR M(9)=M(M1) THEN
	defb 020h,00eh,04ah,006h,020h	;8f3d    1610 
	defb 03ah,0a1h,020h,00eh,09ah,006h	;8f42   ELSE 1690
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8f49   1610
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,054h,006h,02ch,00eh,072h,006h,02ch,00eh,054h,006h,02ch,00eh,05eh,006h,02ch,00eh	;8f4d   ON M4 GOTO 1620,1650,1620,1630,1640
	defb 068h,006h	;8f65
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8f68   1620
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8f6c   IF I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8f79    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8f7e   ELSE 1650
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8f85   1630
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8f89   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8f9c    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8fa1   ELSE 1650
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8fa8   1640
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,012h,020h,0dah	;8fac   IF I=4 OR I=3 OR I=1 THEN
	defb 020h,00eh,07ch,006h	;8fbf    1660
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8fc4   1650
	defb 04dh,033h,0efh,04dh,032h,03ah	;8fc8   M3=M2:
	defb 04dh,032h,0efh,049h,03ah	;8fce   M2=I:
	defb 089h,020h,00eh,0f4h,006h	;8fd3   GOTO 1780
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;8fd9   1660
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;8fdd   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,0e3h,0deh,097h,0efh,09eh,0fdh,022h	;8fe6   PRINT#1,"へんこうて゛きません"
	defb 000h
l1660_fin:
;     No se puede cambiar
l1670:	defw l1670_fin,1670		;8ff7   1670
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8ffb   FOR J=1 TO 100:
	defb 083h	;9006   NEXT
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;9008   1680
	defb 0afh,028h,00fh,010h,02ch,00fh,0b2h,029h,0f2h,028h,00fh,064h,02ch,00fh,0b9h,029h,02ch,011h,02ch,042h,046h,03ah	;900c   LINE(16,178)-(100,185),0,BF:
	defb 089h,020h,00eh,050h,005h	;9022   GOTO 1360
	defb 000h
l1680_fin:

; A medio camino solo se puede dar la vuelta
l1690:	defw l1690_fin,1690		;9028   1690
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,032h,020h,028h,09ah,093h,0fbh,09ch,0deh,08eh	;902c   '●●●● CHANGE 2 (こうろし゛ょう)
	defb 093h,029h	;9044
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;9047   1700
	defb 08bh,020h,04dh,032h,0efh,049h,020h,0dah	;904b   IF M2=I THEN
	defb 020h,00eh,0e4h,007h	;9053    2020
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9058   1710
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,0b8h,006h,02ch,00eh,0c2h,006h,02ch,00eh,0cch,006h,02ch,00eh,0d6h,006h,02ch,00eh	;905c   ON M1 GOTO 1720,1730,1740,1750,1760
	defb 0e0h,006h	;9074
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9077   1720
	defb 08bh,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;907b   IF I=3 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;908e    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9093   ELSE 1770
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;909a   1730
	defb 08bh,020h,049h,0efh,013h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;909e   IF I=2 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90b1    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90b6   ELSE 1770
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;90bd   1740
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;90c1   IF I=1 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90d4    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90d9   ELSE 1770
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;90e0   1750
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;90e4   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90f7    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90fc   ELSE 1770
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9103   1760
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0dah	;9107   IF I=1 OR I=3 OR I=4 THEN
	defb 020h,00eh,07ch,006h,020h	;911a    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;911f   ELSE 1770
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9126   1770
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,0f2h,04dh,028h,01ah,029h,03ah	;912a   M(9)=M(M1)-M(9):
	defb 04dh,034h,0efh,049h,03ah	;913a   M4=I:
	defb 04dh,032h,0efh,049h,03ah	;913f   M2=I:
	defb 089h,020h,00eh,0c6h,007h	;9144   GOTO 1990
	defb 000h
l1770_fin:

; Que ruta es y cuantos anios luz
l1780:	defw l1780_fin,1780		;914a   1780
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,033h,020h,028h,09ah,093h,0fbh,0edh,0fdh,09ah	;914e   '●●●● CHANGE 3 (こうろへんこう)
	defb 093h,029h	;9166
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;9169   1790
	defb 08bh,020h,04dh,032h,0efh,04dh,033h,020h,0dah	;916d   IF M2=M3 THEN
	defb 020h,00eh,0e4h,007h	;9176    2020
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;917b   1800
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,012h,007h,02ch,00eh,026h,007h,02ch,00eh,03ah,007h,02ch,00eh,04eh,007h,02ch,00eh	;917f   ON M4 GOTO 1810,1830,1850,1870,1890
	defb 062h,007h	;9197
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;919a   1810
	defb 03ah,08fh,0e6h,085h,085h,020h,0b1h,0d9h,0b6h,0d8h	;919e   '●● アルカリ
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;91a9   1820
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,080h,007h,02ch,00eh,08ah,007h	;91ad   ON M2 GOTO 1970,1920,1930
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;91c0   1830
	defb 03ah,08fh,0e6h,085h,085h,020h,0b5h,0afh,0c4h	;91c4   '●● オット
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;91ce   1840
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,080h,007h,02ch,00eh,0b2h,007h,02ch,00eh,094h,007h,02ch,00eh,09eh,007h,02ch,00eh	;91d2   ON M2 GOTO 1920,1970,1940,1950,1960
	defb 0a8h,007h	;91ea
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;91ed   1850
	defb 03ah,08fh,0e6h,085h,085h,020h,0bch,0bdh,0deh,0b6h,0c6h	;91f1   '●● シス゛カニ
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;91fd   1860
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,08ah,007h,02ch,00eh,094h,007h,02ch,00eh,0b2h,007h	;9201   ON M2 GOTO 1930,1940,1970
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9214   1870
	defb 03ah,08fh,0e6h,085h,085h,020h,0cdh,0bfh	;9218   '●● ヘソ
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;9221   1880
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,09eh,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;9225   ON M2 GOTO 1970,1950,1970,1970
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;923c   1890
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0b2h,0bfh,0deh,0b8h	;9240   '●● カイソ゛ク
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;924c   1900
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,0a8h,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;9250   ON M2 GOTO 1970,1960,1970,1970
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9267   1910
	defb 03ah,08fh,0e6h	;926b   '
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;926f   1920
	defb 04dh,031h,0efh,012h,03ah	;9273   M1=1:
	defb 089h,020h,00eh,0bch,007h	;9278   GOTO 1980
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;927e   1930
	defb 04dh,031h,0efh,013h,03ah	;9282   M1=2:
	defb 089h,020h,00eh,0bch,007h	;9287   GOTO 1980
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;928d   1940
	defb 04dh,031h,0efh,014h,03ah	;9291   M1=3:
	defb 089h,020h,00eh,0bch,007h	;9296   GOTO 1980
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;929c   1950
	defb 04dh,031h,0efh,015h,03ah	;92a0   M1=4:
	defb 089h,020h,00eh,0bch,007h	;92a5   GOTO 1980
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;92ab   1960
	defb 04dh,031h,0efh,016h,03ah	;92af   M1=5:
	defb 089h,020h,00eh,0bch,007h	;92b4   GOTO 1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;92ba   1970
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;92be   M(9)=0:
	defb 089h,020h,00eh,0c6h,007h	;92c5   GOTO 1990
	defb 000h
l1970_fin:

; Pone el rumbo
l1980:	defw l1980_fin,1980		;92cb   1980
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h	;92cf   M(9)=M(M1)
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;92da   1990
	defb 04dh,024h,0efh,051h,024h,03ah	;92de   M$=Q$:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;92e4   PSET(16,178):
	defb 091h,023h,012h,02ch,051h,024h,0f1h,022h,0e6h,020h,09ch,0fdh,0fbh,086h,020h,096h,094h,0efh,09dh,022h	;92ed   PRINT#1,Q$+"に しんろを かえます"
	defb 000h
l1990_fin:
;     : nuevo rumbo
l2000:	defw l2000_fin,2000		;9302   2000
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9306   FOR J=1 TO 100:
	defb 083h	;9311   NEXT
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9313   2010
	defb 089h,020h,00eh,002h,003h	;9317   GOTO 770
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;931d   2020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9321   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,09ch,0efh,09eh,0fdh,022h,03ah	;932a   PRINT#1,"へんこうしません":
	defb 089h,020h,00eh,0d0h,007h	;9339   GOTO 2000
	defb 000h
l2020_fin:
;     No cambias de rumbo

; Los botones
l2030:	defw l2030_fin,2030		;933f   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9343   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;935a   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;935e   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;9370    T3=1:
	defb 089h,020h,00eh,016h,008h	;9376   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;937c   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;9380   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9395    T3=2:
	defb 089h,020h,00eh,016h,008h	;939b   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;93a1   2060
	defb 054h,033h,0efh,011h,03ah	;93a5   T3=0:
	defb 08eh	;93aa   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;93ac   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;93b0   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;93b9    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;93be   2080
	defb 08eh	;93c2   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;93c4   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;93c8   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;93e0
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;93e6   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;93ea   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;93fb   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;93ff   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;9408    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;940d   2120
	defb 08eh	;9411   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9413   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9417   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9425    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;942c   GOTO 2160
	defb 000h
l2130_fin:

; Cursores en un menu de cuatro
l2140:	defw l2140_fin,2140		;9432   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,015h,020h,0dah	;9436   IF ST=5 AND Y<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9444    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;944b   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9451   2150
	defb 08eh	;9455   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9457   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;945b   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9472   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;9476   FOR I=1 TO 10:
	defb 083h,03ah	;9481   NEXT:
	defb 08eh	;9483   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;9485   2180
	defb 03ah,08fh,0e6h	;9489   '
	defb 000h
l2180_fin:

; Un enemigo del espacio
l2190:	defw l2190_fin,2190		;948d   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cah,0deh,0c4h,0d9h	;9491   '●●●● ハ゛トル
	defb 000h
l2190_fin:

; Los colores de los enemigos, y si es Fuma
l2191:	defw l2191_fin,2191		;949e   2191
	defb 08ch,020h,00eh,054h,01fh	;94a2   RESTORE 8020
	defb 000h
l2191_fin:
l2192:	defw l2192_fin,2192		;94a8   2192
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh,03ah	;94ac   FOR I=0 TO 31:
	defb 087h,020h,041h,024h	;94b7   READ A$
	defb 000h
l2192_fin:
l2193:	defw l2193_fin,2193		;94bc   2193
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;94c0   A=VAL("&H"+A$):
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;94ce   VPOKE &H7680+I,A:
	defb 083h	;94d8   NEXT
	defb 000h
l2193_fin:
l2194:	defw l2194_fin,2194		;94da   2194
	defb 0bdh,0efh,08ch	;94de   COLOR=RESTORE
	defb 000h
l2194_fin:
l2195:	defw l2195_fin,2195		;94e2   2195
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cch,0b0h,0cfh,022h,020h,0dah	;94e6   IF MS$="フーマ" THEN
	defb 020h,041h,0efh,015h,03ah	;94f3    A=4:
	defb 089h,020h,00eh,0b6h,008h	;94f8   GOTO 2230
	defb 000h
l2195_fin:
;     Fuma
l2200:	defw l2200_fin,2200		;94fe   2200
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;9502   A=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9512   2210
	defb 08ch,020h,00eh,0c2h,01fh	;9516   RESTORE 8130
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;951c   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;9520   FOR I=1 TO A:
	defb 087h,020h,04dh,053h,024h,03ah	;952a   READ MS$:
	defb 083h	;9530   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9532   2230
	defb 095h,020h,041h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h,02ch,00eh,0d9h,008h	;9536   ON A GOTO 2240,2250,2260,2265
	defb 000h
l2230_fin:

; El primer enemigo
l2240:	defw l2240_fin,2240		;954c   2240
	defb 08ch,020h,00eh,0a4h,01fh,03ah	;9550   RESTORE 8100:
	defb 089h,020h,00eh,0deh,008h	;9556   GOTO 2270
	defb 000h
l2240_fin:

; Un enemigo del espacio
l2250:	defw l2250_fin,2250		;955c   2250
	defb 08ch,020h,00eh,0aeh,01fh,03ah	;9560   RESTORE 8110:
	defb 089h,020h,00eh,0deh,008h	;9566   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;956c   2260
	defb 08ch,020h,00eh,0b8h,01fh,03ah	;9570   RESTORE 8120:
	defb 089h,020h,00eh,0deh,008h	;9576   GOTO 2270
	defb 000h
l2260_fin:
l2265:	defw l2265_fin,2265		;957c   2265
	defb 08ch,020h,00eh,0bdh,01fh	;9580   RESTORE 8125
	defb 000h
l2265_fin:
l2270:	defw l2270_fin,2270		;9586   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;958a   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9595   READ E(I):
	defb 083h,03ah	;959c   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;959e   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;95a9   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;95ad   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;95c1   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;95d3   2290
	defb 08dh,020h,00eh,0f4h,001h	;95d7   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;95dd   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;95e1   _SOUT(4,0)
	defb 000h
l2295_fin:

; Lo dibuja
l2300:	defw l2300_fin,2300		;95ec   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;95f0   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;95f9   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9610   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9614   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;961d   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .

; Dibuja al enemigo
l2320:	defw l2320_fin,2320		;9632   2320
	defb 095h,020h,041h,020h,089h,020h,00eh,01ah,009h,02ch,00eh,024h,009h,02ch,00eh,02eh,009h,02ch,00eh,033h,009h	;9636   ON A GOTO 2330,2340,2350,2355
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;964c   2330
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;9650   COPY(0,0)-(63,63),2 TO (40,40),0:
	defb 028h,029h,02ch,011h,03ah	;9668
	defb 089h,020h,00eh,038h,009h	;966d   GOTO 2360
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9673   2340
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9677   COPY(64,0)-(127,63),2 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;968f
	defb 089h,020h,00eh,038h,009h	;9695   GOTO 2360
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;969b   2350
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,07fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,020h,02ch	;969f   COPY(0,64)-(79,127),2 TO (32,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;96b7
	defb 089h,020h,00eh,038h,009h	;96bd   GOTO 2360
	defb 000h
l2350_fin:
l2355:	defw l2355_fin,2355		;96c3   2355
	defb 0d6h,028h,00fh,050h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,08fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;96c7   COPY(80,64)-(143,143),2 TO (40,40),0,TPSET
	defb 02ch,00fh,028h,029h,02ch,011h,02ch,054h,0c2h	;96df
	defb 000h
l2355_fin:

; Lo dibuja
l2360:	defw l2360_fin,2360		;96e9   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;96ed   FOR I=1 TO 100:
	defb 083h	;96f8   NEXT
	defb 000h
l2360_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2370:	defw l2370_fin,2370		;96fa   2370
	defb 054h,053h,0efh,011h,03ah	;96fe   TS=0:
	defb 053h,031h,0efh,012h,03ah	;9703   S1=1:
	defb 053h,032h,0efh,012h,03ah	;9708   S2=1:
	defb 042h,041h,0efh,012h	;970d   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9712   2380
	defb 03ah,08fh,0e6h	;9716   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;971a   2390
	defb 03ah,08fh,0e6h	;971e   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;9722   2430
	defb 08dh,020h,00eh,0f4h,001h	;9726   GOSUB 500
	defb 000h
l2430_fin:

; El menu de la pelea
l2440:	defw l2440_fin,2440		;972c   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;9730   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;9748
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;974f   2450
	defb 0d6h,028h,00fh,070h,02ch,00fh,028h,029h,0f2h,028h,00fh,0afh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;9753   COPY(112,40)-(175,79),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;976b
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9772   2460
	defb 059h,0efh,012h,03ah	;9776   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;977a   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2470:	defw l2470_fin,2470		;9791   2470
	defb 03ah,08fh,0e6h	;9795   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9799   2480
	defb 08dh,020h,00eh,02ah,008h	;979d   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;97a3   2490
	defb 08dh,020h,00eh,0eeh,007h	;97a7   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;97ad   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;97b1   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;97c6   2510
	defb 08dh,020h,00eh,0d6h,001h	;97ca   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;97d0   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;97d4   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;97ea   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;97ee   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;97f9   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;97fd   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;980e   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;9812   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;9822    2570
	defb 000h
l2550_fin:

; Huir
l2560:	defw l2560_fin,2560		;9827   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;982b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;9834   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0b4h,00fh	;984b   GOTO 4020
	defb 000h
l2560_fin:
;     No puedes huir!
l2570:	defw l2570_fin,2570		;9851   2570
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9855   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;985e   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir

; La musica del espacio otra vez
l2575:	defw l2575_fin,2575		;9875   2575
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h,03ah	;9879   _SOUT(7,0):
	defb 04dh,053h,024h,0efh,022h,022h	;9884   MS$=""
	defb 000h
l2575_fin:

; Huir
l2580:	defw l2580_fin,2580		;988b   2580
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;988f   A=USR(0):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9896   FOR I=1 TO 100:
	defb 083h	;98a1   NEXT
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;98a3   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;98a7   LINE(16,161)-(239,192),0,BF:
	defb 089h,020h,00eh,04ah,001h	;98bd   GOTO 330
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;98c3   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;98c7   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;98d1   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;98d5   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;98de   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;98f1   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;98f5   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;9900   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9904   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;991c
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9923   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9927   FOR I=0 TO 5
	defb 000h
l2630_fin:

; El disparo, con los dibujos de esta parte
l2640:	defw l2640_fin,2640		;9931   2640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,00fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9935   COPY(0,128)-(15,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;994d
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;995e   2650
	defb 083h,03ah	;9962   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h	;9964   COPY(16,128)-(31,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;997c
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;998e   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9992   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;999c   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;99a0   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;99b8
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;99d0
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;99dd   2680
	defb 083h	;99e1   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;99e3   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;99e7   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;99f1   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;99f5   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a0d
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9a14   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9a18   COPY(32+I*16,128)-(47+I*16,143),1 TO (64,72),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a30
	defb 000h
l2710_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2730:	defw l2730_fin,2730		;9a44   2730
	defb 083h	;9a48   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9a4a   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9a4e   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a66
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9a6d   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9a71   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9a79   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9a81   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9a89   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9a8f   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9a93   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9a9e   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9aa2   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9aab    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9ab0   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9ab4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9abd   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9ad2   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo, con los dibujos de esta parte
l3030:	defw l3030_fin,3030		;9ad8   3030
	defb 08ch,020h,00eh,008h,020h	;9adc   RESTORE 8200
	defb 000h
l3030_fin:
l3035:	defw l3035_fin,3035		;9ae2   3035
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9ae6   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9af4   READ V:
	defb 083h	;9af8   NEXT
	defb 000h
l3035_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3040:	defw l3040_fin,3040		;9afa   3040
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9afe   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9b07   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3040_fin:
;     ataca!

; El espadazo, con los dibujos de esta parte
l3045:	defw l3045_fin,3045		;9b1a   3045
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9b1e   _SOUT(&H26)
	defb 000h
l3045_fin:
l3050:	defw l3050_fin,3050		;9b29   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b2d   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9b45
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9b4c   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9b50   COPY(192,V*16)-(207,V*16+15),2 TO (80,56),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9b68
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9b79   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9b7d   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9b95
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9b9c   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9ba0   COPY(208,V*16)-(223,V*16+15),2 TO (64,72),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9bb8
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9bc9   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9bcd   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9be5
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9bec   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9bf0   COPY(224,V*16)-(239,V*16+15),2 TO (48,88),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9c08
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9c19   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9c1d   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c35
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9c3f   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9c43   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9c5b
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9c62   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c66   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c7e
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9c85   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9c89   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9ca1
	defb 000h
l3140_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3150:	defw l3150_fin,3150		;9cab   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9caf   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9cc7
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9cce   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9cd2   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9cdb   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9ce3   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9ceb   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9cf1   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9cf5   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9d07   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9d0b   _SOUT(&H2E)
	defb 000h
l3425_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3430:	defw l3430_fin,3430		;9d16   3430
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h,019h	;9d1a   COPY(0,160)-(15,175),1 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9d32
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9d3d   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9d41   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9d59
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9d5e   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,027h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h	;9d62   COPY(16,160)-(39,183),1 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9d7a
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9d86   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9d8a   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9da2
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9da7   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9dab   COPY(40,160)-(71,191),1 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9dc3
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9dcb   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9dcf   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9de7
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;9dec   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9df0   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9dfb   3520
	defb 08eh	;9dff   RETURN
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;9e01   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9e05   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3590:	defw l3590_fin,3590		;9e16   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e1a   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9e23   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!

; Fuma usa la espada
l3591:	defw l3591_fin,3591		;9e36   3591
	defb 08bh,020h,045h,028h,015h,029h,0eeh,011h,020h,0dah	;9e3a   IF E(4)>0 THEN
	defb 020h,00eh,0f2h,012h	;9e44    4850
	defb 000h
l3591_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3600:	defw l3600_fin,3600		;9e49   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9e4d   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9e59   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9e5d   _SOUT(&H24)
	defb 000h
l3605_fin:
l3610:	defw l3610_fin,3610		;9e68   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9e6c   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9e84
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9e8e   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9e92   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9e9c   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9ea0   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9eb8
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9ec9   3640
	defb 083h	;9ecd   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9ecf   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9ed3   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9edd   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9ee1   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9ef9
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9f00   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9f04   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9f1c
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9f2d   3680
	defb 083h	;9f31   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9f33   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9f37   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9f42   3700
	defb 0d6h,028h,00fh,050h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9f46   COPY(80,120)-(95,127),1 TO (XL,I*8+YL+16),0,TPSET
	defb 02ch,049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9f5e
	defb 000h
l3700_fin:

; Le toca al enemigo: un rayo que baja
l3710:	defw l3710_fin,3710		;9f6f   3710
	defb 083h	;9f73   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9f75   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9f79   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9f88   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9f8c   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9fa4
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9fba   3740
	defb 083h	;9fbe   NEXT
	defb 000h
l3740_fin:

; El danio es el del ataque del rayo
l3750:	defw l3750_fin,3750		;9fc0   3750
	defb 045h,047h,0efh,045h,028h,014h,029h,03ah	;9fc4   EG=E(3):
	defb 089h,020h,00eh,09ah,010h	;9fcc   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9fd2   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9fd6   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9fe4   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9fe8   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9ff3   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9ff7   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a007   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;a016   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a01a   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a032
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a049   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a04d   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a056   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a05f   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a065   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a069   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a07a    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a07f   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a083   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a08c    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a091   3940
	defb 083h	;a095   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a097   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a09b   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a0a6   A=USR(0)
	defb 000h
l3950_fin:

; Con el Sasanishiki encima y sin entregar, cuenta las victorias
l3960:	defw l3960_fin,3960		;a0ad   3960
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0f6h,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0dah	;a0b1   IF H(29)>0 AND H(24)=1 THEN
	defb 020h,048h,028h,00fh,01dh,029h,0efh,048h,028h,00fh,01dh,029h,0f1h,012h	;a0c6    H(29)=H(29)+1
	defb 000h
l3960_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3970:	defw l3970_fin,3970		;a0d5   3970
	defb 08eh	;a0d9   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a0db   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a0df   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a0f5   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a0f9   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a10a   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a10e   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a11b    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a120   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a124   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a12d   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a145
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a147   4020
	defb 044h,0efh,011h,03ah	;a14b   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a14f   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a155   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a159   _SOUT(&H2E)
	defb 000h
l4030_fin:

; Aqui el danio puede quedarse en nada
l4035:	defw l4035_fin,4035		;a164   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a168   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a180   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a188    D1=1
	defb 000h
l4035_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4040:	defw l4040_fin,4040		;a18e   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a192   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a1aa   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a1ae   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a1b7    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a1bc   GOTO 4070
	defb 000h
l4050_fin:

; Un poco mas al azar, y partido por S2, que siempre vale 1
l4060:	defw l4060_fin,4060		;a1c2   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h,03ah	;a1c6   D=D2+INT((RG/D1)*RND(1)):
	defb 044h,0efh,0ffh,085h,028h,044h,0f4h,053h,032h,029h	;a1dd   D=INT(D/S2)
	defb 000h
l4060_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4065:	defw l4065_fin,4065		;a1e8   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a1ec   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a1f4    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a1fa   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1fe   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a207   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a21f
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a225   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a229   FOR I=1 TO 100:
	defb 083h	;a234   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a236   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a23a   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a246   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a24a   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a255    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a25a   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a25e   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a274   4120
	defb 089h,020h,00eh,0cah,00dh	;a278   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a27e   4130
	defb 08dh,020h,00eh,01eh,00fh	;a282   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a288   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a28c   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a295   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;a2a7   4145
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;a2ab   _SOUT(7,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;a2b6   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a2ba   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a2c3   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a2db
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a2e1   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a2e5   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a2f6   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a305    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a312   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a316   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a31f   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a332   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a336   FOR I=1 TO 100:
	defb 083h	;a341   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a343   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a347   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Fuma llevaba el Magnetune
l4185:	defw l4185_fin,4185		;a35d   4185
	defb 08bh,020h,045h,028h,00fh,00dh,029h,020h,0f6h,020h,048h,028h,00fh,01ah,029h,0efh,011h,020h,0dah	;a361   IF E(13) AND H(26)=0 THEN
	defb 020h,00eh,091h,010h	;a374    4241
	defb 000h
l4185_fin:

; Una vez de cada veinte queda un Naoruze
l4190:	defw l4190_fin,4190		;a379   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a37d   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a38e   IF A>5 THEN
	defb 020h,00eh,04ah,001h	;a395    330
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a39a   4200
	defb 042h,041h,0efh,011h,03ah	;a39e   BA=0:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3a3   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a3ac   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a3c4
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4210:	defw l4210_fin,4210		;a3c7   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a3cb   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c5h,0b5h,0d9h,0beh,0deh,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh,093h	;a3d4   PRINT#1,"ナオルセ゛のようて゛すか゛ かいしゅうしますか?"
	defb 09ch,0efh,09dh,096h,03fh,022h	;a3ec
	defb 000h
l4210_fin:
;     Parece un Naoruze. Lo coges?
l4220:	defw l4220_fin,4220		;a3f3   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a3f7   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a3fd   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a403   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a407   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,04ah,001h	;a415    330
	defb 000h
l4230_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4240:	defw l4240_fin,4240		;a41a   4240
	defb 089h,020h,00eh,0a2h,012h	;a41e   GOTO 4770
	defb 000h
l4240_fin:

; El Magnetune: con el se encuentra el Planeta Oscuro
l4241:	defw l4241_fin,4241		;a424   4241
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a428   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0cfh,0b8h,0deh,0c8h,0c1h,0adh,0b0h,0ddh,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h,0a1h,022h	;a431   PRINT#1,"マク゛ネチューンを みつけました。"
	defb 000h
l4241_fin:
;     Has encontrado el Magnetune.
l4242:	defw l4242_fin,4242		;a449   4242
	defb 0d6h,028h,00fh,0f0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,0c8h	;a44d   COPY(240,96)-(255,111),3 TO (200,128),0
	defb 02ch,00fh,080h,029h,02ch,011h	;a465
	defb 000h
l4242_fin:
l4243:	defw l4243_fin,4243		;a46c   4243
	defb 048h,028h,00fh,01ah,029h,0efh,012h,03ah	;a470   H(26)=1:
	defb 045h,028h,00fh,00dh,029h,0efh,011h,03ah	;a478   E(13)=0:
	defb 054h,04ah,0efh,011h,03ah	;a480   TJ=0:
	defb 04dh,053h,024h,0efh,022h,022h,03ah	;a485   MS$="":
	defb 089h,020h,00eh,04ah,010h	;a48c   GOTO 4170
	defb 000h
l4243_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a492   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a496   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a4ad   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a4b1   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a4c2   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a4c6   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a4d1    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a4d6   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a4da   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a4e3   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a4fb   4290
	defb 089h,020h,00eh,008h,011h	;a4ff   GOTO 4360
	defb 000h
l4290_fin:

; Ruido del golpe
l4300:	defw l4300_fin,4300		;a505   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a509   _SOUT(&H2D)
	defb 000h
l4300_fin:

; Aqui el danio se parte entre 35
l4305:	defw l4305_fin,4305		;a514   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,047h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh	;a518   D2=INT((EG-H(10)*RND(1))/35)
	defb 023h,029h	;a530
	defb 000h
l4305_fin:
l4310:	defw l4310_fin,4310		;a533   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a537   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a540    D=1:
	defb 089h,020h,00eh,0eah,010h	;a545   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a54b   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,047h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h,012h,029h	;a54f   D=D2+INT((EG/H(10))*RND(1)):
	defb 029h,03ah	;a567
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a569   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a571    D=100
	defb 000h
l4320_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4330:	defw l4330_fin,4330		;a577   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a57b   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a584   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a59c
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a5a2   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a5a6   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a5b2   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a5bd    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a5c2   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a5c6   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a5cf   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a5df   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a5e3   FOR I=1 TO 100:
	defb 083h	;a5ee   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a5f0   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a5f4   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a60a   4380
	defb 089h,020h,00eh,056h,009h	;a60e   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a614   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a618   '●●●● RANDAR USE OPTION
	defb 04eh	;a630
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a632   4400
	defb 08dh,020h,00eh,0d6h,001h	;a636   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;a63c   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a640   IF H(9) THEN
	defb 020h,00eh,076h,011h	;a648    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a64d   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a651   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a65a   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a670   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a674   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a67a    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a67f   ELSE 4540
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;a686   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a68a   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a693   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a6a8   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6ac   FOR I=1 TO 100:
	defb 083h	;a6b7   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a6b9   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a6bd   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a6c9   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a6d3    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a6d8   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a6dc   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a6e5   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a6f4   4510
	defb 089h,020h,00eh,0a2h,012h	;a6f8   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a6fe   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a702   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a718   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a721   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a72a   4530
	defb 089h,020h,00eh,09eh,011h	;a72e   GOTO 4510
	defb 000h
l4530_fin:

; A la nave
l4540:	defw l4540_fin,4540		;a734   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a738   FOR I=1 TO 100:
	defb 083h,03ah	;a743   NEXT:
	defb 089h,020h,00eh,04ah,001h	;a745   GOTO 330
	defb 000h
l4540_fin:
l4770:	defw l4770_fin,4770		;a74b   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;a74f   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a75d   4780
	defb 041h,0efh,048h,028h,013h,029h	;a761   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a768   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a76c   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a776    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a77b   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a77f   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a78b   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a795    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a79d   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a7a1   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a7ac   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a7bc   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a7c2   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a7c6   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a7cf   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a7e7
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a7f3   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a7f7   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a7ff    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a804   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a80a   4840
	defb 089h,020h,00eh,0bch,011h	;a80e   GOTO 4540
	defb 000h
l4840_fin:

; El espadazo del enemigo
l4850:	defw l4850_fin,4850		;a814   4850
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;a818   '●● ソート゛
	defb 000h
l4850_fin:
l4855:	defw l4855_fin,4855		;a823   4855
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;a827   _SOUT(&H25)
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a832   4860
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a836   COPY(48,56)-(95,103),0 TO (112,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;a84e
	defb 000h
l4860_fin:
l4870:	defw l4870_fin,4870		;a855   4870
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,030h	;a859   COPY(192,64)-(207,79),2 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;a871
	defb 000h
l4870_fin:
l4890:	defw l4890_fin,4890		;a87b   4890
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;a87f   COPY(112,80)-(127,95),3 TO (48,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;a897
	defb 000h
l4890_fin:
l4900:	defw l4900_fin,4900		;a89e   4900
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;a8a2   COPY(208,64)-(223,79),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a8ba
	defb 000h
l4900_fin:
l4920:	defw l4920_fin,4920		;a8c4   4920
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a8c8   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a8e0
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;a8e7   4930
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;a8eb   COPY(224,64)-(239,79),2 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;a903
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a90d   4940
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;a911   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a929
	defb 000h
l4940_fin:

; Repone el fondo entre estallido y estallido
l4960:	defw l4960_fin,4960		;a933   4960
	defb 0d6h,028h,00fh,090h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;a937   COPY(144,112)-(159,127),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;a94f
	defb 000h
l4960_fin:
l4970:	defw l4970_fin,4970		;a956   4970
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a95a   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a972
	defb 000h
l4970_fin:
l4980:	defw l4980_fin,4980		;a979   4980
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;a97d   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;a995
	defb 000h
l4980_fin:
l5000:	defw l5000_fin,5000		;a99f   5000
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;a9a3   COPY(128,96)-(143,111),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;a9bb
	defb 000h
l5000_fin:

; El danio es el del segundo ataque
l5010:	defw l5010_fin,5010		;a9c2   5010
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;a9c6   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;a9ce   GOTO 4250
	defb 000h
l5010_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a9d4   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a9d8   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a9ee   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a9f2   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a9fb   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;aa06   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;aa0a   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;aa16   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;aa23   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;aa27   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;aa32   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;aa36   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;aa45   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;aa54   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;aa58   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;aa70
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;aa87   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;aa8b   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;aa94   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;aa9d   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;aaa3   5170
	defb 083h	;aaa7   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;aaa9   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;aaad   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;aab8   FOR I=1 TO 2000:
	defb 083h	;aac4   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;aac6   5176
	defb 05fh,043h,04ch,052h,053h,044h	;aaca   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;aad1   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;aad5   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;aae2   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;aae6   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;aafc   5505
	defb 08dh,020h,00eh,06ch,020h	;ab00   GOSUB 8300
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;ab06   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ab0a   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;ab22
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;ab24   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;ab28   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ab30   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ab34   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ab4c
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ab65   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ab69   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ab81
	defb 00fh,011h,029h	;ab99
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;ab9d   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;aba1   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;abb9
	defb 00fh,019h,029h	;abd1
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;abd5   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;abd9   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;abf1
	defb 00fh,021h,029h	;ac09
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;ac0d   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;ac11   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;ac1e   5580
	defb 0b4h,020h,023h,013h	;ac22   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;ac27   5590
	defb 089h,020h,00eh,044h,016h	;ac2b   GOTO 5700
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ac31   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;ac35   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;ac4b   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;ac4f   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;ac68   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;ac6c   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;ac74   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;ac78   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;ac90
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;aca9   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;acad   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;acc5
	defb 00fh,011h,029h	;acdd
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;ace1   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;ace5   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;acfd
	defb 00fh,019h,029h	;ad15
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ad19   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ad1d   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;ad35
	defb 00fh,021h,029h	;ad4d
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;ad51   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;ad55   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;ad62   5680
	defb 0b4h,020h,023h,013h	;ad66   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;ad6b   5690
	defb 08eh	;ad6f   RETURN
	defb 000h
l5690_fin:

; Baja a Uru, al Planeta Oscuro o a Nantoka
l5700:	defw l5700_fin,5700		;ad71   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0bch,0c6h,020h,0b5h,0d8h,0d9h	;ad75   '●●●● ホシニ オリル
	defb 000h
l5700_fin:
l5710:	defw l5710_fin,5710		;ad85   5710
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,058h,016h,02ch,00eh,062h,016h,02ch,00eh,06ch,016h	;ad89   ON M4 GOTO 5720,5730,5740
	defb 000h
l5710_fin:
l5720:	defw l5720_fin,5720		;ad9c   5720
	defb 08ah,020h,022h,055h,052h,055h,02dh,046h,02eh,042h,041h,053h,022h	;ada0   RUN "URU-F.BAS"
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;adae   5730
	defb 08ah,020h,022h,04ch,04fh,041h,044h,032h,02eh,042h,041h,053h,022h	;adb2   RUN "LOAD2.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;adc0   5740
	defb 08ah,020h,022h,04eh,041h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;adc4   RUN "NAN-T.BAS"
	defb 000h
l5740_fin:

; El SOS, y de donde viene
l5800:	defw l5800_fin,5800		;add2   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,053h,020h,053h,04fh,053h,021h,021h	;add6   '●●●● SOS SOS!!
	defb 000h
l5800_fin:
l5820:	defw l5820_fin,5820		;ade8   5820
	defb 042h,024h,0efh,022h,053h,04fh,053h,021h,0a5h,053h,04fh,053h,021h,0a5h,053h,04fh,053h,021h,045h,022h	;adec   B$="SOS!・SOS!・SOS!E"
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;ae01   5830
	defb 051h,0efh,012h,03ah	;ae05   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;ae09   X=16:
	defb 059h,0efh,00fh,0a9h	;ae0e   Y=169
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;ae13   5840
	defb 08dh,020h,00eh,04ch,018h	;ae17   GOSUB 6220
	defb 000h
l5840_fin:
l5860:	defw l5860_fin,5860		;ae1d   5860
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;ae21   FOR I=1 TO 500:
	defb 083h	;ae2d   NEXT
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;ae2f   5870
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;ae33   LINE(16,161)-(239,192),0,BF
	defb 000h
l5870_fin:
l5900:	defw l5900_fin,5900		;ae49   5900
	defb 042h,024h,0efh,022h,053h,04fh,053h,09ch,0fdh,09ah,0deh,093h,096h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09dh,0a1h,052h	;ae4d   B$="SOSしんこ゛うか゛ はいっています。Rはっしんけ゛んは ナントカせいのようて゛す。E"
	defb 0eah,08fh,09ch,0fdh,099h,0deh,0fdh,0eah,020h,0c5h,0ddh,0c4h,0b6h,09eh,092h,0e9h,0f6h,093h,0e3h,0deh,09dh,0a1h,045h,022h	;ae65
	defb 000h
l5900_fin:
;     Llega una senial de SOS. / Parece que viene de Nantoka.
l5910:	defw l5910_fin,5910		;ae7e   5910
	defb 08dh,020h,00eh,038h,018h	;ae82   GOSUB 6200
	defb 000h
l5910_fin:

; Se apunta
l5990:	defw l5990_fin,5990		;ae88   5990
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;ae8c   FOR I=1 TO 600:
	defb 083h	;ae98   NEXT
	defb 000h
l5990_fin:
l6000:	defw l6000_fin,6000		;ae9a   6000
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;ae9e   LINE(16,161)-(239,192),0,BF
	defb 000h
l6000_fin:
l6020:	defw l6020_fin,6020		;aeb4   6020
	defb 054h,04ah,0efh,012h,03ah	;aeb8   TJ=1:
	defb 089h,020h,00eh,042h,004h	;aebd   GOTO 1090
	defb 000h
l6020_fin:

; Fuma
l6050:	defw l6050_fin,6050		;aec3   6050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cch,0b0h,0cfh,020h,0bch,0adh,0c2h,0b9h,0deh,0ddh	;aec7   '●●●● フーマ シュツケ゛ン
	defb 000h
l6050_fin:
l6055:	defw l6055_fin,6055		;aeda   6055
	defb 041h,0efh,0ddh,028h,011h,029h	;aede   A=USR(0)
	defb 000h
l6055_fin:
l6060:	defw l6060_fin,6060		;aee5   6060
	defb 04dh,053h,024h,0efh,022h,0cch,0b0h,0cfh,022h	;aee9   MS$="フーマ"
	defb 000h
l6060_fin:
;     Fuma
l6070:	defw l6070_fin,6070		;aef3   6070
	defb 089h,020h,00eh,08eh,008h	;aef7   GOTO 2190
	defb 000h
l6070_fin:

; Dice una frase
l6200:	defw l6200_fin,6200		;aefd   6200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;af01   '●●●● メッセーシ゛ フ゜ット
	defb 000h
l6200_fin:
l6210:	defw l6210_fin,6210		;af15   6210
	defb 051h,0efh,012h,03ah	;af19   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;af1d   X=16:
	defb 059h,0efh,00fh,0a1h	;af22   Y=161
	defb 000h
l6210_fin:
l6220:	defw l6220_fin,6220		;af27   6220
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;af2b   A$=MID$(B$,Q,1)
	defb 000h
l6220_fin:
l6230:	defw l6230_fin,6230		;af39   6230
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;af3d   IF A$="E" THEN
	defb 020h,08eh	;af47    RETURN
	defb 000h
l6230_fin:
l6240:	defw l6240_fin,6240		;af4a   6240
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;af4e   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;af58    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;af5f   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;af64   Y=Y+8:
	defb 089h,020h,00eh,04ch,018h	;af6a   GOTO 6220
	defb 000h
l6240_fin:
l6245:	defw l6245_fin,6245		;af70   6245
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;af74   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;af7e    FOR I=1 TO 100:
	defb 083h	;af8a   NEXT
	defb 000h
l6245_fin:
l6250:	defw l6250_fin,6250		;af8c   6250
	defb 0c2h,028h,058h,02ch,059h,029h,03ah	;af90   PSET(X,Y):
	defb 091h,023h,012h,02ch,041h,024h	;af97   PRINT#1,A$
	defb 000h
l6250_fin:
l6260:	defw l6260_fin,6260		;af9e   6260
	defb 051h,0efh,051h,0f1h,012h,03ah	;afa2   Q=Q+1:
	defb 058h,0efh,058h,0f1h,019h,03ah	;afa8   X=X+8:
	defb 089h,020h,00eh,04ch,018h	;afae   GOTO 6220
	defb 000h
l6260_fin:

; Colores y nombres
l8000:	defw l8000_fin,8000		;afb4   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,041h,043h,045h,033h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h	;afb8   '●●●● SPACE3 PALET DATA
	defb 041h	;afd0
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;afd2   8010
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,030h,032h,02ch,030h,02ch,020h,031h,030h,02ch,031h,02ch,020h,032h,030h,02ch,032h	;afd6   DATA 00,0, 02,0, 10,1, 20,2, 60,3, 77,7, 30,0, 70,6
	defb 02ch,020h,036h,030h,02ch,033h,02ch,020h,037h,037h,02ch,037h,02ch,020h,033h,030h,02ch,030h,02ch,020h,037h,030h,02ch,036h	;afee
	defb 000h
l8010_fin:
l8015:	defw l8015_fin,8015		;b007   8015
	defb 084h,020h,030h,030h,02ch,034h,02ch,020h,031h,030h,02ch,030h,02ch,020h,032h,037h,02ch,036h,02ch,020h,030h,037h,02ch,033h	;b00b   DATA 00,4, 10,0, 27,6, 07,3, 05,0, 22,2, 44,4, 00,0
	defb 02ch,020h,030h,035h,02ch,030h,02ch,020h,032h,032h,02ch,032h,02ch,020h,034h,034h,02ch,034h,02ch,020h,030h,030h,02ch,030h	;b023
	defb 000h
l8015_fin:
l8020:	defw l8020_fin,8020		;b03c   8020
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,035h,037h,02ch,037h,02ch,020h,030h,031h,02ch,033h,02ch,020h,033h,031h,02ch,035h	;b040   DATA 00,0, 57,7, 01,3, 31,5, 55,5, 77,7, 50,0, 70,6
	defb 02ch,020h,035h,035h,02ch,035h,02ch,020h,037h,037h,02ch,037h,02ch,020h,035h,030h,02ch,030h,02ch,020h,037h,030h,02ch,036h	;b058
	defb 000h
l8020_fin:
l8025:	defw l8025_fin,8025		;b071   8025
	defb 084h,020h,034h,034h,02ch,036h,02ch,020h,035h,034h,02ch,037h,02ch,020h,032h,037h,02ch,036h,02ch,020h,030h,037h,02ch,033h	;b075   DATA 44,6, 54,7, 27,6, 07,3, 05,0, 22,2, 44,4, 00,0
	defb 02ch,020h,030h,035h,02ch,030h,02ch,020h,032h,032h,02ch,032h,02ch,020h,034h,034h,02ch,034h,02ch,020h,030h,030h,02ch,030h	;b08d
	defb 000h
l8025_fin:
l8030:	defw l8030_fin,8030		;b0a6   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b0aa   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b0be   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b0c2   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8040_fin:
l8050:	defw l8050_fin,8050		;b0db   8050
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;b0df   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b0f7   8060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;b0fb   '●●●● STAR NAME
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b10d   8070
	defb 084h,020h,0b3h,0d9h,09eh,092h,02ch,0b1h,0ddh,0bah,0b8h,09eh,092h,02ch,0c5h,0ddh,0c4h,0b6h,09eh,092h	;b111   DATA ウルせい,アンコクせい,ナントカせい
	defb 000h
l8070_fin:
;     Uru
;     Ankoku ("Oscuridad")
;     Nantoka ("No se que")

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8080:	defw l8080_fin,8080		;b126   8080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b12a   '●●●● M.S DATA
	defb 000h
l8080_fin:

; ホエールンX: 822 puntos, ataque 2120, defensa 1780, falla el 30 %
l8100:	defw l8100_fin,8100		;b13b   8100
	defb 084h,020h,030h,02ch,038h,032h,032h,02ch,032h,031h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,031h,037h	;b13f   DATA 0,822,2120,0,0,0,30,1780,75,120,1,0,0,30,     53,63,6
	defb 038h,030h,02ch,037h,035h,02ch,031h,032h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h	;b157
	defb 035h,033h,02ch,036h,033h,02ch,036h	;b16f
	defb 000h
l8100_fin:

; ヒューティーフライ: 605 puntos, ataque 1740, defensa 1800, falla el 10 %
l8110:	defw l8110_fin,8110		;b177   8110
	defb 084h,020h,030h,02ch,036h,030h,035h,02ch,031h,037h,034h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,031h,038h	;b17b   DATA 0,605,1740,0,0,0,20,1800,-60,80,1,0,0,10,     64,80,4
	defb 030h,030h,02ch,02dh,036h,030h,02ch,038h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,020h,020h,020h,020h,020h	;b193
	defb 036h,034h,02ch,038h,030h,02ch,034h	;b1ab
	defb 000h
l8110_fin:

; ホワイトシッフ: 450 puntos, ataque 1760, defensa 1700, falla el 20 %
l8120:	defw l8120_fin,8120		;b1b3   8120
	defb 084h,020h,030h,02ch,034h,035h,030h,02ch,031h,037h,036h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,031h,037h	;b1b7   DATA 0,450,1760,0,0,0,10,1700,-50,50,1,0,0,20,     64,64,6
	defb 030h,030h,02ch,02dh,035h,030h,02ch,035h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h	;b1cf
	defb 036h,034h,02ch,036h,034h,02ch,036h	;b1e7
	defb 000h
l8120_fin:

; フーマ: 1000 puntos, ataque 2050, defensa 1700, falla el 10 %
l8125:	defw l8125_fin,8125		;b1ef   8125
	defb 084h,020h,030h,02ch,031h,030h,030h,030h,02ch,030h,02ch,032h,030h,035h,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,031h	;b1f3   DATA 0,1000,0,2050,0,0,40,1700,150,75,0,100,1,10,  64,64,6
	defb 037h,030h,030h,02ch,031h,035h,030h,02ch,037h,035h,02ch,030h,02ch,031h,030h,030h,02ch,031h,02ch,031h,030h,02ch,020h,020h	;b20b
	defb 036h,034h,02ch,036h,034h,02ch,036h	;b223
	defb 000h
l8125_fin:

; Los tres enemigos y Fuma
l8130:	defw l8130_fin,8130		;b22b   8130
	defb 084h,020h,0ceh,0b4h,0b0h,0d9h,0ddh,058h,02ch,0cbh,0deh,0adh,0b0h,0c3h,0a8h,0b0h,0cch,0d7h,0b2h,02ch,0ceh,0dch,0b2h,0c4h	;b22f   DATA ホエールンX,ヒ゛ューティーフライ,ホワイトシッフ゜
	defb 0bch,0afh,0cch,0dfh	;b247
	defb 000h
l8130_fin:
;     Whalen X
;     Beauty Fly
;     White Ship

; Que dibujo tiene cada espada
l8200:	defw l8200_fin,8200		;b24c   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b250   '●●●● ソート゛ ノ カタチ
	defb 000h
l8200_fin:
l8210:	defw l8210_fin,8210		;b263   8210
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b267   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b27f
	defb 000h
l8210_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b289   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b28d   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b29f   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b2a3   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b2b3   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b2b7   FOR I=1 TO 600:
	defb 083h	;b2c3   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b2c5   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b2c9   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b2d0   8340
	defb 08eh	;b2d4   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b2d6
