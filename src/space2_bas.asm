; RANDAR II - MSX2 (COMPILE, 1989) - SPACE2.BAS: el espacio, segundo universo, 547 lineas
; Es el fichero SPACE2.BAS. El mismo programa, solo en texto: src/space2.bas. Generado por tools/programa.py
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
;   K     cuentas; en Nantoka, por donde va la escena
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
;   TS    no la lee nadie
;   V     que dibujo le toca a la espada
;   X     donde se pinta: columna
;   X()   donde esta cada planeta en el mapa: columna
;   XL    donde esta el enemigo: columna
;   XY    la casilla del heroe: su direccion en el mapa
;   Y     donde se pinta: fila; o la opcion elegida
;   Y()   donde esta cada planeta en el mapa: fila
;   YL    donde esta el enemigo: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El espacio del otro universo
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ SPACE2.BAS ]
	defb 05bh,020h,053h,050h,041h,043h,045h,032h,02eh,042h,041h,053h,020h,05dh	;8043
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
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;80ac   _BIRON(3,0,2,0):
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,011h	;80bc   COPY(64,0)-(127,63),2 TO (0,0),2
	defb 029h,02ch,013h	;80d4
	defb 000h
l51_fin:
l52:	defw l52_fin,52		;80d8   52
	defb 09fh,03ah	;80dc   CLS:
	defb 0cfh,020h,022h,045h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;80de   BLOAD "E-3.COM",S,&H4200
	defb 000h
l52_fin:
l53:	defw l53_fin,53		;80f0   53
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,014h,02ch,011h,029h	;80f4   _BIRON(3,&H4200,3,0)
	defb 000h
l53_fin:
l54:	defw l54_fin,54		;8106   54
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h,02ch	;810a   COPY(128,0)-(191,63),3 TO (64,0),2
	defb 011h,029h,02ch,013h	;8122
	defb 000h
l54_fin:
l55:	defw l55_fin,55		;8127   55
	defb 09fh,03ah	;812b   CLS:
	defb 0cfh,020h,022h,045h,02dh,055h,052h,041h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;812d   BLOAD "E-URA.COM",S,&H4200
	defb 000h
l55_fin:
l56:	defw l56_fin,56		;8141   56
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,014h,02ch,011h,029h	;8145   _BIRON(3,&H4200,3,0)
	defb 000h
l56_fin:
l57:	defw l57_fin,57		;8157   57
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,097h,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,011h,02ch	;815b   COPY(64,64)-(151,143),3 TO (0,64),2
	defb 00fh,040h,029h,02ch,013h	;8173
	defb 000h
l57_fin:
l60:	defw l60_fin,60		;8179   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;817d   SETPAGE,3:
	defb 09fh,03ah	;8185   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,032h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,046h	;8187   BLOAD "STAR2.COM",S,&H4600
	defb 000h
l60_fin:

; El mapa de estrellas, los enemigos, los planetas y los disparos
l65:	defw l65_fin,65		;819b   65
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,046h,02ch,014h,02ch,011h,029h	;819f   _BIRON(3,&H4600,3,0)
	defb 000h
l65_fin:
l66:	defw l66_fin,66		;81b1   66
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,070h,029h,02ch,012h	;81b5   COPY "WAPON.BG" TO (0,112),1
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;81cd   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81d1   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;81d9   80
	defb 0cdh,0b7h,0efh,013h,03ah	;81dd   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;81e2   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;81f0   90
	defb 08dh,020h,00eh,0e0h,015h	;81f4   GOSUB 5600
	defb 000h
l90_fin:

; El Ombligo es aqui el primer sitio
l95:	defw l95_fin,95		;81fa   95
	defb 08bh,020h,04dh,034h,0efh,015h,020h,0dah	;81fe   IF M4=4 THEN
	defb 020h,04dh,034h,0efh,012h	;8206    M4=1
	defb 000h
l95_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;820c   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8210   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; La rutina que borra la ventana
l110:	defw l110_fin,110		;821e   110
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8222   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;8229   A=USR(0)
	defb 000h
l110_fin:

; Los anios luz de cada ruta: 20, 16, 10, 12 y 10
l120:	defw l120_fin,120		;8230   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,041h,054h,041h	;8234   '●●●● DATA
	defb 000h
l120_fin:

; Tres rutas: 30, 24 y 14 anios luz
l130:	defw l130_fin,130		;8241   130
	defb 04dh,028h,012h,029h,0efh,00fh,01eh,03ah	;8245   M(1)=30:
	defb 04dh,028h,013h,029h,0efh,00fh,018h,03ah	;824d   M(2)=24:
	defb 04dh,028h,014h,029h,0efh,00fh,00eh	;8255   M(3)=14
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;825d   140
	defb 04dh,031h,0efh,04dh,034h,03ah	;8261   M1=M4:
	defb 04dh,032h,0efh,04dh,034h,03ah	;8267   M2=M4:
	defb 04dh,033h,0efh,04dh,034h	;826d   M3=M4
	defb 000h
l140_fin:

; Lo que falla al disparar y al usar la espada segun el rango: del 30 % al 0 %
l150:	defw l150_fin,150		;8273   150
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;8277   M(9)=0:
	defb 052h,028h,012h,029h,0efh,00fh,01eh,03ah	;827e   R(1)=30:
	defb 052h,028h,013h,029h,0efh,00fh,014h,03ah	;8286   R(2)=20:
	defb 052h,028h,014h,029h,0efh,00fh,00ah,03ah	;828e   R(3)=10:
	defb 052h,028h,015h,029h,0efh,011h	;8296   R(4)=0
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;829d   160
	defb 04fh,028h,012h,029h,0efh,00fh,046h,03ah	;82a1   O(1)=70:
	defb 04fh,028h,013h,029h,0efh,00fh,032h,03ah	;82a9   O(2)=50:
	defb 04fh,028h,014h,029h,0efh,00fh,014h,03ah	;82b1   O(3)=20:
	defb 04fh,028h,015h,029h,0efh,011h	;82b9   O(4)=0
	defb 000h
l160_fin:

; Las dos rutinas en codigo maquina, y el azar
l170:	defw l170_fin,170		;82c0   170
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;82c4   A=RND(-TIME)
	defb 000h
l170_fin:

; Como se llama donde se esta
l180:	defw l180_fin,180		;82cd   180
	defb 08ch,020h,00eh,07ch,01fh	;82d1   RESTORE 8060
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;82d7   190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,04dh,034h,03ah	;82db   FOR I=1 TO M4:
	defb 087h,020h,04dh,024h,03ah	;82e6   READ M$:
	defb 083h	;82eb   NEXT
	defb 000h
l190_fin:

; Los colores
l200:	defw l200_fin,200		;82ed   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;82f1   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8303   210
	defb 08ch,020h,00eh,040h,01fh	;8307   RESTORE 8000
	defb 000h
l210_fin:

; Colores y sprites
l220:	defw l220_fin,220		;830d   220
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;8311   FOR I=0 TO 31
	defb 000h
l220_fin:

; Los colores, escritos directamente en la memoria de video
l230:	defw l230_fin,230		;831c   230
	defb 087h,020h,041h,024h,03ah	;8320   READ A$:
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;8325   A=VAL("&H"+A$):
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;8333   VPOKE &H7680+I,A:
	defb 083h	;833d   NEXT
	defb 000h
l230_fin:
l235:	defw l235_fin,235		;833f   235
	defb 0bdh,0efh,08ch	;8343   COLOR=RESTORE
	defb 000h
l235_fin:

; Colores y sprites
l240:	defw l240_fin,240		;8347   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;834b   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;835e   250
	defb 08ch,020h,00eh,05eh,01fh	;8362   RESTORE 8030
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;8368   260
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;836c   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;8376   B$=""
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;837c   270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;8380   FOR I=1 TO 8
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;838a   280
	defb 087h,020h,041h,024h,03ah	;838e   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;8393   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;83a9   290
	defb 083h,03ah	;83ad   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;83af   SPRITE$(J)=B$
	defb 000h
l290_fin:

; Siguiente sprite
l300:	defw l300_fin,300		;83b8   300
	defb 083h	;83bc   NEXT
	defb 000h
l300_fin:

; La musica del campo
l305:	defw l305_fin,305		;83be   305
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;83c2   _SOUT(7,0)
	defb 000h
l305_fin:

; La musica, y a elegir destino
l310:	defw l310_fin,310		;83cd   310
	defb 089h,020h,00eh,0f6h,004h	;83d1   GOTO 1270
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;83d7   320   (no se llega nunca)
	defb 03ah,08fh,0e6h	;83db   '
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;83df   330
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;83e3   FOR I=1 TO 100:
	defb 083h	;83ee   NEXT
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;83f0   340
	defb 089h,020h,00eh,0f2h,003h	;83f4   GOTO 1010
	defb 000h
l340_fin:

; El menu de la nave
l350:	defw l350_fin,350		;83fa   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;83fe   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8413   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8417   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;842f
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8436   370
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,027h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;843a   COPY(112,0)-(175,39),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8452
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8458   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;845c   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8472   390
	defb 059h,0efh,012h,03ah	;8476   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;847a   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;8491   BA=0
	defb 000h
l390_fin:
l420:	defw l420_fin,420		;8496   420
	defb 08dh,020h,00eh,02ah,008h	;849a   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;84a0   430
	defb 08dh,020h,00eh,0eeh,007h	;84a4   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;84aa   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;84ae   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;84bd   450
	defb 089h,020h,00eh,0a4h,001h	;84c1   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;84c7   460
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;84cb   IF M(9)=0 THEN
	defb 020h,08dh,020h,00eh,0d6h,001h,03ah	;84d5    GOSUB 470:
	defb 089h,020h,00eh,04ah,001h,020h	;84dc   GOTO 330 
	defb 03ah,0a1h,020h,00eh,0a4h,001h	;84e2   ELSE 420
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;84e9   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;84ed   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;84ff   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8503   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;850f   490
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;8513   COPY(176,48)-(239,155),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;852b
	defb 000h
l490_fin:

; Cierra el menu
l500:	defw l500_fin,500		;8532   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8536   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;854c   510
	defb 08eh	;8550   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;8552   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8556   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8568   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;856c   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;8584
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;858b   540
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,017h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch,02ch	;858f   COPY(176,0)-(215,23),1 TO (76,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;85a7
	defb 059h,0efh,012h	;85ad   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;85b1   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;85b5   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;85cc   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;85d0   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;85e1   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;85e5   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;85f3    Y=1:
	defb 089h,020h,00eh,026h,002h	;85f8   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;85fe   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8602   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8610    Y=2:
	defb 089h,020h,00eh,026h,002h	;8615   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;861b   590
	defb 08dh,020h,00eh,0eeh,007h	;861f   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8625   600
	defb 08bh,020h,054h,033h,020h,0dah	;8629   IF T3 THEN
	defb 020h,08eh	;862f    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8632   610
	defb 089h,020h,00eh,030h,002h	;8636   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;863c   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;8640   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8651   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8655   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8661   640
	defb 08dh,020h,00eh,0d6h,001h	;8665   GOSUB 470
	defb 000h
l640_fin:

; Warp, rumbo, mapa y objeto
l650:	defw l650_fin,650		;866b   650
	defb 095h,020h,059h,020h,089h,020h,00eh,084h,003h,02ch,00eh,0f6h,004h,02ch,00eh,09eh,002h,02ch,00eh,026h,011h	;866f   ON Y GOTO 900,1270,670,4390
	defb 000h
l650_fin:

; A lo elegido
l660:	defw l660_fin,660		;8685   660
	defb 089h,020h,00eh,094h,002h	;8689   GOTO 660
	defb 000h
l660_fin:

; El mapa: donde se esta, o cuanto falta
l670:	defw l670_fin,670		;868f   670
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;8693   '●●●● PUT MAP
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;86a3   680
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;86a7   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;86bf
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;86c4   690
	defb 043h,0efh,016h,03ah	;86c8   C=5:
	defb 08dh,020h,00eh,034h,003h	;86cc   GOSUB 820
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;86d2   700
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;86d6   PSET(16,161):
	defb 08bh,020h,04dh,028h,01ah,029h,0eeh,011h,020h,0dah	;86df   IF M(9)>0 THEN
	defb 020h,00eh,0d0h,002h	;86e9    720
	defb 000h
l700_fin:

; Donde se esta
l710:	defw l710_fin,710		;86ee   710
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,04dh,024h,0f1h,022h,020h,09ch,0deh,08eh,093h,098h,093h	;86f2   PRINT#1,NA$+"は "+M$+" し゛ょうくうに います":
	defb 0e6h,020h,092h,0efh,09dh,022h,03ah	;870a
	defb 089h,020h,00eh,0e4h,002h	;8711   GOTO 740
	defb 000h
l710_fin:
;     :
;     : estas encima

; El mapa: donde se esta, o cuanto falta
l720:	defw l720_fin,720		;8717   720
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;871b   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;8733
	defb 000h
l720_fin:
;     Hasta
;     quedan anios luz

; Espera un boton
l740:	defw l740_fin,740		;8748   740
	defb 08dh,020h,00eh,0eeh,007h	;874c   GOSUB 2030
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8752   750
	defb 08bh,020h,054h,033h,020h,0dah	;8756   IF T3 THEN
	defb 020h,00eh,002h,003h	;875c    770
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8761   760
	defb 089h,020h,00eh,0e4h,002h	;8765   GOTO 740
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;876b   770
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;876f   PUTSPRITE 0,(0,215)
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;877b   780
	defb 041h,0efh,0ddh,028h,011h,029h	;877f   A=USR(0)
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8786   790
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h	;878a   LINE(16,161)-(239,191),0,BF
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;87a0   800
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;87a4   IF INKEY$<>"" THEN
	defb 020h,00eh,020h,003h	;87ad    800
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;87b2   810
	defb 089h,020h,00eh,05eh,001h	;87b6   GOTO 350
	defb 000h
l810_fin:

; Dibuja la ruta
l820:	defw l820_fin,820		;87bc   820
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,04ch,049h,04eh,045h	;87c0   '●●●● MAP LINE
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;87d1   830
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;87d5   IF M(9)=0 THEN
	defb 020h,08eh	;87df    RETURN
	defb 000h
l830_fin:

; Las tres rutas
l840:	defw l840_fin,840		;87e2   840
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,052h,003h,02ch,00eh,05ch,003h,02ch,00eh,066h,003h	;87e6   ON M1 GOTO 850,860,870
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;87f9   850
	defb 0afh,028h,00fh,06ah,02ch,00fh,034h,029h,0f2h,028h,00fh,071h,02ch,00fh,072h,029h,02ch,043h,03ah	;87fd   LINE(106,52)-(113,114),C:
	defb 08eh	;8810   RETURN
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8812   860
	defb 0afh,028h,00fh,059h,02ch,00fh,05eh,029h,0f2h,028h,00fh,068h,02ch,00fh,075h,029h,02ch,043h,03ah	;8816   LINE(89,94)-(104,117),C:
	defb 08eh	;8829   RETURN
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;882b   870
	defb 0afh,028h,00fh,057h,02ch,00fh,052h,029h,0f2h,028h,00fh,065h,02ch,00fh,033h,029h,02ch,043h,03ah	;882f   LINE(87,82)-(101,51),C:
	defb 08eh	;8842   RETURN
	defb 000h
l870_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l900:	defw l900_fin,900		;8844   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,057h,041h,052h,050h	;8848   '●●●● WARP
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8855   910
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,0eeh,011h,020h,0dah	;8859   IF M(9)<>0 THEN
	defb 020h,00eh,098h,003h	;8864    920
	defb 000h
l910_fin:
l915:	defw l915_fin,915		;8869   915
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;886d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0dch,0b0h,0cch,0dfh,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h,022h,03ah	;8876   PRINT#1,"ワーフ゜て゛きません。":
	defb 089h,020h,00eh,0bch,011h	;8888   GOTO 4540
	defb 000h
l915_fin:
;     No puedes saltar.

; Un cofre: que lleva, segun la casilla. El mapa se queda sin el hasta que se vuelve a entrar
l920:	defw l920_fin,920		;888e   920
	defb 05fh,053h,04fh,055h,054h,028h,00ch,020h,000h,029h	;8892   _SOUT(&H20)
	defb 000h
l920_fin:

; Un fogonazo azul en la ventana de la nave
l921:	defw l921_fin,921		;889d   921
	defb 0afh,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,07fh,02ch,00fh,087h,029h,02ch,016h,02ch,042h,046h	;88a1   LINE(16,24)-(127,135),5,BF
	defb 000h
l921_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l925:	defw l925_fin,925		;88b7   925
	defb 041h,0efh,0ddh,028h,011h,029h	;88bb   A=USR(0)
	defb 000h
l925_fin:
l930:	defw l930_fin,930		;88c2   930
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,01ah,029h,0f2h,048h,028h,012h,029h	;88c6   M(9)=M(9)-H(1)
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;88d5   940
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h	;88d9   PSET(16,161)
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;88e2   950
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,012h,020h,0dah	;88e6   IF M(9)<1 THEN
	defb 020h,04dh,028h,01ah,029h,0efh,011h,03ah	;88f0    M(9)=0:
	defb 04dh,034h,0efh,04dh,032h,03ah	;88f8   M4=M2:
	defb 089h,020h,00eh,0f2h,003h	;88fe   GOTO 1010
	defb 000h
l950_fin:

; Yendo del Ombligo a Mikan, a menos de 15 anios luz, aparece una nave a la deriva
l955:	defw l955_fin,955		;8904   955
	defb 08bh,020h,048h,028h,00fh,01ch,029h,0efh,011h,020h,0f6h,020h,04dh,031h,0efh,012h,020h,0f6h,020h,04dh,032h,0efh,013h,020h	;8908   IF H(28)=0 AND M1=1 AND M2=2 AND M(9)<15 THEN
	defb 0f6h,020h,04dh,028h,01ah,029h,0f0h,00fh,00fh,020h,0dah	;8920
	defb 020h,00eh,0a8h,016h	;892b    5800
	defb 000h
l955_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l960:	defw l960_fin,960		;8930   960
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;8934   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;894c
	defb 000h
l960_fin:
;     Hasta
;     quedan anios luz
l970:	defw l970_fin,970		;8961   970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8965   FOR I=1 TO 100:
	defb 083h	;8970   NEXT
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8972   980
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;8976   A=INT(RND(1)*5+1)
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;8986   990
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;898a   IF A=3 THEN
	defb 020h,00eh,084h,008h	;8991    2180
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;8996   1000
	defb 089h,020h,00eh,05eh,001h	;899a   GOTO 350
	defb 000h
l1000_fin:

; Ha llegado
l1010:	defw l1010_fin,1010		;89a0   1010
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,010h,004h	;89a4   ON M4 GOTO 1020,1030,1040
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;89b7   1020
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;89bb   COPY(176,0)-(207,31),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;89d3
	defb 089h,020h,00eh,02eh,004h	;89d9   GOTO 1070
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;89df   1030
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;89e3   COPY(112,0)-(143,31),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;89fb
	defb 089h,020h,00eh,02eh,004h	;8a01   GOTO 1070
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8a07   1040
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;8a0b   COPY(144,0)-(175,31),3 TO (40,40),3
	defb 00fh,028h,029h,02ch,014h	;8a23
	defb 000h
l1040_fin:

; Repone la ventana de la nave
l1070:	defw l1070_fin,1070		;8a29   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8a2d   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;8a45
	defb 000h
l1070_fin:

; Aterrizar?
l1090:	defw l1090_fin,1090		;8a4a   1090
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a4e   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,0e4h,093h,0e1h,08ch,098h,09ch,0efh,09ch,0e0h,022h	;8a57   PRINT#1,M$+"に とうちゃくしました"
	defb 000h
l1090_fin:
;     : has llegado
l1100:	defw l1100_fin,1100		;8a6c   1100
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8a70   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,092h,097h,0efh,09dh,096h,03fh,022h	;8a79   PRINT#1,M$+"に いきますか?"
	defb 000h
l1100_fin:
;     : bajas?
l1110:	defw l1110_fin,1110		;8a8b   1110
	defb 03ah,08fh,0e6h,020h,020h,05bh,059h,02fh,04eh,05dh	;8a8f   '  [Y/N]
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8a9a   1120
	defb 08dh,020h,00eh,008h,002h,03ah	;8a9e   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;8aa4   GOSUB 470
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8aaa   1130
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8aae   IF Y=2 OR T3=2 THEN
	defb 020h,041h,0efh,0ddh,028h,011h,029h,03ah	;8abc    A=USR(0):
	defb 089h,020h,00eh,05eh,001h	;8ac4   GOTO 350
	defb 000h
l1130_fin:

; La nave baja hacia el planeta
l1135:	defw l1135_fin,1135		;8aca   1135
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;8ace   _CLRSD:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;8ad5   _SOUT(&H29)
	defb 000h
l1135_fin:
l1140:	defw l1140_fin,1140		;8ae0   1140
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8ae4   COPY(112,64)-(167,111),3 TO (40,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8afc
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8b06   1150
	defb 08dh,020h,00eh,0ceh,004h	;8b0a   GOSUB 1230
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8b10   1160
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;8b14   COPY(168,64)-(207,111),3 TO (48,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b2c
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;8b36   1170
	defb 08dh,020h,00eh,0ceh,004h	;8b3a   GOSUB 1230
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;8b40   1180
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,057h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;8b44   COPY(208,72)-(231,87),3 TO (56,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b5c
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;8b66   1190
	defb 08dh,020h,00eh,0ceh,004h	;8b6a   GOSUB 1230
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8b70   1200
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,048h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;8b74   COPY(232,72)-(247,79),3 TO (64,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b8c
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8b96   1210
	defb 08dh,020h,00eh,0ceh,004h	;8b9a   GOSUB 1230
	defb 000h
l1210_fin:

; Si aun queda camino, vuelve
l1215:	defw l1215_fin,1215		;8ba0   1215
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,0eeh,011h,020h,0dah	;8ba4   IF M(9)<>0 THEN
	defb 020h,08eh	;8baf    RETURN
	defb 000h
l1215_fin:

; La nave baja hacia el planeta
l1220:	defw l1220_fin,1220		;8bb2   1220
	defb 089h,020h,00eh,0e2h,004h	;8bb6   GOTO 1250
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8bbc   1230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8bc0   FOR I=1 TO 10:
	defb 083h	;8bcb   NEXT
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8bcd   1240
	defb 0d6h,028h,00fh,018h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8bd1   COPY(24,56)-(79,111),3 TO (40,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8be9
	defb 08eh	;8bf0   RETURN
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;8bf2   1250
	defb 03ah,08fh,0e6h	;8bf6   '
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8bfa   1260
	defb 089h,020h,00eh,07ch,015h	;8bfe   GOTO 5500
	defb 000h
l1260_fin:

; Elegir destino: por donde va el cursor
l1270:	defw l1270_fin,1270		;8c04   1270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0b8h,0cbh,0aeh,0b3h,020h,0cdh,0ddh,0bah,0b3h	;8c08   '●●●● モクヒョウ ヘンコウ
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;8c1b   1280
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8c1f   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;8c37
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;8c3c   1290
	defb 043h,0efh,016h,03ah	;8c40   C=5:
	defb 08dh,020h,00eh,034h,003h	;8c44   GOSUB 820
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8c4a   1300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8c4e   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b6h,0b0h,0bfh,0d9h,0e3h,0deh,020h,0f3h,098h,0e3h,097h,0e1h,086h,020h,094h,0f7h,0fdh,0e3h,0deh	;8c57   PRINT#1,"カーソルて゛ もくてきちを えらんて゛くた゛さい"
	defb 098h,0e0h,0deh,09bh,092h,022h	;8c6f
	defb 000h
l1300_fin:
;     Elige destino con el cursor

; Elegir destino: el Ombligo, Mikan o Jin
l1310:	defw l1310_fin,1310		;8c76   1310
	defb 058h,028h,013h,029h,0efh,00fh,05ch,03ah	;8c7a   X(2)=92:
	defb 059h,028h,013h,029h,0efh,00fh,028h,03ah	;8c82   Y(2)=40:
	defb 058h,028h,014h,029h,0efh,00fh,048h,03ah	;8c8a   X(3)=72:
	defb 059h,028h,014h,029h,0efh,00fh,053h	;8c92   Y(3)=83
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8c9a   1320
	defb 058h,028h,012h,029h,0efh,00fh,061h,03ah	;8c9e   X(1)=97:
	defb 059h,028h,012h,029h,0efh,00fh,078h	;8ca6   Y(1)=120
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8cae   1330
	defb 049h,0efh,04dh,032h,03ah	;8cb2   I=M2:
	defb 089h,020h,00eh,0dch,005h	;8cb7   GOTO 1500
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8cbd   1340
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,028h,049h,029h,02ch,059h,028h,049h,029h,029h,02ch,018h,02ch,011h	;8cc1   PUTSPRITE 0,(X(I),Y(I)),7,0
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;8cd6   1350
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8cda   FOR J=1 TO 10:
	defb 083h	;8ce5   NEXT
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8ce7   1360
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8ceb   ST=STICK(0) OR STICK(1)
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8cfc   1370
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8d00   IF ST<>0 THEN
	defb 020h,00eh,078h,005h	;8d09    1400
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8d0e   1380
	defb 08dh,020h,00eh,0eeh,007h	;8d12   GOSUB 2030
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8d18   1390
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,036h,006h,02ch,00eh,002h,003h	;8d1c   ON T3+1 GOTO 1360,1590,770
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8d31   1400
	defb 095h,020h,053h,054h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,082h,005h,02ch,00eh,050h,005h,02ch,00eh,082h,005h	;8d35   ON ST+1 GOTO 1360,1410,1360,1410,1360,1460,1360,1460,1360
	defb 02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h	;8d4d
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8d62   1410
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,049h,047h,048h,054h	;8d66   '●●●● RIGHT
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8d74   1420
	defb 049h,0efh,049h,0f1h,012h,03ah	;8d78   I=I+1:
	defb 08bh,020h,049h,0efh,015h,020h,0dah	;8d7e   IF I=4 THEN
	defb 020h,049h,0efh,012h	;8d85    I=1
	defb 000h
l1420_fin:
l1450:	defw l1450_fin,1450		;8d8a   1450
	defb 089h,020h,00eh,0dch,005h	;8d8e   GOTO 1500
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8d94   1460
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04ch,045h,046h,054h	;8d98   '●●●● LEFT
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;8da5   1470
	defb 049h,0efh,049h,0f2h,012h,03ah	;8da9   I=I-1:
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8daf   IF I=0 THEN
	defb 020h,049h,0efh,014h	;8db6    I=3
	defb 000h
l1470_fin:
l1500:	defw l1500_fin,1500		;8dbb   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;8dbf   '●●●● STAR NAME
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;8dd1   1510
	defb 095h,020h,049h,020h,089h,020h,00eh,0f0h,005h,02ch,00eh,0fah,005h,02ch,00eh,004h,006h	;8dd5   ON I GOTO 1520,1530,1540
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8de7   1520
	defb 051h,024h,0efh,022h,0cdh,0bfh,022h,03ah	;8deb   Q$="ヘソ":
	defb 089h,020h,00eh,022h,006h	;8df3   GOTO 1570
	defb 000h
l1520_fin:
;     Ombligo
l1530:	defw l1530_fin,1530		;8df9   1530
	defb 051h,024h,0efh,022h,0d0h,0b6h,0ddh,09eh,092h,022h,03ah	;8dfd   Q$="ミカンせい":
	defb 089h,020h,00eh,022h,006h	;8e08   GOTO 1570
	defb 000h
l1530_fin:
;     Mikan ("Mandarina")
l1540:	defw l1540_fin,1540		;8e0e   1540
	defb 051h,024h,0efh,022h,0bch,0deh,0ddh,09eh,092h,022h,03ah	;8e12   Q$="シ゛ンせい":
	defb 089h,020h,00eh,022h,006h	;8e1d   GOTO 1570
	defb 000h
l1540_fin:
;     Jin
l1570:	defw l1570_fin,1570		;8e23   1570
	defb 0afh,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,047h,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8e27   LINE(16,169)-(71,177),0,BF:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h	;8e3d   PSET(16,169)
	defb 000h
l1570_fin:

; Los nombres
l1580:	defw l1580_fin,1580		;8e46   1580
	defb 091h,023h,012h,02ch,051h,024h,03ah	;8e4a   PRINT#1,Q$:
	defb 089h,020h,00eh,03ch,005h	;8e51   GOTO 1340
	defb 000h
l1580_fin:

; En tierra solo se va a los planetas que tienen ruta
l1590:	defw l1590_fin,1590		;8e57   1590
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,031h,020h,028h,0eeh,09ch,0e9h,093h,094h,029h	;8e5b   '●●●● CHANGE 1 (ほしのうえ)
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8e74   1600
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0f7h,020h,04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,020h,0dah	;8e78   IF M(9)=0 OR M(9)=M(M1) THEN
	defb 020h,00eh,04ah,006h,020h	;8e8f    1610 
	defb 03ah,0a1h,020h,00eh,09ah,006h	;8e94   ELSE 1690
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8e9b   1610
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,054h,006h,02ch,00eh,072h,006h,02ch,00eh,054h,006h,02ch,00eh,05eh,006h,02ch,00eh	;8e9f   ON M4 GOTO 1620,1650,1620,1630,1640
	defb 068h,006h	;8eb7
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8eba   1620
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8ebe   IF I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8ecb    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8ed0   ELSE 1650
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8ed7   1630
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8edb   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8eee    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8ef3   ELSE 1650
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8efa   1640
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,012h,020h,0dah	;8efe   IF I=4 OR I=3 OR I=1 THEN
	defb 020h,00eh,07ch,006h	;8f11    1660
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8f16   1650
	defb 04dh,033h,0efh,04dh,032h,03ah	;8f1a   M3=M2:
	defb 04dh,032h,0efh,049h,03ah	;8f20   M2=I:
	defb 089h,020h,00eh,0f4h,006h	;8f25   GOTO 1780
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;8f2b   1660
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;8f2f   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,0e3h,0deh,097h,0efh,09eh,0fdh,022h	;8f38   PRINT#1,"へんこうて゛きません"
	defb 000h
l1660_fin:
;     No se puede cambiar
l1670:	defw l1670_fin,1670		;8f49   1670
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8f4d   FOR J=1 TO 100:
	defb 083h	;8f58   NEXT
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;8f5a   1680
	defb 0afh,028h,00fh,010h,02ch,00fh,0b2h,029h,0f2h,028h,00fh,064h,02ch,00fh,0b9h,029h,02ch,011h,02ch,042h,046h,03ah	;8f5e   LINE(16,178)-(100,185),0,BF:
	defb 089h,020h,00eh,050h,005h	;8f74   GOTO 1360
	defb 000h
l1680_fin:

; A medio camino solo se puede dar la vuelta
l1690:	defw l1690_fin,1690		;8f7a   1690
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,032h,020h,028h,09ah,093h,0fbh,09ch,0deh,08eh	;8f7e   '●●●● CHANGE 2 (こうろし゛ょう)
	defb 093h,029h	;8f96
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;8f99   1700
	defb 08bh,020h,04dh,032h,0efh,049h,020h,0dah	;8f9d   IF M2=I THEN
	defb 020h,00eh,0e4h,007h	;8fa5    2020
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;8faa   1710
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,0b8h,006h,02ch,00eh,0c2h,006h,02ch,00eh,0cch,006h,02ch,00eh,0d6h,006h,02ch,00eh	;8fae   ON M1 GOTO 1720,1730,1740,1750,1760
	defb 0e0h,006h	;8fc6
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;8fc9   1720
	defb 08bh,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8fcd   IF I=3 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8fe0    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;8fe5   ELSE 1770
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;8fec   1730
	defb 08bh,020h,049h,0efh,013h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8ff0   IF I=2 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;9003    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9008   ELSE 1770
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;900f   1740
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;9013   IF I=1 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;9026    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;902b   ELSE 1770
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9032   1750
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;9036   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;9049    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;904e   ELSE 1770
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9055   1760
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0dah	;9059   IF I=1 OR I=3 OR I=4 THEN
	defb 020h,00eh,07ch,006h,020h	;906c    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9071   ELSE 1770
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;9078   1770
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,0f2h,04dh,028h,01ah,029h,03ah	;907c   M(9)=M(M1)-M(9):
	defb 04dh,034h,0efh,049h,03ah	;908c   M4=I:
	defb 04dh,032h,0efh,049h,03ah	;9091   M2=I:
	defb 089h,020h,00eh,0c6h,007h	;9096   GOTO 1990
	defb 000h
l1770_fin:

; Que ruta es y cuantos anios luz
l1780:	defw l1780_fin,1780		;909c   1780
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,033h,020h,028h,09ah,093h,0fbh,0edh,0fdh,09ah	;90a0   '●●●● CHANGE 3 (こうろへんこう)
	defb 093h,029h	;90b8
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;90bb   1790
	defb 08bh,020h,04dh,032h,0efh,04dh,033h,020h,0dah	;90bf   IF M2=M3 THEN
	defb 020h,00eh,0e4h,007h	;90c8    2020
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;90cd   1800
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,012h,007h,02ch,00eh,026h,007h,02ch,00eh,03ah,007h,02ch,00eh,04eh,007h,02ch,00eh	;90d1   ON M4 GOTO 1810,1830,1850,1870,1890
	defb 062h,007h	;90e9
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;90ec   1810
	defb 03ah,08fh,0e6h,085h,085h,020h,0b1h,0d9h,0b6h,0d8h	;90f0   '●● アルカリ
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;90fb   1820
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,080h,007h,02ch,00eh,08ah,007h	;90ff   ON M2 GOTO 1970,1920,1930
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9112   1830
	defb 03ah,08fh,0e6h,085h,085h,020h,0b5h,0afh,0c4h	;9116   '●● オット
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;9120   1840
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,080h,007h,02ch,00eh,0b2h,007h,02ch,00eh,094h,007h,02ch,00eh,09eh,007h,02ch,00eh	;9124   ON M2 GOTO 1920,1970,1940,1950,1960
	defb 0a8h,007h	;913c
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;913f   1850
	defb 03ah,08fh,0e6h,085h,085h,020h,0bch,0bdh,0deh,0b6h,0c6h	;9143   '●● シス゛カニ
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;914f   1860
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,08ah,007h,02ch,00eh,094h,007h,02ch,00eh,0b2h,007h	;9153   ON M2 GOTO 1930,1940,1970
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9166   1870
	defb 03ah,08fh,0e6h,085h,085h,020h,0cdh,0bfh	;916a   '●● ヘソ
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;9173   1880
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,09eh,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;9177   ON M2 GOTO 1970,1950,1970,1970
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;918e   1890
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0b2h,0bfh,0deh,0b8h	;9192   '●● カイソ゛ク
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;919e   1900
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,0a8h,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;91a2   ON M2 GOTO 1970,1960,1970,1970
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;91b9   1910
	defb 03ah,08fh,0e6h	;91bd   '
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;91c1   1920
	defb 04dh,031h,0efh,012h,03ah	;91c5   M1=1:
	defb 089h,020h,00eh,0bch,007h	;91ca   GOTO 1980
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;91d0   1930
	defb 04dh,031h,0efh,013h,03ah	;91d4   M1=2:
	defb 089h,020h,00eh,0bch,007h	;91d9   GOTO 1980
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;91df   1940
	defb 04dh,031h,0efh,014h,03ah	;91e3   M1=3:
	defb 089h,020h,00eh,0bch,007h	;91e8   GOTO 1980
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;91ee   1950
	defb 04dh,031h,0efh,015h,03ah	;91f2   M1=4:
	defb 089h,020h,00eh,0bch,007h	;91f7   GOTO 1980
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;91fd   1960
	defb 04dh,031h,0efh,016h,03ah	;9201   M1=5:
	defb 089h,020h,00eh,0bch,007h	;9206   GOTO 1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;920c   1970
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;9210   M(9)=0:
	defb 089h,020h,00eh,0c6h,007h	;9217   GOTO 1990
	defb 000h
l1970_fin:

; Pone el rumbo
l1980:	defw l1980_fin,1980		;921d   1980
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h	;9221   M(9)=M(M1)
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;922c   1990
	defb 04dh,024h,0efh,051h,024h,03ah	;9230   M$=Q$:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9236   PSET(16,178):
	defb 091h,023h,012h,02ch,051h,024h,0f1h,022h,0e6h,020h,09ch,0fdh,0fbh,086h,020h,096h,094h,0efh,09dh,022h	;923f   PRINT#1,Q$+"に しんろを かえます"
	defb 000h
l1990_fin:
;     : nuevo rumbo
l2000:	defw l2000_fin,2000		;9254   2000
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9258   FOR J=1 TO 100:
	defb 083h	;9263   NEXT
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9265   2010
	defb 089h,020h,00eh,002h,003h	;9269   GOTO 770
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;926f   2020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9273   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,09ch,0efh,09eh,0fdh,022h,03ah	;927c   PRINT#1,"へんこうしません":
	defb 089h,020h,00eh,0d0h,007h	;928b   GOTO 2000
	defb 000h
l2020_fin:
;     No cambias de rumbo

; Los botones
l2030:	defw l2030_fin,2030		;9291   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9295   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;92ac   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;92b0   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;92c2    T3=1:
	defb 089h,020h,00eh,016h,008h	;92c8   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;92ce   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;92d2   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;92e7    T3=2:
	defb 089h,020h,00eh,016h,008h	;92ed   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;92f3   2060
	defb 054h,033h,0efh,011h,03ah	;92f7   T3=0:
	defb 08eh	;92fc   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;92fe   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9302   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;930b    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;9310   2080
	defb 08eh	;9314   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;9316   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;931a   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9332
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;9338   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;933c   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;934d   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9351   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;935a    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;935f   2120
	defb 08eh	;9363   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9365   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9369   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9377    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;937e   GOTO 2160
	defb 000h
l2130_fin:

; Cursores en un menu de cuatro
l2140:	defw l2140_fin,2140		;9384   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,015h,020h,0dah	;9388   IF ST=5 AND Y<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9396    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;939d   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;93a3   2150
	defb 08eh	;93a7   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;93a9   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;93ad   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;93c4   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;93c8   FOR I=1 TO 10:
	defb 083h,03ah	;93d3   NEXT:
	defb 08eh	;93d5   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;93d7   2180
	defb 03ah,08fh,0e6h	;93db   '
	defb 000h
l2180_fin:

; Un enemigo del espacio
l2190:	defw l2190_fin,2190		;93df   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cah,0deh,0c4h,0d9h	;93e3   '●●●● ハ゛トル
	defb 000h
l2190_fin:

; Los colores de los enemigos
l2191:	defw l2191_fin,2191		;93f0   2191
	defb 08ch,020h,00eh,0d0h,020h	;93f4   RESTORE 8400
	defb 000h
l2191_fin:
l2192:	defw l2192_fin,2192		;93fa   2192
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh,03ah	;93fe   FOR I=0 TO 31:
	defb 087h,020h,041h,024h,03ah	;9409   READ A$:
	defb 041h,0efh,0ffh,094h,028h,022h,026h,068h,022h,0f1h,041h,024h,029h	;940e   A=VAL("&h"+A$)
	defb 000h
l2192_fin:
l2193:	defw l2193_fin,2193		;941c   2193
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;9420   VPOKE &H7680+I,A:
	defb 083h	;942a   NEXT
	defb 000h
l2193_fin:
l2194:	defw l2194_fin,2194		;942c   2194
	defb 0bdh,0efh,08ch	;9430   COLOR=RESTORE
	defb 000h
l2194_fin:

; Un enemigo del espacio
l2200:	defw l2200_fin,2200		;9434   2200
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;9438   A=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;9448   2210
	defb 08ch,020h,00eh,0c2h,01fh	;944c   RESTORE 8130
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;9452   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;9456   FOR I=1 TO A:
	defb 087h,020h,04dh,053h,024h,03ah	;9460   READ MS$:
	defb 083h	;9466   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;9468   2230
	defb 095h,020h,041h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;946c   ON A GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;947e   2240
	defb 08ch,020h,00eh,0a4h,01fh,03ah	;9482   RESTORE 8100:
	defb 089h,020h,00eh,0deh,008h	;9488   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;948e   2250
	defb 08ch,020h,00eh,0aeh,01fh,03ah	;9492   RESTORE 8110:
	defb 089h,020h,00eh,0deh,008h	;9498   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;949e   2260
	defb 08ch,020h,00eh,0b8h,01fh	;94a2   RESTORE 8120
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;94a8   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;94ac   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;94b7   READ E(I):
	defb 083h,03ah	;94be   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;94c0   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;94cb   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;94cf   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;94e3   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;94f5   2290
	defb 08dh,020h,00eh,0f4h,001h	;94f9   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;94ff   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;9503   _SOUT(4,0)
	defb 000h
l2295_fin:

; Lo dibuja
l2300:	defw l2300_fin,2300		;950e   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9512   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;951b   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;9532   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9536   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;953f   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .

; Dibuja al enemigo
l2320:	defw l2320_fin,2320		;9554   2320
	defb 095h,020h,041h,020h,089h,020h,00eh,01ah,009h,02ch,00eh,024h,009h,02ch,00eh,02eh,009h	;9558   ON A GOTO 2330,2340,2350
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;956a   2330
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;956e   COPY(0,0)-(63,63),2 TO (40,48),0:
	defb 030h,029h,02ch,011h,03ah	;9586
	defb 089h,020h,00eh,038h,009h	;958b   GOTO 2360
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9591   2340
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9595   COPY(64,0)-(127,63),2 TO (40,50),0:
	defb 00fh,032h,029h,02ch,011h,03ah	;95ad
	defb 089h,020h,00eh,038h,009h	;95b3   GOTO 2360
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;95b9   2350
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,07fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,020h,02ch	;95bd   COPY(0,64)-(79,127),2 TO (32,48),0:
	defb 00fh,030h,029h,02ch,011h,03ah	;95d5
	defb 089h,020h,00eh,038h,009h	;95db   GOTO 2360
	defb 000h
l2350_fin:

; Lo dibuja
l2360:	defw l2360_fin,2360		;95e1   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;95e5   FOR I=1 TO 100:
	defb 083h	;95f0   NEXT
	defb 000h
l2360_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2370:	defw l2370_fin,2370		;95f2   2370
	defb 054h,053h,0efh,011h,03ah	;95f6   TS=0:
	defb 053h,031h,0efh,012h,03ah	;95fb   S1=1:
	defb 053h,032h,0efh,012h,03ah	;9600   S2=1:
	defb 042h,041h,0efh,012h	;9605   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;960a   2380
	defb 03ah,08fh,0e6h	;960e   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;9612   2390
	defb 03ah,08fh,0e6h	;9616   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;961a   2430
	defb 08dh,020h,00eh,0f4h,001h	;961e   GOSUB 500
	defb 000h
l2430_fin:

; El menu de la pelea
l2440:	defw l2440_fin,2440		;9624   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;9628   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;9640
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9647   2450
	defb 0d6h,028h,00fh,070h,02ch,00fh,028h,029h,0f2h,028h,00fh,0afh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;964b   COPY(112,40)-(175,79),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9663
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;966a   2460
	defb 059h,0efh,012h,03ah	;966e   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9672   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2470:	defw l2470_fin,2470		;9689   2470
	defb 03ah,08fh,0e6h	;968d   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9691   2480
	defb 08dh,020h,00eh,02ah,008h	;9695   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;969b   2490
	defb 08dh,020h,00eh,0eeh,007h	;969f   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;96a5   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;96a9   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;96be   2510
	defb 08dh,020h,00eh,0d6h,001h	;96c2   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;96c8   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;96cc   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;96e2   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;96e6   '●● ニケ゛ル
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;96f1   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;96f5   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;9706   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;970a   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;971a    2570
	defb 000h
l2550_fin:

; Huir
l2560:	defw l2560_fin,2560		;971f   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9723   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;972c   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0b4h,00fh	;9743   GOTO 4020
	defb 000h
l2560_fin:
;     No puedes huir!
l2570:	defw l2570_fin,2570		;9749   2570
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;974d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;9756   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;976d   2575
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;9771   _SOUT(7,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;977c   2580
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;9780   A=USR(0):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9787   FOR I=1 TO 100:
	defb 083h	;9792   NEXT
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;9794   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;9798   LINE(16,161)-(239,192),0,BF:
	defb 089h,020h,00eh,050h,014h	;97ae   GOTO 5200
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;97b4   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;97b8   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;97c2   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;97c6   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;97cf   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;97e2   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;97e6   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;97f1   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;97f5   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;980d
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9814   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;9818   FOR I=0 TO 5
	defb 000h
l2630_fin:

; El disparo, con los dibujos de esta parte
l2640:	defw l2640_fin,2640		;9822   2640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,00fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9826   COPY(0,128)-(15,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;983e
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;984f   2650
	defb 083h,03ah	;9853   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h	;9855   COPY(16,128)-(31,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;986d
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;987f   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9883   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;988d   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;9891   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;98a9
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;98c1
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;98ce   2680
	defb 083h	;98d2   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;98d4   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;98d8   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;98e2   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;98e6   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;98fe
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9905   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9909   COPY(32+I*16,128)-(47+I*16,143),1 TO (64,72),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9921
	defb 000h
l2710_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2730:	defw l2730_fin,2730		;9935   2730
	defb 083h	;9939   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;993b   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;993f   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9957
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;995e   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9962   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;996a   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9972   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;997a   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9980   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9984   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;998f   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9993   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;999c    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;99a1   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;99a5   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;99ae   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;99c3   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; "Ataca!", con el nombre del jugador
l3030:	defw l3030_fin,3030		;99c9   3030
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;99cd   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;99d6   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3030_fin:
;     ataca!

; El espadazo, con los dibujos de esta parte
l3035:	defw l3035_fin,3035		;99e9   3035
	defb 08ch,020h,00eh,008h,020h	;99ed   RESTORE 8200
	defb 000h
l3035_fin:
l3040:	defw l3040_fin,3040		;99f3   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;99f7   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9a05   READ V:
	defb 083h	;9a09   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;9a0b   3045
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9a0f   _SOUT(&H26)
	defb 000h
l3045_fin:
l3050:	defw l3050_fin,3050		;9a1a   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9a1e   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9a36
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9a3d   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a41   COPY(192,V*16)-(207,V*16+15),2 TO (80,56),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9a59
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9a6a   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9a6e   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9a86
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9a8d   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9a91   COPY(208,V*16)-(223,V*16+15),2 TO (64,72),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9aa9
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9aba   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9abe   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9ad6
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9add   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9ae1   COPY(224,V*16)-(239,V*16+15),2 TO (48,88),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9af9
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9b0a   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9b0e   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9b26
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9b30   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9b34   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9b4c
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9b53   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9b57   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9b6f
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9b76   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9b7a   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9b92
	defb 000h
l3140_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3150:	defw l3150_fin,3150		;9b9c   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9ba0   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9bb8
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9bbf   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9bc3   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9bcc   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9bd4   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9bdc   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9be2   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9be6   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9bf8   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9bfc   _SOUT(&H2E)
	defb 000h
l3425_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3430:	defw l3430_fin,3430		;9c07   3430
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h,019h	;9c0b   COPY(0,160)-(15,175),1 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9c23
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9c2e   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9c32   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c4a
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9c4f   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,027h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h	;9c53   COPY(16,160)-(39,183),1 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9c6b
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9c77   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9c7b   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9c93
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9c98   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9c9c   COPY(40,160)-(71,191),1 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9cb4
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9cbc   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9cc0   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9cd8
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;9cdd   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9ce1   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9cec   3520
	defb 08eh	;9cf0   RETURN
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;9cf2   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9cf6   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3590:	defw l3590_fin,3590		;9d07   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9d0b   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9d14   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!

; El Pitan MK-3 da un calambrazo, y la Spaceship lanza un trueno
l3595:	defw l3595_fin,3595		;9d27   3595
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0cbh,0dfh,0b0h,0c0h,0ddh,04dh,04bh,02dh,033h,022h,020h,0dah	;9d2b   IF MS$="ヒ゜ータンMK-3" THEN
	defb 020h,00eh,0f2h,012h	;9d3e    4850
	defb 000h
l3595_fin:
;     Pitan MK-3
l3596:	defw l3596_fin,3596		;9d43   3596
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0bdh,0cdh,0dfh,0bch,0afh,0cch,0dfh,022h,020h,0dah	;9d47   IF MS$="スヘ゜シッフ゜" THEN
	defb 020h,00eh,0b0h,00eh	;9d58    3760
	defb 000h
l3596_fin:
;     Space Ship

; Explosiones y rayos, con los dibujos de esta parte
l3600:	defw l3600_fin,3600		;9d5d   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9d61   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9d6d   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9d71   _SOUT(&H24)
	defb 000h
l3605_fin:
l3610:	defw l3610_fin,3610		;9d7c   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9d80   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9d98
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9da2   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9da6   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9db0   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9db4   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9dcc
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9ddd   3640
	defb 083h	;9de1   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9de3   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9de7   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9df1   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9df5   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9e0d
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9e14   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9e18   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9e30
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9e41   3680
	defb 083h	;9e45   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9e47   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9e4b   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9e56   3700
	defb 0d6h,028h,00fh,050h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9e5a   COPY(80,120)-(95,127),1 TO (XL,I*8+YL+16),0,TPSET
	defb 02ch,049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9e72
	defb 000h
l3700_fin:

; Le toca al enemigo: un rayo que baja
l3710:	defw l3710_fin,3710		;9e83   3710
	defb 083h	;9e87   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9e89   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9e8d   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9e9c   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9ea0   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9eb8
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9ece   3740
	defb 083h	;9ed2   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9ed4   3750
	defb 089h,020h,00eh,09ah,010h	;9ed8   GOTO 4250
	defb 000h
l3750_fin:

; El trueno, que baja torcido
l3760:	defw l3760_fin,3760		;9ede   3760
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0ddh,0c0h,0deh,0b0h	;9ee2   '●●●● サンタ゛ー
	defb 000h
l3760_fin:
l3761:	defw l3761_fin,3761		;9ef0   3761
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9ef4   _SOUT(&H24)
	defb 000h
l3761_fin:
l3765:	defw l3765_fin,3765		;9eff   3765
	defb 0d6h,028h,00fh,02ah,02ch,00fh,040h,029h,0f2h,028h,00fh,054h,02ch,00fh,087h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;9f03   COPY(42,64)-(84,135),0 TO (0,112),3
	defb 00fh,070h,029h,02ch,014h	;9f1b
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;9f21   3770
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;9f25   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9f2f   FOR I=0 TO 2
	defb 000h
l3770_fin:
l3771:	defw l3771_fin,3771		;9f39   3771
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;9f3d   COPY(160,64+I*16)-(191,79+I*16),2 TO (50,64),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,032h,02ch,00fh,040h,029h,02ch,011h,02ch,054h,0c2h	;9f55
	defb 000h
l3771_fin:
l3773:	defw l3773_fin,3773		;9f69   3773
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,029h,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02ah,02ch	;9f6d   COPY(0,112)-(41,127),3 TO (42,64),0
	defb 00fh,040h,029h,02ch,011h	;9f85
	defb 000h
l3773_fin:
l3774:	defw l3774_fin,3774		;9f8b   3774
	defb 083h,020h,049h,02ch,04bh,03ah	;9f8f   NEXT I,K:
	defb 058h,0efh,00fh,036h	;9f95   X=54
	defb 000h
l3774_fin:
l3780:	defw l3780_fin,3780		;9f9a   3780
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;9f9e   FOR I=0 TO 1
	defb 000h
l3780_fin:
l3781:	defw l3781_fin,3781		;9fa8   3781
	defb 0d6h,028h,00fh,080h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,058h,02ch	;9fac   COPY(128,64)-(143,79),2 TO (X,68+I*16),0,TPSET
	defb 00fh,044h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9fc4
	defb 000h
l3781_fin:
l3782:	defw l3782_fin,3782		;9fd2   3782
	defb 058h,0efh,058h,0f2h,013h,03ah	;9fd6   X=X-2:
	defb 083h	;9fdc   NEXT
	defb 000h
l3782_fin:
l3783:	defw l3783_fin,3783		;9fde   3783
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;9fe2   FOR I=0 TO 1
	defb 000h
l3783_fin:
l3784:	defw l3784_fin,3784		;9fec   3784
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9ff0   COPY(128,80+I*16)-(143,95+I*16),2 TO (X,100+I*16),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,058h,02ch,00fh,064h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a008
	defb 000h
l3784_fin:
l3785:	defw l3785_fin,3785		;a020   3785
	defb 058h,0efh,058h,0f2h,013h,03ah	;a024   X=X-2:
	defb 083h	;a02a   NEXT
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;a02c   3790
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,019h	;a030   FOR I=0 TO 8
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;a03a   3800
	defb 0d6h,028h,011h,02ch,00fh,070h,0f1h,049h,0f3h,019h,029h,0f2h,028h,00fh,029h,02ch,00fh,077h,0f1h,049h,0f3h,019h,029h,02ch	;a03e   COPY(0,112+I*8)-(41,119+I*8),3 TO (42,64+I*8),0
	defb 014h,020h,0d9h,020h,028h,00fh,02ah,02ch,00fh,040h,0f1h,049h,0f3h,019h,029h,02ch,011h	;a056
	defb 000h
l3800_fin:
l3810:	defw l3810_fin,3810		;a068   3810
	defb 083h	;a06c   NEXT
	defb 000h
l3810_fin:

; A contar el danio
l3860:	defw l3860_fin,3860		;a06e   3860
	defb 089h,020h,00eh,09ah,010h	;a072   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;a078   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;a07c   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;a08a   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;a08e   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a099   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a09d   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a0ad   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;a0bc   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a0c0   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a0d8
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a0ef   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a0f3   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a0fc   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a105   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a10b   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a10f   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a120    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a125   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a129   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a132    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a137   3940
	defb 083h	;a13b   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a13d   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a141   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a14c   A=USR(0)
	defb 000h
l3950_fin:

; Si el profesor trabaja en el escudo, cuenta la pelea
l3960:	defw l3960_fin,3960		;a153   3960
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0dah	;a157   IF H(29)>0 THEN
	defb 020h,048h,028h,00fh,01dh,029h,0efh,048h,028h,00fh,01dh,029h,0f1h,012h	;a162    H(29)=H(29)+1
	defb 000h
l3960_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3970:	defw l3970_fin,3970		;a171   3970
	defb 08eh	;a175   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a177   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a17b   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a191   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a195   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a1a6   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a1aa   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a1b7    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a1bc   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a1c0   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a1c9   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a1e1
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a1e3   4020
	defb 044h,0efh,011h,03ah	;a1e7   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a1eb   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a1f1   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a1f5   _SOUT(&H2E)
	defb 000h
l4030_fin:

; Aqui el danio puede quedarse en nada
l4035:	defw l4035_fin,4035		;a200   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a204   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a21c   IF D1<1 THEN
	defb 020h,044h,031h,0efh,011h	;a224    D1=0
	defb 000h
l4035_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4040:	defw l4040_fin,4040		;a22a   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a22e   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a246   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a24a   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a253    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a258   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a25e   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a262   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a279   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a27d   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a285    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a28b   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a28f   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a298   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a2b0
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a2b6   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a2ba   FOR I=1 TO 100:
	defb 083h	;a2c5   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a2c7   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a2cb   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a2d7   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a2db   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a2e6    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a2eb   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a2ef   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a305   4120
	defb 089h,020h,00eh,0cah,00dh	;a309   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a30f   4130
	defb 08dh,020h,00eh,01eh,00fh	;a313   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a319   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a31d   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a326   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4145:	defw l4145_fin,4145		;a338   4145
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;a33c   _SOUT(7,0)
	defb 000h
l4145_fin:
l4150:	defw l4150_fin,4150		;a347   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a34b   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a354   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a36c
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a372   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a376   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a387   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a396    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a3a3   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a3a7   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a3b0   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a3c3   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a3c7   FOR I=1 TO 100:
	defb 083h	;a3d2   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a3d4   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a3d8   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Una vez de cada veinte queda un Naoruze
l4190:	defw l4190_fin,4190		;a3ee   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a3f2   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a403   IF A>5 THEN
	defb 020h,00eh,050h,014h	;a40a    5200
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a40f   4200
	defb 042h,041h,0efh,011h,03ah	;a413   BA=0:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a418   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a421   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a439
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4210:	defw l4210_fin,4210		;a43c   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a440   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c5h,0b5h,0d9h,0beh,0deh,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh,093h	;a449   PRINT#1,"ナオルセ゛のようて゛すか゛ かいしゅうしますか?"
	defb 09ch,0efh,09dh,096h,03fh,022h	;a461
	defb 000h
l4210_fin:
;     Parece un Naoruze. Lo coges?
l4220:	defw l4220_fin,4220		;a468   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a46c   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a472   GOSUB 470
	defb 000h
l4220_fin:
l4225:	defw l4225_fin,4225		;a478   4225
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;a47c   _SOUT(&H22)
	defb 000h
l4225_fin:
l4230:	defw l4230_fin,4230		;a487   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a48b   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,050h,014h	;a499    5200
	defb 000h
l4230_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4240:	defw l4240_fin,4240		;a49e   4240
	defb 089h,020h,00eh,0a2h,012h	;a4a2   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a4a8   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a4ac   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a4c3   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a4c7   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a4d8   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a4dc   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a4e7    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a4ec   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a4f0   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a4f9   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a511   4290
	defb 089h,020h,00eh,008h,011h	;a515   GOTO 4360
	defb 000h
l4290_fin:

; En el espacio el danio que se recibe es la mitad
l4300:	defw l4300_fin,4300		;a51b   4300
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a51f   D2=INT((E(3)-H(10)*RND(1))/10)
	defb 0f4h,00fh,00ah,029h	;a537
	defb 000h
l4300_fin:

; Ruido del golpe
l4305:	defw l4305_fin,4305		;a53c   4305
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a540   _SOUT(&H2D)
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a54b   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a54f   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a558    D=1:
	defb 089h,020h,00eh,0eah,010h	;a55d   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a563   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a567   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a57f
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a583   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a58b    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a591   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a595   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a59e   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a5b6
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a5bc   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a5c0   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a5cc   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a5d7    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a5dc   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a5e0   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a5e9   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a5f9   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a5fd   FOR I=1 TO 100:
	defb 083h	;a608   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a60a   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a60e   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a624   4380
	defb 089h,020h,00eh,056h,009h	;a628   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a62e   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a632   '●●●● RANDAR USE OPTION
	defb 04eh	;a64a
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a64c   4400
	defb 08dh,020h,00eh,0d6h,001h	;a650   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;a656   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a65a   IF H(9) THEN
	defb 020h,00eh,076h,011h	;a662    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a667   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a66b   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a674   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a68a   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a68e   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a694    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a699   ELSE 4540
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;a6a0   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a6a4   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a6ad   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a6c2   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6c6   FOR I=1 TO 100:
	defb 083h	;a6d1   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a6d3   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a6d7   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a6e3   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a6ed    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a6f2   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a6f6   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a6ff   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a70e   4510
	defb 089h,020h,00eh,0a2h,012h	;a712   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a718   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a71c   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a732   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a73b   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a744   4530
	defb 089h,020h,00eh,09eh,011h	;a748   GOTO 4510
	defb 000h
l4530_fin:

; A la nave
l4540:	defw l4540_fin,4540		;a74e   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a752   FOR I=1 TO 100:
	defb 083h,03ah	;a75d   NEXT:
	defb 089h,020h,00eh,050h,014h	;a75f   GOTO 5200
	defb 000h
l4540_fin:
l4770:	defw l4770_fin,4770		;a765   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;a769   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a777   4780
	defb 041h,0efh,048h,028h,013h,029h	;a77b   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a782   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a786   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a790    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a795   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a799   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a7a5   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a7af    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a7b7   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a7bb   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a7c6   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a7d6   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a7dc   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a7e0   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a7e9   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a801
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a80d   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a811   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a819    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a81e   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a824   4840
	defb 089h,020h,00eh,0bch,011h	;a828   GOTO 4540
	defb 000h
l4840_fin:

; El calambrazo
l4850:	defw l4850_fin,4850		;a82e   4850
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0bch,0cbh,0deh,0bch,0cbh,0deh	;a832   '●●●● テキ シヒ゛シヒ゛
	defb 000h
l4850_fin:
l4851:	defw l4851_fin,4851		;a844   4851
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;a848   _SOUT(&H24)
	defb 000h
l4851_fin:
l4855:	defw l4855_fin,4855		;a853   4855
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,057h,02ch,00fh,08fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;a857   COPY(56,48)-(87,143),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;a86f
	defb 000h
l4855_fin:
l4860:	defw l4860_fin,4860		;a876   4860
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,014h,03ah	;a87a   FOR K=1 TO 3:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;a884   FOR I=0 TO 2
	defb 000h
l4860_fin:
l4865:	defw l4865_fin,4865		;a88e   4865
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a892   COPY(160,64+I*16)-(191,79+I*16),2 TO (56,48),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a8aa
	defb 000h
l4865_fin:
l4870:	defw l4870_fin,4870		;a8be   4870
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a8c2   COPY(112,80)-(143,95),1 TO (56,48),0:
	defb 02ch,00fh,030h,029h,02ch,011h,03ah	;a8da
	defb 083h,020h,049h,02ch,04bh	;a8e1   NEXT I,K
	defb 000h
l4870_fin:
l4871:	defw l4871_fin,4871		;a8e7   4871
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,0f1h,049h,0f3h,00fh	;a8eb   COPY(160,64+I*16)-(191,79+I*16),2 TO (56,48),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a903
	defb 000h
l4871_fin:
l4872:	defw l4872_fin,4872		;a917   4872
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h,03ah	;a91b   FOR I=0 TO 1:
	defb 0d6h,028h,00fh,080h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,00fh,08fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;a925   COPY(128+I*16,112)-(143+I*16,135),2 TO (64,48),0,TPSET
	defb 087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,030h,029h,02ch,011h,02ch,054h,0c2h	;a93d
	defb 000h
l4872_fin:
l4873:	defw l4873_fin,4873		;a951   4873
	defb 083h	;a955   NEXT
	defb 000h
l4873_fin:
l4874:	defw l4874_fin,4874		;a957   4874
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h	;a95b   COPY(112,80)-(143,95),1 TO (56,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;a973
	defb 000h
l4874_fin:
l4880:	defw l4880_fin,4880		;a97a   4880
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;a97e   FOR I=0 TO 3
	defb 000h
l4880_fin:
l4881:	defw l4881_fin,4881		;a988   4881
	defb 0d6h,028h,00fh,080h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,03eh	;a98c   COPY(128,64)-(143,79),2 TO (62,52+I*16),0,TPSET
	defb 02ch,00fh,034h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a9a4
	defb 000h
l4881_fin:
l4885:	defw l4885_fin,4885		;a9b3   4885
	defb 083h	;a9b7   NEXT
	defb 000h
l4885_fin:
l4890:	defw l4890_fin,4890		;a9b9   4890
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;a9bd   FOR I=0 TO 1
	defb 000h
l4890_fin:
l4895:	defw l4895_fin,4895		;a9c7   4895
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;a9cb   COPY(128,80+I*16)-(143,95+I*16),2 TO (62,100+I*16),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,03eh,02ch,00fh,064h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;a9e3
	defb 000h
l4895_fin:
l4900:	defw l4900_fin,4900		;a9fc   4900
	defb 083h	;aa00   NEXT
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;aa02   4910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;aa06   FOR I=0 TO 5
	defb 000h
l4910_fin:
l4920:	defw l4920_fin,4920		;aa10   4920
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;aa14   COPY(112,80+I*16)-(143,95+I*16),1 TO (56,48+I*16),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch,00fh,030h,0f1h,049h,0f3h,00fh,010h,029h,02ch,011h	;aa2c
	defb 000h
l4920_fin:
l4930:	defw l4930_fin,4930		;aa42   4930
	defb 083h	;aa46   NEXT
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;aa48   4940
	defb 089h,020h,00eh,0a6h,00eh	;aa4c   GOTO 3750
	defb 000h
l4940_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;aa52   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;aa56   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;aa6c   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;aa70   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;aa79   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;aa84   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;aa88   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;aa94   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;aaa1   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;aaa5   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;aab0   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;aab4   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;aac3   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;aad2   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;aad6   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;aaee
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;ab05   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;ab09   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;ab12   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;ab1b   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;ab21   5170
	defb 083h	;ab25   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;ab27   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;ab2b   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;ab36   FOR I=1 TO 2000:
	defb 083h	;ab42   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;ab44   5176
	defb 05fh,043h,04ch,052h,053h,044h	;ab48   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;ab4f   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;ab53   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; Los colores del mapa otra vez
l5200:	defw l5200_fin,5200		;ab60   5200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h,020h,032h	;ab64   '●●●● PALET SET 2
	defb 000h
l5200_fin:
l5210:	defw l5210_fin,5210		;ab78   5210
	defb 08ch,020h,00eh,040h,01fh	;ab7c   RESTORE 8000
	defb 000h
l5210_fin:
l5220:	defw l5220_fin,5220		;ab82   5220
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;ab86   FOR I=0 TO 31
	defb 000h
l5220_fin:
l5230:	defw l5230_fin,5230		;ab91   5230
	defb 087h,020h,041h,024h,03ah	;ab95   READ A$:
	defb 041h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,03ah	;ab9a   A=VAL("&H"+A$):
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,041h,03ah	;aba8   VPOKE &H7680+I,A:
	defb 083h	;abb2   NEXT
	defb 000h
l5230_fin:
l5240:	defw l5240_fin,5240		;abb4   5240
	defb 0bdh,0efh,08ch	;abb8   COLOR=RESTORE
	defb 000h
l5240_fin:

; Repone los colores y al menu
l5250:	defw l5250_fin,5250		;abbc   5250
	defb 089h,020h,00eh,05eh,001h	;abc0   GOTO 350
	defb 000h
l5250_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;abc6   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;abca   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5501:	defw l5501_fin,5501		;abe0   5501
	defb 08dh,020h,00eh,06ch,020h	;abe4   GOSUB 8300
	defb 000h
l5501_fin:
l5505:	defw l5505_fin,5505		;abea   5505
	defb 08bh,020h,04dh,034h,0efh,012h,020h,0dah	;abee   IF M4=1 THEN
	defb 020h,04dh,034h,0efh,015h	;abf6    M4=4
	defb 000h
l5505_fin:
l5506:	defw l5506_fin,5506		;abfc   5506
	defb 08bh,020h,04dh,034h,0efh,013h,020h,0dah	;ac00   IF M4=2 THEN
	defb 020h,058h,059h,0efh,00ch,0b3h,0d7h	;ac08    XY=&HD7B3
	defb 000h
l5506_fin:
l5510:	defw l5510_fin,5510		;ac10   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ac14   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;ac2c
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;ac2e   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;ac32   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ac3a   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ac3e   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ac56
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ac6f   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ac73   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ac8b
	defb 00fh,011h,029h	;aca3
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;aca7   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;acab   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;acc3
	defb 00fh,019h,029h	;acdb
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;acdf   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;ace3   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;acfb
	defb 00fh,021h,029h	;ad13
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;ad17   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h,03bh,058h,059h	;ad1b   PRINT#2,T1;T2;M4;XY
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;ad2b   5580
	defb 0b4h,020h,023h,013h	;ad2f   CLOSE #2
	defb 000h
l5580_fin:
l5585:	defw l5585_fin,5585		;ad34   5585
	defb 08bh,020h,04dh,034h,0efh,015h,020h,0dah	;ad38   IF M4=4 THEN
	defb 020h,04dh,034h,0efh,012h	;ad40    M4=1
	defb 000h
l5585_fin:
l5590:	defw l5590_fin,5590		;ad46   5590
	defb 089h,020h,00eh,044h,016h	;ad4a   GOTO 5700
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ad50   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;ad54   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;ad6a   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;ad6e   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;ad87   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;ad8b   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;ad93   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;ad97   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;adaf
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;adc8   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;adcc   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;ade4
	defb 00fh,011h,029h	;adfc
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;ae00   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;ae04   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;ae1c
	defb 00fh,019h,029h	;ae34
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ae38   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ae3c   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;ae54
	defb 00fh,021h,029h	;ae6c
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;ae70   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;ae74   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;ae81   5680
	defb 0b4h,020h,023h,013h	;ae85   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;ae8a   5690
	defb 08eh	;ae8e   RETURN
	defb 000h
l5690_fin:

; Baja al planeta
l5700:	defw l5700_fin,5700		;ae90   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0bch,0c6h,020h,0b5h,0d8h,0d9h	;ae94   '●●●● ホシニ オリル
	defb 000h
l5700_fin:
l5710:	defw l5710_fin,5710		;aea4   5710
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,058h,016h,02ch,00eh,062h,016h,02ch,00eh,06ch,016h	;aea8   ON M4 GOTO 5720,5730,5740
	defb 000h
l5710_fin:
l5720:	defw l5720_fin,5720		;aebb   5720
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;aebf   RUN "SPACE1.BAS"
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;aece   5730
	defb 08ah,020h,022h,04dh,049h,04bh,02dh,043h,02eh,042h,041h,053h,022h	;aed2   RUN "MIK-C.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;aee0   5740
	defb 08ah,020h,022h,04ah,049h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;aee4   RUN "JIN-T.BAS"
	defb 000h
l5740_fin:

; La nave a la deriva: hay alguien vivo dentro
l5800:	defw l5800_fin,5800		;aef2   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b3h,0c5h,0ddh,0beh,0ddh,020h,041h,04eh,044h,020h,0d0h,0d8h,0ddh	;aef6   '●●●● ソウナンセン AND ミリン
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;af0d   5810
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,020h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;af11   COPY(176,32)-(207,63),3 TO (40,40),3
	defb 02ch,00fh,028h,029h,02ch,014h	;af29
	defb 000h
l5810_fin:
l5815:	defw l5815_fin,5815		;af30   5815
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;af34   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;af4c
	defb 000h
l5815_fin:
l5820:	defw l5820_fin,5820		;af51   5820
	defb 042h,024h,0efh,022h,09fh,093h,0e5h,0fdh,09eh,0fdh,086h,020h,0eah,08fh,099h,0fdh,09ch,0efh,09ch,0e0h,0a1h,052h,0a5h,0a5h	;af55   B$="そうなんせんを はっけんしました。R・・・せんないから せいたいはんのうをキャッチ!Rきゅうしつのために せんないにはいります。E"
	defb 0a5h,09eh,0fdh,0e5h,092h,096h,0f7h,020h,09eh,092h,0e0h,092h,0eah,0fdh,0e9h,093h,086h,0b7h,0ach,0afh,0c1h,021h,052h,097h	;af6d
	defb 08dh,093h,09ch,0e2h,0e9h,0e0h,0f2h,0e6h,020h,09eh,0fdh,0e5h,092h,0e6h,0eah,092h,0f8h,0efh,09dh,0a1h,045h,022h	;af85
	defb 000h
l5820_fin:
;     Has encontrado una nave naufragada. / ...Hay seniales de vida dentro! / Entras a rescatarlos.
l5830:	defw l5830_fin,5830		;af9c   5830
	defb 051h,0efh,012h,03ah	;afa0   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;afa4   X=16:
	defb 059h,0efh,00fh,0a9h	;afa9   Y=169
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;afae   5840
	defb 08dh,020h,00eh,04ch,018h	;afb2   GOSUB 6220
	defb 000h
l5840_fin:
l5850:	defw l5850_fin,5850		;afb8   5850
	defb 08dh,020h,00eh,074h,004h	;afbc   GOSUB 1140
	defb 000h
l5850_fin:

; Lo sube a bordo
l5860:	defw l5860_fin,5860		;afc2   5860
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;afc6   FOR I=1 TO 500:
	defb 083h	;afd2   NEXT
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;afd4   5870
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;afd8   LINE(16,161)-(239,192),0,BF
	defb 000h
l5870_fin:
l5900:	defw l5900_fin,5900		;afee   5900
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;aff2   FOR I=0 TO 31
	defb 000h
l5900_fin:
l5910:	defw l5910_fin,5910		;affd   5910
	defb 0d6h,028h,00fh,0d0h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;b001   COPY(208,I*2)-(255,I*2+1),3 TO (48,48+I*2),0
	defb 020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;b019
	defb 000h
l5910_fin:
l5920:	defw l5920_fin,5920		;b028   5920
	defb 083h	;b02c   NEXT
	defb 000h
l5920_fin:

; Es el profesor Mirin: pide que le lleves a Otto
l5940:	defw l5940_fin,5940		;b02e   5940
	defb 042h,024h,0efh,022h,095h,095h,08fh,0a4h,0fch,09ch,0eah,020h,0e0h,09dh,096h,08fh,0e0h,0e9h,096h,0a5h,0a5h,0a5h,052h,09dh	;b032   B$="おおっ、わしは たすかったのか・・・Rすまんか゛、ついて゛にオットせいまて゛Rつれていって くれんか。E"
	defb 0efh,0fdh,096h,0deh,0a4h,0e2h,092h,0e3h,0deh,0e6h,0b5h,0afh,0c4h,09eh,092h,0efh,0e3h,0deh,052h,0e2h,0fah,0e3h,092h,08fh	;b04a
	defb 0e3h,020h,098h,0fah,0fdh,096h,0a1h,045h,022h	;b062
	defb 000h
l5940_fin:
;     Oh, estoy a salvo...? / Perdona, ya que estas, / me llevas hasta Otto?
l5950:	defw l5950_fin,5950		;b06c   5950
	defb 08dh,020h,00eh,038h,018h	;b070   GOSUB 6200
	defb 000h
l5950_fin:
l5960:	defw l5960_fin,5960		;b076   5960
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;b07a   FOR I=1 TO 500:
	defb 083h	;b086   NEXT
	defb 000h
l5960_fin:
l5970:	defw l5970_fin,5970		;b088   5970
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b08c   LINE(16,161)-(239,192),0,BF
	defb 000h
l5970_fin:
l5980:	defw l5980_fin,5980		;b0a2   5980
	defb 082h,020h,049h,0efh,00fh,01fh,020h,0d9h,020h,011h,020h,0dch,0f2h,012h	;b0a6   FOR I=31 TO 0 STEP-1
	defb 000h
l5980_fin:
l5990:	defw l5990_fin,5990		;b0b5   5990
	defb 0d6h,028h,00fh,020h,02ch,00fh,018h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,04fh,02ch,00fh,018h,0f1h,049h,0f3h,013h,0f1h	;b0b9   COPY(32,24+I*2)-(79,24+I*2+1),3 TO (48,48+I*2),0
	defb 012h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;b0d1
	defb 000h
l5990_fin:
l6000:	defw l6000_fin,6000		;b0e6   6000
	defb 083h	;b0ea   NEXT
	defb 000h
l6000_fin:
l6010:	defw l6010_fin,6010		;b0ec   6010
	defb 048h,028h,00fh,01ch,029h,0efh,012h,03ah	;b0f0   H(28)=1:
	defb 041h,0efh,0ddh,028h,011h,029h	;b0f8   A=USR(0)
	defb 000h
l6010_fin:

; En el barco pirata Valkyrie arregla todo el danio gratis
l6020:	defw l6020_fin,6020		;b0ff   6020
	defb 089h,020h,00eh,05eh,001h	;b103   GOTO 350
	defb 000h
l6020_fin:

; Dice una frase
l6200:	defw l6200_fin,6200		;b109   6200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;b10d   '●●●● メッセーシ゛ フ゜ット
	defb 000h
l6200_fin:
l6210:	defw l6210_fin,6210		;b121   6210
	defb 051h,0efh,012h,03ah	;b125   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;b129   X=16:
	defb 059h,0efh,00fh,0a1h	;b12e   Y=161
	defb 000h
l6210_fin:
l6220:	defw l6220_fin,6220		;b133   6220
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;b137   A$=MID$(B$,Q,1)
	defb 000h
l6220_fin:
l6230:	defw l6230_fin,6230		;b145   6230
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;b149   IF A$="E" THEN
	defb 020h,08eh	;b153    RETURN
	defb 000h
l6230_fin:
l6240:	defw l6240_fin,6240		;b156   6240
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;b15a   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;b164    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;b16b   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;b170   Y=Y+8:
	defb 089h,020h,00eh,04ch,018h	;b176   GOTO 6220
	defb 000h
l6240_fin:
l6245:	defw l6245_fin,6245		;b17c   6245
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;b180   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;b18a    FOR I=1 TO 100:
	defb 083h	;b196   NEXT
	defb 000h
l6245_fin:
l6250:	defw l6250_fin,6250		;b198   6250
	defb 0c2h,028h,058h,02ch,059h,029h,03ah	;b19c   PSET(X,Y):
	defb 091h,023h,012h,02ch,041h,024h	;b1a3   PRINT#1,A$
	defb 000h
l6250_fin:
l6260:	defw l6260_fin,6260		;b1aa   6260
	defb 051h,0efh,051h,0f1h,012h,03ah	;b1ae   Q=Q+1:
	defb 058h,0efh,058h,0f1h,019h,03ah	;b1b4   X=X+8:
	defb 089h,020h,00eh,04ch,018h	;b1ba   GOTO 6220
	defb 000h
l6260_fin:

; Colores y sprites
l8000:	defw l8000_fin,8000		;b1c0   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,041h,043h,045h,031h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h	;b1c4   '●●●● SPACE1 PALET DATA
	defb 041h	;b1dc
	defb 000h
l8000_fin:

; Colores y nombres. En la lista estan tambien los planetas de la tercera parte
l8010:	defw l8010_fin,8010		;b1de   8010
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,030h,032h,02ch,030h,02ch,020h,031h,030h,02ch,031h,02ch,020h,032h,030h,02ch,032h	;b1e2   DATA 00,0, 02,0, 10,1, 20,2, 60,3, 77,7, 30,0, 70,6
	defb 02ch,020h,036h,030h,02ch,033h,02ch,020h,037h,037h,02ch,037h,02ch,020h,033h,030h,02ch,030h,02ch,020h,037h,030h,02ch,036h	;b1fa
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b213   8020
	defb 084h,020h,030h,030h,02ch,034h,02ch,020h,031h,030h,02ch,030h,02ch,020h,032h,037h,02ch,036h,02ch,020h,030h,037h,02ch,033h	;b217   DATA 00,4, 10,0, 27,6, 07,3, 05,0, 22,2, 44,4, 00,0
	defb 02ch,020h,030h,035h,02ch,030h,02ch,020h,032h,032h,02ch,032h,02ch,020h,034h,034h,02ch,034h,02ch,020h,030h,030h,02ch,030h	;b22f
	defb 000h
l8020_fin:
l8030:	defw l8030_fin,8030		;b248   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b24c   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b260   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b264   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8040_fin:
l8050:	defw l8050_fin,8050		;b27d   8050
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;b281   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;b299   8060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;b29d   '●●●● STAR NAME
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b2af   8070
	defb 084h,020h,0cdh,0bfh,02ch,0d0h,0b6h,0ddh,09eh,092h,02ch,0bch,0deh,0ddh,09eh,092h,02ch,0b3h,0d9h,09eh,092h,02ch,0c5h,0ddh	;b2b3   DATA ヘソ,ミカンせい,シ゛ンせい,ウルせい,ナントカせい,アンコクせい
	defb 0c4h,0b6h,09eh,092h,02ch,0b1h,0ddh,0bah,0b8h,09eh,092h	;b2cb
	defb 000h
l8070_fin:
;     Ombligo
;     Mikan ("Mandarina")
;     Jin
;     Uru
;     Nantoka ("No se que")
;     Ankoku ("Oscuridad")

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8080:	defw l8080_fin,8080		;b2d7   8080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b2db   '●●●● M.S DATA
	defb 000h
l8080_fin:

; ヒータンMK-3: 250 puntos, ataque 650, defensa 780, falla el 10 %
l8100:	defw l8100_fin,8100		;b2ec   8100
	defb 084h,020h,030h,02ch,032h,035h,030h,02ch,036h,035h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,030h,02ch,037h,038h,030h	;b2f0   DATA 0,250,650,0,0,0,50,780,20,-40,0,1,1,10,       64,48,8
	defb 02ch,032h,030h,02ch,02dh,034h,030h,02ch,030h,02ch,031h,02ch,031h,02ch,031h,030h,02ch,020h,020h,020h,020h,020h,020h,020h	;b308
	defb 036h,034h,02ch,034h,038h,02ch,038h	;b320
	defb 000h
l8100_fin:

; フルーフライ: 200 puntos, ataque 530, defensa 620, falla el 40 %
l8110:	defw l8110_fin,8110		;b328   8110
	defb 084h,020h,030h,02ch,032h,030h,030h,02ch,035h,033h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,036h,032h,030h	;b32c   DATA 0,200,530,0,0,0,40,620,-20,80,1,0,0,40,       64,80,4
	defb 02ch,02dh,032h,030h,02ch,038h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,020h	;b344
	defb 036h,034h,02ch,038h,030h,02ch,034h	;b35c
	defb 000h
l8110_fin:

; スヘシッフ: 160 puntos, ataque 420, defensa 700, falla el 40 %
l8120:	defw l8120_fin,8120		;b364   8120
	defb 084h,020h,030h,02ch,031h,036h,030h,02ch,034h,032h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,037h,030h,030h	;b368   DATA 0,160,420,0,0,0,10,700,-40,50,0,0,5,40,       64,64,6
	defb 02ch,02dh,034h,030h,02ch,035h,030h,02ch,030h,02ch,030h,02ch,035h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,020h	;b380
	defb 036h,034h,02ch,036h,034h,02ch,036h	;b398
	defb 000h
l8120_fin:

; Los tres enemigos
l8130:	defw l8130_fin,8130		;b3a0   8130
	defb 084h,020h,0cbh,0dfh,0b0h,0c0h,0ddh,04dh,04bh,02dh,033h,02ch,0cch,0deh,0d9h,0b0h,0cch,0d7h,0b2h,02ch,0bdh,0cdh,0dfh,0bch	;b3a4   DATA ヒ゜ータンMK-3,フ゛ルーフライ,スヘ゜シッフ゜
	defb 0afh,0cch,0dfh	;b3bc
	defb 000h
l8130_fin:
;     Pitan MK-3
;     Blue Fly
;     Space Ship

; Que dibujo tiene cada espada
l8200:	defw l8200_fin,8200		;b3c0   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b3c4   '●●●● ソート゛ ノ カタチ
	defb 000h
l8200_fin:
l8210:	defw l8210_fin,8210		;b3d7   8210
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b3db   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b3f3
	defb 000h
l8210_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b3fd   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b401   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b413   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b417   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b427   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b42b   FOR I=1 TO 600:
	defb 083h	;b437   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b439   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b43d   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b444   8340
	defb 08eh	;b448   RETURN
	defb 000h
l8340_fin:

; Los colores de los enemigos
l8400:	defw l8400_fin,8400		;b44a   8400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,050h,041h,04ch,045h,054h	;b44e   '●●●● ENEMY PALET
	defb 000h
l8400_fin:
l8410:	defw l8410_fin,8410		;b462   8410
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,036h,037h,02ch,034h,02ch,020h,033h,033h,02ch,036h,02ch,020h,031h,036h,02ch,032h	;b466   DATA 00,0, 67,4, 33,6, 16,2, 54,2, 77,7, 50,0, 70,6
	defb 02ch,020h,035h,034h,02ch,032h,02ch,020h,037h,037h,02ch,037h,02ch,020h,035h,030h,02ch,030h,02ch,020h,037h,030h,02ch,036h	;b47e
	defb 000h
l8410_fin:
l8420:	defw l8420_fin,8420		;b497   8420
	defb 084h,020h,033h,031h,02ch,030h,02ch,020h,036h,032h,02ch,030h,02ch,020h,032h,037h,02ch,036h,02ch,020h,030h,037h,02ch,033h	;b49b   DATA 31,0, 62,0, 27,6, 07,3, 05,0, 22,2, 44,4, 00,0
	defb 02ch,020h,030h,035h,02ch,030h,02ch,020h,032h,032h,02ch,032h,02ch,020h,034h,034h,02ch,034h,02ch,020h,030h,030h,02ch,030h	;b4b3
	defb 000h
l8420_fin:

; No hay mas lineas
	defw 00000h		;b4cc
