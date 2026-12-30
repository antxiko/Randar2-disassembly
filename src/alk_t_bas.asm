; RANDAR II - MSX2 (COMPILE, 1989) - ALK-T.BAS: el pueblo de Alcali, el planeta natal, 286 lineas
; Es el fichero ALK-T.BAS. El mismo programa, solo en texto: src/alk_t.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   B     cuentas; que enemigo sale
;   B$    la frase que se va a escribir letra a letra; el dibujo de un sprite
;   C     cuentas; un color; la fuerza de una pieza
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   J     cuentas
;   M4    el planeta en el que se esta
;   ME$() las frases del que atiende
;   NA$   el nombre del jugador
;   Q     por que letra de la frase va, o en que columna
;   QW    por que letra de la frase va, en los pueblos
;   ST    hacia donde se empuja el mando, en los menus
;   ST()  no es una variable: es STRIG(1) mal escrito, STIRG(1), y el BASIC lo toma por una matriz vacia
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   T3    1 si se ha pulsado aceptar, 2 si se ha pulsado cancelar
;   W     el renglon de la frase, en los pueblos
;   Y     donde se pinta: fila; o la opcion elegida
;   YD    cuantas opciones tiene la lista

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El pueblo del planeta Alcali, el de Randar
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ ALK-T.BAS ]
	defb 05bh,020h,041h,04ch,04bh,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8051   30
	defb 03ah,08fh,0e6h	;8055   '
	defb 000h
l30_fin:

; Sitio para dos ficheros, los numeros del heroe, y el canal de las letras
l40:	defw l40_fin,40		;8059   40
	defb 0cdh,0b7h,0efh,013h,03ah	;805d   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h	;8062   DIM H(35)
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;806a   50
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;806e   OPEN "GRP:" AS#1
	defb 000h
l50_fin:

; Los dibujos del pueblo
l60:	defw l60_fin,60		;807c   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8080   SETPAGE,3:
	defb 09fh,03ah	;8088   CLS:
	defb 0cfh,020h,022h,054h,02dh,041h,04ch,04bh,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;808a   BLOAD "T-ALK1.COM",S
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;809b   70
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;809f   _BIRON(3,0,1,0)
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80af   80
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80b3   SETPAGE,3:
	defb 09fh,03ah	;80bb   CLS:
	defb 0cfh,020h,022h,054h,02dh,041h,04ch,04bh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;80bd   BLOAD "T-ALK2.COM",S
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;80ce   90
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80d2   _BIRON(3,0,2,0)
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;80e2   100
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;80e6   SETPAGE,0
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80ee   110
	defb 08dh,020h,00eh,052h,008h	;80f2   GOSUB 2130
	defb 000h
l110_fin:

; El codigo que borra la ventana
l120:	defw l120_fin,120		;80f8   120
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;80fc   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;8103   A=USR(0)
	defb 000h
l120_fin:

; Los colores
l130:	defw l130_fin,130		;810a   130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;810e   '●●●● PALET SET
	defb 000h
l130_fin:

; Colores y sprites
l140:	defw l140_fin,140		;8120   140
	defb 08ch,020h,00eh,0f6h,009h	;8124   RESTORE 2550
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;812a   150
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;812e   FOR I=1 TO 15
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;8139   160
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;813d   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;8145   COLOR=(I,A,B,C)
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8151   170
	defb 083h	;8155   NEXT
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8157   180
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;815b   '●●●● SPRITE SET
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;816e   190
	defb 08ch,020h,00eh,014h,00ah	;8172   RESTORE 2580
	defb 000h
l190_fin:

; Dos sprites
l200:	defw l200_fin,200		;8178   200
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;817c   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;8186   B$=""
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;818c   210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;8190   FOR I=1 TO 8
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;819a   220
	defb 087h,020h,041h,024h,03ah	;819e   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;81a3   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;81b9   230
	defb 083h,03ah	;81bd   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;81bf   SPRITE$(J)=B$
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;81c8   240
	defb 083h	;81cc   NEXT
	defb 000h
l240_fin:

; La musica del pueblo
l245:	defw l245_fin,245		;81ce   245
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;81d2   _SOUT(&HA)
	defb 000h
l245_fin:

; El menu: taller, policia, hotel, puerto y plaza
l250:	defw l250_fin,250		;81dd   250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;81e1   '●●●● COMMAND
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;81f1   260
	defb 041h,0efh,0ddh,028h,011h,029h	;81f5   A=USR(0)
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;81fc   270
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8200   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;8218
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;821e   280
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;8222   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;823a
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8241   290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,05fh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;8245   COPY(0,0)-(95,47),2 TO (72,16),0
	defb 010h,029h,02ch,011h	;825d
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8262   300
	defb 059h,044h,0efh,016h,03ah	;8266   YD=5:
	defb 059h,0efh,012h,03ah	;826b   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;826f   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8286   310
	defb 08dh,020h,00eh,094h,007h	;828a   GOSUB 1940
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;8290   320
	defb 08dh,020h,00eh,058h,007h	;8294   GOSUB 1880
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;829a   330
	defb 08bh,020h,054h,033h,020h,0dah	;829e   IF T3 THEN
	defb 020h,00eh,054h,001h,020h	;82a4    340 
	defb 03ah,0a1h,020h,00eh,036h,001h	;82a9   ELSE 310
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;82b0   340
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;82b4   IF T3=2 THEN
	defb 020h,00eh,036h,001h	;82bc    310
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;82c1   350
	defb 08dh,020h,00eh,086h,001h,03ah	;82c5   GOSUB 390:
	defb 08bh,020h,059h,0efh,016h,020h,0dah	;82cb   IF Y=5 THEN
	defb 020h,00eh,072h,001h	;82d2    370
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;82d7   360
	defb 041h,0efh,0ddh,028h,011h,029h	;82db   A=USR(0)
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;82e2   370
	defb 095h,020h,059h,020h,089h,020h,00eh,0d0h,002h,02ch,00eh,066h,003h,02ch,00eh,0bah,004h,02ch,00eh,096h,005h,02ch,00eh,028h	;82e6   ON Y GOTO 720,870,1210,1430,1320
	defb 005h	;82fe
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;8300   380
	defb 089h,020h,00eh,07ch,001h	;8304   GOTO 380
	defb 000h
l380_fin:

; Cierra el menu
l390:	defw l390_fin,390		;830a   390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;830e   '●●●● COM CLOSE
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;8320   400
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8324   PUTSPRITE 0,(0,215)
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;8330   410
	defb 0d6h,028h,00fh,088h,02ch,00fh,060h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0a7h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h	;8334   COPY(136,96)-(231,167),3 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;834c
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8353   420
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8357   LINE(16,161)-(239,192),0,BF
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;836d   430
	defb 08eh	;8371   RETURN
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8373   440
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8377   '●●●● COM [Y/N]
	defb 000h
l440_fin:

; El recuadro de SI o NO
l450:	defw l450_fin,450		;8389   450
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;838d   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;83a5
	defb 000h
l450_fin:

; SI o NO
l460:	defw l460_fin,460		;83ac   460
	defb 0d6h,028h,00fh,080h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch	;83b0   COPY(128,160)-(167,183),1 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;83c8
	defb 059h,0efh,012h	;83cf   Y=1
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;83d3   470
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;83d7   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;83ee   480
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;83f2   ST=STICK(0) OR STICK(1)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8403   490
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8407   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8415    Y=1:
	defb 089h,020h,00eh,0d6h,001h	;841a   GOTO 470
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8420   500
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8424   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8432    Y=2:
	defb 089h,020h,00eh,0d6h,001h	;8437   GOTO 470
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;843d   510
	defb 08dh,020h,00eh,058h,007h	;8441   GOSUB 1880
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;8447   520
	defb 08bh,020h,054h,033h,020h,0dah	;844b   IF T3 THEN
	defb 020h,08eh	;8451    RETURN
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8454   530
	defb 089h,020h,00eh,0e0h,001h	;8458   GOTO 480
	defb 000h
l530_fin:

; Espera, y al menu
l540:	defw l540_fin,540		;845e   540
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;8462   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;847a
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8489   550
	defb 03ah,08fh,0e6h	;848d   '
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8491   560
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;8495   FOR I=1 TO 200
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;84a0   570
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;84a4   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,062h,002h	;84b8    610
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;84bd   580
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;84c1   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,062h,002h	;84d5    610
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;84da   590
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;84de   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,062h,002h	;84ef    610
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;84f4   600
	defb 083h	;84f8   NEXT
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;84fa   610
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;84fe   LINE(16,161)-(239,192),0,BF
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;8514   620
	defb 089h,020h,00eh,0fah,000h	;8518   GOTO 250
	defb 000h
l620_fin:

; Espera, y vuelve
l630:	defw l630_fin,630		;851e   630
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;8522   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;853a
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8547   640
	defb 03ah,08fh,0e6h	;854b   '
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;854f   650
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;8553   FOR I=1 TO 200
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;855e   660
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;8562   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0bch,002h	;8576    700
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;857b   670
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;857f   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0bch,002h	;8593    700
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8598   680
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;859c   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0bch,002h	;85ad    700
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;85b2   690
	defb 083h	;85b6   NEXT
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;85b8   700
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;85bc   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;85d2   A=USR(0)
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;85d9   710
	defb 08eh	;85dd   RETURN
	defb 000h
l710_fin:

; El taller, aqui gratis
l720:	defw l720_fin,720		;85df   720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;85e3   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;85f7   730
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;85fb   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;8613
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8618   740
	defb 041h,0efh,015h	;861c   A=4
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8620   750
	defb 08ch,020h,00eh,03ch,00ah	;8624   RESTORE 2620
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;862a   760
	defb 08dh,020h,00eh,0b8h,006h	;862e   GOSUB 1720
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8634   770
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8638   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8642    B$=ME$(3):
	defb 089h,020h,00eh,016h,003h	;864d   GOTO 790
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;8653   780
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;8657   B$=ME$(1)
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8661   790
	defb 08dh,020h,00eh,0eah,006h	;8665   GOSUB 1770
	defb 000h
l790_fin:
l795:	defw l795_fin,795		;866b   795
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;866f   IF H(2)=0 THEN
	defb 020h,00eh,01ch,002h	;8679    540
	defb 000h
l795_fin:
l800:	defw l800_fin,800		;867e   800
	defb 048h,028h,013h,029h,0efh,011h	;8682   H(2)=0
	defb 000h
l800_fin:
l830:	defw l830_fin,830		;8689   830
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;868d   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8698   PRINT#1,USING"##%";H(2)
	defb 000h
l830_fin:
l850:	defw l850_fin,850		;86a8   850
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;86ac   B$=ME$(2):
	defb 051h,0efh,011h,03ah	;86b6   Q=0:
	defb 057h,0efh,012h,03ah	;86ba   W=1:
	defb 051h,057h,0efh,012h,03ah	;86be   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;86c3   GOSUB 1790
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;86c9   860
	defb 089h,020h,00eh,01ch,002h	;86cd   GOTO 540
	defb 000h
l860_fin:

; La policia del espacio
l870:	defw l870_fin,870		;86d3   870
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cah,0c5h,0cfh,0b6h,0deh,0d8h,0bch,0aeh	;86d7   '●●●●  ハナマカ゛リショ
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;86e9   880
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch	;86ed   COPY(144,0)-(223,63),1 TO (32,48),0
	defb 00fh,030h,029h,02ch,011h	;8705
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;870b   890
	defb 041h,0efh,015h	;870f   A=4
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;8713   900
	defb 08ch,020h,00eh,064h,00ah	;8717   RESTORE 2660
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;871d   910
	defb 08dh,020h,00eh,0b8h,006h	;8721   GOSUB 1720
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8727   920
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;872b   IF H(11)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;8736    B$=ME$(1):
	defb 089h,020h,00eh,0ach,003h	;8741   GOTO 940
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8747   930
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;874b   B$=ME$(2)
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8755   940
	defb 08dh,020h,00eh,0eah,006h	;8759   GOSUB 1770
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;875f   950
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;8763   IF H(11)=0 THEN
	defb 020h,00eh,01ch,002h	;876e    540
	defb 000h
l950_fin:
l960:	defw l960_fin,960		;8773   960
	defb 051h,0efh,011h,03ah	;8777   Q=0:
	defb 057h,0efh,012h,03ah	;877b   W=1:
	defb 051h,057h,0efh,012h	;877f   QW=1
	defb 000h
l960_fin:

; Lo que pide para subir de rango
l970:	defw l970_fin,970		;8784   970
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0d4h,003h,02ch,00eh,0deh,003h,02ch,00eh,0e8h,003h,02ch,00eh,0f2h,003h	;8788   ON H(3) GOTO 980,990,1000,1010
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;87a1   980
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,022h,03ah	;87a5   A$="1000":
	defb 089h,020h,00eh,0edh,003h	;87af   GOTO 1005
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;87b5   990
	defb 041h,024h,0efh,022h,035h,030h,030h,030h,022h,03ah	;87b9   A$="5000":
	defb 089h,020h,00eh,0edh,003h	;87c3   GOTO 1005
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;87c9   1000
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,030h,022h	;87cd   A$="10000"
	defb 000h
l1000_fin:
l1005:	defw l1005_fin,1005		;87d8   1005
	defb 08bh,020h,0ffh,094h,028h,041h,024h,029h,0f2h,012h,0f0h,048h,028h,00fh,00bh,029h,020h,0f6h,020h,048h,028h,014h,029h,0f0h	;87dc   IF VAL(A$)-1<H(11) AND H(3)<4 THEN
	defb 015h,020h,0dah	;87f4
	defb 020h,00eh,07eh,004h	;87f7    1150
	defb 000h
l1005_fin:
l1010:	defw l1010_fin,1010		;87fc   1010
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0fch,003h,02ch,00eh,006h,004h,02ch,00eh,010h,004h,02ch,00eh,01ah,004h	;8800   ON H(3) GOTO 1020,1030,1040,1050
	defb 000h
l1010_fin:

; Compra los puntos
l1020:	defw l1020_fin,1020		;8819   1020
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,012h,03ah	;881d   H(13)=H(13)+H(11)*1:
	defb 089h,020h,00eh,024h,004h	;8831   GOTO 1060
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8837   1030
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,013h,03ah	;883b   H(13)=H(13)+H(11)*2:
	defb 089h,020h,00eh,024h,004h	;884f   GOTO 1060
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8855   1040
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,016h,03ah	;8859   H(13)=H(13)+H(11)*5:
	defb 089h,020h,00eh,024h,004h	;886d   GOTO 1060
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8873   1050
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,00fh,00ah,03ah	;8877   H(13)=H(13)+H(11)*10:
	defb 089h,020h,00eh,024h,004h	;888c   GOTO 1060
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8892   1060
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8896   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;88a5    H(13)=99990
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;88b2   1070
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;88b6   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h,03ah	;88bf   PRINT#1,USING"#####";H(13):
	defb 048h,028h,00fh,00bh,029h,0efh,011h	;88d2   H(11)=0
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;88da   1080
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;88de   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;88e7   PRINT#1,USING"#####";H(11)
	defb 000h
l1080_fin:
l1085:	defw l1085_fin,1085		;88fa   1085
	defb 08bh,020h,048h,028h,014h,029h,0efh,015h,020h,0dah	;88fe   IF H(3)=4 THEN
	defb 020h,00eh,060h,004h	;8908    1120
	defb 000h
l1085_fin:
l1090:	defw l1090_fin,1090		;890d   1090
	defb 042h,024h,0efh,022h,09fh,093h,09fh,093h,0a4h,022h,0f1h,041h,024h,0f1h,022h,0ceh,0dfh,0b2h,0ddh,0c4h,0e0h,0f2h,0e3h,098h	;8911   B$="そうそう、"+A$+"ホ゜イントためてくれは゛、Rきみのランクを あけ゛てあけ゛よう。E"
	defb 0fah,0eah,0deh,0a4h,052h,097h,0f0h,0e9h,0d7h,0ddh,0b8h,086h,020h,091h,099h,0deh,0e3h,091h,099h,0deh,0f6h,093h,0a1h,045h	;8929
	defb 022h	;8941
	defb 000h
l1090_fin:
;     Eso es: si juntas
;     puntos, / te subo de rango.
l1100:	defw l1100_fin,1100		;8943   1100
	defb 08dh,020h,00eh,0feh,006h	;8947   GOSUB 1790
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;894d   1110
	defb 089h,020h,00eh,074h,004h	;8951   GOTO 1140
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8957   1120
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;895b   B$=ME$(3)
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8965   1130
	defb 051h,0efh,011h,03ah	;8969   Q=0:
	defb 057h,0efh,012h,03ah	;896d   W=1:
	defb 051h,057h,0efh,012h,03ah	;8971   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;8976   GOSUB 1790
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;897c   1140
	defb 089h,020h,00eh,01ch,002h	;8980   GOTO 540
	defb 000h
l1140_fin:

; Sube el rango
l1150:	defw l1150_fin,1150		;8986   1150
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f2h,0ffh,094h,028h,041h,024h,029h	;898a   H(11)=H(11)-VAL(A$)
	defb 000h
l1150_fin:
l1155:	defw l1155_fin,1155		;899d   1155
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;89a1   B$=ME$(4):
	defb 048h,028h,014h,029h,0efh,048h,028h,014h,029h,0f1h,012h	;89ab   H(3)=H(3)+1
	defb 000h
l1155_fin:
l1160:	defw l1160_fin,1160		;89b7   1160
	defb 051h,0efh,011h,03ah	;89bb   Q=0:
	defb 057h,0efh,012h,03ah	;89bf   W=1:
	defb 051h,057h,0efh,012h,03ah	;89c3   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;89c8   GOSUB 1790
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;89ce   1170
	defb 08ch,020h,00eh,096h,00ah,03ah	;89d2   RESTORE 2710:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,014h,029h	;89d8   FOR I=1 TO H(3)
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;89e5   1180
	defb 087h,020h,041h,024h,03ah	;89e9   READ A$:
	defb 083h	;89ee   NEXT
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;89f0   1190
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,018h,029h,03ah	;89f4   PSET(200,24):
	defb 091h,023h,012h,02ch,041h,024h	;89fd   PRINT#1,A$
	defb 000h
l1190_fin:
l1192:	defw l1192_fin,1192		;8a04   1192
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;8a08   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;8a11   PRINT#1,USING"#####";H(11)
	defb 000h
l1192_fin:
l1200:	defw l1200_fin,1200		;8a24   1200
	defb 089h,020h,00eh,01ch,002h	;8a28   GOTO 540
	defb 000h
l1200_fin:

; El hotel: guarda la partida
l1210:	defw l1210_fin,1210		;8a2e   1210
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;8a32   '●●●● ホテル FOR SAVING
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8a49   1220
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h	;8a4d   COPY(72,64)-(143,127),1 TO (36,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;8a65
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8a6c   1230
	defb 042h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,052h,0c3h,0deh,0b0h,0c0h,086h,0beh,0b0h,0cch,0deh,09ch	;8a70   B$="いらっしゃいませ。Rテ゛ータをセーフ゛しますか?E":
	defb 0efh,09dh,096h,03fh,045h,022h,03ah	;8a88
	defb 08dh,020h,00eh,0eah,006h	;8a8f   GOSUB 1770
	defb 000h
l1230_fin:
;     Bienvenido. / Guardamos los datos?
l1240:	defw l1240_fin,1240		;8a95   1240
	defb 08dh,020h,00eh,0b8h,001h,03ah	;8a99   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;8a9f   GOSUB 390
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;8aa5   1250
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8aa9   LINE(16,161)-(239,192),0,BF
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8abf   1260
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8ac3   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,014h,005h	;8ad1    1300
	defb 000h
l1260_fin:
l1265:	defw l1265_fin,1265		;8ad6   1265
	defb 08dh,020h,00eh,0f0h,00ah,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;8ada   GOSUB 2800 '♦♦♦♦
	defb 000h
l1265_fin:
l1270:	defw l1270_fin,1270		;8ae8   1270
	defb 0bdh,020h,018h,03ah	;8aec   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;8af0   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,006h	;8b02   GOSUB 1770
	defb 000h
l1270_fin:
;     Guardando.
l1280:	defw l1280_fin,1280		;8b08   1280
	defb 0bdh,020h,016h,03ah	;8b0c   COLOR 5:
	defb 08dh,020h,00eh,0b6h,008h	;8b10   GOSUB 2230
	defb 000h
l1280_fin:
l1285:	defw l1285_fin,1285		;8b16   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;8b1a   _SOUT(&HA)
	defb 000h
l1285_fin:
l1290:	defw l1290_fin,1290		;8b25   1290
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8b29   LINE(16,161)-(239,192),0,BF
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8b3f   1300
	defb 042h,024h,0efh,022h,0efh,0e0h,0e9h,09ah,0deh,0f8h,0f6h,093h,086h,020h,095h,0efh,0e1h,09ch,0e3h,095h,0f8h,0efh,09dh,0a1h	;8b43   B$="またのこ゛りようを おまちしております。E":
	defb 045h,022h,03ah	;8b5b
	defb 08dh,020h,00eh,0eah,006h	;8b5e   GOSUB 1770
	defb 000h
l1300_fin:
;     Esperamos volver a verle.
l1310:	defw l1310_fin,1310		;8b64   1310
	defb 089h,020h,00eh,01ch,002h	;8b68   GOTO 540
	defb 000h
l1310_fin:

; El puerto espacial
l1320:	defw l1320_fin,1320		;8b6e   1320
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h	;8b72   '●●●● スヘ゜ースホ゜ート
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8b84   1330
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8b88   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;8ba0
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8ba6   1340
	defb 042h,024h,0efh,022h,093h,0e1h,08dh,093h,0e6h,020h,0e3h,0deh,096h,099h,0efh,09dh,096h,03fh,045h,022h,03ah	;8baa   B$="うちゅうに て゛かけますか?E":
	defb 08dh,020h,00eh,0eah,006h	;8bbf   GOSUB 1770
	defb 000h
l1340_fin:
;     Sales al espacio?
l1350:	defw l1350_fin,1350		;8bc5   1350
	defb 08dh,020h,00eh,0b8h,001h,03ah	;8bc9   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;8bcf   GOSUB 390
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8bd5   1360
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8bd9   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,082h,005h	;8be7    1410
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8bec   1370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8bf0   LINE(16,161)-(239,192),0,BF
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8c06   1380
	defb 08dh,020h,00eh,0eeh,007h	;8c0a   GOSUB 2030
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8c10   1390
	defb 095h,020h,0a6h,020h,089h,020h,00eh,092h,009h	;8c14   ON ERROR GOTO 2450
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8c1e   1400
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;8c22   RUN "SPACE1.BAS"
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8c31   1410
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8c35   LINE(16,161)-(239,192),0,BF
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8c4b   1420
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8c4f   A=USR(0):
	defb 089h,020h,00eh,0fah,000h	;8c56   GOTO 250
	defb 000h
l1420_fin:

; La plaza: quedan un anciano, un hombre y dos mujeres
l1430:	defw l1430_fin,1430		;8c5c   1430
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cbh,0dbh,0cah,0deh	;8c60   '●●●● ヒロハ゛
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8c6d   1440
	defb 08ch,020h,00eh,0aah,00ah,03ah	;8c71   RESTORE 2730:
	defb 041h,0efh,014h,03ah	;8c77   A=3:
	defb 08dh,020h,00eh,0b8h,006h	;8c7b   GOSUB 1720
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8c81   1450
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;8c85   COPY(80,0)-(143,63),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;8c9d
	defb 000h
l1450_fin:
l1470:	defw l1470_fin,1470		;8ca3   1470
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;8ca7   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;8cbf
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;8cc6   1480
	defb 0d6h,028h,00fh,080h,02ch,00fh,080h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,09fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;8cca   COPY(128,128)-(183,159),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8ce2
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;8ce9   1490
	defb 059h,044h,0efh,014h,03ah	;8ced   YD=3:
	defb 059h,0efh,012h,03ah	;8cf2   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8cf6   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;8d0d   1500
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8d11   FOR I=1 TO 100:
	defb 083h	;8d1c   NEXT
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;8d1e   1510
	defb 08dh,020h,00eh,094h,007h	;8d22   GOSUB 1940
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8d28   1520
	defb 08dh,020h,00eh,058h,007h	;8d2c   GOSUB 1880
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8d32   1530
	defb 08bh,020h,054h,033h,020h,0dah	;8d36   IF T3 THEN
	defb 020h,00eh,004h,006h,020h	;8d3c    1540 
	defb 03ah,0a1h,020h,00eh,0e6h,005h	;8d41   ELSE 1510
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8d48   1540
	defb 08dh,020h,00eh,086h,001h,03ah	;8d4c   GOSUB 390:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;8d52   IF T3=2 THEN
	defb 020h,00eh,09ah,006h	;8d5a    1690
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;8d5f   1550
	defb 041h,0efh,0ddh,028h,011h,029h	;8d63   A=USR(0)
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;8d6a   1560
	defb 095h,020h,059h,020h,089h,020h,00eh,022h,006h,02ch,00eh,05eh,006h,02ch,00eh,07ch,006h	;8d6e   ON Y GOTO 1570,1630,1660
	defb 000h
l1560_fin:

; El anciano
l1570:	defw l1570_fin,1570		;8d80   1570
	defb 03ah,08fh,0e6h,083h,083h,020h,0c1h,0aeh,0b3h,0dbh,0b3h	;8d84   '♦♦ チョウロウ
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8d90   1580
	defb 0d6h,028h,00fh,090h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;8d94   COPY(144,64)-(207,127),1 TO (40,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;8dac
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8db3   1590
	defb 042h,024h,0efh,04eh,041h,024h,0f1h,022h,0f6h,0a1h,045h,022h,03ah	;8db7   B$=NA$+"よ。E":
	defb 08dh,020h,00eh,0eah,006h,03ah	;8dc4   GOSUB 1770:
	defb 051h,0efh,011h,03ah	;8dca   Q=0:
	defb 057h,0efh,012h,03ah	;8dce   W=1:
	defb 051h,057h,0efh,012h	;8dd2   QW=1
	defb 000h
l1590_fin:
;     .
l1600:	defw l1600_fin,1600		;8dd7   1600
	defb 051h,0efh,011h,03ah	;8ddb   Q=0:
	defb 057h,0efh,012h,03ah	;8ddf   W=1:
	defb 051h,057h,0efh,012h,03ah	;8de3   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;8de8   B$=ME$(1):
	defb 08dh,020h,00eh,0feh,006h,03ah	;8df2   GOSUB 1790:
	defb 089h,020h,00eh,054h,006h	;8df8   GOTO 1620
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8dfe   1610
	defb 042h,024h,0efh,04dh,045h,024h,028h,059h,029h,03ah	;8e02   B$=ME$(Y):
	defb 08dh,020h,00eh,0eah,006h	;8e0c   GOSUB 1770
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8e12   1620
	defb 08dh,020h,00eh,076h,002h,03ah	;8e16   GOSUB 630:
	defb 089h,020h,00eh,0aah,005h	;8e1c   GOTO 1450
	defb 000h
l1620_fin:

; El hombre: su prometida es una de las que se han llevado
l1630:	defw l1630_fin,1630		;8e22   1630
	defb 03ah,08fh,0e6h,083h,083h,020h,0b5h,0c4h,0bah	;8e26   '♦♦ オトコ
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8e30   1640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;8e34   COPY(0,128)-(63,191),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;8e4c
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8e52   1650
	defb 089h,020h,00eh,04ah,006h	;8e56   GOTO 1610
	defb 000h
l1650_fin:

; Las dos mujeres
l1660:	defw l1660_fin,1660		;8e5c   1660
	defb 03ah,08fh,0e6h,083h,083h,020h,0b5h,0ddh,0c5h,0c4h,0deh,0d3h	;8e60   '♦♦ オンナト゛モ
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;8e6d   1670
	defb 0d6h,028h,00fh,040h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;8e71   COPY(64,128)-(127,191),1 TO (40,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;8e89
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;8e90   1680
	defb 089h,020h,00eh,04ah,006h	;8e94   GOTO 1610
	defb 000h
l1680_fin:

; Al menu
l1690:	defw l1690_fin,1690		;8e9a   1690
	defb 03ah,08fh,0e6h	;8e9e   '
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;8ea2   1700
	defb 08dh,020h,00eh,086h,001h,03ah	;8ea6   GOSUB 390:
	defb 089h,020h,00eh,0fah,000h	;8eac   GOTO 250
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;8eb2   1710   (no se llega nunca)
	defb 089h,020h,00eh,0aeh,006h	;8eb6   GOTO 1710
	defb 000h
l1710_fin:

; Lee las frases
l1720:	defw l1720_fin,1720		;8ebc   1720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;8ec0   '●●●●  メッセーシ゛ リート゛
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;8ed5   1730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;8ed9   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;8ee3   ME$(I)="":
	defb 083h	;8eed   NEXT
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;8eef   1740
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;8ef3   FOR I=1 TO A
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;8efd   1750
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;8f01   READ ME$(I):
	defb 083h,020h,049h	;8f0a   NEXT I
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;8f0e   1760
	defb 08eh	;8f12   RETURN
	defb 000h
l1760_fin:

; Dice una frase
l1770:	defw l1770_fin,1770		;8f14   1770
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;8f18   '●●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;8f2e   1780
	defb 051h,0efh,011h,03ah	;8f32   Q=0:
	defb 057h,0efh,011h,03ah	;8f36   W=0:
	defb 051h,057h,0efh,012h	;8f3a   QW=1
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;8f3f   1790
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;8f43   A$=MID$(B$,QW,1)
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;8f52   1800
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8f56   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;8f60    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;8f65   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;8f6b   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;8f72    W=3:
	defb 089h,020h,00eh,03ah,007h,020h	;8f77   GOTO 1850 
	defb 03ah,0a1h,020h,00eh,030h,007h	;8f7d   ELSE 1840
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;8f84   1810
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8f88   IF A$="E" THEN
	defb 020h,08eh	;8f92    RETURN
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;8f95   1820
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;8f99   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8fa3    FOR I=1 TO 100:
	defb 083h	;8faf   NEXT
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;8fb1   1830
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;8fb5   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8fc8   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;8fcf   Q=Q+1
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;8fd5   1840
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;8fd9   QW=QW+1:
	defb 089h,020h,00eh,0feh,006h	;8fe1   GOTO 1790
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;8fe7   1850
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;8feb   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;9003
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;900a   1860
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;900e   LINE(16,184)-(239,192),0,BF
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;9024   1870
	defb 089h,020h,00eh,030h,007h	;9028   GOTO 1840
	defb 000h
l1870_fin:

; Los botones
l1880:	defw l1880_fin,1880		;902e   1880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9032   '●●●● STRIG(T1),(T2)
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;9049   1890
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;904d   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;905f    T3=1:
	defb 089h,020h,00eh,080h,007h	;9065   GOTO 1920
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;906b   1900
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;906f   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9084    T3=2:
	defb 089h,020h,00eh,080h,007h	;908a   GOTO 1920
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9090   1910
	defb 054h,033h,0efh,011h,03ah	;9094   T3=0:
	defb 08eh	;9099   RETURN
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;909b   1920
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;909f   IF INKEY$<>"" THEN
	defb 020h,00eh,080h,007h	;90a8    1920
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;90ad   1930
	defb 08eh	;90b1   RETURN
	defb 000h
l1930_fin:

; Los cursores
l1940:	defw l1940_fin,1940		;90b3   1940
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;90b7   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;90cf
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;90d5   1950
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;90d9   ST=STICK(0) OR STICK(1)
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;90ea   1960
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;90ee   IF ST<>0 THEN
	defb 020h,00eh,0bch,007h	;90f7    1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;90fc   1970
	defb 08eh	;9100   RETURN
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9102   1980
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9106   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9114    Y=Y-1:
	defb 089h,020h,00eh,0dah,007h	;911b   GOTO 2010
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;9121   1990
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;9125   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9134    Y=Y+1:
	defb 089h,020h,00eh,0dah,007h	;913b   GOTO 2010
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;9141   2000
	defb 08eh	;9145   RETURN
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9147   2010
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;914b   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;9162   2020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;9166   FOR I=1 TO 10:
	defb 083h,03ah	;9171   NEXT:
	defb 08eh	;9173   RETURN
	defb 000h
l2020_fin:

; La partida, al disco de la memoria
l2030:	defw l2030_fin,2030		;9175   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9179   '●●●● RAM DISK SAVE
	defb 000h
l2030_fin:
l2035:	defw l2035_fin,2035		;918f   2035
	defb 08dh,020h,00eh,0f0h,00ah	;9193   GOSUB 2800
	defb 000h
l2035_fin:
l2040:	defw l2040_fin,2040		;9199   2040
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;919d   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;91b5
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;91b7   2050
	defb 091h,023h,013h,02ch,04eh,041h,024h	;91bb   PRINT#2,NA$
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;91c3   2060
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;91c7   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;91df
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;91f8   2070
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;91fc   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;9214
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;922a   2080
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;922e   PRINT#2,H(17);H(18);H(19)
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9244   2090
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;9248   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;9260
	defb 00fh,01bh,029h	;9278
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;927c   2100
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;9280   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;1
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,012h	;9298
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;92b0   2110
	defb 0b4h,020h,023h,013h	;92b4   CLOSE #2
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;92b9   2120
	defb 08eh	;92bd   RETURN
	defb 000h
l2120_fin:

; Lee la partida del disco de la memoria
l2130:	defw l2130_fin,2130		;92bf   2130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;92c3   '●●●● RAM DISK READ
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;92d9   2140
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;92dd   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;92f6   2150
	defb 085h,023h,013h,02ch,04eh,041h,024h	;92fa   INPUT#2,NA$
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9302   2160
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;9306   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;931e
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;9337   2170
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;933b   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;9353
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;9369   2180
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h	;936d   INPUT#2,H(17),H(18),H(19)
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;9383   2190
	defb 085h,023h,013h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h	;9387   INPUT#2,H(20),H(21),H(22),H(23),H(24),H(25),H(26),H(27)
	defb 00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h	;939f
	defb 00fh,01bh,029h	;93b7
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;93bb   2200
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h	;93bf   INPUT#2,H(28),H(29),H(30),H(31),H(32),H(33),T1,T2,M4
	defb 00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h,00fh,021h,029h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;93d7
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;93f0   2210
	defb 0b4h,020h,023h,013h	;93f4   CLOSE #2
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;93f9   2220
	defb 08eh	;93fd   RETURN
	defb 000h
l2220_fin:

; La partida, al disco de verdad
l2230:	defw l2230_fin,2230		;93ff   2230
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9403   '●●●● DISK SAVE
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;9415   2240
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;9419   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;9431
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;943b   2250
	defb 095h,020h,0a6h,020h,089h,020h,00eh,02eh,009h	;943f   ON ERROR GOTO 2350
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;9449   2260
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;944d   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;945c   2270
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9460   PRINT#2,NA$
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9468   2280
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;946c   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9484
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;949d   2290
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;94a1   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;94b9
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;94cf   2300
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;94d3   PRINT#2,H(17);H(18);H(19)
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;94e9   2310
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;94ed   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;9505
	defb 00fh,01bh,029h	;951d
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9521   2320
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;9525   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;1
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,012h	;953d
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;9555   2330
	defb 0b4h,020h,023h,013h	;9559   CLOSE #2
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;955e   2340
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9562   ON ERROR GOTO 0:
	defb 08eh	;956c   RETURN
	defb 000h
l2340_fin:

; Fallos del disco
l2350:	defw l2350_fin,2350		;956e   2350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h	;9572   '●●●● ERROR
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;9580   2360
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;9584   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;959c
	defb 000h
l2360_fin:
;     Error de disco! / Numero de error
l2370:	defw l2370_fin,2370		;95ac   2370
	defb 051h,0efh,011h,03ah	;95b0   Q=0:
	defb 057h,0efh,012h,03ah	;95b4   W=1:
	defb 051h,057h,0efh,012h,03ah	;95b8   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;95bd   GOSUB 1790
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;95c3   2380
	defb 0a7h,020h,00eh,056h,009h	;95c7   RESUME 2390
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;95cd   2390
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;95d1   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l2390_fin:
;     Lo intentamos otra vez?
l2400:	defw l2400_fin,2400		;95e8   2400
	defb 051h,0efh,011h,03ah	;95ec   Q=0:
	defb 057h,0efh,014h,03ah	;95f0   W=3:
	defb 051h,057h,0efh,012h,03ah	;95f4   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;95f9   GOSUB 1790
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;95ff   2410
	defb 08dh,020h,00eh,0b8h,001h,03ah	;9603   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;9609   GOSUB 390
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;960f   2420
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9613   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,088h,009h	;9621    2440
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;9626   2430
	defb 089h,020h,00eh,0f6h,004h	;962a   GOTO 1270
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;9630   2440
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9634   ON ERROR GOTO 0:
	defb 089h,020h,00eh,005h,005h	;963e   GOTO 1285
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;9644   2450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;9648   '●●●● ERROR 2
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9658   2460
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;965c   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;9674
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;968c
	defb 000h
l2460_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l2470:	defw l2470_fin,2470		;9696   2470
	defb 08dh,020h,00eh,0eah,006h	;969a   GOSUB 1770
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;96a0   2480
	defb 0a7h,020h,00eh,0bah,009h	;96a4   RESUME 2490
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;96aa   2490
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;96ae   FOR I=1 TO 100:
	defb 083h	;96b9   NEXT
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;96bb   2500
	defb 041h,024h,0efh,0ech	;96bf   A$=INKEY$
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;96c4   2510
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;96c8   IF A$=CHR$(13) THEN
	defb 020h,00eh,0d8h,009h,020h	;96d5    2520 
	defb 03ah,0a1h,020h,00eh,0c4h,009h	;96da   ELSE 2500
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;96e1   2520
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;96e5   IF INKEY$<>"" THEN
	defb 020h,00eh,0d8h,009h	;96ee    2520
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;96f3   2530
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;96f7   LINE(16,161)-(239,192),0,BF
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;970d   2540
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9711   ON ERROR GOTO 0:
	defb 089h,020h,00eh,06eh,005h	;971b   GOTO 1390
	defb 000h
l2540_fin:

; Los colores
l2550:	defw l2550_fin,2550		;9721   2550
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;9725   '●●●● NOMAL PALET DATA
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;973e   2560
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;9742   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;975a
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;9772
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;977b   2570
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;977f   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;9797
	defb 030h	;97af
	defb 000h
l2570_fin:

; Los sprites
l2580:	defw l2580_fin,2580		;97b1   2580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;97b5   '●●●● SPRITE DATA
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;97c9   2590
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;97cd   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;97e6   2600
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;97ea   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l2600_fin:

; Frases del taller
l2610:	defw l2610_fin,2610		;9802   2610
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;9806   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l2610_fin:
l2620:	defw l2620_fin,2620		;981a   2620
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;981e   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;982f   2630
	defb 084h,020h,022h,0f1h,0f8h,08eh,093h,0e3h,0deh,020h,09ch,08dh,093h,0f8h,09ch,0e3h,091h,099h,0deh,0efh,09dh,0e8h,0a1h,045h	;9833   DATA "むりょうて゛ しゅうりしてあけ゛ますね。E"
	defb 022h	;984b
	defb 000h
l2630_fin:
;     Te lo reparo gratis.
l2640:	defw l2640_fin,2640		;984d   2640
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,096h,0fdh,0f8h,08eh,093h,0a1h,020h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0e0h,0deh	;9851   DATA "しゅうりかんりょう。 か゛んは゛ってくた゛さい。E"
	defb 09bh,092h,0a1h,045h,022h	;9869
	defb 000h
l2640_fin:
;     Reparado. Mucho animo.

; Frases de la policia
l2650:	defw l2650_fin,2650		;986f   2650
	defb 084h,020h,022h,091h,0e5h,0e0h,0e9h,020h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,0eah,020h,09ch,08dh,093h,0f8h,09dh,0f9h	;9873   DATA "あなたの モヒ゛ルシャーツは しゅうりするRひつようか゛ ありません。E"
	defb 052h,0ebh,0e2h,0f6h,093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,0a1h,045h,022h	;988b
	defb 000h
l2650_fin:
;     A tu Mobile Shirts no le / hace falta reparacion.
l2660:	defw l2660_fin,2660		;989c   2660
	defb 03ah,08fh,0e6h,083h,083h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;98a0   '♦♦ スヘ゜ースホ゜リス
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;98b0   2670
	defb 084h,020h,022h,097h,0f0h,0eah,020h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,0e5h,092h,0f6h,0a1h,052h,09ch,08fh,096h,0f8h,020h	;98b4   DATA "きみは ホ゜イントか゛ないよ。Rしっかり かせいて゛きなさい。E"
	defb 096h,09eh,092h,0e3h,0deh,097h,0e5h,09bh,092h,0a1h,045h,022h	;98cc
	defb 000h
l2670_fin:
;     No tienes puntos. / Ponte a ganarlos de verdad.
l2680:	defw l2680_fin,2680		;98d9   2680
	defb 084h,020h,022h,0f0h,0fdh,0e5h,0e9h,0e0h,0f2h,0e6h,020h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0fah,0a1h,045h,022h	;98dd   DATA "みんなのために か゛んは゛ってくれ。E"
	defb 000h
l2680_fin:
;     Esfuerzate por todos.
l2690:	defw l2690_fin,2690		;98f5   2690
	defb 084h,020h,022h,097h,0f0h,0eah,020h,09bh,092h,09ah,093h,0d7h,0ddh,0b8h,0e6h,0e0h,08fh,09ch,0e3h,092h,0f9h,0a1h,052h,09ah	;98f9   DATA "きみは さいこうランクにたっしている。Rこれからも か゛んは゛りたまえ。E"
	defb 0fah,096h,0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;9911
	defb 000h
l2690_fin:
;     Ya tienes el rango mas alto. / Sigue asi.

; Los rangos
l2700:	defw l2700_fin,2700		;9923   2700
	defb 084h,020h,022h,097h,0f0h,0e9h,020h,0d7h,0ddh,0b8h,096h,0deh,020h,091h,096h,0deh,08fh,0e0h,0f6h,0a1h,052h,09ah,0fah,096h	;9927   DATA "きみの ランクか゛ あか゛ったよ。Rこれからも か゛んは゛りたまえ。E"
	defb 0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;993f
	defb 000h
l2700_fin:
;     Has subido de rango. / Sigue asi.
l2710:	defw l2710_fin,2710		;994f   2710
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,04bh	;9953   '●●●● RANK
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;9960   2720
	defb 084h,020h,022h,0c9h,0b0h,0cfh,0d9h,020h,020h,022h,02ch,022h,0d0h,0c4h,0deh,0d9h,020h,020h,022h,02ch,022h,0b1h,0afh,0cah	;9964   DATA "ノーマル  ","ミト゛ル  ","アッハ゜ー ","エクセレント"
	defb 0dfh,0b0h,020h,022h,02ch,022h,0b4h,0b8h,0beh,0dah,0ddh,0c4h,022h	;997c
	defb 000h
l2720_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Frases de la plaza
l2730:	defw l2730_fin,2730		;998a   2730
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;998e   '●●●● サカハ゛
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;999b   2740
	defb 084h,020h,022h,0f0h,0fdh,0e5h,086h,0eah,0f4h,098h,020h,097h,08dh,093h,09ch,08dh,0e2h,09ch,0e3h,098h,0fah,0a1h,052h,0e0h	;999f   DATA "みんなをはやく きゅうしゅつしてくれ。Rたのんた゛そ゛。E"
	defb 0e9h,0fdh,0e0h,0deh,09fh,0deh,0a1h,045h,022h	;99b7
	defb 000h
l2740_fin:
;     Rescatalas pronto. / Cuento contigo.
l2750:	defw l2750_fin,2750		;99c1   2750
	defb 084h,020h,022h,095h,0fah,0e9h,092h,092h,0e5h,09dh,0deh,099h,086h,020h,0eah,0f4h,098h,0e0h,09dh,099h,0e3h,098h,0e0h,0deh	;99c5   DATA "おれのいいなす゛けを はやくたすけてくた゛さい!E"
	defb 09bh,092h,021h,045h,022h	;99dd
	defb 000h
l2750_fin:
;     Rescate pronto a mi prometida!
l2760:	defw l2760_fin,2760		;99e3   2760
	defb 084h,020h,022h,0e5h,09eh,0deh,020h,0fch,0e0h,09ch,0e0h,0e1h,0e0h,0deh,099h,096h,0deh,020h,0e9h,09ah,08fh,0e0h,0fdh,0e3h	;99e7   DATA "なせ゛ わたしたちた゛けか゛ のこったんて゛しょうか?Rまったくわからないわ。E"
	defb 0deh,09ch,08eh,093h,096h,03fh,052h,0efh,08fh,0e0h,098h,0fch,096h,0f7h,0e5h,092h,0fch,0a1h,045h,022h	;99ff
	defb 000h
l2760_fin:
;     Por que quedaremos solo nosotras? / No lo entiendo.

; Baja la musica poco a poco y la calla
l2800:	defw l2800_fin,2800		;9a14   2800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;9a18   '●●●● SOUND OFF
	defb 000h
l2800_fin:
l2810:	defw l2810_fin,2810		;9a2a   2810
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;9a2e   _MGSND(4,128,32)
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;9a3e   2820
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;9a42   FOR I=1 TO 600:
	defb 083h	;9a4e   NEXT
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;9a50   2830
	defb 05fh,043h,04ch,052h,053h,044h	;9a54   _CLRSD
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;9a5b   2840
	defb 08eh	;9a5f   RETURN
	defb 000h
l2840_fin:

; No hay mas lineas
	defw 00000h		;9a61
