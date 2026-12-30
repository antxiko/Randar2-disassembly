; RANDAR II - MSX2 (COMPILE, 1989) - MIK-T.BAS: el pueblo de Mikan, 224 lineas
; Es el fichero MIK-T.BAS. El mismo programa, solo en texto: src/mik_t.bas. Generado por tools/programa.py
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


; El pueblo del planeta Mikan
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ MIK-T.BAS ]
	defb 05bh,020h,04dh,049h,04bh,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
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

; El dibujo del pueblo
l60:	defw l60_fin,60		;807c   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8080   SETPAGE,3:
	defb 09fh,03ah	;8088   CLS:
	defb 0cfh,020h,022h,054h,02dh,04dh,049h,04bh,02eh,043h,04fh,04dh,022h,02ch,053h	;808a   BLOAD "T-MIK.COM",S
	defb 000h
l60_fin:

; Los dibujos del pueblo
l70:	defw l70_fin,70		;809a   70
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;809e   _BIRON(3,0,1,0)
	defb 000h
l70_fin:

; Una raya en la pagina 1, para borrar con ella
l80:	defw l80_fin,80		;80ae   80
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;80b2   SETPAGE,1:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,011h,029h,02ch,016h	;80ba   LINE(0,0)-(255,0),5
	defb 000h
l80_fin:

; Los dibujos del pueblo
l100:	defw l100_fin,100		;80ca   100
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;80ce   SETPAGE,0
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80d6   110
	defb 08dh,020h,00eh,052h,008h	;80da   GOSUB 2130
	defb 000h
l110_fin:

; El codigo que borra la ventana
l120:	defw l120_fin,120		;80e0   120
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;80e4   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;80eb   A=USR(0)
	defb 000h
l120_fin:

; Los colores
l130:	defw l130_fin,130		;80f2   130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;80f6   '●●●● PALET SET
	defb 000h
l130_fin:

; Colores y sprites
l140:	defw l140_fin,140		;8108   140
	defb 08ch,020h,00eh,0f6h,009h	;810c   RESTORE 2550
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8112   150
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;8116   FOR I=1 TO 15
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;8121   160
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;8125   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;812d   COLOR=(I,A,B,C)
	defb 000h
l160_fin:
l170:	defw l170_fin,170		;8139   170
	defb 083h	;813d   NEXT
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;813f   180
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8143   '●●●● SPRITE SET
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8156   190
	defb 08ch,020h,00eh,014h,00ah	;815a   RESTORE 2580
	defb 000h
l190_fin:

; Dos sprites
l200:	defw l200_fin,200		;8160   200
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;8164   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;816e   B$=""
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;8174   210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;8178   FOR I=1 TO 8
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;8182   220
	defb 087h,020h,041h,024h,03ah	;8186   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;818b   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;81a1   230
	defb 083h,03ah	;81a5   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;81a7   SPRITE$(J)=B$
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;81b0   240
	defb 083h	;81b4   NEXT
	defb 000h
l240_fin:

; La musica del pueblo
l245:	defw l245_fin,245		;81b6   245
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;81ba   _SOUT(&HA,0)
	defb 000h
l245_fin:

; El menu: taller, policia, hotel, puerto y plaza
l250:	defw l250_fin,250		;81c7   250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;81cb   '●●●● COMMAND
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;81db   260
	defb 041h,0efh,0ddh,028h,011h,029h	;81df   A=USR(0)
	defb 000h
l260_fin:

; El menu: taller, hotel, el alcalde y salir
l270:	defw l270_fin,270		;81e6   270
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch	;81ea   COPY(80,0)-(159,63),1 TO (32,48),0
	defb 00fh,030h,029h,02ch,011h	;8202
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;8208   280
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;820c   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;8224
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;822b   290
	defb 0d6h,028h,00fh,040h,02ch,00fh,040h,029h,0f2h,028h,00fh,07fh,02ch,00fh,067h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;822f   COPY(64,64)-(127,103),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8247
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;824e   300
	defb 059h,044h,0efh,015h,03ah	;8252   YD=4:
	defb 059h,0efh,012h,03ah	;8257   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;825b   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8272   310
	defb 08dh,020h,00eh,094h,007h	;8276   GOSUB 1940
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;827c   320
	defb 08dh,020h,00eh,058h,007h	;8280   GOSUB 1880
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8286   330
	defb 08bh,020h,054h,033h,020h,0dah	;828a   IF T3 THEN
	defb 020h,00eh,054h,001h,020h	;8290    340 
	defb 03ah,0a1h,020h,00eh,036h,001h	;8295   ELSE 310
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;829c   340
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;82a0   IF T3=2 THEN
	defb 020h,00eh,036h,001h	;82a8    310
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;82ad   350
	defb 08dh,020h,00eh,086h,001h,03ah	;82b1   GOSUB 390:
	defb 08bh,020h,059h,0efh,015h,020h,0dah	;82b7   IF Y=4 THEN
	defb 020h,00eh,072h,001h	;82be    370
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;82c3   360
	defb 041h,0efh,0ddh,028h,011h,029h	;82c7   A=USR(0)
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;82ce   370
	defb 095h,020h,059h,020h,089h,020h,00eh,0d0h,002h,02ch,00eh,0bah,004h,02ch,00eh,096h,005h,02ch,00eh,028h,005h	;82d2   ON Y GOTO 720,1210,1430,1320
	defb 000h
l370_fin:

; El menu: taller, policia, hotel, puerto y plaza
l380:	defw l380_fin,380		;82e8   380
	defb 089h,020h,00eh,07ch,001h	;82ec   GOTO 380
	defb 000h
l380_fin:

; Cierra el menu
l390:	defw l390_fin,390		;82f2   390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;82f6   '●●●● COM CLOSE
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;8308   400
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;830c   PUTSPRITE 0,(0,215)
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;8318   410
	defb 0d6h,028h,00fh,088h,02ch,00fh,060h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0a7h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h	;831c   COPY(136,96)-(231,167),3 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8334
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;833b   420
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;833f   LINE(16,161)-(239,192),0,BF
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8355   430
	defb 08eh	;8359   RETURN
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;835b   440
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;835f   '●●●● COM [Y/N]
	defb 000h
l440_fin:

; El recuadro de SI o NO
l450:	defw l450_fin,450		;8371   450
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;8375   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;838d
	defb 000h
l450_fin:

; SI o NO
l460:	defw l460_fin,460		;8394   460
	defb 0d6h,028h,00fh,080h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch	;8398   COPY(128,64)-(167,87),1 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;83b0
	defb 059h,0efh,012h	;83b7   Y=1
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;83bb   470
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;83bf   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;83d6   480
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;83da   ST=STICK(0) OR STICK(1)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;83eb   490
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;83ef   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;83fd    Y=1:
	defb 089h,020h,00eh,0d6h,001h	;8402   GOTO 470
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;8408   500
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;840c   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;841a    Y=2:
	defb 089h,020h,00eh,0d6h,001h	;841f   GOTO 470
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8425   510
	defb 08dh,020h,00eh,058h,007h	;8429   GOSUB 1880
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;842f   520
	defb 08bh,020h,054h,033h,020h,0dah	;8433   IF T3 THEN
	defb 020h,08eh	;8439    RETURN
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;843c   530
	defb 089h,020h,00eh,0e0h,001h	;8440   GOTO 480
	defb 000h
l530_fin:

; Espera, y al menu
l540:	defw l540_fin,540		;8446   540
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;844a   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;8462
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8471   550
	defb 03ah,08fh,0e6h	;8475   '
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8479   560
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;847d   FOR I=1 TO 200
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8488   570
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;848c   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,062h,002h	;84a0    610
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;84a5   580
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;84a9   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,062h,002h	;84bd    610
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;84c2   590
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;84c6   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,062h,002h	;84d7    610
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;84dc   600
	defb 083h	;84e0   NEXT
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;84e2   610
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;84e6   LINE(16,161)-(239,192),0,BF
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;84fc   620
	defb 089h,020h,00eh,0fah,000h	;8500   GOTO 250
	defb 000h
l620_fin:

; Espera, y vuelve
l630:	defw l630_fin,630		;8506   630   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;850a   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;8522
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;852f   640   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8533   '
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8537   650   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;853b   FOR I=1 TO 200
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8546   660   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;854a   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0bch,002h	;855e    700
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8563   670   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8567   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0bch,002h	;857b    700
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8580   680   (no se llega nunca)
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8584   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0bch,002h	;8595    700
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;859a   690   (no se llega nunca)
	defb 083h	;859e   NEXT
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;85a0   700   (no se llega nunca)
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;85a4   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;85ba   A=USR(0)
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;85c1   710   (no se llega nunca)
	defb 08eh	;85c5   RETURN
	defb 000h
l710_fin:

; El taller, gratis: baja el danio de dos en dos
l720:	defw l720_fin,720		;85c7   720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;85cb   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;85df   730
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;85e3   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;85fb
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8600   740
	defb 041h,0efh,015h	;8604   A=4
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8608   750
	defb 08ch,020h,00eh,03ch,00ah	;860c   RESTORE 2620
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8612   760
	defb 08dh,020h,00eh,0b8h,006h	;8616   GOSUB 1720
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;861c   770
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8620   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;862a    B$=ME$(3):
	defb 089h,020h,00eh,016h,003h	;8635   GOTO 790
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;863b   780
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;863f   B$=ME$(1)
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8649   790
	defb 08dh,020h,00eh,0eah,006h	;864d   GOSUB 1770
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8653   800
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8657   IF H(2)=0 THEN
	defb 020h,00eh,01ch,002h	;8661    540
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8666   810
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;866a   IF H(2)=0 THEN
	defb 020h,00eh,052h,003h	;8674    850
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;8679   820
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,013h,03ah	;867d   H(2)=H(2)-2:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;8689   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;8693    H(2)=0
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;869b   830
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;869f   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;86aa   PRINT#1,USING"##%";H(2)
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;86ba   840
	defb 089h,020h,00eh,02ah,003h	;86be   GOTO 810
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;86c4   850
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;86c8   B$=ME$(2):
	defb 051h,0efh,011h,03ah	;86d2   Q=0:
	defb 057h,0efh,012h,03ah	;86d6   W=1:
	defb 051h,057h,0efh,012h,03ah	;86da   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;86df   GOSUB 1790
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;86e5   860
	defb 089h,020h,00eh,01ch,002h	;86e9   GOTO 540
	defb 000h
l860_fin:

; El hotel
l1210:	defw l1210_fin,1210		;86ef   1210
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;86f3   '●●●● ホテル FOR SAVING
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;870a   1220
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;870e   COPY(160,0)-(231,63),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;8726
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;872c   1230
	defb 042h,024h,0efh,022h,0f6h,093h,09ah,09fh,020h,095h,092h,0e3h,0deh,098h,0e0h,0deh,09bh,092h,0efh,09ch,0e0h,0a1h,052h,0beh	;8730   B$="ようこそ おいて゛くた゛さいました。Rセーフ゛を しましょうか?E":
	defb 0b0h,0cch,0deh,086h,020h,09ch,0efh,09ch,08eh,093h,096h,03fh,045h,022h,03ah	;8748
	defb 08dh,020h,00eh,0eah,006h	;8757   GOSUB 1770
	defb 000h
l1230_fin:
;     Bienvenido. / Guardamos?
l1240:	defw l1240_fin,1240		;875d   1240
	defb 08dh,020h,00eh,0b8h,001h,03ah	;8761   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;8767   GOSUB 390
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;876d   1250
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8771   LINE(16,161)-(239,192),0,BF
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8787   1260
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;878b   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,014h,005h	;8799    1300
	defb 000h
l1260_fin:
l1265:	defw l1265_fin,1265		;879e   1265
	defb 08dh,020h,00eh,0b8h,00bh	;87a2   GOSUB 3000
	defb 000h
l1265_fin:
l1270:	defw l1270_fin,1270		;87a8   1270
	defb 0bdh,020h,018h,03ah	;87ac   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;87b0   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,006h	;87c2   GOSUB 1770
	defb 000h
l1270_fin:
;     Guardando.
l1280:	defw l1280_fin,1280		;87c8   1280
	defb 0bdh,020h,016h,03ah	;87cc   COLOR 5:
	defb 08dh,020h,00eh,0b6h,008h	;87d0   GOSUB 2230
	defb 000h
l1280_fin:
l1285:	defw l1285_fin,1285		;87d6   1285
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;87da   _SOUT(&HA,0)
	defb 000h
l1285_fin:
l1290:	defw l1290_fin,1290		;87e7   1290
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;87eb   LINE(16,161)-(239,192),0,BF
	defb 000h
l1290_fin:
l1300:	defw l1300_fin,1300		;8801   1300
	defb 042h,024h,0efh,022h,0efh,0e0h,020h,095h,092h,0e3h,0deh,098h,0e0h,0deh,09bh,092h,0e8h,0a1h,045h,022h,03ah	;8805   B$="また おいて゛くた゛さいね。E":
	defb 08dh,020h,00eh,0eah,006h	;881a   GOSUB 1770
	defb 000h
l1300_fin:
;     Vuelva por aqui.
l1310:	defw l1310_fin,1310		;8820   1310
	defb 089h,020h,00eh,01ch,002h	;8824   GOTO 540
	defb 000h
l1310_fin:

; Salir del pueblo. El comentario del programa duda: "puerto espacial, o que?"
l1320:	defw l1320_fin,1320		;882a   1320
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h,020h,0b6h,0c5h,03fh	;882e   '●●●● スヘ゜ースホ゜ート カナ?
	defb 000h
l1320_fin:
l1340:	defw l1340_fin,1340		;8844   1340
	defb 042h,024h,0efh,022h,0f1h,0f7h,086h,020h,0e3h,0deh,0f9h,0e9h,0e3h,0deh,09dh,096h,03fh,045h,022h,03ah	;8848   B$="むらを て゛るのて゛すか?E":
	defb 08dh,020h,00eh,0eah,006h	;885c   GOSUB 1770
	defb 000h
l1340_fin:
;     Se marcha del pueblo?
l1350:	defw l1350_fin,1350		;8862   1350
	defb 08dh,020h,00eh,0b8h,001h,03ah	;8866   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;886c   GOSUB 390
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8872   1360
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8876   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,082h,005h	;8884    1410
	defb 000h
l1360_fin:
l1365:	defw l1365_fin,1365		;8889   1365
	defb 08dh,020h,00eh,0b8h,00bh	;888d   GOSUB 3000
	defb 000h
l1365_fin:
l1370:	defw l1370_fin,1370		;8893   1370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8897   LINE(16,161)-(239,192),0,BF
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;88ad   1380
	defb 08dh,020h,00eh,0eeh,007h	;88b1   GOSUB 2030
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;88b7   1390
	defb 095h,020h,0a6h,020h,089h,020h,00eh,092h,009h	;88bb   ON ERROR GOTO 2450
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;88c5   1400
	defb 08ah,020h,022h,04dh,049h,04bh,02dh,043h,02eh,042h,041h,053h,022h	;88c9   RUN "MIK-C.BAS"
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;88d7   1410
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;88db   LINE(16,161)-(239,192),0,BF
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;88f1   1420
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;88f5   A=USR(0):
	defb 089h,020h,00eh,0fah,000h	;88fc   GOTO 250
	defb 000h
l1420_fin:

; El alcalde: cuenta lo de la barrera y dice la palabra que la abre
l1430:	defw l1430_fin,1430		;8902   1430
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,09fh,0fdh,0e1h,08eh,093h	;8906   '●●●● そんちょう
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8914   1440
	defb 08ch,020h,00eh,0aah,00ah,03ah	;8918   RESTORE 2730:
	defb 041h,0efh,014h,03ah	;891e   A=3:
	defb 08dh,020h,00eh,0b8h,006h	;8922   GOSUB 1720
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8928   1450
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,03fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;892c   COPY(0,64)-(63,127),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;8944
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;894a   1460
	defb 08bh,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0dah	;894e   IF H(24)=1 THEN
	defb 020h,00eh,068h,006h	;8959    1640
	defb 000h
l1460_fin:
l1590:	defw l1590_fin,1590		;895e   1590
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;8962   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,006h	;896c   GOSUB 1770
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8972   1600
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8976   FOR I=1 TO 500:
	defb 083h	;8982   NEXT
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8984   1610
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8988   LINE(16,161)-(239,192),0,BF
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;899e   1620
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;89a2   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,006h	;89ac   GOSUB 1770
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;89b2   1630
	defb 08dh,020h,00eh,01ch,002h	;89b6   GOSUB 540
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;89bc   1640
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;89c0   B$=ME$(3):
	defb 08dh,020h,00eh,0eah,006h	;89ca   GOSUB 1770
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;89d0   1650
	defb 08dh,020h,00eh,01ch,002h	;89d4   GOSUB 540
	defb 000h
l1650_fin:

; Lee las frases
l1720:	defw l1720_fin,1720		;89da   1720
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;89de   '●●●●  メッセーシ゛ リート゛
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;89f3   1730
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;89f7   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;8a01   ME$(I)="":
	defb 083h	;8a0b   NEXT
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;8a0d   1740
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;8a11   FOR I=1 TO A
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;8a1b   1750
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;8a1f   READ ME$(I):
	defb 083h,020h,049h	;8a28   NEXT I
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;8a2c   1760
	defb 08eh	;8a30   RETURN
	defb 000h
l1760_fin:

; Dice una frase
l1770:	defw l1770_fin,1770		;8a32   1770
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;8a36   '●●●●  メッセーシ゛ フ゜ット
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;8a4b   1780
	defb 051h,0efh,011h,03ah	;8a4f   Q=0:
	defb 057h,0efh,011h,03ah	;8a53   W=0:
	defb 051h,057h,0efh,012h	;8a57   QW=1
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;8a5c   1790
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;8a60   A$=MID$(B$,QW,1)
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;8a6f   1800
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8a73   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;8a7d    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;8a82   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;8a88   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;8a8f    W=3:
	defb 089h,020h,00eh,03ah,007h,020h	;8a94   GOTO 1850 
	defb 03ah,0a1h,020h,00eh,030h,007h	;8a9a   ELSE 1840
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;8aa1   1810
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8aa5   IF A$="E" THEN
	defb 020h,08eh	;8aaf    RETURN
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;8ab2   1820
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;8ab6   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8ac0    FOR I=1 TO 100:
	defb 083h	;8acc   NEXT
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;8ace   1830
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;8ad2   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8ae5   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;8aec   Q=Q+1
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;8af2   1840
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;8af6   QW=QW+1:
	defb 089h,020h,00eh,0feh,006h	;8afe   GOTO 1790
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;8b04   1850
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;8b08   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;8b20
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;8b27   1860
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8b2b   LINE(16,184)-(239,192),0,BF
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;8b41   1870
	defb 089h,020h,00eh,030h,007h	;8b45   GOTO 1840
	defb 000h
l1870_fin:

; Los botones
l1880:	defw l1880_fin,1880		;8b4b   1880
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8b4f   '●●●● STRIG(T1),(T2)
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;8b66   1890
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8b6a   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8b7c    T3=1:
	defb 089h,020h,00eh,080h,007h	;8b82   GOTO 1920
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;8b88   1900
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8b8c   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8ba1    T3=2:
	defb 089h,020h,00eh,080h,007h	;8ba7   GOTO 1920
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8bad   1910
	defb 054h,033h,0efh,011h,03ah	;8bb1   T3=0:
	defb 08eh	;8bb6   RETURN
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;8bb8   1920
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8bbc   IF INKEY$<>"" THEN
	defb 020h,00eh,080h,007h	;8bc5    1920
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;8bca   1930
	defb 08eh	;8bce   RETURN
	defb 000h
l1930_fin:

; Los cursores
l1940:	defw l1940_fin,1940		;8bd0   1940
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8bd4   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8bec
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;8bf2   1950
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8bf6   ST=STICK(0) OR STICK(1)
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;8c07   1960
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8c0b   IF ST<>0 THEN
	defb 020h,00eh,0bch,007h	;8c14    1980
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;8c19   1970
	defb 08eh	;8c1d   RETURN
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;8c1f   1980
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8c23   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8c31    Y=Y-1:
	defb 089h,020h,00eh,0dah,007h	;8c38   GOTO 2010
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;8c3e   1990
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;8c42   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8c51    Y=Y+1:
	defb 089h,020h,00eh,0dah,007h	;8c58   GOTO 2010
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;8c5e   2000
	defb 08eh	;8c62   RETURN
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;8c64   2010
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8c68   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2010_fin:
l2020:	defw l2020_fin,2020		;8c7f   2020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8c83   FOR I=1 TO 10:
	defb 083h,03ah	;8c8e   NEXT:
	defb 08eh	;8c90   RETURN
	defb 000h
l2020_fin:

; La partida, al disco de la memoria
l2030:	defw l2030_fin,2030		;8c92   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;8c96   '●●●● RAM DISK SAVE
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8cac   2040
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;8cb0   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;8cc8
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8cca   2050
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8cce   PRINT#2,NA$
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8cd6   2060
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;8cda   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;8cf2
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8d0b   2070
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;8d0f   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;8d27
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8d3d   2080
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;8d41   PRINT#2,H(17);H(18);H(19)
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;8d57   2090
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;8d5b   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;8d73
	defb 00fh,01bh,029h	;8d8b
	defb 000h
l2090_fin:

; Las ultimas variables, los mandos, el planeta (2 = Mikan) y la casilla de salida al campo
l2100:	defw l2100_fin,2100		;8d8f   2100
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;8d93   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;2;&HD0D6
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,013h,03bh	;8dab
	defb 00ch,0d6h,0d0h	;8dc3
	defb 000h
l2100_fin:

; La partida, al disco de la memoria
l2110:	defw l2110_fin,2110		;8dc7   2110
	defb 0b4h,020h,023h,013h	;8dcb   CLOSE #2
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8dd0   2120
	defb 08eh	;8dd4   RETURN
	defb 000h
l2120_fin:

; Lee la partida del disco de la memoria
l2130:	defw l2130_fin,2130		;8dd6   2130
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;8dda   '●●●● RAM DISK READ
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;8df0   2140
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8df4   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8e0d   2150
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8e11   INPUT#2,NA$
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8e19   2160
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;8e1d   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;8e35
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8e4e   2170
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;8e52   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;8e6a
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;8e80   2180
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h	;8e84   INPUT#2,H(17),H(18),H(19)
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;8e9a   2190
	defb 085h,023h,013h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h	;8e9e   INPUT#2,H(20),H(21),H(22),H(23),H(24),H(25),H(26),H(27)
	defb 00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h	;8eb6
	defb 00fh,01bh,029h	;8ece
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;8ed2   2200
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h	;8ed6   INPUT#2,H(28),H(29),H(30),H(31),H(32),H(33),T1,T2,M4
	defb 00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h,00fh,021h,029h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;8eee
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;8f07   2210
	defb 0b4h,020h,023h,013h	;8f0b   CLOSE #2
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8f10   2220
	defb 08eh	;8f14   RETURN
	defb 000h
l2220_fin:

; La partida, al disco de verdad
l2230:	defw l2230_fin,2230		;8f16   2230
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;8f1a   '●●●● DISK SAVE
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;8f2c   2240
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;8f30   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;8f48
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;8f52   2250
	defb 095h,020h,0a6h,020h,089h,020h,00eh,02eh,009h	;8f56   ON ERROR GOTO 2350
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;8f60   2260
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;8f64   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8f73   2270
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8f77   PRINT#2,NA$
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;8f7f   2280
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;8f83   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;8f9b
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;8fb4   2290
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;8fb8   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;8fd0
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;8fe6   2300
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;8fea   PRINT#2,H(17);H(18);H(19)
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;9000   2310
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;9004   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;901c
	defb 00fh,01bh,029h	;9034
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9038   2320
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;903c   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;5
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,016h	;9054
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;906c   2330
	defb 0b4h,020h,023h,013h	;9070   CLOSE #2
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;9075   2340
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9079   ON ERROR GOTO 0:
	defb 08eh	;9083   RETURN
	defb 000h
l2340_fin:

; Fallos del disco
l2350:	defw l2350_fin,2350		;9085   2350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h	;9089   '●●●● ERROR
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;9097   2360
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;909b   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;90b3
	defb 000h
l2360_fin:
;     Error de disco! / Numero de error
l2370:	defw l2370_fin,2370		;90c3   2370
	defb 051h,0efh,011h,03ah	;90c7   Q=0:
	defb 057h,0efh,012h,03ah	;90cb   W=1:
	defb 051h,057h,0efh,012h,03ah	;90cf   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;90d4   GOSUB 1790
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;90da   2380
	defb 0a7h,020h,00eh,056h,009h	;90de   RESUME 2390
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;90e4   2390
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;90e8   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l2390_fin:
;     Lo intentamos otra vez?
l2400:	defw l2400_fin,2400		;90ff   2400
	defb 051h,0efh,011h,03ah	;9103   Q=0:
	defb 057h,0efh,014h,03ah	;9107   W=3:
	defb 051h,057h,0efh,012h,03ah	;910b   QW=1:
	defb 08dh,020h,00eh,0feh,006h	;9110   GOSUB 1790
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;9116   2410
	defb 08dh,020h,00eh,0b8h,001h,03ah	;911a   GOSUB 440:
	defb 08dh,020h,00eh,086h,001h	;9120   GOSUB 390
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;9126   2420
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;912a   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,088h,009h	;9138    2440
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;913d   2430
	defb 089h,020h,00eh,0f6h,004h	;9141   GOTO 1270
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;9147   2440
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;914b   ON ERROR GOTO 0:
	defb 089h,020h,00eh,014h,005h	;9155   GOTO 1300
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;915b   2450
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;915f   '●●●● ERROR 2
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;916f   2460
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;9173   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;918b
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;91a3
	defb 000h
l2460_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l2470:	defw l2470_fin,2470		;91ad   2470
	defb 08dh,020h,00eh,0eah,006h	;91b1   GOSUB 1770
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;91b7   2480
	defb 0a7h,020h,00eh,0bah,009h	;91bb   RESUME 2490
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;91c1   2490
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;91c5   FOR I=1 TO 100:
	defb 083h	;91d0   NEXT
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;91d2   2500
	defb 041h,024h,0efh,0ech	;91d6   A$=INKEY$
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;91db   2510
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;91df   IF A$=CHR$(13) THEN
	defb 020h,00eh,0d8h,009h,020h	;91ec    2520 
	defb 03ah,0a1h,020h,00eh,0c4h,009h	;91f1   ELSE 2500
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;91f8   2520
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;91fc   IF INKEY$<>"" THEN
	defb 020h,00eh,0d8h,009h	;9205    2520
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;920a   2530
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;920e   LINE(16,161)-(239,192),0,BF
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9224   2540
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9228   ON ERROR GOTO 0:
	defb 089h,020h,00eh,06eh,005h	;9232   GOTO 1390
	defb 000h
l2540_fin:

; Los colores
l2550:	defw l2550_fin,2550		;9238   2550
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;923c   '●●●● NOMAL PALET DATA
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;9255   2560
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;9259   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;9271
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;9289
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;9292   2570
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;9296   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;92ae
	defb 030h	;92c6
	defb 000h
l2570_fin:

; Los sprites
l2580:	defw l2580_fin,2580		;92c8   2580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;92cc   '●●●● SPRITE DATA
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;92e0   2590
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;92e4   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;92fd   2600
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;9301   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l2600_fin:

; Frases del taller
l2610:	defw l2610_fin,2610		;9319   2610
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;931d   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l2610_fin:
l2620:	defw l2620_fin,2620		;9331   2620
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;9335   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l2620_fin:

; Frases del taller: aqui no cobra
l2630:	defw l2630_fin,2630		;9346   2630
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,0ebh,0f6h,093h,0eah,020h,092h,0f8h,0efh,09eh,0fdh,0a1h,045h,022h	;934a   DATA "しゅうりひようは いりません。E"
	defb 000h
l2630_fin:
;     La reparacion es gratis.
l2640:	defw l2640_fin,2640		;935f   2640
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,096h,0deh,020h,096h,0fdh,0f8h,08eh,093h,09ch,0efh,09ch,0e0h,0a1h,052h,096h,0deh,0fdh	;9363   DATA "しゅうりか゛ かんりょうしました。Rか゛んは゛ってくた゛さい。E"
	defb 0eah,0deh,08fh,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;937b
	defb 000h
l2640_fin:
;     La reparacion esta terminada. / Mucho animo.

; Frases de la policia
l2650:	defw l2650_fin,2650		;9388   2650
	defb 084h,020h,022h,091h,0e5h,0e0h,0e9h,020h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,0eah,020h,09ch,08dh,093h,0f8h,09dh,0f9h	;938c   DATA "あなたの モヒ゛ルシャーツは しゅうりするRひつようか゛ ありません。E"
	defb 052h,0ebh,0e2h,0f6h,093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,0a1h,045h,022h	;93a4
	defb 000h
l2650_fin:
;     A tu Mobile Shirts no le / hace falta reparacion.

; Frases del alcalde: la palabra es BABIBABI
l2730:	defw l2730_fin,2730		;93b5   2730
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,09fh,0fdh,0e1h,08eh,093h	;93b9   '●●●● そんちょう
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;93c7   2740
	defb 084h,020h,022h,0bbh,0bbh,0c6h,0bch,0b7h,0eah,0a4h,0bdh,0cdh,0dfh,0d9h,0cah,0deh,0d8h,0b1h,0e6h,020h,0efh,0f3h,0f7h,0fah	;93cb   DATA "ササニシキは、スヘ゜ルハ゛リアに まもられてRいるのし゛ゃか゛、おぬしにRアンロックスヘ゜ルを おしえてあけ゛よう。E"
	defb 0e3h,052h,092h,0f9h,0e9h,09ch,0deh,08ch,096h,0deh,0a4h,095h,0e7h,09ch,0e6h,052h,0b1h,0ddh,0dbh,0afh,0b8h,0bdh,0cdh,0dfh	;93e3
	defb 0d9h,086h,020h,095h,09ch,094h,0e3h,091h,099h,0deh,0f6h,093h,0a1h,045h,022h	;93fb
	defb 000h
l2740_fin:
;     Al Sasanishiki lo protege una barrera / de hechizo, pero te voy a decir / la palabra que la abre.
l2750:	defw l2750_fin,2750		;940b   2750
	defb 084h,020h,022h,0b1h,0ddh,0dbh,0afh,0b8h,0bdh,0cdh,0dfh,0d9h,0eah,020h,042h,041h,042h,049h,042h,041h,042h,049h,020h,09ch	;940f   DATA "アンロックスヘ゜ルは BABIBABI し゛ゃ。Rか゛んは゛ってくた゛され。E"
	defb 0deh,08ch,0a1h,052h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0e0h,0deh,09bh,0fah,0a1h,045h,022h	;9427
	defb 000h
l2750_fin:
;     La palabra es BABIBABI. / Mucho animo.
l2760:	defw l2760_fin,2760		;943b   2760
	defb 084h,020h,022h,096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0e0h,0deh,09bh,0fah,0a1h,045h,022h	;943f   DATA "か゛んは゛ってくた゛され。E"
	defb 000h
l2760_fin:
;     Mucho animo.

; Baja la musica poco a poco y la calla
l3000:	defw l3000_fin,3000		;9452   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;9456   '●●●● SOUND OFF
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9468   3010
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;946c   _MGSND(4,128,32)
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;947c   3020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;9480   FOR I=1 TO 600:
	defb 083h	;948c   NEXT
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;948e   3030
	defb 05fh,043h,04ch,052h,053h,044h	;9492   _CLRSD
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9499   3040
	defb 08eh	;949d   RETURN
	defb 000h
l3040_fin:

; No hay mas lineas
	defw 00000h		;949f
