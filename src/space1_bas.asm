; RANDAR II - MSX2 (COMPILE, 1989) - SPACE1.BAS: el espacio, primer universo, 538 lineas
; Es el fichero SPACE1.BAS. El mismo programa, solo en texto: src/space1.bas. Generado por tools/programa.py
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
;   M$    el nombre del destino
;   M()   anios luz de cada camino; M(9), los que quedan
;   M1    que camino se sigue
;   M2    el destino
;   M3    el destino que habia antes de cambiar de rumbo
;   M4    el planeta en el que se esta
;   MS$   el nombre del enemigo
;   NA$   el nombre del jugador
;   O()   por cada rango, 70, 50, 20 y 0; no la lee nadie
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
;   Y     donde se pinta: fila; o la opcion elegida
;   Y()   donde esta cada planeta en el mapa: fila
;   YL    donde esta el enemigo: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El espacio de casa
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ SPACE1.BAS ]
	defb 05bh,020h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8052   30
	defb 03ah,08fh,0e6h	;8056   '
	defb 000h
l30_fin:

; El mapa de estrellas, los enemigos, los planetas y los disparos
l40:	defw l40_fin,40		;805a   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;805e   SETPAGE,3:
	defb 09fh,03ah	;8066   CLS:
	defb 0cfh,020h,022h,041h,04dh,041h,050h,030h,02eh,043h,04fh,04dh,022h,02ch,053h	;8068   BLOAD "AMAP0.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;8078   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;807c   _BIRON(3,0,1,0)
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;808c   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8090   SETPAGE,3:
	defb 09fh,03ah	;8098   CLS:
	defb 0cfh,020h,022h,045h,02dh,030h,02eh,043h,04fh,04dh,022h,02ch,053h	;809a   BLOAD "E-0.COM",S
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;80a8   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80ac   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;80bc   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80c0   SETPAGE,3:
	defb 09fh,03ah	;80c8   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,031h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,046h	;80ca   BLOAD "STAR1.COM",S,&H4600
	defb 000h
l60_fin:
l65:	defw l65_fin,65		;80de   65
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,046h,02ch,014h,02ch,011h,029h	;80e2   _BIRON(3,&H4600,3,0)
	defb 000h
l65_fin:
l66:	defw l66_fin,66		;80f4   66
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,070h,029h,02ch,012h	;80f8   COPY "WAPON.BG" TO (0,112),1
	defb 000h
l66_fin:

; Lee la partida, y el canal de las letras
l70:	defw l70_fin,70		;8110   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8114   SETPAGE,0
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;811c   80
	defb 0cdh,0b7h,0efh,013h,03ah	;8120   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;8125   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8133   90
	defb 08dh,020h,00eh,0e0h,015h	;8137   GOSUB 5600
	defb 000h
l90_fin:

; Con el colgante, el barco pirata sale en el mapa
l95:	defw l95_fin,95		;813d   95
	defb 08bh,020h,048h,028h,00fh,014h,029h,0efh,012h,020h,0dah	;8141   IF H(20)=1 THEN
	defb 020h,0d6h,028h,00fh,0d8h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,00fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,00ch	;814c    COPY(216,0)-(231,15),1 TO (12,14),1
	defb 02ch,00fh,00eh,029h,02ch,012h	;8164
	defb 000h
l95_fin:

; Lee la partida, y el canal de las letras
l100:	defw l100_fin,100		;816b   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;816f   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; La rutina que borra la ventana
l110:	defw l110_fin,110		;817d   110
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8181   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;8188   A=USR(0)
	defb 000h
l110_fin:

; Los anios luz de cada ruta: 20, 16, 10, 12 y 10
l120:	defw l120_fin,120		;818f   120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,041h,054h,041h	;8193   '●●●● DATA
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;81a0   130
	defb 04dh,028h,012h,029h,0efh,00fh,014h,03ah	;81a4   M(1)=20:
	defb 04dh,028h,013h,029h,0efh,00fh,010h,03ah	;81ac   M(2)=16:
	defb 04dh,028h,014h,029h,0efh,00fh,00ah	;81b4   M(3)=10
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;81bc   140
	defb 04dh,028h,015h,029h,0efh,00fh,00ch,03ah	;81c0   M(4)=12:
	defb 04dh,028h,016h,029h,0efh,00fh,00ah,03ah	;81c8   M(5)=10:
	defb 04dh,031h,0efh,04dh,034h,03ah	;81d0   M1=M4:
	defb 04dh,032h,0efh,04dh,034h,03ah	;81d6   M2=M4:
	defb 04dh,033h,0efh,04dh,034h	;81dc   M3=M4
	defb 000h
l140_fin:

; Lo que falla al disparar y al usar la espada segun el rango: del 30 % al 0 %
l150:	defw l150_fin,150		;81e2   150
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;81e6   M(9)=0:
	defb 052h,028h,012h,029h,0efh,00fh,01eh,03ah	;81ed   R(1)=30:
	defb 052h,028h,013h,029h,0efh,00fh,014h,03ah	;81f5   R(2)=20:
	defb 052h,028h,014h,029h,0efh,00fh,00ah,03ah	;81fd   R(3)=10:
	defb 052h,028h,015h,029h,0efh,011h	;8205   R(4)=0
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;820c   160
	defb 04fh,028h,012h,029h,0efh,00fh,046h,03ah	;8210   O(1)=70:
	defb 04fh,028h,013h,029h,0efh,00fh,032h,03ah	;8218   O(2)=50:
	defb 04fh,028h,014h,029h,0efh,00fh,014h,03ah	;8220   O(3)=20:
	defb 04fh,028h,015h,029h,0efh,011h	;8228   O(4)=0
	defb 000h
l160_fin:

; Las dos rutinas en codigo maquina, y el azar
l170:	defw l170_fin,170		;822f   170
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;8233   A=RND(-TIME)
	defb 000h
l170_fin:

; Como se llama donde se esta
l180:	defw l180_fin,180		;823c   180
	defb 08ch,020h,00eh,07ch,01fh	;8240   RESTORE 8060
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8246   190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,04dh,034h,03ah	;824a   FOR I=1 TO M4:
	defb 087h,020h,04dh,024h,03ah	;8255   READ M$:
	defb 083h	;825a   NEXT
	defb 000h
l190_fin:

; Los colores
l200:	defw l200_fin,200		;825c   200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8260   '●●●● PALET SET
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8272   210
	defb 08ch,020h,00eh,040h,01fh	;8276   RESTORE 8000
	defb 000h
l210_fin:

; Colores y sprites
l220:	defw l220_fin,220		;827c   220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;8280   FOR I=1 TO 15
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;828b   230
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;828f   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;8297   COLOR=(I,A,B,C):
	defb 083h	;82a3   NEXT
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;82a5   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;82a9   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;82bc   250
	defb 08ch,020h,00eh,05eh,01fh	;82c0   RESTORE 8030
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;82c6   260
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;82ca   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;82d4   B$=""
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;82da   270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;82de   FOR I=1 TO 8
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;82e8   280
	defb 087h,020h,041h,024h,03ah	;82ec   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;82f1   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8307   290
	defb 083h,03ah	;830b   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;830d   SPRITE$(J)=B$
	defb 000h
l290_fin:

; Siguiente sprite
l300:	defw l300_fin,300		;8316   300
	defb 083h	;831a   NEXT
	defb 000h
l300_fin:

; La musica, y a elegir destino
l305:	defw l305_fin,305		;831c   305
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;8320   _SOUT(6)
	defb 000h
l305_fin:
l310:	defw l310_fin,310		;8329   310
	defb 089h,020h,00eh,0f6h,004h	;832d   GOTO 1270
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;8333   320   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8337   '
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;833b   330
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;833f   FOR I=1 TO 100:
	defb 083h	;834a   NEXT
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;834c   340
	defb 089h,020h,00eh,0f2h,003h	;8350   GOTO 1010
	defb 000h
l340_fin:

; El menu de la nave
l350:	defw l350_fin,350		;8356   350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,04fh,050h,045h,04eh	;835a   '●●●● COMMAND OPEN
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;836f   360
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8373   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;838b
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;8392   370
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,027h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;8396   COPY(112,0)-(175,39),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;83ae
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;83b4   380
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;83b8   LINE(16,161)-(239,192),0,BF
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;83ce   390
	defb 059h,0efh,012h,03ah	;83d2   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h,03ah	;83d6   PUTSPRITE 0,(74,(Y-1)*8+18),7:
	defb 042h,041h,0efh,011h	;83ed   BA=0
	defb 000h
l390_fin:
l420:	defw l420_fin,420		;83f2   420
	defb 08dh,020h,00eh,02ah,008h	;83f6   GOSUB 2090
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;83fc   430
	defb 08dh,020h,00eh,0eeh,007h	;8400   GOSUB 2030
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8406   440
	defb 095h,020h,054h,033h,020h,089h,020h,00eh,06ch,002h,02ch,00eh,0cch,001h	;840a   ON T3 GOTO 620,460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8419   450
	defb 089h,020h,00eh,0a4h,001h	;841d   GOTO 420
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8423   460
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;8427   IF M(9)=0 THEN
	defb 020h,08dh,020h,00eh,0d6h,001h,03ah	;8431    GOSUB 470:
	defb 089h,020h,00eh,04ah,001h,020h	;8438   GOTO 330 
	defb 03ah,0a1h,020h,00eh,0a4h,001h	;843e   ELSE 420
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8445   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8449   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;845b   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;845f   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;846b   490
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;846f   COPY(176,48)-(239,155),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8487
	defb 000h
l490_fin:

; Cierra el menu
l500:	defw l500_fin,500		;848e   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8492   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;84a8   510
	defb 08eh	;84ac   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;84ae   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;84b2   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;84c4   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;84c8   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;84e0
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;84e7   540
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,017h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch,02ch	;84eb   COPY(176,0)-(215,23),1 TO (76,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;8503
	defb 059h,0efh,012h	;8509   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;850d   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8511   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8528   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;852c   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;853d   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8541   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;854f    Y=1:
	defb 089h,020h,00eh,026h,002h	;8554   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;855a   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;855e   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;856c    Y=2:
	defb 089h,020h,00eh,026h,002h	;8571   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8577   590
	defb 08dh,020h,00eh,0eeh,007h	;857b   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8581   600
	defb 08bh,020h,054h,033h,020h,0dah	;8585   IF T3 THEN
	defb 020h,08eh	;858b    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;858e   610
	defb 089h,020h,00eh,030h,002h	;8592   GOTO 560
	defb 000h
l610_fin:

; A lo elegido
l620:	defw l620_fin,620		;8598   620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,050h,04ch,041h,059h	;859c   '●●●● COM PLAY
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;85ad   630
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;85b1   PUTSPRITE 0,(0,215)
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;85bd   640
	defb 08dh,020h,00eh,0d6h,001h	;85c1   GOSUB 470
	defb 000h
l640_fin:

; Warp, rumbo, mapa y objeto
l650:	defw l650_fin,650		;85c7   650
	defb 095h,020h,059h,020h,089h,020h,00eh,084h,003h,02ch,00eh,0f6h,004h,02ch,00eh,09eh,002h,02ch,00eh,026h,011h	;85cb   ON Y GOTO 900,1270,670,4390
	defb 000h
l650_fin:

; A lo elegido
l660:	defw l660_fin,660		;85e1   660
	defb 089h,020h,00eh,094h,002h	;85e5   GOTO 660
	defb 000h
l660_fin:

; El mapa: donde se esta, o cuanto falta
l670:	defw l670_fin,670		;85eb   670
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,04dh,041h,050h	;85ef   '●●●● PUT MAP
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;85ff   680
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8603   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;861b
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8620   690
	defb 043h,0efh,016h,03ah	;8624   C=5:
	defb 08dh,020h,00eh,034h,003h	;8628   GOSUB 820
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;862e   700
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8632   PSET(16,161):
	defb 08bh,020h,04dh,028h,01ah,029h,0eeh,011h,020h,0dah	;863b   IF M(9)>0 THEN
	defb 020h,00eh,0d0h,002h	;8645    720
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;864a   710
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,020h,022h,0f1h,04dh,024h,0f1h,022h,020h,09ch,0deh,08eh,093h,098h,093h	;864e   PRINT#1,NA$+"は "+M$+" し゛ょうくうに います":
	defb 0e6h,020h,092h,0efh,09dh,022h,03ah	;8666
	defb 089h,020h,00eh,0dah,002h	;866d   GOTO 730
	defb 000h
l710_fin:
;     :
;     : estas encima
l720:	defw l720_fin,720		;8673   720
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;8677   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;868f
	defb 000h
l720_fin:
;     Hasta
;     quedan anios luz
l730:	defw l730_fin,730		;86a4   730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;86a8   FOR I=1 TO 100:
	defb 083h	;86b3   NEXT
	defb 000h
l730_fin:

; Espera un boton
l740:	defw l740_fin,740		;86b5   740
	defb 08dh,020h,00eh,0eeh,007h	;86b9   GOSUB 2030
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;86bf   750
	defb 08bh,020h,054h,033h,020h,0dah	;86c3   IF T3 THEN
	defb 020h,00eh,002h,003h	;86c9    770
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;86ce   760
	defb 089h,020h,00eh,0e4h,002h	;86d2   GOTO 740
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;86d8   770
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;86dc   PUTSPRITE 0,(0,215)
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;86e8   780
	defb 041h,0efh,0ddh,028h,011h,029h	;86ec   A=USR(0)
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;86f3   790
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h	;86f7   LINE(16,161)-(239,191),0,BF
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;870d   800
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8711   IF INKEY$<>"" THEN
	defb 020h,00eh,020h,003h	;871a    800
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;871f   810
	defb 089h,020h,00eh,05eh,001h	;8723   GOTO 350
	defb 000h
l810_fin:

; Dibuja la ruta
l820:	defw l820_fin,820		;8729   820
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,041h,050h,020h,04ch,049h,04eh,045h	;872d   '●●●● MAP LINE
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;873e   830
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0dah	;8742   IF M(9)=0 THEN
	defb 020h,08eh	;874c    RETURN
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;874f   840
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,052h,003h,02ch,00eh,05ch,003h,02ch,00eh,066h,003h,02ch,00eh,070h,003h,02ch,00eh	;8753   ON M1 GOTO 850,860,870,880,890
	defb 07ah,003h	;876b
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;876e   850
	defb 0afh,028h,00fh,04fh,02ch,00fh,03dh,029h,0f2h,028h,00fh,063h,02ch,00fh,077h,029h,02ch,043h,03ah	;8772   LINE(79,61)-(99,119),C:
	defb 08eh	;8785   RETURN
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8787   860
	defb 0afh,028h,00fh,037h,02ch,00fh,075h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07ch,029h,02ch,043h,03ah	;878b   LINE(55,117)-(95,124),C:
	defb 08eh	;879e   RETURN
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;87a0   870
	defb 0afh,028h,00fh,049h,02ch,00fh,03dh,029h,0f2h,028h,00fh,033h,02ch,00fh,06dh,029h,02ch,043h,03ah	;87a4   LINE(73,61)-(51,109),C:
	defb 08eh	;87b7   RETURN
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;87b9   880
	defb 0afh,028h,00fh,051h,02ch,00fh,035h,029h,0f2h,028h,00fh,06eh,02ch,00fh,028h,029h,02ch,043h,03ah	;87bd   LINE(81,53)-(110,40),C:
	defb 08eh	;87d0   RETURN
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;87d2   890
	defb 0afh,028h,00fh,02eh,02ch,00fh,030h,029h,0f2h,028h,00fh,046h,02ch,00fh,036h,029h,02ch,043h,03ah	;87d6   LINE(46,48)-(70,54),C:
	defb 08eh	;87e9   RETURN
	defb 000h
l890_fin:

; Warp: avanza tantos anios luz como de el motor. Una vez de cada cinco sale un enemigo
l900:	defw l900_fin,900		;87eb   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,057h,041h,052h,050h	;87ef   '●●●● WARP
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;87fc   910
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,0eeh,011h,020h,0dah	;8800   IF M(9)<>0 THEN
	defb 020h,00eh,098h,003h	;880b    920
	defb 000h
l910_fin:
l915:	defw l915_fin,915		;8810   915
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8814   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0dch,0b0h,0cch,0dfh,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h,022h,03ah	;881d   PRINT#1,"ワーフ゜て゛きません。":
	defb 089h,020h,00eh,0bch,011h	;882f   GOTO 4540
	defb 000h
l915_fin:
;     No puedes saltar.
l920:	defw l920_fin,920		;8835   920
	defb 05fh,053h,04fh,055h,054h,028h,00ch,020h,000h,029h,03ah	;8839   _SOUT(&H20):
	defb 0afh,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,07fh,02ch,00fh,087h,029h,02ch,016h,02ch,042h,046h	;8844   LINE(16,24)-(127,135),5,BF
	defb 000h
l920_fin:
l925:	defw l925_fin,925		;885a   925
	defb 041h,0efh,0ddh,028h,011h,029h	;885e   A=USR(0)
	defb 000h
l925_fin:
l930:	defw l930_fin,930		;8865   930
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,01ah,029h,0f2h,048h,028h,012h,029h	;8869   M(9)=M(9)-H(1)
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8878   940
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h	;887c   PSET(16,161)
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8885   950
	defb 08bh,020h,04dh,028h,01ah,029h,0f0h,012h,020h,0dah	;8889   IF M(9)<1 THEN
	defb 020h,04dh,028h,01ah,029h,0efh,011h,03ah	;8893    M(9)=0:
	defb 04dh,034h,0efh,04dh,032h,03ah	;889b   M4=M2:
	defb 089h,020h,00eh,0f2h,003h	;88a1   GOTO 1010
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;88a7   960
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0efh,0e3h,0deh,020h,091h,0e4h,020h,022h,03bh,0ffh,083h,028h,0ffh,093h,028h,04dh	;88ab   PRINT#1,M$+"まて゛ あと ";MID$(STR$(M(9)),2,3)+"コウネンあります"
	defb 028h,01ah,029h,029h,02ch,013h,02ch,014h,029h,0f1h,022h,0bah,0b3h,0c8h,0ddh,091h,0f8h,0efh,09dh,022h	;88c3
	defb 000h
l960_fin:
;     Hasta
;     quedan anios luz
l970:	defw l970_fin,970		;88d8   970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;88dc   FOR I=1 TO 100:
	defb 083h	;88e7   NEXT
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;88e9   980
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,0f1h,012h,029h	;88ed   A=INT(RND(1)*5+1)
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;88fd   990
	defb 08bh,020h,041h,0efh,014h,020h,0dah	;8901   IF A=3 THEN
	defb 020h,00eh,084h,008h	;8908    2180
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;890d   1000
	defb 089h,020h,00eh,05eh,001h	;8911   GOTO 350
	defb 000h
l1000_fin:

; Ha llegado: el planeta
l1010:	defw l1010_fin,1010		;8917   1010
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,010h,004h,02ch,00eh,01ah,004h,02ch,00eh	;891b   ON M4 GOTO 1020,1030,1040,1050,1060
	defb 024h,004h	;8933
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8936   1020
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;893a   COPY(144,0)-(175,31),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;8952
	defb 089h,020h,00eh,02eh,004h	;8958   GOTO 1070
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;895e   1030
	defb 0d6h,028h,00fh,070h,02ch,00fh,020h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8962   COPY(112,32)-(143,63),3 TO (40,40),3:
	defb 02ch,00fh,028h,029h,02ch,014h,03ah	;897a
	defb 089h,020h,00eh,02eh,004h	;8981   GOTO 1070
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8987   1040
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;898b   COPY(112,0)-(143,31),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;89a3
	defb 089h,020h,00eh,02eh,004h	;89a9   GOTO 1070
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;89af   1050
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,01fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;89b3   COPY(176,0)-(207,31),3 TO (40,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;89cb
	defb 089h,020h,00eh,02eh,004h	;89d1   GOTO 1070
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;89d7   1060
	defb 0d6h,028h,00fh,090h,02ch,00fh,020h,029h,0f2h,028h,00fh,0afh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;89db   COPY(144,32)-(175,63),3 TO (40,40),3:
	defb 02ch,00fh,028h,029h,02ch,014h,03ah	;89f3
	defb 089h,020h,00eh,02eh,004h	;89fa   GOTO 1070
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8a00   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8a04   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;8a1c
	defb 000h
l1070_fin:

; Con rango Middle, sabiendo lo del pirata y en Otto, llega la senial
l1080:	defw l1080_fin,1080		;8a21   1080
	defb 08bh,020h,048h,028h,014h,029h,0eeh,012h,020h,0f6h,020h,048h,028h,00fh,014h,029h,0efh,011h,020h,0f6h,020h,04dh,034h,0efh	;8a25   IF H(3)>1 AND H(20)=0 AND M4=2 AND H(31)=1 THEN
	defb 013h,020h,0f6h,020h,048h,028h,00fh,01fh,029h,0efh,012h,020h,0dah	;8a3d
	defb 020h,00eh,0b4h,014h	;8a4a    5300
	defb 000h
l1080_fin:

; En el Ombligo, si han robado el escudo, esta el ladron
l1085:	defw l1085_fin,1085		;8a4f   1085
	defb 08bh,020h,04dh,034h,0efh,015h,020h,0f6h,020h,048h,028h,00fh,011h,029h,0f0h,0eeh,019h,020h,0f6h,020h,048h,028h,00fh,01ch	;8a53   IF M4=4 AND H(17)<>8 AND H(28)=2 THEN
	defb 029h,0efh,013h,020h,0dah	;8a6b
	defb 020h,00eh,018h,015h	;8a70    5400
	defb 000h
l1085_fin:

; Aterrizar?
l1090:	defw l1090_fin,1090		;8a75   1090
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8a79   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,0e4h,093h,0e1h,08ch,098h,09ch,0efh,09ch,0e0h,022h	;8a82   PRINT#1,M$+"に とうちゃくしました"
	defb 000h
l1090_fin:
;     : has llegado
l1100:	defw l1100_fin,1100		;8a97   1100
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8a9b   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,024h,0f1h,022h,0e6h,020h,092h,097h,0efh,09dh,096h,03fh,022h	;8aa4   PRINT#1,M$+"に いきますか?"
	defb 000h
l1100_fin:
;     : bajas?
l1110:	defw l1110_fin,1110		;8ab6   1110
	defb 03ah,08fh,0e6h,020h,020h,05bh,059h,02fh,04eh,05dh	;8aba   '  [Y/N]
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8ac5   1120
	defb 08dh,020h,00eh,008h,002h,03ah	;8ac9   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;8acf   GOSUB 470
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8ad5   1130
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8ad9   IF Y=2 OR T3=2 THEN
	defb 020h,041h,0efh,0ddh,028h,011h,029h,03ah	;8ae7    A=USR(0):
	defb 089h,020h,00eh,05eh,001h	;8aef   GOTO 350
	defb 000h
l1130_fin:

; La nave baja hacia el planeta
l1135:	defw l1135_fin,1135		;8af5   1135
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;8af9   _CLRSD:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;8b00   _SOUT(&H29)
	defb 000h
l1135_fin:
l1140:	defw l1140_fin,1140		;8b0b   1140
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8b0f   COPY(112,64)-(167,111),3 TO (40,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b27
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;8b31   1150
	defb 08dh,020h,00eh,0ceh,004h	;8b35   GOSUB 1230
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8b3b   1160
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;8b3f   COPY(168,64)-(207,111),3 TO (48,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b57
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;8b61   1170
	defb 08dh,020h,00eh,0ceh,004h	;8b65   GOSUB 1230
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;8b6b   1180
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,057h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;8b6f   COPY(208,72)-(231,87),3 TO (56,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8b87
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;8b91   1190
	defb 08dh,020h,00eh,0ceh,004h	;8b95   GOSUB 1230
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8b9b   1200
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,048h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;8b9f   COPY(232,72)-(247,79),3 TO (64,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;8bb7
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8bc1   1210
	defb 08dh,020h,00eh,0ceh,004h	;8bc5   GOSUB 1230
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8bcb   1220
	defb 089h,020h,00eh,0e2h,004h	;8bcf   GOTO 1250
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8bd5   1230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8bd9   FOR I=1 TO 10:
	defb 083h	;8be4   NEXT
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8be6   1240
	defb 0d6h,028h,00fh,018h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8bea   COPY(24,56)-(79,111),3 TO (40,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;8c02
	defb 08eh	;8c09   RETURN
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;8c0b   1250
	defb 03ah,08fh,0e6h	;8c0f   '
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8c13   1260
	defb 089h,020h,00eh,07ch,015h	;8c17   GOTO 5500
	defb 000h
l1260_fin:

; Elegir destino: por donde va el cursor
l1270:	defw l1270_fin,1270		;8c1d   1270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d3h,0b8h,0cbh,0aeh,0b3h,020h,0cdh,0ddh,0bah,0b3h	;8c21   '●●●● モクヒョウ ヘンコウ
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;8c34   1280
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8c38   COPY(0,0)-(111,111),1 TO (16,24),0
	defb 018h,029h,02ch,011h	;8c50
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;8c55   1290
	defb 043h,0efh,016h,03ah	;8c59   C=5:
	defb 08dh,020h,00eh,034h,003h	;8c5d   GOSUB 820
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8c63   1300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8c67   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b6h,0b0h,0bfh,0d9h,0e3h,0deh,020h,0f3h,098h,0e3h,097h,0e1h,086h,020h,094h,0f7h,0fdh,0e3h,0deh	;8c70   PRINT#1,"カーソルて゛ もくてきちを えらんて゛くた゛さい"
	defb 098h,0e0h,0deh,09bh,092h,022h	;8c88
	defb 000h
l1300_fin:
;     Elige destino con el cursor
l1310:	defw l1310_fin,1310		;8c8f   1310
	defb 058h,028h,013h,029h,0efh,00fh,03fh,03ah	;8c93   X(2)=63:
	defb 059h,028h,013h,029h,0efh,00fh,033h,03ah	;8c9b   Y(2)=51:
	defb 058h,028h,014h,029h,0efh,00fh,022h,03ah	;8ca3   X(3)=34:
	defb 059h,028h,014h,029h,0efh,00fh,06eh	;8cab   Y(3)=110
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8cb3   1320
	defb 058h,028h,012h,029h,0efh,00fh,058h,03ah	;8cb7   X(1)=88:
	defb 059h,028h,012h,029h,0efh,00fh,078h,03ah	;8cbf   Y(1)=120:
	defb 058h,028h,015h,029h,0efh,00fh,064h,03ah	;8cc7   X(4)=100:
	defb 059h,028h,015h,029h,0efh,00fh,022h,03ah	;8ccf   Y(4)=34:
	defb 058h,028h,016h,029h,0efh,00fh,014h,03ah	;8cd7   X(5)=20:
	defb 059h,028h,016h,029h,0efh,00fh,028h	;8cdf   Y(5)=40
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8ce7   1330
	defb 049h,0efh,04dh,032h,03ah	;8ceb   I=M2:
	defb 089h,020h,00eh,0dch,005h	;8cf0   GOTO 1500
	defb 000h
l1330_fin:

; Un boton o un cursor
l1340:	defw l1340_fin,1340		;8cf6   1340
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,028h,049h,029h,02ch,059h,028h,049h,029h,029h,02ch,018h,02ch,011h	;8cfa   PUTSPRITE 0,(X(I),Y(I)),7,0
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;8d0f   1350
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8d13   FOR J=1 TO 20:
	defb 083h	;8d1e   NEXT
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8d20   1360
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d24   ST=STICK(0) OR STICK(1)
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8d35   1370
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8d39   IF ST<>0 THEN
	defb 020h,00eh,078h,005h	;8d42    1400
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8d47   1380
	defb 08dh,020h,00eh,0eeh,007h	;8d4b   GOSUB 2030
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8d51   1390
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,036h,006h,02ch,00eh,002h,003h	;8d55   ON T3+1 GOTO 1360,1590,770
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8d6a   1400
	defb 095h,020h,053h,054h,0f1h,012h,020h,089h,020h,00eh,050h,005h,02ch,00eh,082h,005h,02ch,00eh,050h,005h,02ch,00eh,082h,005h	;8d6e   ON ST+1 GOTO 1360,1410,1360,1410,1360,1460,1360,1460,1360
	defb 02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h,02ch,00eh,0b4h,005h,02ch,00eh,050h,005h	;8d86
	defb 000h
l1400_fin:

; Al Ombligo solo con el Reflection, y al barco pirata solo con el colgante
l1410:	defw l1410_fin,1410		;8d9b   1410
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,049h,047h,048h,054h	;8d9f   '●●●● RIGHT
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8dad   1420
	defb 049h,0efh,049h,0f1h,012h,03ah	;8db1   I=I+1:
	defb 08bh,020h,049h,0efh,017h,020h,0dah	;8db7   IF I=6 THEN
	defb 020h,049h,0efh,012h	;8dbe    I=1
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8dc3   1430
	defb 08bh,020h,049h,0efh,015h,020h,0f6h,020h,048h,028h,00fh,017h,029h,0efh,011h,020h,0dah	;8dc7   IF I=4 AND H(23)=0 THEN
	defb 020h,049h,0efh,016h	;8dd8    I=5
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8ddd   1440
	defb 08bh,020h,049h,0efh,016h,020h,0f6h,020h,048h,028h,00fh,014h,029h,0efh,011h,020h,0dah	;8de1   IF I=5 AND H(20)=0 THEN
	defb 020h,049h,0efh,012h	;8df2    I=1
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8df7   1450
	defb 089h,020h,00eh,0dch,005h	;8dfb   GOTO 1500
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8e01   1460
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04ch,045h,046h,054h	;8e05   '●●●● LEFT
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;8e12   1470
	defb 049h,0efh,049h,0f2h,012h,03ah	;8e16   I=I-1:
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;8e1c   IF I=0 THEN
	defb 020h,049h,0efh,016h	;8e23    I=5
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;8e28   1480
	defb 08bh,020h,049h,0efh,016h,020h,0f6h,020h,048h,028h,00fh,014h,029h,0efh,011h,020h,0dah	;8e2c   IF I=5 AND H(20)=0 THEN
	defb 020h,049h,0efh,015h	;8e3d    I=4
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;8e42   1490
	defb 08bh,020h,049h,0efh,015h,020h,0f6h,020h,048h,028h,00fh,017h,029h,0efh,011h,020h,0dah	;8e46   IF I=4 AND H(23)=0 THEN
	defb 020h,049h,0efh,014h	;8e57    I=3
	defb 000h
l1490_fin:

; Los nombres
l1500:	defw l1500_fin,1500		;8e5c   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;8e60   '●●●● STAR NAME
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;8e72   1510
	defb 095h,020h,049h,020h,089h,020h,00eh,0f0h,005h,02ch,00eh,0fah,005h,02ch,00eh,004h,006h,02ch,00eh,00eh,006h,02ch,00eh,018h	;8e76   ON I GOTO 1520,1530,1540,1550,1560
	defb 006h	;8e8e
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8e90   1520
	defb 051h,024h,0efh,022h,0b1h,0d9h,0b6h,0d8h,09eh,092h,022h,03ah	;8e94   Q$="アルカリせい":
	defb 089h,020h,00eh,022h,006h	;8ea0   GOTO 1570
	defb 000h
l1520_fin:
;     Alcali
l1530:	defw l1530_fin,1530		;8ea6   1530
	defb 051h,024h,0efh,022h,0b5h,0afh,0c4h,09eh,092h,022h,03ah	;8eaa   Q$="オットせい":
	defb 089h,020h,00eh,022h,006h	;8eb5   GOTO 1570
	defb 000h
l1530_fin:
;     Otto ("Uy!")
l1540:	defw l1540_fin,1540		;8ebb   1540
	defb 051h,024h,0efh,022h,0bch,0bdh,0deh,0b6h,0c6h,09eh,092h,022h,03ah	;8ebf   Q$="シス゛カニせい":
	defb 089h,020h,00eh,022h,006h	;8ecc   GOTO 1570
	defb 000h
l1540_fin:
;     Shizukani ("Silencio!")
l1550:	defw l1550_fin,1550		;8ed2   1550
	defb 051h,024h,0efh,022h,0cdh,0bfh,022h,03ah	;8ed6   Q$="ヘソ":
	defb 089h,020h,00eh,022h,006h	;8ede   GOTO 1570
	defb 000h
l1550_fin:
;     Ombligo
l1560:	defw l1560_fin,1560		;8ee4   1560
	defb 051h,024h,0efh,022h,096h,092h,09fh,0deh,098h,09eh,0fdh,022h	;8ee8   Q$="かいそ゛くせん"
	defb 000h
l1560_fin:
;     Nave pirata
l1570:	defw l1570_fin,1570		;8ef5   1570
	defb 0afh,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,047h,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8ef9   LINE(16,169)-(71,177),0,BF:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h	;8f0f   PSET(16,169)
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8f18   1580
	defb 091h,023h,012h,02ch,051h,024h,03ah	;8f1c   PRINT#1,Q$:
	defb 089h,020h,00eh,03ch,005h	;8f23   GOTO 1340
	defb 000h
l1580_fin:

; En tierra solo se va a los planetas que tienen ruta
l1590:	defw l1590_fin,1590		;8f29   1590
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,031h,020h,028h,0eeh,09ch,0e9h,093h,094h,029h	;8f2d   '●●●● CHANGE 1 (ほしのうえ)
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8f46   1600
	defb 08bh,020h,04dh,028h,01ah,029h,0efh,011h,020h,0f7h,020h,04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,020h,0dah	;8f4a   IF M(9)=0 OR M(9)=M(M1) THEN
	defb 020h,00eh,04ah,006h,020h	;8f61    1610 
	defb 03ah,0a1h,020h,00eh,09ah,006h	;8f66   ELSE 1690
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8f6d   1610
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,054h,006h,02ch,00eh,072h,006h,02ch,00eh,054h,006h,02ch,00eh,05eh,006h,02ch,00eh	;8f71   ON M4 GOTO 1620,1650,1620,1630,1640
	defb 068h,006h	;8f89
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8f8c   1620
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8f90   IF I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8f9d    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8fa2   ELSE 1650
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8fa9   1630
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;8fad   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;8fc0    1660 
	defb 03ah,0a1h,020h,00eh,072h,006h	;8fc5   ELSE 1650
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8fcc   1640
	defb 08bh,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,012h,020h,0dah	;8fd0   IF I=4 OR I=3 OR I=1 THEN
	defb 020h,00eh,07ch,006h	;8fe3    1660
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8fe8   1650
	defb 04dh,033h,0efh,04dh,032h,03ah	;8fec   M3=M2:
	defb 04dh,032h,0efh,049h,03ah	;8ff2   M2=I:
	defb 089h,020h,00eh,0f4h,006h	;8ff7   GOTO 1780
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;8ffd   1660
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9001   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,0e3h,0deh,097h,0efh,09eh,0fdh,022h	;900a   PRINT#1,"へんこうて゛きません"
	defb 000h
l1660_fin:
;     No se puede cambiar
l1670:	defw l1670_fin,1670		;901b   1670
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;901f   FOR J=1 TO 100:
	defb 083h	;902a   NEXT
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;902c   1680
	defb 0afh,028h,00fh,010h,02ch,00fh,0b2h,029h,0f2h,028h,00fh,064h,02ch,00fh,0b9h,029h,02ch,011h,02ch,042h,046h,03ah	;9030   LINE(16,178)-(100,185),0,BF:
	defb 089h,020h,00eh,050h,005h	;9046   GOTO 1360
	defb 000h
l1680_fin:

; A medio camino solo se puede dar la vuelta
l1690:	defw l1690_fin,1690		;904c   1690
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,032h,020h,028h,09ah,093h,0fbh,09ch,0deh,08eh	;9050   '●●●● CHANGE 2 (こうろし゛ょう)
	defb 093h,029h	;9068
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;906b   1700
	defb 08bh,020h,04dh,032h,0efh,049h,020h,0dah	;906f   IF M2=I THEN
	defb 020h,00eh,0e4h,007h	;9077    2020
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;907c   1710
	defb 095h,020h,04dh,031h,020h,089h,020h,00eh,0b8h,006h,02ch,00eh,0c2h,006h,02ch,00eh,0cch,006h,02ch,00eh,0d6h,006h,02ch,00eh	;9080   ON M1 GOTO 1720,1730,1740,1750,1760
	defb 0e0h,006h	;9098
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;909b   1720
	defb 08bh,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;909f   IF I=3 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90b2    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90b7   ELSE 1770
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;90be   1730
	defb 08bh,020h,049h,0efh,013h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;90c2   IF I=2 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90d5    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90da   ELSE 1770
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;90e1   1740
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,015h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;90e5   IF I=1 OR I=4 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;90f8    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;90fd   ELSE 1770
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9104   1750
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,016h,020h,0dah	;9108   IF I=1 OR I=3 OR I=5 THEN
	defb 020h,00eh,07ch,006h,020h	;911b    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9120   ELSE 1770
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9127   1760
	defb 08bh,020h,049h,0efh,012h,020h,0f7h,020h,049h,0efh,014h,020h,0f7h,020h,049h,0efh,015h,020h,0dah	;912b   IF I=1 OR I=3 OR I=4 THEN
	defb 020h,00eh,07ch,006h,020h	;913e    1660 
	defb 03ah,0a1h,020h,00eh,0eah,006h	;9143   ELSE 1770
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;914a   1770
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h,0f2h,04dh,028h,01ah,029h,03ah	;914e   M(9)=M(M1)-M(9):
	defb 04dh,034h,0efh,049h,03ah	;915e   M4=I:
	defb 04dh,032h,0efh,049h,03ah	;9163   M2=I:
	defb 089h,020h,00eh,0c6h,007h	;9168   GOTO 1990
	defb 000h
l1770_fin:

; Que ruta es y cuantos anios luz
l1780:	defw l1780_fin,1780		;916e   1780
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,048h,041h,04eh,047h,045h,020h,033h,020h,028h,09ah,093h,0fbh,0edh,0fdh,09ah	;9172   '●●●● CHANGE 3 (こうろへんこう)
	defb 093h,029h	;918a
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;918d   1790
	defb 08bh,020h,04dh,032h,0efh,04dh,033h,020h,0dah	;9191   IF M2=M3 THEN
	defb 020h,00eh,0e4h,007h	;919a    2020
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;919f   1800
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,012h,007h,02ch,00eh,026h,007h,02ch,00eh,03ah,007h,02ch,00eh,04eh,007h,02ch,00eh	;91a3   ON M4 GOTO 1810,1830,1850,1870,1890
	defb 062h,007h	;91bb
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;91be   1810
	defb 03ah,08fh,0e6h,085h,085h,020h,0b1h,0d9h,0b6h,0d8h	;91c2   '●● アルカリ
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;91cd   1820
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,080h,007h,02ch,00eh,08ah,007h	;91d1   ON M2 GOTO 1970,1920,1930
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;91e4   1830
	defb 03ah,08fh,0e6h,085h,085h,020h,0b5h,0afh,0c4h	;91e8   '●● オット
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;91f2   1840
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,080h,007h,02ch,00eh,0b2h,007h,02ch,00eh,094h,007h,02ch,00eh,09eh,007h,02ch,00eh	;91f6   ON M2 GOTO 1920,1970,1940,1950,1960
	defb 0a8h,007h	;920e
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;9211   1850
	defb 03ah,08fh,0e6h,085h,085h,020h,0bch,0bdh,0deh,0b6h,0c6h	;9215   '●● シス゛カニ
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;9221   1860
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,08ah,007h,02ch,00eh,094h,007h,02ch,00eh,0b2h,007h	;9225   ON M2 GOTO 1930,1940,1970
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9238   1870
	defb 03ah,08fh,0e6h,085h,085h,020h,0cdh,0bfh	;923c   '●● ヘソ
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;9245   1880
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,09eh,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;9249   ON M2 GOTO 1970,1950,1970,1970
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;9260   1890
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0b2h,0bfh,0deh,0b8h	;9264   '●● カイソ゛ク
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;9270   1900
	defb 095h,020h,04dh,032h,020h,089h,020h,00eh,0b2h,007h,02ch,00eh,0a8h,007h,02ch,00eh,0b2h,007h,02ch,00eh,0b2h,007h	;9274   ON M2 GOTO 1970,1960,1970,1970
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;928b   1910
	defb 03ah,08fh,0e6h	;928f   '
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;9293   1920
	defb 04dh,031h,0efh,012h,03ah	;9297   M1=1:
	defb 089h,020h,00eh,0bch,007h	;929c   GOTO 1980
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;92a2   1930
	defb 04dh,031h,0efh,013h,03ah	;92a6   M1=2:
	defb 089h,020h,00eh,0bch,007h	;92ab   GOTO 1980
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;92b1   1940
	defb 04dh,031h,0efh,014h,03ah	;92b5   M1=3:
	defb 089h,020h,00eh,0bch,007h	;92ba   GOTO 1980
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;92c0   1950
	defb 04dh,031h,0efh,015h,03ah	;92c4   M1=4:
	defb 089h,020h,00eh,0bch,007h	;92c9   GOTO 1980
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;92cf   1960
	defb 04dh,031h,0efh,016h,03ah	;92d3   M1=5:
	defb 089h,020h,00eh,0bch,007h	;92d8   GOTO 1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;92de   1970
	defb 04dh,028h,01ah,029h,0efh,011h,03ah	;92e2   M(9)=0:
	defb 089h,020h,00eh,0c6h,007h	;92e9   GOTO 1990
	defb 000h
l1970_fin:

; Pone el rumbo
l1980:	defw l1980_fin,1980		;92ef   1980
	defb 04dh,028h,01ah,029h,0efh,04dh,028h,04dh,031h,029h	;92f3   M(9)=M(M1)
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;92fe   1990
	defb 04dh,024h,0efh,051h,024h,03ah	;9302   M$=Q$:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9308   PSET(16,178):
	defb 091h,023h,012h,02ch,051h,024h,0f1h,022h,0e6h,020h,09ch,0fdh,0fbh,086h,020h,096h,094h,0efh,09dh,022h	;9311   PRINT#1,Q$+"に しんろを かえます"
	defb 000h
l1990_fin:
;     : nuevo rumbo
l2000:	defw l2000_fin,2000		;9326   2000
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;932a   FOR J=1 TO 100:
	defb 083h	;9335   NEXT
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9337   2010
	defb 089h,020h,00eh,002h,003h	;933b   GOTO 770
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9341   2020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b2h,029h,03ah	;9345   PSET(16,178):
	defb 091h,023h,012h,02ch,022h,0edh,0fdh,09ah,093h,09ch,0efh,09eh,0fdh,022h,03ah	;934e   PRINT#1,"へんこうしません":
	defb 089h,020h,00eh,0d0h,007h	;935d   GOTO 2000
	defb 000h
l2020_fin:
;     No cambias de rumbo

; Los botones
l2030:	defw l2030_fin,2030		;9363   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9367   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;937e   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;9382   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;9394    T3=1:
	defb 089h,020h,00eh,016h,008h	;939a   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;93a0   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;93a4   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;93b9    T3=2:
	defb 089h,020h,00eh,016h,008h	;93bf   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;93c5   2060
	defb 054h,033h,0efh,011h,03ah	;93c9   T3=0:
	defb 08eh	;93ce   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;93d0   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;93d4   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;93dd    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;93e2   2080
	defb 08eh	;93e6   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;93e8   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;93ec   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9404
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;940a   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;940e   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;941f   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9423   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;942c    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9431   2120
	defb 08eh	;9435   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9437   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;943b   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9449    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;9450   GOTO 2160
	defb 000h
l2130_fin:

; Cursores en un menu de cuatro
l2140:	defw l2140_fin,2140		;9456   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,015h,020h,0dah	;945a   IF ST=5 AND Y<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9468    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;946f   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;9475   2150
	defb 08eh	;9479   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;947b   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;947f   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9496   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,013h,03ah	;949a   FOR I=1 TO 2:
	defb 083h,03ah	;94a4   NEXT:
	defb 08eh	;94a6   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;94a8   2180
	defb 03ah,08fh,0e6h	;94ac   '
	defb 000h
l2180_fin:

; Un enemigo del espacio
l2190:	defw l2190_fin,2190		;94b0   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cah,0deh,0c4h,0d9h	;94b4   '●●●● ハ゛トル
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;94c1   2200
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,014h,0f1h,012h,029h	;94c5   A=INT(RND(1)*3+1)
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;94d5   2210
	defb 08ch,020h,00eh,0c2h,01fh	;94d9   RESTORE 8130
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;94df   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;94e3   FOR I=1 TO A:
	defb 087h,020h,04dh,053h,024h,03ah	;94ed   READ MS$:
	defb 083h	;94f3   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;94f5   2230
	defb 095h,020h,041h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;94f9   ON A GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;950b   2240
	defb 08ch,020h,00eh,0a4h,01fh,03ah	;950f   RESTORE 8100:
	defb 089h,020h,00eh,0deh,008h	;9515   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;951b   2250
	defb 08ch,020h,00eh,0aeh,01fh,03ah	;951f   RESTORE 8110:
	defb 089h,020h,00eh,0deh,008h	;9525   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;952b   2260
	defb 08ch,020h,00eh,0b8h,01fh	;952f   RESTORE 8120
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9535   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;9539   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;9544   READ E(I):
	defb 083h,03ah	;954b   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;954d   READ XL,YL,LY
	defb 000h
l2270_fin:

; Sale ya con algo de danio, al azar, hasta 80 %, y con la fuerza cambiada
l2280:	defw l2280_fin,2280		;9558   2280
	defb 045h,028h,012h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,050h,0f1h,012h,029h,03ah	;955c   E(1)=INT(RND(1)*80+1):
	defb 045h,028h,017h,029h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00bh,029h	;9570   E(6)=INT(RND(1)*11)
	defb 000h
l2280_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;9582   2290
	defb 08dh,020h,00eh,0f4h,001h	;9586   GOSUB 500
	defb 000h
l2290_fin:
l2295:	defw l2295_fin,2295		;958c   2295
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;9590   _SOUT(4,0)
	defb 000h
l2295_fin:

; Lo dibuja
l2300:	defw l2300_fin,2300		;959b   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;959f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;95a8   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;95bf   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;95c3   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;95cc   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2320:	defw l2320_fin,2320		;95e1   2320
	defb 041h,0efh,041h,0f2h,012h,03ah	;95e5   A=A-1:
	defb 095h,020h,041h,0f1h,012h,020h,089h,020h,00eh,01ah,009h,02ch,00eh,024h,009h,02ch,00eh,02eh,009h,02ch,00eh,033h,009h	;95eb   ON A+1 GOTO 2330,2340,2350,2355
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;9603   2330
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,04fh,029h,02ch,013h	;9607   COPY(A*64,0)-(A*64+63,79),2 TO (40,40),0:
	defb 020h,0d9h,020h,028h,00fh,028h,02ch,00fh,028h,029h,02ch,011h,03ah	;961f
	defb 089h,020h,00eh,038h,009h	;962c   GOTO 2360
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9632   2340
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,00fh,024h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,04fh,029h,02ch	;9636   COPY(A*64,36)-(A*64+63,79),2 TO (40,54),0:
	defb 013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,036h,029h,02ch,011h,03ah	;964e
	defb 089h,020h,00eh,038h,009h	;965c   GOTO 2360
	defb 000h
l2340_fin:
l2350:	defw l2350_fin,2350		;9662   2350
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,00fh,018h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,04fh,029h,02ch	;9666   COPY(A*64,24)-(A*64+63,79),2 TO (40,48),0:
	defb 013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,030h,029h,02ch,011h,03ah	;967e
	defb 089h,020h,00eh,038h,009h	;968c   GOTO 2360
	defb 000h
l2350_fin:
l2355:	defw l2355_fin,2355		;9692   2355
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9696   COPY(64,0)-(127,79),2 TO (40,36),0,TPSET
	defb 00fh,024h,029h,02ch,011h,02ch,054h,0c2h	;96ae
	defb 000h
l2355_fin:
l2360:	defw l2360_fin,2360		;96b7   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;96bb   FOR I=1 TO 100:
	defb 083h	;96c6   NEXT
	defb 000h
l2360_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2370:	defw l2370_fin,2370		;96c8   2370
	defb 054h,053h,0efh,011h,03ah	;96cc   TS=0:
	defb 053h,031h,0efh,012h,03ah	;96d1   S1=1:
	defb 053h,032h,0efh,012h,03ah	;96d6   S2=1:
	defb 042h,041h,0efh,012h	;96db   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;96e0   2380
	defb 03ah,08fh,0e6h	;96e4   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;96e8   2390
	defb 03ah,08fh,0e6h	;96ec   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;96f0   2430
	defb 08dh,020h,00eh,0f4h,001h	;96f4   GOSUB 500
	defb 000h
l2430_fin:

; El menu de la pelea
l2440:	defw l2440_fin,2440		;96fa   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;96fe   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;9716
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;971d   2450
	defb 0d6h,028h,00fh,070h,02ch,00fh,028h,029h,0f2h,028h,00fh,0afh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;9721   COPY(112,40)-(175,79),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9739
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9740   2460
	defb 059h,0efh,012h,03ah	;9744   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9748   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2470:	defw l2470_fin,2470		;975f   2470
	defb 03ah,08fh,0e6h	;9763   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;9767   2480
	defb 08dh,020h,00eh,02ah,008h	;976b   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9771   2490
	defb 08dh,020h,00eh,0eeh,007h	;9775   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;977b   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;977f   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9794   2510
	defb 08dh,020h,00eh,0d6h,001h	;9798   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;979e   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;97a2   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;97b8   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;97bc   '●● ニケ゛ル
	defb 000h
l2530_fin:

; Del Tomaton Alfa no se huye
l2535:	defw l2535_fin,2535		;97c7   2535
	defb 08bh,020h,04dh,053h,024h,0efh,022h,0c4h,0cfh,0c4h,0b0h,0ddh,0b1h,0d9h,0cch,0a7h,022h,020h,0dah	;97cb   IF MS$="トマトーンアルファ" THEN
	defb 020h,00eh,000h,00ah	;97de    2560
	defb 000h
l2535_fin:
;     Tomaton Alpha

; Huir depende del rango: cuanto mas alto, mas facil
l2540:	defw l2540_fin,2540		;97e3   2540
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;97e7   A=INT(RND(1)*100+1)
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;97f8   2550
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f1h,00fh,014h,0f0h,041h,020h,0dah	;97fc   IF R(H(3))+20<A THEN
	defb 020h,00eh,00ah,00ah	;980c    2570
	defb 000h
l2550_fin:

; Huir
l2560:	defw l2560_fin,2560		;9811   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9815   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0efh,09eh,0fdh,021h,022h,03ah	;981e   PRINT#1,"にけ゛ることか゛ て゛きません!":
	defb 089h,020h,00eh,0b4h,00fh	;9835   GOTO 4020
	defb 000h
l2560_fin:
;     No puedes huir!
l2570:	defw l2570_fin,2570		;983b   2570
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;983f   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0e6h,099h,0deh,0f9h,09ah,0e4h,0e6h,020h,09eh,092h,09ah,093h,09ch,0efh,09ch,0e0h,022h	;9848   PRINT#1,"にけ゛ることに せいこうしました"
	defb 000h
l2570_fin:
;     Has conseguido huir
l2575:	defw l2575_fin,2575		;985f   2575
	defb 05fh,053h,04fh,055h,054h,028h,017h,02ch,011h,029h	;9863   _SOUT(6,0)
	defb 000h
l2575_fin:
l2580:	defw l2580_fin,2580		;986e   2580
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;9872   A=USR(0):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9879   FOR I=1 TO 100:
	defb 083h	;9884   NEXT
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;9886   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;988a   LINE(16,161)-(239,192),0,BF:
	defb 089h,020h,00eh,05eh,001h	;98a0   GOTO 350
	defb 000h
l2590_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;98a6   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;98aa   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;98b4   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;98b8   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;98c1   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;98d4   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;98d8   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;98e3   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;98e7   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;98ff
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;9906   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;990a   FOR I=0 TO 5
	defb 000h
l2630_fin:

; El disparo, con los dibujos de esta parte
l2640:	defw l2640_fin,2640		;9914   2640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,00fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h	;9918   COPY(0,128)-(15,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;9930
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;9941   2650
	defb 083h,03ah	;9945   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h	;9947   COPY(16,128)-(31,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;995f
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9971   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;9975   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;997f   2670
	defb 03ah,08fh,0e6h,043h,04fh,050h,059h,028h,031h,036h,030h,02dh,049h,02ah,038h,02ch,031h,032h,038h,02dh,049h,02ah,038h,029h	;9983   'COPY(160-I*8,128-I*8)-(175-I*8,143-I*8),1 TO (112-I*8,120-I*8),0
	defb 02dh,028h,031h,037h,035h,02dh,049h,02ah,038h,02ch,031h,034h,033h,02dh,049h,02ah,038h,029h,02ch,031h,020h,054h,04fh,020h	;999b
	defb 028h,031h,031h,032h,02dh,049h,02ah,038h,02ch,031h,032h,030h,02dh,049h,02ah,038h,029h,02ch,030h	;99b3
	defb 000h
l2670_fin:
l2675:	defw l2675_fin,2675		;99c7   2675
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;99cb   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;99e3
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;99fb
	defb 000h
l2675_fin:
l2680:	defw l2680_fin,2680		;9a08   2680
	defb 083h	;9a0c   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9a0e   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9a12   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9a1c   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9a20   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a38
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9a3f   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;9a43   COPY(32+I*16,128)-(47+I*16,143),1 TO (64,72),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9a5b
	defb 000h
l2710_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2730:	defw l2730_fin,2730		;9a6f   2730
	defb 083h	;9a73   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9a75   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9a79   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9a91
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;9a98   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;9a9c   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;9aa4   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;9aac   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;9ab4   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;9aba   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;9abe   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9ac9   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;9acd   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;9ad6    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9adb   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9adf   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;9ae8   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;9afd   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; "Ataca!", con el nombre del jugador
l3030:	defw l3030_fin,3030		;9b03   3030
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9b07   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9b10   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3030_fin:
;     ataca!

; El espadazo, con los dibujos de esta parte
l3035:	defw l3035_fin,3035		;9b23   3035
	defb 08ch,020h,00eh,008h,020h	;9b27   RESTORE 8200
	defb 000h
l3035_fin:
l3040:	defw l3040_fin,3040		;9b2d   3040
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;9b31   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;9b3f   READ V:
	defb 083h	;9b43   NEXT
	defb 000h
l3040_fin:
l3045:	defw l3045_fin,3045		;9b45   3045
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;9b49   _SOUT(&H26)
	defb 000h
l3045_fin:
l3050:	defw l3050_fin,3050		;9b54   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;9b58   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;9b70
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9b77   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9b7b   COPY(192,V*16)-(207,V*16+15),2 TO (80,56),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9b93
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9ba4   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;9ba8   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9bc0
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9bc7   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9bcb   COPY(208,V*16)-(223,V*16+15),2 TO (64,72),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9be3
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9bf4   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9bf8   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9c10
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;9c17   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9c1b   COPY(224,V*16)-(239,V*16+15),2 TO (48,88),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9c33
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9c44   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9c48   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9c60
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9c6a   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;9c6e   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9c86
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9c8d   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9c91   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9ca9
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9cb0   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9cb4   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9ccc
	defb 000h
l3140_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3150:	defw l3150_fin,3150		;9cd6   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9cda   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9cf2
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;9cf9   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9cfd   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;9d06   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9d0e   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;9d16   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9d1c   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9d20   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;9d32   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9d36   _SOUT(&H2E)
	defb 000h
l3425_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3430:	defw l3430_fin,3430		;9d41   3430
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h,019h	;9d45   COPY(0,160)-(15,175),1 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9d5d
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;9d68   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9d6c   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9d84
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;9d89   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,027h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h	;9d8d   COPY(16,160)-(39,183),1 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;9da5
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9db1   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9db5   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9dcd
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9dd2   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9dd6   COPY(40,160)-(71,191),1 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9dee
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;9df6   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9dfa   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9e12
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;9e17   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9e1b   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;9e26   3520
	defb 08eh	;9e2a   RETURN
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;9e2c   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9e30   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3590:	defw l3590_fin,3590		;9e41   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9e45   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9e4e   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!
l3600:	defw l3600_fin,3600		;9e61   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;9e65   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;9e71   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;9e75   _SOUT(&H24)
	defb 000h
l3605_fin:
l3610:	defw l3610_fin,3610		;9e80   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;9e84   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9e9c
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9ea6   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9eaa   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;9eb4   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9eb8   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9ed0
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;9ee1   3640
	defb 083h	;9ee5   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9ee7   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;9eeb   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9ef5   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9ef9   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;9f11
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9f18   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9f1c   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;9f34
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9f45   3680
	defb 083h	;9f49   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9f4b   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9f4f   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9f5a   3700
	defb 0d6h,028h,00fh,050h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9f5e   COPY(80,120)-(95,127),1 TO (XL,I*8+YL+16),0,TPSET
	defb 02ch,049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9f76
	defb 000h
l3700_fin:

; Le toca al enemigo: un rayo que baja
l3710:	defw l3710_fin,3710		;9f87   3710
	defb 083h	;9f8b   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9f8d   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;9f91   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;9fa0   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;9fa4   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;9fbc
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;9fd2   3740
	defb 083h	;9fd6   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;9fd8   3750
	defb 089h,020h,00eh,09ah,010h	;9fdc   GOTO 4250
	defb 000h
l3750_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9fe2   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9fe6   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9ff4   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9ff8   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;a003   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;a007   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;a017   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;a026   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a02a   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a042
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;a059   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a05d   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a066   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a06f   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;a075   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a079   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;a08a    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;a08f   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a093   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;a09c    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;a0a1   3940
	defb 083h	;a0a5   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;a0a7   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a0ab   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;a0b6   A=USR(0)
	defb 000h
l3950_fin:

; Si el profesor trabaja en el escudo, cuenta la pelea
l3960:	defw l3960_fin,3960		;a0bd   3960
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0dah	;a0c1   IF H(29)>0 THEN
	defb 020h,048h,028h,00fh,01dh,029h,0efh,048h,028h,00fh,01dh,029h,0f1h,012h	;a0cc    H(29)=H(29)+1
	defb 000h
l3960_fin:

; Prepara el sonido de la explosion
l3965:	defw l3965_fin,3965		;a0db   3965
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;a0df   _MGSND(4,128,32)
	defb 000h
l3965_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3970:	defw l3970_fin,3970		;a0ef   3970
	defb 08eh	;a0f3   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;a0f5   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;a0f9   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;a10f   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a113   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;a124   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;a128   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;a135    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;a13a   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a13e   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;a147   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;a15f
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;a161   4020
	defb 044h,0efh,011h,03ah	;a165   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a169   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;a16f   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;a173   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;a17e   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;a182   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;a19a   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;a1a2    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;a1a8   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;a1ac   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;a1c4   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a1c8   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a1d1    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;a1d6   GOTO 4070
	defb 000h
l4050_fin:
l4060:	defw l4060_fin,4060		;a1dc   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a1e0   D=D2+INT((RG/D1)*RND(1))
	defb 000h
l4060_fin:
l4065:	defw l4065_fin,4065		;a1f7   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a1fb   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a203    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;a209   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a20d   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a216   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a22e
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;a234   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a238   FOR I=1 TO 100:
	defb 083h	;a243   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;a245   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;a249   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;a255   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;a259   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;a264    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;a269   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a26d   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;a283   4120
	defb 089h,020h,00eh,0cah,00dh	;a287   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;a28d   4130
	defb 08dh,020h,00eh,01eh,00fh	;a291   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;a297   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;a29b   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;a2a4   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo

; La musica del espacio otra vez
l4145:	defw l4145_fin,4145		;a2b6   4145
	defb 05fh,053h,04fh,055h,054h,028h,017h,029h	;a2ba   _SOUT(6)
	defb 000h
l4145_fin:

; Lo ha destruido: suma sus puntos
l4150:	defw l4150_fin,4150		;a2c3   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;a2c7   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;a2d0   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;a2e8
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;a2ee   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;a2f2   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;a303   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;a312    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;a31f   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;a323   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;a32c   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;a33f   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a343   FOR I=1 TO 100:
	defb 083h	;a34e   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;a350   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a354   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; El ladron lleva algo
l4185:	defw l4185_fin,4185		;a36a   4185
	defb 08bh,020h,045h,028h,00fh,00dh,029h,020h,0dah	;a36e   IF E(13) THEN
	defb 020h,00eh,024h,013h	;a377    4900
	defb 000h
l4185_fin:

; Una vez de cada veinte queda un Naoruze
l4190:	defw l4190_fin,4190		;a37c   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;a380   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,016h,020h,0dah	;a391   IF A>5 THEN
	defb 020h,00eh,05eh,001h	;a398    350
	defb 000h
l4190_fin:
l4200:	defw l4200_fin,4200		;a39d   4200
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a3a1   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;a3aa   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;a3c2
	defb 000h
l4200_fin:
;     Hay algo entre los restos!
l4210:	defw l4210_fin,4210		;a3c5   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a3c9   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c5h,0b5h,0d9h,0beh,0deh,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh,093h	;a3d2   PRINT#1,"ナオルセ゛のようて゛すか゛ かいしゅうしますか?"
	defb 09ch,0efh,09dh,096h,03fh,022h	;a3ea
	defb 000h
l4210_fin:
;     Parece un Naoruze. Lo coges?
l4220:	defw l4220_fin,4220		;a3f1   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;a3f5   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;a3fb   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;a401   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a405   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,05eh,001h	;a413    350
	defb 000h
l4230_fin:
l4240:	defw l4240_fin,4240		;a418   4240
	defb 042h,041h,0efh,013h,03ah	;a41c   BA=2:
	defb 089h,020h,00eh,0a2h,012h	;a421   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;a427   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;a42b   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;a442   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;a446   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;a457   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;a45b   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;a466    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;a46b   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a46f   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;a478   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;a490   4290
	defb 089h,020h,00eh,008h,011h	;a494   GOTO 4360
	defb 000h
l4290_fin:

; En el espacio el danio que se recibe es la mitad
l4300:	defw l4300_fin,4300		;a49a   4300
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;a49e   D2=INT((E(3)-H(10)*RND(1))/20)
	defb 0f4h,00fh,014h,029h	;a4b6
	defb 000h
l4300_fin:

; Ruido del golpe
l4305:	defw l4305_fin,4305		;a4bb   4305
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a4bf   _SOUT(&H2D)
	defb 000h
l4305_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;a4ca   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;a4ce   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;a4d7    D=1:
	defb 089h,020h,00eh,0eah,010h	;a4dc   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;a4e2   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;a4e6   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;a4fe
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;a502   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;a50a    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;a510   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a514   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;a51d   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;a535
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;a53b   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;a53f   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;a54b   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;a556    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;a55b   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a55f   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a568   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;a578   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a57c   FOR I=1 TO 100:
	defb 083h	;a587   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;a589   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a58d   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;a5a3   4380
	defb 089h,020h,00eh,056h,009h	;a5a7   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;a5ad   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;a5b1   '●●●● RANDAR USE OPTION
	defb 04eh	;a5c9
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;a5cb   4400
	defb 08dh,020h,00eh,0d6h,001h	;a5cf   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;a5d5   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;a5d9   IF H(9) THEN
	defb 020h,00eh,076h,011h	;a5e1    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;a5e6   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a5ea   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;a5f3   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;a609   4430
	defb 08bh,020h,042h,041h,020h,0dah	;a60d   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;a613    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;a618   ELSE 4540
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;a61f   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a623   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;a62c   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;a641   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a645   FOR I=1 TO 100:
	defb 083h	;a650   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;a652   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;a656   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;a662   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;a66c    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;a671   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;a675   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;a67e   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;a68d   4510
	defb 089h,020h,00eh,0a2h,012h	;a691   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;a697   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;a69b   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;a6b1   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;a6ba   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;a6c3   4530
	defb 089h,020h,00eh,09eh,011h	;a6c7   GOTO 4510
	defb 000h
l4530_fin:

; A la nave
l4540:	defw l4540_fin,4540		;a6cd   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6d1   FOR I=1 TO 100:
	defb 083h,03ah	;a6dc   NEXT:
	defb 089h,020h,00eh,05eh,001h	;a6de   GOTO 350
	defb 000h
l4540_fin:
l4770:	defw l4770_fin,4770		;a6e4   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;a6e8   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;a6f6   4780
	defb 041h,0efh,048h,028h,013h,029h	;a6fa   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;a701   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;a705   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;a70f    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;a714   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;a718   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;a724   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;a72e    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;a736   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;a73a   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;a745   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;a755   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;a75b   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;a75f   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;a768   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;a780
	defb 000h
l4820_fin:
;     % reparado
l4830:	defw l4830_fin,4830		;a78c   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;a790   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;a798    D=0:
	defb 089h,020h,00eh,0f0h,00fh	;a79d   GOTO 4080
	defb 000h
l4830_fin:
l4840:	defw l4840_fin,4840		;a7a3   4840
	defb 089h,020h,00eh,0bch,011h	;a7a7   GOTO 4540
	defb 000h
l4840_fin:

; El escudo especial: 1.000 de defensa
l4900:	defw l4900_fin,4900		;a7ad   4900
	defb 03ah,08fh,0e6h	;a7b1   '
	defb 000h
l4900_fin:
l4910:	defw l4910_fin,4910		;a7b5   4910
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;a7b9   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h,0deh,086h,020h,0f0h,0e2h,099h,0efh,09ch,0e0h	;a7c2   PRINT#1,"スヘ゜シャルシールト゛を みつけました。"
	defb 0a1h,022h	;a7da
	defb 000h
l4910_fin:
;     Has encontrado el escudo especial.
l4920:	defw l4920_fin,4920		;a7dd   4920
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,050h,029h,03ah	;a7e1   PSET(160,80):
	defb 091h,023h,012h,02ch,022h,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h,0deh,022h	;a7ea   PRINT#1,"スヘ゜シャルシールト゛"
	defb 000h
l4920_fin:
;     Special Shield
l4930:	defw l4930_fin,4930		;a7fc   4930
	defb 048h,028h,00fh,011h,029h,0efh,019h,03ah	;a800   H(17)=8:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00eh,029h,03ah	;a808   H(10)=H(10)-H(14):
	defb 04dh,034h,0efh,015h	;a81a   M4=4
	defb 000h
l4930_fin:
l4940:	defw l4940_fin,4940		;a81f   4940
	defb 048h,028h,00fh,00eh,029h,0efh,01ch,0e8h,003h,03ah	;a823   H(14)=1000:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,048h,028h,00fh,00eh,029h,03ah	;a82d   H(10)=H(10)+H(14):
	defb 048h,028h,00fh,020h,029h,0efh,011h	;a83f   H(32)=0
	defb 000h
l4940_fin:

; Vuelve a cargar los dibujos
l4950:	defw l4950_fin,4950		;a847   4950
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;a84b   FOR I=1 TO 500:
	defb 083h	;a857   NEXT
	defb 000h
l4950_fin:
l4960:	defw l4960_fin,4960		;a859   4960
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a85d   SETPAGE,3:
	defb 09fh,03ah	;a865   CLS:
	defb 0cfh,020h,022h,045h,02dh,030h,02eh,043h,04fh,04dh,022h,02ch,053h	;a867   BLOAD "E-0.COM",S
	defb 000h
l4960_fin:
l4970:	defw l4970_fin,4970		;a875   4970
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;a879   _BIRON(3,0,2,0)
	defb 000h
l4970_fin:
l4980:	defw l4980_fin,4980		;a889   4980
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a88d   SETPAGE,3:
	defb 09fh,03ah	;a895   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,031h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,046h	;a897   BLOAD "STAR1.COM",S,&H4600
	defb 000h
l4980_fin:
l4990:	defw l4990_fin,4990		;a8ab   4990
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,046h,02ch,014h,02ch,011h,029h	;a8af   _BIRON(3,&H4600,3,0)
	defb 000h
l4990_fin:
l5000:	defw l5000_fin,5000		;a8c1   5000
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,070h,029h,02ch,012h	;a8c5   COPY "WAPON.BG" TO (0,112),1
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;a8dd   5010
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;a8e1   SETPAGE,0
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;a8e9   5020
	defb 08bh,020h,048h,028h,00fh,014h,029h,0efh,012h,020h,0dah	;a8ed   IF H(20)=1 THEN
	defb 020h,0d6h,028h,00fh,0d8h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,00fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,00ch	;a8f8    COPY(216,0)-(231,15),1 TO (12,14),1
	defb 02ch,00fh,00eh,029h,02ch,012h	;a910
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;a917   5030
	defb 089h,020h,00eh,031h,001h	;a91b   GOTO 305
	defb 000h
l5030_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;a921   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;a925   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;a93b   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a93f   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;a948   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;a953   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;a957   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;a963   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;a970   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;a974   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;a97f   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;a983   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;a992   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;a9a1   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;a9a5   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;a9bd
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;a9d4   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;a9d8   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;a9e1   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;a9ea   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;a9f0   5170
	defb 083h	;a9f4   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;a9f6   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;a9fa   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;aa05   FOR I=1 TO 2000:
	defb 083h	;aa11   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;aa13   5176
	defb 05fh,043h,04ch,052h,053h,044h	;aa17   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;aa1e   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;aa22   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La senial rara: si se va, al barco pirata
l5300:	defw l5300_fin,5300		;aa2f   5300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b2h,0bch,0deh,0aeh,0b3h,0c3h,0deh,0ddh,0cah,0dfh	;aa33   '●●●● イシ゛ョウテ゛ンハ゜
	defb 000h
l5300_fin:
l5305:	defw l5305_fin,5305		;aa46   5305
	defb 05fh,053h,04fh,055h,054h,028h,00ch,021h,000h,029h	;aa4a   _SOUT(&H21)
	defb 000h
l5305_fin:
l5310:	defw l5310_fin,5310		;aa55   5310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;aa59   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,092h,09ch,0deh,08eh,093h,0e3h,0deh,0fdh,0eah,0dfh,086h,020h,0b7h,0ach,0afh,0c1h,09ch,0efh,09ch	;aa62   PRINT#1,"いし゛ょうて゛んは゜を キャッチしました。"
	defb 0e0h,0a1h,022h	;aa7a
	defb 000h
l5310_fin:
;     Has captado una senial extrania.
l5320:	defw l5320_fin,5320		;aa7e   5320
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;aa82   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,092h,09ch,0deh,08eh,093h,0e3h,0deh,0fdh,0eah,0dfh,0e9h,0eah,08fh,09ch,0fdh,099h,0deh,0fdh,0e6h	;aa8b   PRINT#1,"いし゛ょうて゛んは゜のはっしんけ゛んに むかいますか?"
	defb 020h,0f1h,096h,092h,0efh,09dh,096h,03fh,022h	;aaa3
	defb 000h
l5320_fin:
;     Vas hacia el origen de la senial?
l5330:	defw l5330_fin,5330		;aaad   5330
	defb 08dh,020h,00eh,008h,002h,03ah	;aab1   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;aab7   GOSUB 470
	defb 000h
l5330_fin:
l5340:	defw l5340_fin,5340		;aabd   5340
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;aac1   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,042h,004h	;aacf    1090
	defb 000h
l5340_fin:
l5350:	defw l5350_fin,5350		;aad4   5350
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;aad8   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09fh,0fah,0e3h,0deh,0eah,020h,092h,09ch,0deh,08eh,093h,0e3h,0deh,0fdh,0eah,0dfh,0e9h,0eah,08fh	;aae1   PRINT#1,"それて゛は いし゛ょうて゛んは゜のはっしんけ゛んに"
	defb 09ch,0fdh,099h,0deh,0fdh,0e6h,022h	;aaf9
	defb 000h
l5350_fin:
;     Pues hacia el origen de la senial
l5360:	defw l5360_fin,5360		;ab01   5360
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;ab05   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0f1h,096h,092h,0efh,09dh,0a1h,022h	;ab0e   PRINT#1,"むかいます。"
	defb 000h
l5360_fin:
;     vamos.
l5370:	defw l5370_fin,5370		;ab1b   5370
	defb 04dh,034h,0efh,016h,03ah	;ab1f   M4=5:
	defb 08dh,020h,00eh,07ch,015h	;ab24   GOSUB 5500
	defb 000h
l5370_fin:
l5380:	defw l5380_fin,5380		;ab2a   5380
	defb 08ah,020h,022h,04bh,041h,049h,02dh,049h,02eh,042h,041h,053h,022h	;ab2e   RUN "KAI-I.BAS"
	defb 000h
l5380_fin:

; El ladron del escudo: Tomaton Alfa
l5400:	defw l5400_fin,5400		;ab3c   5400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c4h,0cfh,0c4h,0b0h,0ddh,020h,0b1h,0d9h,0cch,0a7h	;ab40   '●●●● トマトーン アルファ
	defb 000h
l5400_fin:
l5410:	defw l5410_fin,5410		;ab53   5410
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;ab57   SETPAGE,3:
	defb 0cfh,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;ab5f   BLOAD"E-5.COM",S,&H4200
	defb 000h
l5410_fin:
l5420:	defw l5420_fin,5420		;ab70   5420
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,013h,02ch,011h,029h	;ab74   _BIRON(3,&H4200,2,0)
	defb 000h
l5420_fin:
l5425:	defw l5425_fin,5425		;ab86   5425
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;ab8a   SETPAGE,0
	defb 000h
l5425_fin:
l5430:	defw l5430_fin,5430		;ab92   5430
	defb 04dh,053h,024h,0efh,022h,0c4h,0cfh,0c4h,0b0h,0ddh,0b1h,0d9h,0cch,0a7h,022h	;ab96   MS$="トマトーンアルファ"
	defb 000h
l5430_fin:
;     Tomaton Alpha
l5435:	defw l5435_fin,5435		;aba6   5435
	defb 08ch,020h,00eh,0bdh,01fh	;abaa   RESTORE 8125
	defb 000h
l5435_fin:
l5440:	defw l5440_fin,5440		;abb0   5440
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;abb4   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;abbf   READ E(I):
	defb 083h,03ah	;abc6   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;abc8   READ XL,YL,LY
	defb 000h
l5440_fin:
l5450:	defw l5450_fin,5450		;abd3   5450
	defb 041h,0efh,015h,03ah	;abd7   A=4:
	defb 089h,020h,00eh,0f2h,008h	;abdb   GOTO 2290
	defb 000h
l5450_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;abe1   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;abe5   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;abfb   5505
	defb 08dh,020h,00eh,06ch,020h	;abff   GOSUB 8300
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;ac05   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;ac09   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;ac21
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;ac23   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;ac27   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;ac2f   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;ac33   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;ac4b
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;ac64   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;ac68   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;ac80
	defb 00fh,011h,029h	;ac98
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;ac9c   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;aca0   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;acb8
	defb 00fh,019h,029h	;acd0
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;acd4   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;acd8   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;acf0
	defb 00fh,021h,029h	;ad08
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;ad0c   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;ad10   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;ad1d   5580
	defb 0b4h,020h,023h,013h	;ad21   CLOSE #2
	defb 000h
l5580_fin:
l5590:	defw l5590_fin,5590		;ad26   5590
	defb 089h,020h,00eh,044h,016h	;ad2a   GOTO 5700
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;ad30   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;ad34   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;ad4a   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;ad4e   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;ad67   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;ad6b   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;ad73   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;ad77   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;ad8f
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;ada8   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;adac   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;adc4
	defb 00fh,011h,029h	;addc
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;ade0   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;ade4   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;adfc
	defb 00fh,019h,029h	;ae14
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;ae18   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;ae1c   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;ae34
	defb 00fh,021h,029h	;ae4c
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;ae50   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;ae54   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;ae61   5680
	defb 0b4h,020h,023h,013h	;ae65   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;ae6a   5690
	defb 08eh	;ae6e   RETURN
	defb 000h
l5690_fin:

; Baja al planeta
l5700:	defw l5700_fin,5700		;ae70   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0bch,0c6h,020h,0b5h,0d8h,0d9h	;ae74   '●●●● ホシニ オリル
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;ae84   5705
	defb 095h,020h,0a6h,020h,089h,020h,00eh,070h,017h	;ae88   ON ERROR GOTO 6000
	defb 000h
l5705_fin:
l5710:	defw l5710_fin,5710		;ae92   5710
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,058h,016h,02ch,00eh,062h,016h,02ch,00eh,06ch,016h,02ch,00eh,076h,016h,02ch,00eh	;ae96   ON M4 GOTO 5720,5730,5740,5750,5800
	defb 0a8h,016h	;aeae
	defb 000h
l5710_fin:
l5720:	defw l5720_fin,5720		;aeb1   5720
	defb 08ah,020h,022h,041h,04ch,04bh,02dh,054h,02eh,042h,041h,053h,022h	;aeb5   RUN "ALK-T.BAS"
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;aec3   5730
	defb 08ah,020h,022h,04fh,054h,04fh,02dh,054h,02eh,042h,041h,053h,022h	;aec7   RUN "OTO-T.BAS"
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;aed5   5740
	defb 08ah,020h,022h,053h,049h,05ah,02dh,054h,02eh,042h,041h,053h,022h	;aed9   RUN "SIZ-T.BAS"
	defb 000h
l5740_fin:
l5750:	defw l5750_fin,5750		;aee7   5750
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,032h,02eh,042h,041h,053h,022h	;aeeb   RUN "SPACE2.BAS"
	defb 000h
l5750_fin:

; En el barco pirata Valkyrie arregla todo el danio gratis
l5800:	defw l5800_fin,5800		;aefa   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cah,0deh,0d9h,0b7h,0d8h,0b0h	;aefe   '●●●● ハ゛ルキリー
	defb 000h
l5800_fin:
l5805:	defw l5805_fin,5805		;af0d   5805
	defb 08bh,020h,048h,028h,00fh,014h,029h,0efh,011h,020h,0dah	;af11   IF H(20)=0 THEN
	defb 020h,00eh,004h,015h	;af1c    5380
	defb 000h
l5805_fin:
l5810:	defw l5810_fin,5810		;af21   5810
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;af25   FOR I=0 TO 31
	defb 000h
l5810_fin:
l5820:	defw l5820_fin,5820		;af30   5820
	defb 0d6h,028h,00fh,0d0h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;af34   COPY(208,I*2)-(255,I*2+1),3 TO (48,48+I*2),0
	defb 020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;af4c
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;af5b   5830
	defb 083h	;af5f   NEXT
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;af61   5840
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;af65   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,091h,0fdh,0e0h,0eah,020h,095h,0fah,0e0h,0e1h,0e9h,020h,092h,0e9h,0e1h,0e9h,095h,0fdh,09ch,0deh	;af6e   PRINT#1,"あんたは おれたちの いのちのおんし゛んた゛。"
	defb 0fdh,0e0h,0deh,0a1h,022h	;af86
	defb 000h
l5840_fin:
;     Te debemos la vida.
l5850:	defw l5850_fin,5850		;af8c   5850
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;af90   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,086h,09ch,08dh,093h,0f8h,09dh,0f9h,096h,0f7h,0a4h,022h	;af99   PRINT#1,"モヒ゛ルシャーツをしゅうりするから、"
	defb 000h
l5850_fin:
;     Te vamos a reparar el Mobile Shirts:
l5860:	defw l5860_fin,5860		;afb2   5860
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;afb6   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,09fh,0fah,0efh,0e3h,0deh,020h,0f4h,09dh,0fdh,0e3h,0deh,092h,0e3h,098h,0fah,0a1h,022h	;afbf   PRINT#1,"それまて゛ やすんて゛いてくれ。"
	defb 000h
l5860_fin:
;     mientras tanto, descansa.
l5870:	defw l5870_fin,5870		;afd6   5870
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;afda   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;afe5   PRINT#1,USING"##%";H(2)
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;aff5   5880
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;aff9   IF H(2)<1 THEN
	defb 020h,00eh,00dh,017h	;b003    5901
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;b008   5890
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,013h,03ah	;b00c   H(2)=H(2)-2:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;b018   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;b022    H(2)=0
	defb 000h
l5890_fin:
l5900:	defw l5900_fin,5900		;b02a   5900
	defb 089h,020h,00eh,0eeh,016h	;b02e   GOTO 5870
	defb 000h
l5900_fin:
l5901:	defw l5901_fin,5901		;b034   5901
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;b038   FOR I=1 TO 500:
	defb 083h	;b044   NEXT
	defb 000h
l5901_fin:
l5902:	defw l5902_fin,5902		;b046   5902
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b9h,029h,02ch,011h,02ch,042h,046h	;b04a   LINE(16,161)-(239,185),0,BF
	defb 000h
l5902_fin:
l5903:	defw l5903_fin,5903		;b060   5903
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;b064   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0efh,0e0h,097h,0e3h,098h,0fah,0f6h,021h,022h	;b06d   PRINT#1,"またきてくれよ!"
	defb 000h
l5903_fin:
;     Vuelve cuando quieras!
l5910:	defw l5910_fin,5910		;b07c   5910
	defb 082h,020h,049h,0efh,00fh,01fh,020h,0d9h,020h,011h,020h,0dch,020h,0f2h,012h	;b080   FOR I=31 TO 0 STEP -1
	defb 000h
l5910_fin:
l5920:	defw l5920_fin,5920		;b090   5920
	defb 0d6h,028h,00fh,020h,02ch,00fh,018h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,04fh,02ch,00fh,018h,0f1h,049h,0f3h,013h,0f1h	;b094   COPY(32,24+I*2)-(79,24+I*2+1),3 TO (48,48+I*2),0
	defb 012h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;b0ac
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;b0c1   5930
	defb 083h,03ah	;b0c5   NEXT:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;b0c7   FOR I=1 TO 200:
	defb 083h	;b0d2   NEXT
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;b0d4   5940
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b0d8   LINE(16,161)-(239,192),0,BF
	defb 000h
l5940_fin:
l5941:	defw l5941_fin,5941		;b0ee   5941
	defb 05fh,053h,04fh,055h,054h,028h,017h,02ch,011h,029h	;b0f2   _SOUT(6,0)
	defb 000h
l5941_fin:
l5945:	defw l5945_fin,5945		;b0fd   5945
	defb 041h,0efh,0ddh,028h,011h,029h	;b101   A=USR(0)
	defb 000h
l5945_fin:
l5950:	defw l5950_fin,5950		;b108   5950
	defb 089h,020h,00eh,0f6h,004h	;b10c   GOTO 1270
	defb 000h
l5950_fin:

; Fallo del disco
l6000:	defw l6000_fin,6000		;b112   6000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h	;b116   '●●●● ERROR
	defb 000h
l6000_fin:
l6010:	defw l6010_fin,6010		;b124   6010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;b128   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,022h	;b131   PRINT#1,"テ゛ィスクエラーはっせい!!"
	defb 000h
l6010_fin:
;     Error de disco!
l6020:	defw l6020_fin,6020		;b146   6020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;b14a   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e5h,097h,08ch,020h,0eah,09ch,0deh,0efh,0f7h,0e5h,092h	;b153   PRINT#1,"テ゛ィスクをいれなきゃ はし゛まらないよ。"
	defb 0f6h,0a1h,022h	;b16b
	defb 000h
l6020_fin:
;     Sin meter el disco no hay nada que hacer.
l6030:	defw l6030_fin,6030		;b16f   6030
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;b173   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0f6h,093h,092h,0e3h,0deh,097h,0e0h,0f7h,020h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,095h,09ch,0e3h	;b17c   PRINT#1,"よういて゛きたら リターンキーをおしてね。"
	defb 0e8h,0a1h,022h	;b194
	defb 000h
l6030_fin:
;     Cuando este, pulsa RETURN.
l6040:	defw l6040_fin,6040		;b198   6040
	defb 0a7h,020h,00eh,0a2h,017h	;b19c   RESUME 6050
	defb 000h
l6040_fin:
l6050:	defw l6050_fin,6050		;b1a2   6050
	defb 041h,024h,0efh,0ech	;b1a6   A$=INKEY$
	defb 000h
l6050_fin:
l6060:	defw l6060_fin,6060		;b1ab   6060
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;b1af   IF A$=CHR$(13) THEN
	defb 020h,00eh,0c0h,017h	;b1bc    6080
	defb 000h
l6060_fin:
l6070:	defw l6070_fin,6070		;b1c1   6070
	defb 089h,020h,00eh,0a2h,017h	;b1c5   GOTO 6050
	defb 000h
l6070_fin:
l6080:	defw l6080_fin,6080		;b1cb   6080
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;b1cf   IF INKEY$<>"" THEN
	defb 020h,00eh,0c0h,017h	;b1d8    6080
	defb 000h
l6080_fin:
l6090:	defw l6090_fin,6090		;b1dd   6090
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;b1e1   LINE(16,161)-(239,192),0,BF
	defb 000h
l6090_fin:
l6100:	defw l6100_fin,6100		;b1f7   6100
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;b1fb   ON ERROR GOTO 0:
	defb 089h,020h,00eh,044h,016h	;b205   GOTO 5700
	defb 000h
l6100_fin:

; Colores y sprites
l8000:	defw l8000_fin,8000		;b20b   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,041h,043h,045h,031h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h	;b20f   '●●●● SPACE1 PALET DATA
	defb 041h	;b227
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;b229   8010
	defb 084h,020h,030h,02ch,030h,02ch,032h,02ch,020h,032h,02ch,031h,02ch,030h,02ch,020h,034h,02ch,031h,02ch,030h,02ch,020h,037h	;b22d   DATA 0,0,2, 2,1,0, 4,1,0, 7,4,0, 7,7,7, 5,0,0, 7,6,0, 7,5,6
	defb 02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;b245
	defb 030h,02ch,020h,037h,02ch,035h,02ch,036h	;b25d
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;b266   8020
	defb 084h,020h,036h,02ch,033h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;b26a   DATA 6,3,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;b282
	defb 030h	;b29a
	defb 000h
l8020_fin:
l8030:	defw l8030_fin,8030		;b29c   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;b2a0   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;b2b4   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;b2b8   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8040_fin:
l8050:	defw l8050_fin,8050		;b2d1   8050
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;b2d5   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8050_fin:

; Los cinco sitios
l8060:	defw l8060_fin,8060		;b2ed   8060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,052h,020h,04eh,041h,04dh,045h	;b2f1   '●●●● STAR NAME
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;b303   8070
	defb 084h,020h,0b1h,0d9h,0b6h,0d8h,09eh,092h,02ch,0b5h,0afh,0c4h,09eh,092h,02ch,0bch,0bdh,0deh,0b6h,0c6h,09eh,092h,02ch,0cdh	;b307   DATA アルカリせい,オットせい,シス゛カニせい,ヘソ,かいそ゛くせん
	defb 0bfh,02ch,096h,092h,09fh,0deh,098h,09eh,0fdh	;b31f
	defb 000h
l8070_fin:
;     Alcali
;     Otto ("Uy!")
;     Shizukani ("Silencio!")
;     Ombligo
;     Nave pirata

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8080:	defw l8080_fin,8080		;b329   8080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;b32d   '●●●● M.S DATA
	defb 000h
l8080_fin:

; ホイホイ: 20 puntos, ataque 50, defensa 20, falla el 40 %
l8100:	defw l8100_fin,8100		;b33e   8100
	defb 084h,020h,030h,02ch,032h,030h,02ch,035h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,032h,030h,02ch,020h	;b342   DATA 0,20,50,0,0,0,100,20, 0,-6, 0,0,0,40,         64,48,8
	defb 030h,02ch,02dh,036h,02ch,020h,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h	;b35a
	defb 036h,034h,02ch,034h,038h,02ch,038h	;b372
	defb 000h
l8100_fin:

; メクシラ: 25 puntos, ataque 90, defensa 30, falla el 25 %
l8110:	defw l8110_fin,8110		;b37a   8110
	defb 084h,020h,030h,02ch,032h,035h,02ch,039h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,033h,030h,02ch,031h	;b37e   DATA 0,25,90,0,0,0,100,30,10,-10,0,0,0,25,         52,56,7
	defb 030h,02ch,02dh,031h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,035h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h	;b396
	defb 035h,032h,02ch,035h,036h,02ch,037h	;b3ae
	defb 000h
l8110_fin:

; カッフー: 10 puntos, ataque 30, defensa 12, falla el 50 %
l8120:	defw l8120_fin,8120		;b3b6   8120
	defb 084h,020h,030h,02ch,031h,030h,02ch,033h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,030h,030h,02ch,031h,032h,02ch,02dh	;b3ba   DATA 0,10,30,0,0,0,100,12,-7,  0,0,0,0,50,         64,64,6
	defb 037h,02ch,020h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,035h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h,020h	;b3d2
	defb 036h,034h,02ch,036h,034h,02ch,036h	;b3ea
	defb 000h
l8120_fin:

; トマトーンアルファ: 500 puntos, ataque 600 y 620, defensa 800, falla el 30 %
l8125:	defw l8125_fin,8125		;b3f2   8125
	defb 084h,020h,030h,02ch,035h,030h,030h,02ch,036h,030h,030h,02ch,036h,032h,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,038h	;b3f6   DATA 0,500,600,620,0,0,30,800,0,0,1,100,1,30,      69,71,5
	defb 030h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,031h,030h,030h,02ch,031h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,020h	;b40e
	defb 036h,039h,02ch,037h,031h,02ch,035h	;b426
	defb 000h
l8125_fin:

; Los tres enemigos y el Tomaton Alfa, con 30 a 98 de ataque y el, 600
l8130:	defw l8130_fin,8130		;b42e   8130
	defb 084h,020h,0ceh,0b2h,0ceh,0b2h,02ch,0d2h,0b8h,0bch,0deh,0d7h,02ch,0b6h,0afh,0cch,0dfh,0b0h	;b432   DATA ホイホイ,メクシ゛ラ,カッフ゜ー
	defb 000h
l8130_fin:
;     Hoihoi
;     Mekujira
;     Kappuu ("Cup")

; Que dibujo tiene cada espada
l8200:	defw l8200_fin,8200		;b445   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;b449   '●●●● ソート゛ ノ カタチ
	defb 000h
l8200_fin:
l8210:	defw l8210_fin,8210		;b45c   8210
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;b460   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;b478
	defb 000h
l8210_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;b482   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;b486   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;b498   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;b49c   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;b4ac   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;b4b0   FOR I=1 TO 600:
	defb 083h	;b4bc   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;b4be   8330
	defb 05fh,043h,04ch,052h,053h,044h	;b4c2   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;b4c9   8340
	defb 08eh	;b4cd   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;b4cf
