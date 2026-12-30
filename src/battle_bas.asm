; RANDAR II - MSX2 (COMPILE, 1989) - BATTLE.BAS: el combate final, 343 lineas
; Es el fichero BATTLE.BAS. El mismo programa, solo en texto: src/battle.bas. Generado por tools/programa.py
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
;   C()   los dieciseis colores, para subirlos uno a uno hasta el blanco
;   D     el danio de un golpe, en %
;   D2    el danio antes del ultimo numero al azar
;   E()   el enemigo: 1 danio, 2 puntos que da, 3 ataque, 4 segundo ataque, 7 no lo lee nadie, 8 defensa, 9 lo que cambia contra un arma, 10 contra una espada, 11 cuanto pesa la correccion del arma, 12 de lo que deja, % de que sea un arma, 13 que arma, 14 % de fallar
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   J     cuentas
;   M4    el planeta en el que se esta
;   MS$   el nombre del enemigo
;   NA$   el nombre del jugador
;   Q     por que letra de la frase va, o en que columna
;   S1    no la lee nadie
;   S2    divide el danio, pero siempre vale 1
;   ST    hacia donde se empuja el mando, en los menus
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   T3    1 si se ha pulsado aceptar, 2 si se ha pulsado cancelar
;   TJ    si la frase se escribe de golpe o letra a letra
;   TS    no la lee nadie
;   V     que dibujo le toca a la espada
;   X     donde se pinta: columna
;   Y     donde se pinta: fila; o la opcion elegida

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; La pelea final
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ BATTLE.BAS ]
	defb 05bh,020h,042h,041h,054h,054h,04ch,045h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8052   30
	defb 03ah,08fh,0e6h	;8056   '
	defb 000h
l30_fin:

; Los dibujos de Dead Randar, el planeta y los menus. C guarda los colores para el final
l40:	defw l40_fin,40		;805a   40
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;805e   SETPAGE,3:
	defb 09fh,03ah	;8066   CLS:
	defb 0cfh,020h,022h,045h,02dh,04ch,041h,053h,054h,02eh,043h,04fh,04dh,022h,02ch,053h	;8068   BLOAD "E-LAST.COM",S
	defb 000h
l40_fin:
l45:	defw l45_fin,45		;8079   45
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;807d   _BIRON(3,0,2,0)
	defb 000h
l45_fin:
l50:	defw l50_fin,50		;808d   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8091   SETPAGE,3:
	defb 09fh,03ah	;8099   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,032h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,044h	;809b   BLOAD "STAR2.COM",S,&H4400
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;80af   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,044h,02ch,014h,02ch,011h,029h	;80b3   _BIRON(3,&H4400,3,0)
	defb 000h
l55_fin:
l56:	defw l56_fin,56		;80c5   56
	defb 0d6h,020h,022h,046h,02dh,043h,04fh,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h	;80c9   COPY "F-COM.BG" TO (0,0),1
	defb 000h
l56_fin:
l57:	defw l57_fin,57		;80e0   57
	defb 0d6h,020h,022h,057h,041h,050h,04fh,04eh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,00fh,070h,029h,02ch,012h	;80e4   COPY "WAPON.BG" TO (0,112),1
	defb 000h
l57_fin:
l60:	defw l60_fin,60		;80fc   60
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8100   SETPAGE,0
	defb 000h
l60_fin:
l80:	defw l80_fin,80		;8108   80
	defb 0cdh,0b7h,0efh,013h,03ah	;810c   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h,02ch,043h,028h,014h,02ch,00fh,00fh,029h	;8111   DIM H(35),E(15),C(3,15)
	defb 000h
l80_fin:

; Lee la partida, y el canal de las letras
l90:	defw l90_fin,90		;8127   90
	defb 08dh,020h,00eh,0e0h,015h	;812b   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;8131   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8135   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; La rutina que borra la ventana
l110:	defw l110_fin,110		;8143   110
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8147   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;814e   A=USR(0)
	defb 000h
l110_fin:

; Borra la ventana de los textos
l120:	defw l120_fin,120		;8155   120
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8159   LINE(16,161)-(239,192),0,BF
	defb 000h
l120_fin:

; Colores y sprites
l240:	defw l240_fin,240		;816f   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8173   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8186   250
	defb 08ch,020h,00eh,05eh,01fh	;818a   RESTORE 8030
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;8190   260
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;8194   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;819e   B$=""
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;81a4   270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;81a8   FOR I=1 TO 8
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;81b2   280
	defb 087h,020h,041h,024h,03ah	;81b6   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;81bb   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;81d1   290
	defb 083h,03ah	;81d5   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;81d7   SPRITE$(J)=B$
	defb 000h
l290_fin:

; Siguiente sprite
l300:	defw l300_fin,300		;81e0   300
	defb 083h	;81e4   NEXT
	defb 000h
l300_fin:

; La musica, y a elegir destino
l320:	defw l320_fin,320		;81e6   320
	defb 03ah,08fh,0e6h	;81ea   '
	defb 000h
l320_fin:

; Los dieciseis colores
l330:	defw l330_fin,330		;81ee   330
	defb 08ch,020h,00eh,040h,01fh	;81f2   RESTORE 8000
	defb 000h
l330_fin:

; Lee los colores y los apunta
l340:	defw l340_fin,340		;81f8   340
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00fh	;81fc   FOR I=0 TO 15
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8207   350
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;820b   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;8213   COLOR=(I,A,B,C)
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;821f   360
	defb 043h,028h,012h,02ch,049h,029h,0efh,041h,03ah	;8223   C(1,I)=A:
	defb 043h,028h,013h,02ch,049h,029h,0efh,042h,03ah	;822c   C(2,I)=B:
	defb 043h,028h,014h,02ch,049h,029h,0efh,043h	;8235   C(3,I)=C
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;823e   370
	defb 083h	;8242   NEXT
	defb 000h
l370_fin:
l400:	defw l400_fin,400		;8244   400
	defb 089h,020h,00eh,008h,002h	;8248   GOTO 520
	defb 000h
l400_fin:

; El menu de la nave
l470:	defw l470_fin,470		;824e   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;8252   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8264   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8268   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8274   490
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;8278   COPY(176,48)-(239,155),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8290
	defb 000h
l490_fin:

; Cierra el menu
l500:	defw l500_fin,500		;8297   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;829b   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;82b1   510
	defb 08eh	;82b5   RETURN
	defb 000h
l510_fin:

; El Planeta Oscuro estalla
l520:	defw l520_fin,520		;82b7   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b1h,0ddh,0bah,0b8h,0beh,0b2h,020h,0cah,0deh,0b8h,0cah,0c2h	;82bb   '●●●● アンコクセイ ハ゛クハツ
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;82d0   530
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h,02ch	;82d4   COPY(0,112)-(31,143),3 TO (40,40),3
	defb 00fh,028h,029h,02ch,014h	;82ec
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;82f2   540
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;82f6   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;830e
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8313   550
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;8317   FOR J=1 TO 12
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8322   560
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,029h,03ah	;8326   X=INT(RND(1)*5):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,029h	;8334   Y=INT(RND(1)*5)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8342   570
	defb 0d6h,028h,058h,0f3h,015h,0f1h,00fh,02eh,02ch,059h,0f3h,015h,0f1h,00fh,032h,029h,0f2h,028h,058h,0f3h,015h,0f1h,00fh,04dh	;8346   COPY(X*4+46,Y*4+50)-(X*4+77,Y*4+81),0 TO (112,80),1
	defb 02ch,059h,0f3h,015h,0f1h,00fh,051h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;835e
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;8375   580
	defb 058h,0efh,058h,0f3h,015h,0f1h,00fh,02eh,03ah	;8379   X=X*4+46:
	defb 059h,0efh,059h,0f3h,015h,0f1h,00fh,032h,03ah	;8382   Y=Y*4+50:
	defb 08dh,020h,00eh,05ch,00dh	;838b   GOSUB 3420
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8391   590
	defb 083h	;8395   NEXT
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8397   600
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;839b   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;83a6   A=USR(0)
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;83ad   610
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;83b1   FOR I=1 TO 600:
	defb 083h	;83bd   NEXT
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;83bf   620
	defb 05fh,053h,04fh,055h,054h,028h,01ah,02ch,011h,029h	;83c3   _SOUT(9,0)
	defb 000h
l620_fin:

; Dead Randar aparece a rayas, y luego se abre desde el centro
l900:	defw l900_fin,900		;83ce   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0deh,0afh,0c4h,0deh,0d7h,0ddh,0c0h,0deh,0b0h,020h,0c4h,0b3h,0bch,0deh,0aeh	;83d2   '●●●● テ゛ット゛ランタ゛ー トウシ゛ョウ
	defb 0b3h	;83ea
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;83ec   910
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,045h	;83f0   FOR I=0 TO 69
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;83fb   920
	defb 0afh,028h,00fh,026h,02ch,00fh,027h,0f1h,049h,029h,0f2h,028h,00fh,06fh,02ch,00fh,027h,0f1h,049h,029h,02ch,011h	;83ff   LINE(38,39+I)-(111,39+I),0
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8416   930
	defb 0d6h,028h,019h,02ch,049h,029h,0f2h,028h,00fh,04fh,02ch,049h,0f1h,018h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,026h,02ch	;841a   COPY(8,I)-(79,I+7),2 TO (38,40+I),0
	defb 00fh,028h,0f1h,049h,029h,02ch,011h	;8432
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;843a   940
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;843e   FOR J=1 TO 10:
	defb 083h,020h,04ah,02ch,049h	;8449   NEXT J,I
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;844f   950
	defb 082h,020h,049h,0efh,00fh,06ch,020h,0d9h,020h,00fh,073h	;8453   FOR I=108 TO 115
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;845f   960
	defb 0afh,028h,00fh,028h,02ch,049h,029h,0f2h,028h,00fh,06fh,02ch,049h,029h,02ch,011h,03ah	;8463   LINE(40,I)-(111,I),0:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8474   FOR J=1 TO 20:
	defb 083h,020h,04ah,02ch,049h	;847f   NEXT J,I
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8485   970
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,050h	;8489   FOR I=0 TO 80
	defb 000h
l970_fin:
l975:	defw l975_fin,975		;8494   975
	defb 0afh,028h,00fh,01dh,0f1h,049h,02ch,00fh,028h,029h,0f2h,028h,00fh,01dh,0f1h,049h,02ch,00fh,072h,029h,02ch,011h	;8498   LINE(29+I,40)-(29+I,114),0
	defb 000h
l975_fin:
l980:	defw l980_fin,980		;84af   980
	defb 0afh,028h,00fh,028h,02ch,00fh,078h,0f2h,049h,029h,0f2h,028h,00fh,077h,02ch,00fh,078h,0f2h,049h,029h,02ch,011h	;84b3   LINE(40,120-I)-(119,120-I),0
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;84ca   990
	defb 0d6h,028h,049h,02ch,011h,029h,0f2h,028h,049h,0f1h,018h,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,01eh,0f1h	;84ce   COPY(I,0)-(I+7,79),2 TO (30+I,40),0
	defb 049h,02ch,00fh,028h,029h,02ch,011h	;84e6
	defb 000h
l990_fin:
l995:	defw l995_fin,995		;84ee   995
	defb 0d6h,028h,011h,02ch,00fh,048h,0f2h,049h,029h,0f2h,028h,00fh,04fh,02ch,00fh,04fh,0f2h,049h,029h,02ch,013h,020h,0d9h,020h	;84f2   COPY(0,72-I)-(79,79-I),2 TO (30,112-I),0
	defb 028h,00fh,01eh,02ch,00fh,070h,0f2h,049h,029h,02ch,011h	;850a
	defb 000h
l995_fin:
l1000:	defw l1000_fin,1000		;8516   1000
	defb 083h	;851a   NEXT
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;851c   1010
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,026h	;8520   FOR I=0 TO 38
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;852b   1020
	defb 0d6h,028h,00fh,027h,0f2h,049h,02ch,00fh,027h,0f2h,049h,029h,0f2h,028h,00fh,029h,0f1h,049h,02ch,00fh,029h,0f1h,049h,029h	;852f   COPY(39-I,39-I)-(41+I,41+I),2 TO (69-I,79-I),0,TPSET
	defb 02ch,013h,020h,0d9h,020h,028h,00fh,045h,0f2h,049h,02ch,00fh,04fh,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h	;8547
	defb 000h
l1020_fin:

; El jefe aparece desde el centro, creciendo
l1030:	defw l1030_fin,1030		;855d   1030
	defb 083h	;8561   NEXT
	defb 000h
l1030_fin:

; "Quien eres?" - "Yo soy Dead Randar"
l1040:	defw l1040_fin,1040		;8563   1040
	defb 042h,024h,0efh,022h,0e5h,0a4h,0e5h,0e6h,0f3h,0e9h,0e0h,0deh,021h,045h,022h,03ah	;8567   B$="な、なにものた゛!E":
	defb 08dh,020h,00eh,008h,007h,03ah	;8577   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;857d   GOSUB 6500
	defb 000h
l1040_fin:
;     Q-quien eres?
l1050:	defw l1050_fin,1050		;8583   1050
	defb 042h,024h,0efh,022h,044h,0fch,0e0h,09ch,0eah,020h,0c3h,0deh,0afh,0c4h,0deh,0d7h,0ddh,0c0h,0deh,0b0h,0a1h,052h,0f6h,098h	;8587   B$="Dわたしは テ゛ット゛ランタ゛ー。Rよくもアンコクせいを はかいしてくれたな。Rおまえには わたしからちょくせつ、しをあたえてやろう。Rハッハッハッ!E"
	defb 0f3h,0b1h,0ddh,0bah,0b8h,09eh,092h,086h,020h,0eah,096h,092h,09ch,0e3h,098h,0fah,0e0h,0e5h,0a1h,052h,095h,0efh,094h,0e6h	;859f
	defb 0eah,020h,0fch,0e0h,09ch,096h,0f7h,0e1h,08eh,098h,09eh,0e2h,0a4h,09ch,086h,091h,0e0h,094h,0e3h,0f4h,0fbh,093h,0a1h,052h	;85b7
	defb 0cah,0afh,0cah,0afh,0cah,0afh,021h,045h,022h	;85cf
	defb 000h
l1050_fin:
;     Soy Dead Randar. / Te has atrevido a destruir Ankoku. / Te voy a matar yo en persona. / Ja, ja, ja!
l1060:	defw l1060_fin,1060		;85d9   1060
	defb 08dh,020h,00eh,008h,007h,03ah	;85dd   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;85e3   GOSUB 6500
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;85e9   1070
	defb 042h,024h,0efh,022h,097h,09bh,0efh,096h,0deh,020h,095h,0fdh,0e5h,0e0h,0e1h,086h,0e2h,0fah,09bh,08fh,0e0h,020h,0e1h,08eh	;85ed   B$="きさまか゛ おんなたちをつれさった ちょうほんにんか!Rおのれぇぇぇぇぇ、せいき゛のいかりを うけてみよっ!!E"
	defb 093h,0eeh,0fdh,0e6h,0fdh,096h,021h,052h,095h,0e9h,0fah,08ah,08ah,08ah,08ah,08ah,0a4h,09eh,092h,097h,0deh,0e9h,092h,096h	;8605
	defb 0f8h,086h,020h,093h,099h,0e3h,0f0h,0f6h,08fh,021h,021h,045h,022h	;861d
	defb 000h
l1070_fin:
;     Asi que tu te llevaste a las mujeres! / Malditoooo, vas a probar la ira de la justicia!
l1075:	defw l1075_fin,1075		;862b   1075
	defb 05fh,053h,04fh,055h,054h,028h,00ch,005h,000h,02ch,011h,029h	;862f   _SOUT(&H5,0)
	defb 000h
l1075_fin:
l1080:	defw l1080_fin,1080		;863c   1080
	defb 08dh,020h,00eh,008h,007h,03ah	;8640   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;8646   GOSUB 6500
	defb 000h
l1080_fin:

; Guarda su dibujo limpio para poder borrar
l1090:	defw l1090_fin,1090		;864c   1090
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,011h,029h	;8650   COPY(0,0)-(79,79),2 TO (0,0),3
	defb 02ch,014h	;8668
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;866b   1100
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,018h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,018h	;866f   COPY(160,24)-(183,47),2 TO (24,48),3
	defb 02ch,00fh,030h,029h,02ch,014h	;8687
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;868e   1110
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8692   SETPAGE,3:
	defb 0afh,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;869a   LINE(0,80)-(79,211),0,BF
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;86af   1120
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;86b3   SETPAGE,0
	defb 000h
l1120_fin:
l1200:	defw l1200_fin,1200		;86bb   1200
	defb 089h,020h,00eh,08eh,008h	;86bf   GOTO 2190
	defb 000h
l1200_fin:

; Sobra: es lo del barco pirata
l1300:	defw l1300_fin,1300		;86c5   1300   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,020h,0b1h,0afh,0cch,0dfh	;86c9   '●●●● テキ セット アッフ゜
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;86dd   1310   (no se llega nunca)
	defb 041h,0efh,011h,03ah	;86e1   A=0:
	defb 04ah,0efh,015h,03ah	;86e5   J=4:
	defb 089h,020h,00eh,03ch,005h	;86e9   GOTO 1340
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;86ef   1320   (no se llega nunca)
	defb 041h,0efh,012h,03ah	;86f3   A=1:
	defb 04ah,0efh,016h,03ah	;86f7   J=5:
	defb 089h,020h,00eh,03ch,005h	;86fb   GOTO 1340
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8701   1330   (no se llega nunca)
	defb 041h,0efh,013h,03ah	;8705   A=2:
	defb 04ah,0efh,015h	;8709   J=4
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;870d   1340   (no se llega nunca)
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ah	;8711   FOR I=0 TO J
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;871b   1350   (no se llega nunca)
	defb 0d6h,028h,00fh,018h,02ch,00fh,060h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;871f   COPY(24,96-I*16)-(87,111),3 TO (40,120-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8737
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8748   1360   (no se llega nunca)
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,00fh,0f1h,049h,0f3h	;874c   COPY(A*64,0)-(A*64+63,15+I*16),2 TO (40,120-I*16),0,TPSET
	defb 00fh,010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h	;8764
	defb 0c2h	;877c
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;877e   1370   (no se llega nunca)
	defb 083h	;8782   NEXT
	defb 000h
l1370_fin:
l1371:	defw l1371_fin,1371		;8784   1371   (no se llega nunca)
	defb 095h,020h,041h,0f1h,012h,020h,089h,020h,00eh,05fh,005h,02ch,00eh,064h,005h,02ch,00eh,06eh,005h	;8788   ON A+1 GOTO 1375,1380,1390
	defb 000h
l1371_fin:
l1375:	defw l1375_fin,1375		;879c   1375   (no se llega nunca)
	defb 0d6h,028h,00fh,018h,02ch,00fh,068h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;87a0   COPY(24,104-I*16)-(87,111),3 TO (40,128-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;87b8
	defb 000h
l1375_fin:
l1376:	defw l1376_fin,1376		;87c9   1376   (no se llega nunca)
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,018h,0f1h,049h,0f3h,00fh	;87cd   COPY(A*64,0)-(A*64+63,7+I*16),2 TO (40,128-I*16),0,TPSET:
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;87e5
	defb 03ah	;87fd
	defb 089h,020h,00eh,078h,005h	;87fe   GOTO 1400
	defb 000h
l1376_fin:
l1380:	defw l1380_fin,1380		;8804   1380   (no se llega nunca)
	defb 0d6h,028h,00fh,018h,02ch,00fh,06ah,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;8808   COPY(24,106-I*16)-(87,111),3 TO (40,130-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,082h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8820
	defb 000h
l1380_fin:
l1385:	defw l1385_fin,1385		;8831   1385   (no se llega nunca)
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,012h,0f1h,049h,0f3h,00fh	;8835   COPY(A*64,0)-(A*64+63,1+I*16),2 TO (40,130-I*16),0,TPSET:
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,082h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;884d
	defb 03ah	;8865
	defb 089h,020h,00eh,078h,005h	;8866   GOTO 1400
	defb 000h
l1385_fin:
l1390:	defw l1390_fin,1390		;886c   1390   (no se llega nunca)
	defb 0d6h,028h,00fh,018h,02ch,00fh,064h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;8870   COPY(24,100-I*16)-(87,111),3 TO (40,124-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,07ch,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8888
	defb 000h
l1390_fin:
l1395:	defw l1395_fin,1395		;8899   1395   (no se llega nunca)
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,014h,0f1h,049h,0f3h,00fh	;889d   COPY(A*64,0)-(A*64+63,3+I*16),2 TO (40,124-I*16),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,07ch,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;88b5
	defb 000h
l1395_fin:
l1400:	defw l1400_fin,1400		;88ce   1400   (no se llega nunca)
	defb 041h,0efh,041h,0f1h,012h,03ah	;88d2   A=A+1:
	defb 054h,04ah,0efh,054h,04ah,0f1h,012h,03ah	;88d8   TJ=TJ+1:
	defb 089h,020h,00eh,08eh,008h	;88e0   GOTO 2190
	defb 000h
l1400_fin:

; Dice una frase. Con D habla el, y se le mueve la boca
l1800:	defw l1800_fin,1800		;88e6   1800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;88ea   '●●●● メッセーシ゛ フ゜ット
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;88fe   1810
	defb 051h,0efh,012h,03ah	;8902   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;8906   X=16:
	defb 059h,0efh,00fh,0a1h,03ah	;890b   Y=161:
	defb 054h,04ah,0efh,011h	;8910   TJ=0
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;8915   1820
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;8919   A$=MID$(B$,Q,1)
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;8927   1830
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;892b   IF A$="E" THEN
	defb 020h,08eh	;8935    RETURN
	defb 000h
l1830_fin:
l1835:	defw l1835_fin,1835		;8938   1835
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;893c   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;8946    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;894d   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;8952   Y=Y+8:
	defb 089h,020h,00eh,076h,007h	;8958   GOTO 1910
	defb 000h
l1835_fin:
l1836:	defw l1836_fin,1836		;895e   1836
	defb 08bh,020h,041h,024h,0efh,022h,044h,022h,020h,0dah	;8962   IF A$="D" THEN
	defb 020h,058h,0efh,019h,03ah	;896c    X=8:
	defb 054h,04ah,0efh,012h,03ah	;8971   TJ=1:
	defb 089h,020h,00eh,03ah,007h	;8976   GOTO 1850
	defb 000h
l1836_fin:
l1837:	defw l1837_fin,1837		;897c   1837
	defb 08bh,020h,054h,04ah,0efh,012h,020h,0dah	;8980   IF TJ=1 THEN
	defb 020h,0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,017h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,036h	;8988    COPY(160,0)-(183,23),2 TO (54,88),0:
	defb 02ch,00fh,058h,029h,02ch,011h,03ah	;89a0
	defb 08dh,020h,00eh,06ch,007h	;89a7   GOSUB 1900
	defb 000h
l1837_fin:
l1840:	defw l1840_fin,1840		;89ad   1840
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;89b1   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;89ba   PRINT#1,A$
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;89c1   1850
	defb 051h,0efh,051h,0f1h,012h,03ah	;89c5   Q=Q+1:
	defb 058h,0efh,058h,0f1h,019h	;89cb   X=X+8
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;89d1   1860
	defb 08bh,020h,054h,04ah,0efh,012h,020h,0dah	;89d5   IF TJ=1 THEN
	defb 020h,0d6h,028h,00fh,018h,02ch,00fh,030h,029h,0f2h,028h,00fh,02fh,02ch,00fh,047h,029h,02ch,013h,020h,0d9h,020h,028h,00fh	;89dd    COPY(24,48)-(47,71),2 TO (54,88),0:
	defb 036h,02ch,00fh,058h,029h,02ch,011h,03ah	;89f5
	defb 08dh,020h,00eh,06ch,007h	;89fd   GOSUB 1900
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;8a03   1870
	defb 089h,020h,00eh,01ch,007h	;8a07   GOTO 1820
	defb 000h
l1870_fin:
l1900:	defw l1900_fin,1900		;8a0d   1900
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,014h,03ah	;8a11   FOR I=1 TO 20:
	defb 083h,03ah	;8a1c   NEXT:
	defb 08eh	;8a1e   RETURN
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8a20   1910
	defb 08bh,020h,059h,0f0h,0eeh,00fh,0c1h,020h,0dah	;8a24   IF Y<>193 THEN
	defb 020h,00eh,01ch,007h	;8a2d    1820
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;8a32   1920
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c1h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;8a36   COPY(16,169)-(239,193),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;8a4e
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;8a55   1930
	defb 0afh,028h,00fh,010h,02ch,00fh,0b9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8a59   LINE(16,185)-(239,192),0,BF
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;8a6f   1940
	defb 059h,0efh,059h,0f2h,019h,03ah	;8a73   Y=Y-8:
	defb 089h,020h,00eh,01ch,007h	;8a79   GOTO 1820
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;8a7f   1950
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh,03ah	;8a83   FOR J=1 TO 30:
	defb 083h,03ah	;8a8e   NEXT:
	defb 08eh	;8a90   RETURN
	defb 000h
l1950_fin:

; Los botones
l2030:	defw l2030_fin,2030		;8a92   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8a96   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8aad   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8ab1   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8ac3    T3=1:
	defb 089h,020h,00eh,016h,008h	;8ac9   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8acf   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8ad3   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8ae8    T3=2:
	defb 089h,020h,00eh,016h,008h	;8aee   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8af4   2060
	defb 054h,033h,0efh,011h,03ah	;8af8   T3=0:
	defb 08eh	;8afd   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8aff   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8b03   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8b0c    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8b11   2080
	defb 08eh	;8b15   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8b17   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8b1b   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8b33
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8b39   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8b3d   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8b4e   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8b52   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8b5b    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8b60   2120
	defb 08eh	;8b64   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8b66   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8b6a   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8b78    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8b7f   GOTO 2160
	defb 000h
l2130_fin:

; Cursores en un menu de cuatro
l2140:	defw l2140_fin,2140		;8b85   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,015h,020h,0dah	;8b89   IF ST=5 AND Y<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8b97    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8b9e   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8ba4   2150
	defb 08eh	;8ba8   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8baa   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8bae   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8bc5   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8bc9   FOR I=1 TO 10:
	defb 083h,03ah	;8bd4   NEXT:
	defb 08eh	;8bd6   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8bd8   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8bdc   '
	defb 000h
l2180_fin:

; Los numeros de la pelea
l2190:	defw l2190_fin,2190		;8be0   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8be4   '●●●● BATTLE
	defb 000h
l2190_fin:
l2210:	defw l2210_fin,2210		;8bf3   2210
	defb 04dh,053h,024h,0efh,022h,0c3h,0deh,0afh,0c4h,0deh,0ddh,0c0h,0deh,0b0h,022h	;8bf7   MS$="テ゛ット゛ンタ゛ー"
	defb 000h
l2210_fin:
;     Dead Ndar (mal escrito)
l2260:	defw l2260_fin,2260		;8c07   2260
	defb 08ch,020h,00eh,090h,01fh	;8c0b   RESTORE 8080
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8c11   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8c15   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8c20   READ E(I):
	defb 083h	;8c27   NEXT
	defb 000h
l2270_fin:
l2290:	defw l2290_fin,2290		;8c29   2290
	defb 08dh,020h,00eh,0f4h,001h	;8c2d   GOSUB 500
	defb 000h
l2290_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2370:	defw l2370_fin,2370		;8c33   2370
	defb 054h,053h,0efh,011h,03ah	;8c37   TS=0:
	defb 053h,031h,0efh,012h,03ah	;8c3c   S1=1:
	defb 053h,032h,0efh,012h,03ah	;8c41   S2=1:
	defb 042h,041h,0efh,012h	;8c46   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;8c4b   2380
	defb 03ah,08fh,0e6h	;8c4f   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;8c53   2390
	defb 03ah,08fh,0e6h	;8c57   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;8c5b   2430
	defb 08dh,020h,00eh,0f4h,001h	;8c5f   GOSUB 500
	defb 000h
l2430_fin:

; El menu de la pelea
l2440:	defw l2440_fin,2440		;8c65   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8c69   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;8c81
	defb 000h
l2440_fin:

; El menu
l2450:	defw l2450_fin,2450		;8c88   2450
	defb 0d6h,028h,011h,02ch,00fh,018h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;8c8c   COPY(0,24)-(63,63),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8ca4
	defb 000h
l2450_fin:

; El menu de la pelea
l2460:	defw l2460_fin,2460		;8caa   2460
	defb 059h,0efh,012h,03ah	;8cae   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8cb2   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2470:	defw l2470_fin,2470		;8cc9   2470
	defb 03ah,08fh,0e6h	;8ccd   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;8cd1   2480
	defb 08dh,020h,00eh,02ah,008h	;8cd5   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;8cdb   2490
	defb 08dh,020h,00eh,0eeh,007h	;8cdf   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;8ce5   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;8ce9   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;8cfe   2510
	defb 08dh,020h,00eh,0d6h,001h	;8d02   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;8d08   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;8d0c   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;8d22   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;8d26   '●● ニケ゛ル
	defb 000h
l2530_fin:

; "Si huyes ahora, estas loco"
l2560:	defw l2560_fin,2560		;8d31   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8d35   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09ah,09ah,0e3h,0deh,0e6h,099h,0deh,0e0h,0f7h,020h,091h,0fdh,0e0h,0eah,020h,095h,096h,09ch,092h	;8d3e   PRINT#1,"ここて゛にけ゛たら あんたは おかしい!!"
	defb 021h,021h,022h	;8d56
	defb 000h
l2560_fin:
;     Huir ahora seria de locos!!

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;8d5a   2570
	defb 089h,020h,00eh,008h,011h	;8d5e   GOTO 4360
	defb 000h
l2570_fin:

; El disparo: el saca el escudo
l2600:	defw l2600_fin,2600		;8d64   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;8d68   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;8d72   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8d76   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;8d7f   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;8d92   2615
	defb 08dh,020h,00eh,0e4h,00ch,03ah	;8d96   GOSUB 3300:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;8d9c   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;8da7   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;8dab   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;8dc3
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;8dca   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;8dce   FOR I=0 TO 5
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;8dd8   2640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,00fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h	;8ddc   COPY(0,128)-(15,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;8df4
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;8e05   2650
	defb 083h,03ah	;8e09   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h	;8e0b   COPY(16,128)-(31,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;8e23
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;8e35   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;8e39   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;8e43   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b1h,0f2h,049h	;8e47   COPY(160-I*16,128-I*16)-(177-I*16,145-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,091h,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;8e5f
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8e77
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;8e84   2680
	defb 083h	;8e88   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;8e8a   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;8e8e   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;8e98   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;8e9c   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;8eb4
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;8ebb   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;8ebf   COPY(32+I*16,128)-(47+I*16,143),1 TO (64,72),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;8ed7
	defb 000h
l2710_fin:
l2730:	defw l2730_fin,2730		;8eeb   2730
	defb 083h	;8eef   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;8ef1   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;8ef5   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;8f0d
	defb 000h
l2740_fin:
l2745:	defw l2745_fin,2745		;8f14   2745
	defb 08dh,020h,00eh,016h,00dh	;8f18   GOSUB 3350
	defb 000h
l2745_fin:
l2750:	defw l2750_fin,2750		;8f1e   2750
	defb 089h,020h,00eh,08ch,00fh	;8f22   GOTO 3980
	defb 000h
l2750_fin:

; El espadazo: tambien lo para
l3000:	defw l3000_fin,3000		;8f28   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;8f2c   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;8f37   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;8f3b   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;8f44    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;8f49   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8f4d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;8f56   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;8f6b   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.
l3030:	defw l3030_fin,3030		;8f71   3030
	defb 08ch,020h,00eh,008h,020h	;8f75   RESTORE 8200
	defb 000h
l3030_fin:
l3035:	defw l3035_fin,3035		;8f7b   3035
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;8f7f   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;8f8d   READ V:
	defb 083h	;8f91   NEXT
	defb 000h
l3035_fin:
l3040:	defw l3040_fin,3040		;8f93   3040
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8f97   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;8fa0   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3040_fin:
;     ataca!
l3045:	defw l3045_fin,3045		;8fb3   3045
	defb 08dh,020h,00eh,0e4h,00ch,03ah	;8fb7   GOSUB 3300:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;8fbd   _SOUT(&H26)
	defb 000h
l3045_fin:
l3050:	defw l3050_fin,3050		;8fc8   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;8fcc   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;8fe4
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;8feb   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;8fef   COPY(192,V*16)-(207,V*16+15),2 TO (80,56),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9007
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9018   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;901c   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9034
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;903b   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;903f   COPY(208,V*16)-(223,V*16+15),2 TO (64,72),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9057
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9068   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;906c   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9084
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;908b   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;908f   COPY(224,V*16)-(239,V*16+15),2 TO (48,88),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;90a7
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;90b8   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;90bc   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;90d4
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;90de   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;90e2   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;90fa
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9101   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9105   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;911d
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9124   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9128   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9140
	defb 000h
l3140_fin:
l3150:	defw l3150_fin,3150		;914a   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;914e   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9166
	defb 000h
l3150_fin:
l3155:	defw l3155_fin,3155		;916d   3155
	defb 08dh,020h,00eh,016h,00dh	;9171   GOSUB 3350
	defb 000h
l3155_fin:
l3290:	defw l3290_fin,3290		;9177   3290
	defb 089h,020h,00eh,08ch,00fh	;917b   GOTO 3980
	defb 000h
l3290_fin:

; El escudo de Dead Randar sube y baja
l3300:	defw l3300_fin,3300		;9181   3300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,09ch,0b0h,0f9h,0e4h,0deh,020h,04fh,04eh	;9185   '●●●● しーると゛ ON
	defb 000h
l3300_fin:
l3310:	defw l3310_fin,3310		;9196   3310
	defb 0d6h,028h,00fh,078h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,046h,02ch	;919a   COPY(120,0)-(159,79),2 TO (70,40),0
	defb 00fh,028h,029h,02ch,011h	;91b2
	defb 000h
l3310_fin:
l3315:	defw l3315_fin,3315		;91b8   3315
	defb 08dh,020h,00eh,09eh,007h	;91bc   GOSUB 1950
	defb 000h
l3315_fin:
l3320:	defw l3320_fin,3320		;91c2   3320
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,027h,02ch,00fh,08fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,046h,02ch	;91c6   COPY(0,80)-(39,143),2 TO (70,56),0
	defb 00fh,038h,029h,02ch,011h	;91de
	defb 000h
l3320_fin:
l3330:	defw l3330_fin,3330		;91e4   3330
	defb 08eh	;91e8   RETURN
	defb 000h
l3330_fin:
l3350:	defw l3350_fin,3350		;91ea   3350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,09ch,0b0h,0f9h,0e4h,0deh,020h,04fh,046h,046h	;91ee   '●●●● しーると゛ OFF
	defb 000h
l3350_fin:
l3360:	defw l3360_fin,3360		;9200   3360
	defb 0d6h,028h,00fh,078h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,046h,02ch	;9204   COPY(120,0)-(159,79),2 TO (70,40),0
	defb 00fh,028h,029h,02ch,011h	;921c
	defb 000h
l3360_fin:
l3365:	defw l3365_fin,3365		;9222   3365
	defb 08dh,020h,00eh,09eh,007h	;9226   GOSUB 1950
	defb 000h
l3365_fin:
l3370:	defw l3370_fin,3370		;922c   3370
	defb 0d6h,028h,00fh,028h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,046h,02ch	;9230   COPY(40,0)-(79,79),2 TO (70,40),0
	defb 00fh,028h,029h,02ch,011h	;9248
	defb 000h
l3370_fin:

; Repone el dibujo del jefe
l3380:	defw l3380_fin,3380		;924e   3380
	defb 08eh	;9252   RETURN
	defb 000h
l3380_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;9254   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;9258   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;926a   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;926e   _SOUT(&H2E)
	defb 000h
l3425_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3430:	defw l3430_fin,3430		;9279   3430
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h,019h	;927d   COPY(0,160)-(15,175),1 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;9295
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;92a0   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;92a4   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;92bc
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;92c1   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,027h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h	;92c5   COPY(16,160)-(39,183),1 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;92dd
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;92e9   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;92ed   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9305
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;930a   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;930e   COPY(40,160)-(71,191),1 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9326
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;932e   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9332   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;934a
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;934f   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9353   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;935e   3520
	defb 08eh	;9362   RETURN
	defb 000h
l3520_fin:

; Su ataque: el Bright Limit
l3530:	defw l3530_fin,3530		;9364   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;9368   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;9379   3540
	defb 042h,024h,0efh,022h,044h,09ah,0e9h,0cch,0deh,0d7h,0b2h,0c4h,0d8h,0d0h,0afh,0c4h,086h,020h,093h,099h,0e3h,0f0h,0f6h,08fh	;937d   B$="Dこのフ゛ライトリミットを うけてみよっ!E"
	defb 021h,045h,022h	;9395
	defb 000h
l3540_fin:
;     Prueba este Bright Limit!
l3550:	defw l3550_fin,3550		;9399   3550
	defb 08dh,020h,00eh,008h,007h	;939d   GOSUB 1800
	defb 000h
l3550_fin:

; El rayo va creciendo en doce dibujos
l3600:	defw l3600_fin,3600		;93a3   3600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h	;93a7   '●●●●
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;93af   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h	;93b3   _SOUT(&H2B)
	defb 000h
l3605_fin:
l3610:	defw l3610_fin,3610		;93be   3610
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;93c2   FOR I=0 TO 1
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;93cc   3620
	defb 0d6h,028h,00fh,0a0h,02ch,049h,0f3h,00fh,018h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,017h,0f1h,049h,0f3h,00fh,018h,029h,02ch	;93d0   COPY(160,I*24)-(183,23+I*24),2 TO (54,88),0
	defb 013h,020h,0d9h,020h,028h,00fh,036h,02ch,00fh,058h,029h,02ch,011h	;93e8
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;93f6   3630
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;93fa   FOR J=1 TO 50:
	defb 083h,020h,04ah,02ch,049h	;9405   NEXT J,I
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;940b   3640
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;940f   FOR I=0 TO 1
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;9419   3650
	defb 0d6h,028h,00fh,0a4h,02ch,00fh,030h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0bbh,02ch,00fh,03fh,0f1h,049h,0f3h,00fh	;941d   COPY(164,48+I*16)-(187,63+I*16),2 TO (54,88),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,036h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;9435
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;9449   3660
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;944d   FOR J=1 TO 50:
	defb 083h,020h,04ah,02ch,049h	;9458   NEXT J,I
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;945e   3670
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,018h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,036h	;9462   COPY(160,24)-(183,47),2 TO (54,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;947a
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;9481   3680
	defb 03ah,08fh,0e6h	;9485   '
	defb 000h
l3680_fin:
l3685:	defw l3685_fin,3685		;9489   3685
	defb 0d6h,028h,00fh,028h,02ch,00fh,050h,029h,0f2h,028h,00fh,037h,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,038h	;948d   COPY(40,80)-(55,95),2 TO (56,84),0,TPSET
	defb 02ch,00fh,054h,029h,02ch,011h,02ch,054h,0c2h	;94a5
	defb 000h
l3685_fin:
l3686:	defw l3686_fin,3686		;94af   3686
	defb 08dh,020h,00eh,09eh,007h	;94b3   GOSUB 1950
	defb 000h
l3686_fin:
l3687:	defw l3687_fin,3687		;94b9   3687
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,018h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,036h	;94bd   COPY(160,24)-(183,47),2 TO (54,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;94d5
	defb 000h
l3687_fin:
l3690:	defw l3690_fin,3690		;94dc   3690
	defb 0d6h,028h,00fh,028h,02ch,00fh,060h,029h,0f2h,028h,00fh,037h,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,038h	;94e0   COPY(40,96)-(55,111),2 TO (56,84),0,TPSET
	defb 02ch,00fh,054h,029h,02ch,011h,02ch,054h,0c2h	;94f8
	defb 000h
l3690_fin:
l3691:	defw l3691_fin,3691		;9502   3691
	defb 08dh,020h,00eh,09eh,007h	;9506   GOSUB 1950
	defb 000h
l3691_fin:
l3692:	defw l3692_fin,3692		;950c   3692
	defb 0d6h,028h,00fh,018h,02ch,00fh,02ch,029h,0f2h,028h,00fh,02fh,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,036h	;9510   COPY(24,44)-(47,71),3 TO (54,84),0
	defb 02ch,00fh,054h,029h,02ch,011h	;9528
	defb 000h
l3692_fin:
l3695:	defw l3695_fin,3695		;952f   3695
	defb 0d6h,028h,00fh,028h,02ch,00fh,070h,029h,0f2h,028h,00fh,03fh,02ch,00fh,087h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,03ah	;9533   COPY(40,112)-(63,135),2 TO (58,76),0,TPSET
	defb 02ch,00fh,04ch,029h,02ch,011h,02ch,054h,0c2h	;954b
	defb 000h
l3695_fin:
l3696:	defw l3696_fin,3696		;9555   3696
	defb 08dh,020h,00eh,09eh,007h	;9559   GOSUB 1950
	defb 000h
l3696_fin:
l3697:	defw l3697_fin,3697		;955f   3697
	defb 0d6h,028h,00fh,018h,02ch,00fh,028h,029h,0f2h,028h,00fh,02fh,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,036h	;9563   COPY(24,40)-(47,71),3 TO (54,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;957b
	defb 000h
l3697_fin:
l3700:	defw l3700_fin,3700		;9582   3700
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;9586   FOR I=0 TO 1
	defb 000h
l3700_fin:
l3705:	defw l3705_fin,3705		;9590   3705
	defb 0d6h,028h,00fh,038h,0f1h,049h,0f3h,00fh,020h,02ch,00fh,050h,029h,0f2h,028h,00fh,057h,0f1h,049h,0f3h,00fh,020h,02ch,00fh	;9594   COPY(56+I*32,80)-(87+I*32,111),2 TO (50,78),0,TPSET
	defb 06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,032h,02ch,00fh,04eh,029h,02ch,011h,02ch,054h,0c2h	;95ac
	defb 000h
l3705_fin:
l3706:	defw l3706_fin,3706		;95c0   3706
	defb 08dh,020h,00eh,09eh,007h	;95c4   GOSUB 1950
	defb 000h
l3706_fin:
l3710:	defw l3710_fin,3710		;95ca   3710
	defb 0d6h,028h,00fh,010h,02ch,00fh,028h,029h,0f2h,028h,00fh,02fh,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02eh	;95ce   COPY(16,40)-(47,71),3 TO (46,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;95e6
	defb 000h
l3710_fin:
l3715:	defw l3715_fin,3715		;95ed   3715
	defb 083h	;95f1   NEXT
	defb 000h
l3715_fin:
l3720:	defw l3720_fin,3720		;95f3   3720
	defb 0d6h,028h,00fh,078h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,06fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,032h	;95f7   COPY(120,80)-(159,111),2 TO (50,78),0,TPSET
	defb 02ch,00fh,04eh,029h,02ch,011h,02ch,054h,0c2h	;960f
	defb 000h
l3720_fin:
l3721:	defw l3721_fin,3721		;9619   3721
	defb 08dh,020h,00eh,09eh,007h	;961d   GOSUB 1950
	defb 000h
l3721_fin:
l3722:	defw l3722_fin,3722		;9623   3722
	defb 0d6h,028h,00fh,010h,02ch,00fh,028h,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02eh	;9627   COPY(16,40)-(63,79),3 TO (46,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;963f
	defb 000h
l3722_fin:
l3725:	defw l3725_fin,3725		;9646   3725
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,050h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,077h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,030h	;964a   COPY(160,80)-(199,119),2 TO (48,70),0,TPSET
	defb 02ch,00fh,046h,029h,02ch,011h,02ch,054h,0c2h	;9662
	defb 000h
l3725_fin:
l3726:	defw l3726_fin,3726		;966c   3726
	defb 08dh,020h,00eh,09eh,007h	;9670   GOSUB 1950
	defb 000h
l3726_fin:
l3727:	defw l3727_fin,3727		;9676   3727
	defb 0d6h,028h,00fh,010h,02ch,00fh,01eh,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02eh	;967a   COPY(16,30)-(63,79),3 TO (46,70),0
	defb 02ch,00fh,046h,029h,02ch,011h	;9692
	defb 000h
l3727_fin:
l3730:	defw l3730_fin,3730		;9699   3730
	defb 0d6h,028h,00fh,0c8h,02ch,00fh,050h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,077h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,029h	;969d   COPY(200,80)-(247,119),2 TO (41,70),0,TPSET
	defb 02ch,00fh,046h,029h,02ch,011h,02ch,054h,0c2h	;96b5
	defb 000h
l3730_fin:
l3731:	defw l3731_fin,3731		;96bf   3731
	defb 08dh,020h,00eh,09eh,007h	;96c3   GOSUB 1950
	defb 000h
l3731_fin:
l3732:	defw l3732_fin,3732		;96c9   3732
	defb 0d6h,028h,00fh,00ch,02ch,00fh,01eh,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02ah	;96cd   COPY(12,30)-(63,79),3 TO (42,70),0
	defb 02ch,00fh,046h,029h,02ch,011h	;96e5
	defb 000h
l3732_fin:
l3735:	defw l3735_fin,3735		;96ec   3735
	defb 0d6h,028h,00fh,020h,02ch,00fh,088h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,029h	;96f0   COPY(32,136)-(79,191),2 TO (41,64),0,TPSET
	defb 02ch,00fh,040h,029h,02ch,011h,02ch,054h,0c2h	;9708
	defb 000h
l3735_fin:
l3736:	defw l3736_fin,3736		;9712   3736
	defb 08dh,020h,00eh,09eh,007h	;9716   GOSUB 1950
	defb 000h
l3736_fin:
l3737:	defw l3737_fin,3737		;971c   3737
	defb 0d6h,028h,00fh,00bh,02ch,00fh,018h,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,029h	;9720   COPY(11,24)-(63,79),3 TO (41,64),0
	defb 02ch,00fh,040h,029h,02ch,011h	;9738
	defb 000h
l3737_fin:
l3740:	defw l3740_fin,3740		;973f   3740
	defb 0d6h,028h,00fh,050h,02ch,00fh,088h,029h,0f2h,028h,00fh,087h,02ch,00fh,0bfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,029h	;9743   COPY(80,136)-(135,191),2 TO (41,65),0,TPSET
	defb 02ch,00fh,041h,029h,02ch,011h,02ch,054h,0c2h	;975b
	defb 000h
l3740_fin:
l3741:	defw l3741_fin,3741		;9765   3741
	defb 08dh,020h,00eh,09eh,007h	;9769   GOSUB 1950
	defb 000h
l3741_fin:
l3742:	defw l3742_fin,3742		;976f   3742
	defb 0d6h,028h,00fh,00bh,02ch,00fh,018h,029h,0f2h,028h,00fh,042h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,029h	;9773   COPY(11,24)-(66,79),3 TO (41,64),0
	defb 02ch,00fh,040h,029h,02ch,011h	;978b
	defb 000h
l3742_fin:
l3750:	defw l3750_fin,3750		;9792   3750
	defb 0d6h,028h,00fh,088h,02ch,00fh,080h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0bfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;9796   COPY(136,128)-(191,191),2 TO (40,60),0,TPSET
	defb 02ch,00fh,03ch,029h,02ch,011h,02ch,054h,0c2h	;97ae
	defb 000h
l3750_fin:
l3755:	defw l3755_fin,3755		;97b8   3755
	defb 08dh,020h,00eh,09eh,007h	;97bc   GOSUB 1950
	defb 000h
l3755_fin:
l3760:	defw l3760_fin,3760		;97c2   3760
	defb 0d6h,028h,00fh,00ah,02ch,00fh,014h,029h,0f2h,028h,00fh,043h,02ch,00fh,051h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;97c6   COPY(10,20)-(67,81),3 TO (40,60),0
	defb 02ch,00fh,03ch,029h,02ch,011h	;97de
	defb 000h
l3760_fin:
l3770:	defw l3770_fin,3770		;97e5   3770
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,080h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,022h	;97e9   COPY(192,128)-(255,191),2 TO (34,60),0,TPSET
	defb 02ch,00fh,03ch,029h,02ch,011h,02ch,054h,0c2h	;9801
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;980b   3775
	defb 08dh,020h,00eh,09eh,007h	;980f   GOSUB 1950
	defb 000h
l3775_fin:
l3780:	defw l3780_fin,3780		;9815   3780
	defb 0d6h,028h,015h,02ch,00fh,014h,029h,0f2h,028h,00fh,043h,02ch,00fh,051h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,022h,02ch	;9819   COPY(4,20)-(67,81),3 TO (34,60),0
	defb 00fh,03ch,029h,02ch,011h	;9831
	defb 000h
l3780_fin:

; Le toca al enemigo: un rayo que baja
l3800:	defw l3800_fin,3800		;9837   3800
	defb 089h,020h,00eh,09ah,010h	;983b   GOTO 4250
	defb 000h
l3800_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;9841   3870   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;9845   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;9853   3880   (no se llega nunca)
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;9857   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;9862   3890   (no se llega nunca)
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;9866   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;9876   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;9885   3900   (no se llega nunca)
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9889   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;98a1
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;98b8   3910   (no se llega nunca)
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;98bc   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;98c5   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;98ce   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;98d4   3920   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;98d8   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;98e9    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;98ee   3930   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;98f2   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;98fb    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9900   3940   (no se llega nunca)
	defb 083h	;9904   NEXT
	defb 000h
l3940_fin:

; Borra la ventana
l3950:	defw l3950_fin,3950		;9906   3950   (no se llega nunca)
	defb 041h,0efh,0ddh,028h,011h,029h	;990a   A=USR(0)
	defb 000h
l3950_fin:

; Pegarle no sirve de nada: se rie
l3960:	defw l3960_fin,3960		;9911   3960   (no se llega nunca)
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0f6h,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0dah	;9915   IF H(29)>0 AND H(24)=1 THEN
	defb 020h,048h,028h,00fh,01dh,029h,0efh,048h,028h,00fh,01dh,029h,0f1h,012h	;992a    H(29)=H(29)+1
	defb 000h
l3960_fin:
l3970:	defw l3970_fin,3970		;9939   3970   (no se llega nunca)
	defb 08eh	;993d   RETURN
	defb 000h
l3970_fin:
l3980:	defw l3980_fin,3980		;993f   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9943   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;9959   3990
	defb 042h,024h,0efh,022h,044h,0ebh,0fdh,09ch,0deh,08ch,098h,0e5h,0f4h,0e2h,0f2h,0a1h,052h,09fh,0e9h,0e3h,092h,0e4h,0deh,0e9h	;995d   B$="Dひんし゛ゃくなやつめ。Rそのていと゛のふ゛きて゛は、わたしをたおすことはRふかのうた゛。Rこうけ゛きとは こういうことをいうのた゛。E"
	defb 0ech,0deh,097h,0e3h,0deh,0eah,0a4h,0fch,0e0h,09ch,086h,0e0h,095h,09dh,09ah,0e4h,0eah,052h,0ech,096h,0e9h,093h,0e0h,0deh	;9975
	defb 0a1h,052h,09ah,093h,099h,0deh,097h,0e4h,0eah,020h,09ah,093h,092h,093h,09ah,0e4h,086h,092h,093h,0e9h,0e0h,0deh,0a1h,045h	;998d
	defb 022h	;99a5
	defb 000h
l3990_fin:
;     Que poca cosa. / Con esas armas no me puedes / derrotar. / Un ataque es esto.
l4000:	defw l4000_fin,4000		;99a7   4000
	defb 051h,0efh,012h,03ah	;99ab   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;99af   X=16:
	defb 059h,0efh,00fh,0a9h,03ah	;99b4   Y=169:
	defb 08dh,020h,00eh,01ch,007h	;99b9   GOSUB 1820
	defb 000h
l4000_fin:

; Sigue su turno
l4080:	defw l4080_fin,4080		;99bf   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;99c3   FOR I=1 TO 300:
	defb 083h	;99cf   NEXT
	defb 000h
l4080_fin:

; Lo ha destruido: suma sus puntos
l4110:	defw l4110_fin,4110		;99d1   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;99d5   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4120:	defw l4120_fin,4120		;99eb   4120
	defb 089h,020h,00eh,0cah,00dh	;99ef   GOTO 3530
	defb 000h
l4120_fin:

; Lo que hace el Bright Limit, segun la defensa
l4250:	defw l4250_fin,4250		;99f5   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;99f9   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9a10   4260
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9a14   _SOUT(&H2D)
	defb 000h
l4260_fin:
l4300:	defw l4300_fin,4300		;9a1f   4300
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9a23   D2=INT((E(3)-H(10)*RND(1))/40)
	defb 0f4h,00fh,028h,029h	;9a3b
	defb 000h
l4300_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4310:	defw l4310_fin,4310		;9a40   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9a44   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9a4d    D=1:
	defb 089h,020h,00eh,0eah,010h	;9a52   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9a58   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9a5c   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9a74
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9a78   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9a80    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9a86   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9a8a   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9a93   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9aab
	defb 000h
l4330_fin:
;     :
;     % de danio

; Si se aguanta: "Sigues vivo?"
l4340:	defw l4340_fin,4340		;9ab1   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9ab5   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9ac1   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9acc    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9ad1   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9ad5   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9ade   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:
l4355:	defw l4355_fin,4355		;9aee   4355
	defb 042h,024h,0efh,022h,0eeh,093h,0a4h,0cch,0deh,0d7h,0b2h,0c4h,0d8h,0d0h,0afh,0c4h,086h,020h,0efh,0e4h,0f3h,0e6h,098h,0f7h	;9af2   B$="ほう、フ゛ライトリミットを まともにくらってもRいきているとはな。E"
	defb 08fh,0e3h,0f3h,052h,092h,097h,0e3h,092h,0f9h,0e4h,0eah,0e5h,0a1h,045h,022h	;9b0a
	defb 000h
l4355_fin:
;     Vaya, has recibido de lleno el Bright Limit / y sigues con vida.
l4356:	defw l4356_fin,4356		;9b1a   4356
	defb 051h,0efh,012h,03ah	;9b1e   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;9b22   X=16:
	defb 059h,0efh,00fh,0b1h,03ah	;9b27   Y=177:
	defb 08dh,020h,00eh,01ch,007h	;9b2c   GOSUB 1820
	defb 000h
l4356_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9b32   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;9b36   FOR I=1 TO 300:
	defb 083h	;9b42   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;9b44   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9b48   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;9b5e   4380
	defb 089h,020h,00eh,056h,009h	;9b62   GOTO 2390
	defb 000h
l4380_fin:

; Usar la Sadameja: la armadura brilla
l4390:	defw l4390_fin,4390		;9b68   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;9b6c   '●●●● RANDAR USE OPTION
	defb 04eh	;9b84
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;9b86   4400
	defb 08dh,020h,00eh,0d6h,001h	;9b8a   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;9b90   4410
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,018h	;9b94   FOR I=3 TO 7
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;9b9e   4420
	defb 0bdh,0efh,028h,00fh,00dh,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;9ba2   COLOR=(13,I,I,I):
	defb 0bdh,0efh,028h,00fh,00eh,02ch,049h,02ch,049h,02ch,049h,029h	;9baf   COLOR=(14,I,I,I)
	defb 000h
l4420_fin:
l4430:	defw l4430_fin,4430		;9bbc   4430
	defb 083h	;9bc0   NEXT
	defb 000h
l4430_fin:

; Se le va toda la fuerza
l4440:	defw l4440_fin,4440		;9bc2   4440
	defb 042h,024h,0efh,022h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,020h,09ah,0e9h,0ebh,096h,0f8h,0eah,021h,03fh,052h,096h,0f7h,0e0h,0deh	;9bc6   B$="な、なんた゛ このひかりは!?Rからた゛し゛ゅうのちからか゛ ぬけていく・・・E"
	defb 09ch,0deh,08dh,093h,0e9h,0e1h,096h,0f7h,096h,0deh,020h,0e7h,099h,0e3h,092h,098h,0a5h,0a5h,0a5h,045h,022h	;9bde
	defb 000h
l4440_fin:
;     Q-que es esa luz? / Las fuerzas me abandonan...
l4450:	defw l4450_fin,4450		;9bf4   4450
	defb 08dh,020h,00eh,008h,007h	;9bf8   GOSUB 1800
	defb 000h
l4450_fin:

; La pantalla se vuelve blanca, color a color
l4460:	defw l4460_fin,4460		;9bfe   4460
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,018h,03ah	;9c02   FOR J=0 TO 7:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00fh	;9c0c   FOR I=0 TO 15
	defb 000h
l4460_fin:
l4470:	defw l4470_fin,4470		;9c17   4470
	defb 08bh,020h,043h,028h,012h,02ch,049h,029h,0efh,018h,020h,0dah	;9c1b   IF C(1,I)=7 THEN
	defb 020h,00eh,08ah,011h	;9c27    4490
	defb 000h
l4470_fin:
l4480:	defw l4480_fin,4480		;9c2c   4480
	defb 043h,028h,012h,02ch,049h,029h,0efh,043h,028h,012h,02ch,049h,029h,0f1h,012h	;9c30   C(1,I)=C(1,I)+1
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;9c40   4490
	defb 08bh,020h,043h,028h,013h,02ch,049h,029h,0efh,018h,020h,0dah	;9c44   IF C(2,I)=7 THEN
	defb 020h,00eh,09eh,011h	;9c50    4510
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;9c55   4500
	defb 043h,028h,013h,02ch,049h,029h,0efh,043h,028h,013h,02ch,049h,029h,0f1h,012h	;9c59   C(2,I)=C(2,I)+1
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;9c69   4510
	defb 08bh,020h,043h,028h,014h,02ch,049h,029h,0efh,018h,020h,0dah	;9c6d   IF C(3,I)=7 THEN
	defb 020h,00eh,0b2h,011h	;9c79    4530
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;9c7e   4520
	defb 043h,028h,014h,02ch,049h,029h,0efh,043h,028h,014h,02ch,049h,029h,0f1h,012h	;9c82   C(3,I)=C(3,I)+1
	defb 000h
l4520_fin:
l4530:	defw l4530_fin,4530		;9c92   4530
	defb 0bdh,0efh,028h,049h,02ch,043h,028h,012h,02ch,049h,029h,02ch,043h,028h,013h,02ch,049h,029h,02ch,043h,028h,014h,02ch,049h	;9c96   COLOR=(I,C(1,I),C(2,I),C(3,I))
	defb 029h,029h	;9cae
	defb 000h
l4530_fin:
l4540:	defw l4540_fin,4540		;9cb1   4540
	defb 083h,020h,049h,02ch,04ah	;9cb5   NEXT I,J
	defb 000h
l4540_fin:

; Al final
l4545:	defw l4545_fin,4545		;9cbb   4545
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h,03ah	;9cbf   _MGSND(4,128,32):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;9ccf   FOR I=1 TO 600:
	defb 083h	;9cdb   NEXT
	defb 000h
l4545_fin:
l4546:	defw l4546_fin,4546		;9cdd   4546
	defb 05fh,043h,04ch,052h,053h,044h	;9ce1   _CLRSD
	defb 000h
l4546_fin:
l4550:	defw l4550_fin,4550		;9ce8   4550
	defb 08ah,020h,022h,045h,04eh,044h,02eh,042h,041h,053h,022h	;9cec   RUN "END.BAS"
	defb 000h
l4550_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;9cf8   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;9cfc   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;9d12   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9d16   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;9d1f   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;9d2a   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;9d2e   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;9d3a   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;9d47   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;9d4b   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;9d56   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;9d5a   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;9d69   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;9d78   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9d7c   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9d94
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;9dab   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9daf   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9db8   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9dc1   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;9dc7   5170
	defb 083h	;9dcb   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;9dcd   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;9dd1   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;9ddc   FOR I=1 TO 2000:
	defb 083h	;9de8   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;9dea   5176
	defb 05fh,043h,04ch,052h,053h,044h	;9dee   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;9df5   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;9df9   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;9e06   5500   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9e0a   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;9e20   5510   (no se llega nunca)
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;9e24   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;9e3c
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;9e3e   5520   (no se llega nunca)
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9e42   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;9e4a   5530   (no se llega nunca)
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;9e4e   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9e66
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;9e7f   5540   (no se llega nunca)
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;9e83   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;9e9b
	defb 00fh,011h,029h	;9eb3
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;9eb7   5550   (no se llega nunca)
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;9ebb   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;9ed3
	defb 00fh,019h,029h	;9eeb
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;9eef   5560   (no se llega nunca)
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;9ef3   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;9f0b
	defb 00fh,021h,029h	;9f23
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;9f27   5570   (no se llega nunca)
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;9f2b   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;9f38   5580   (no se llega nunca)
	defb 0b4h,020h,023h,013h	;9f3c   CLOSE #2
	defb 000h
l5580_fin:

; De vuelta al espacio
l5590:	defw l5590_fin,5590		;9f41   5590   (no se llega nunca)
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;9f45   RUN "SPACE1.BAS"
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;9f54   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;9f58   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;9f6e   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;9f72   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;9f8b   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;9f8f   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;9f97   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;9f9b   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;9fb3
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;9fcc   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;9fd0   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;9fe8
	defb 00fh,011h,029h	;a000
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a004   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a008   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a020
	defb 00fh,019h,029h	;a038
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a03c   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a040   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a058
	defb 00fh,021h,029h	;a070
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;a074   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;a078   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;a085   5680
	defb 0b4h,020h,023h,013h	;a089   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a08e   5690
	defb 08eh	;a092   RETURN
	defb 000h
l5690_fin:

; Espera un boton
l6500:	defw l6500_fin,6500		;a094   6500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0b3h,0aah,0b2h,0c4h	;a098   '●●●● メッセーシ゛ ウェイト
	defb 000h
l6500_fin:
l6510:	defw l6510_fin,6510		;a0ac   6510
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h	;a0b0   FOR I=1 TO 500
	defb 000h
l6510_fin:
l6515:	defw l6515_fin,6515		;a0bc   6515
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a0c0   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,082h,019h	;a0d1    6530
	defb 000h
l6515_fin:
l6520:	defw l6520_fin,6520		;a0d6   6520
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a0da   IF STRIG(3) THEN
	defb 020h,00eh,082h,019h,020h	;a0e3    6530 
	defb 03ah,0a1h,020h,083h	;a0e8   ELSE NEXT
	defb 000h
l6520_fin:
l6530:	defw l6530_fin,6530		;a0ed   6530
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a0f1   LINE(16,161)-(239,192),0,BF
	defb 000h
l6530_fin:
l6540:	defw l6540_fin,6540		;a107   6540
	defb 08eh	;a10b   RETURN
	defb 000h
l6540_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a10d   8000
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,020h,030h,02ch,030h,02ch,032h,02ch,020h,030h,02ch,031h,02ch,033h,02ch,020h,033h	;a111   DATA 0,0,0, 0,0,2, 0,1,3, 3,5,1, 3,1,0, 7,7,7, 5,0,0
	defb 02ch,035h,02ch,031h,02ch,020h,033h,02ch,031h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch	;a129
	defb 030h	;a141
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a143   8010
	defb 084h,020h,037h,02ch,036h,02ch,030h,02ch,020h,031h,02ch,031h,02ch,031h,02ch,020h,033h,02ch,033h,02ch,033h,02ch,020h,032h	;a147   DATA 7,6,0, 1,1,1, 3,3,3, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h,02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch	;a15f
	defb 032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch,030h	;a177
	defb 000h
l8010_fin:

; Colores y sprites
l8030:	defw l8030_fin,8030		;a187   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a18b   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;a19f   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a1a3   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8040_fin:

; El segundo sprite, igual que el primero
l8050:	defw l8050_fin,8050		;a1bc   8050
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a1c0   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8050_fin:

; Los numeros de Dead Randar
l8080:	defw l8080_fin,8080		;a1d9   8080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;a1dd   '●●●● M.S DATA
	defb 000h
l8080_fin:
l8100:	defw l8100_fin,8100		;a1ee   8100
	defb 084h,020h,030h,02ch,030h,02ch,032h,034h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,031h,039h,038h	;a1f2   DATA 0,0,2480,0,0,0,0,0,1989,0,0,0,0,0,0
	defb 039h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a20a
	defb 000h
l8100_fin:

; Que dibujo tiene cada espada
l8200:	defw l8200_fin,8200		;a218   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;a21c   '●●●● ソート゛ ノ カタチ
	defb 000h
l8200_fin:
l8210:	defw l8210_fin,8210		;a22f   8210
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;a233   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;a24b
	defb 000h
l8210_fin:

; No hay mas lineas
	defw 00000h		;a255
