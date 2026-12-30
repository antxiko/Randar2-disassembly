; RANDAR II - MSX2 (COMPILE, 1989) - NAN-T.BAS: el pueblo de Nantoka, 254 lineas
; Es el fichero NAN-T.BAS. El mismo programa, solo en texto: src/nan_t.bas. Generado por tools/programa.py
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
;   XY    la casilla del heroe: su direccion en el mapa
;   Y     donde se pinta: fila; o la opcion elegida
;   YD    cuantas opciones tiene la lista

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El pueblo del planeta Nantoka
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ NAN-T.BAS ]
	defb 05bh,020h,04eh,041h,04eh,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8051   30
	defb 03ah,08fh,0e6h	;8055   '
	defb 000h
l30_fin:

; El dibujo del pueblo, descomprimido en la pagina 1
l50:	defw l50_fin,50		;8059   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;805d   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,04eh,041h,04eh,02eh,043h,04fh,04dh,022h,02ch,053h	;8065   BLOAD "T-NAN.COM",S
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8075   60
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8079   _BIRON(3,0,1,0)
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8089   70
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;808d   SETPAGE,0
	defb 000h
l70_fin:

; Sitio para dos ficheros, los numeros del heroe, y el canal de las letras
l80:	defw l80_fin,80		;8095   80
	defb 0cdh,0b7h,0efh,013h,03ah	;8099   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h	;809e   DIM H(35)
	defb 000h
l80_fin:
l85:	defw l85_fin,85		;80a6   85
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;80aa   OPEN "GRP:" AS#1
	defb 000h
l85_fin:

; Lee la partida del disco de la memoria
l90:	defw l90_fin,90		;80b8   90
	defb 08dh,020h,00eh,0e0h,015h	;80bc   GOSUB 5600
	defb 000h
l90_fin:

; El codigo que borra la ventana
l100:	defw l100_fin,100		;80c2   100
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;80c6   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;80cd   A=USR(0)
	defb 000h
l100_fin:

; Los colores
l270:	defw l270_fin,270		;80d4   270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;80d8   '●●●● PALET SET
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;80ea   280
	defb 08ch,020h,00eh,040h,01fh	;80ee   RESTORE 8000
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;80f4   285
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;80f8   FOR I=1 TO 15
	defb 000h
l285_fin:
l286:	defw l286_fin,286		;8103   286
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;8107   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;810f   COLOR=(I,A,B,C)
	defb 000h
l286_fin:
l287:	defw l287_fin,287		;811b   287
	defb 083h	;811f   NEXT
	defb 000h
l287_fin:

; El sprite del cursor
l290:	defw l290_fin,290		;8121   290
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8125   '●●●● SPRITE SET
	defb 000h
l290_fin:

; Los dos sprites, leidos como dieciseis numeros en hexadecimal
l300:	defw l300_fin,300		;8138   300
	defb 08ch,020h,00eh,072h,01fh	;813c   RESTORE 8050
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8142   310
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;8146   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;8150   B$=""
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;8156   320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;815a   FOR I=1 TO 8
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8164   330
	defb 087h,020h,041h,024h,03ah	;8168   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;816d   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8183   340
	defb 083h,03ah	;8187   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;8189   SPRITE$(J)=B$
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8192   350
	defb 083h	;8196   NEXT
	defb 000h
l350_fin:

; La musica del pueblo
l360:	defw l360_fin,360		;8198   360
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;819c   _SOUT(&HA,0)
	defb 000h
l360_fin:

; El menu de los sitios. Con el profesor rescatado hay uno mas: el laboratorio
l400:	defw l400_fin,400		;81a9   400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;81ad   '●●●● COMMAND
	defb 000h
l400_fin:
l405:	defw l405_fin,405		;81bd   405
	defb 041h,0efh,0ddh,028h,011h,029h	;81c1   A=USR(0)
	defb 000h
l405_fin:
l406:	defw l406_fin,406		;81c8   406
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;81cc   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;81e4
	defb 000h
l406_fin:
l410:	defw l410_fin,410		;81ea   410
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;81ee   COPY(72,16)-(167,87),0 TO (140,108),2
	defb 02ch,00fh,06ch,029h,02ch,013h	;8206
	defb 000h
l410_fin:
l415:	defw l415_fin,415		;820d   415
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,02fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;8211   COPY(160,0)-(255,47),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8229
	defb 000h
l415_fin:

; La flecha, en la primera opcion
l420:	defw l420_fin,420		;822f   420
	defb 059h,044h,0efh,016h,03ah	;8233   YD=5:
	defb 059h,0efh,012h,03ah	;8238   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;823c   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l420_fin:

; Se elige con los cursores
l430:	defw l430_fin,430		;8253   430
	defb 08dh,020h,00eh,0c4h,013h	;8257   GOSUB 5060
	defb 000h
l430_fin:
l435:	defw l435_fin,435		;825d   435
	defb 08dh,020h,00eh,088h,013h	;8261   GOSUB 5000
	defb 000h
l435_fin:
l440:	defw l440_fin,440		;8267   440
	defb 08bh,020h,054h,033h,020h,0dah	;826b   IF T3 THEN
	defb 020h,00eh,0c2h,001h,020h	;8271    450 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;8276   ELSE 430
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;827d   450
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;8281   IF T3=2 THEN
	defb 020h,00eh,0aeh,001h	;8289    430
	defb 000h
l450_fin:

; Salvo en las dos salidas, cierra el menu
l460:	defw l460_fin,460		;828e   460
	defb 08dh,020h,00eh,012h,002h,03ah	;8292   GOSUB 530:
	defb 08bh,020h,059h,0eeh,014h,020h,0dah	;8298   IF Y>3 THEN
	defb 020h,00eh,0d6h,001h	;829f    470
	defb 000h
l460_fin:

; A la tienda que sea
l465:	defw l465_fin,465		;82a4   465
	defb 041h,0efh,0ddh,028h,011h,029h	;82a8   A=USR(0)
	defb 000h
l465_fin:

; Taller, tienda HIT, hotel, puerto y salir
l470:	defw l470_fin,470		;82af   470
	defb 095h,020h,059h,020h,089h,020h,00eh,0dch,005h,02ch,00eh,0a4h,006h,02ch,00eh,06ch,007h,02ch,00eh,060h,009h,02ch,00eh,0c4h	;82b3   ON Y GOTO 1500,1700,1900,2400,2500
	defb 009h	;82cb
	defb 000h
l470_fin:

; No se llega nunca
l500:	defw l500_fin,500		;82cd   500
	defb 089h,020h,00eh,0f4h,001h	;82d1   GOTO 500
	defb 000h
l500_fin:

; Cierra el menu y limpia el texto
l530:	defw l530_fin,530		;82d7   530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;82db   '●●●● COM CLOSE
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;82ed   540
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;82f1   PUTSPRITE 0,(0,215)
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;82fd   550
	defb 0d6h,028h,00fh,08ch,02ch,00fh,06ch,029h,0f2h,028h,00fh,0ebh,02ch,00fh,0b3h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8301   COPY(140,108)-(235,179),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8319
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8320   560
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8324   LINE(16,161)-(239,192),0,BF
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;833a   570
	defb 08eh	;833e   RETURN
	defb 000h
l570_fin:

; El recuadro de SI o NO
l580:	defw l580_fin,580		;8340   580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8344   '●●●● COM [Y/N]
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8356   590
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;835a   COPY(72,16)-(167,87),0 TO (140,108),2
	defb 02ch,00fh,06ch,029h,02ch,013h	;8372
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8379   600
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,047h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch	;837d   COPY(160,48)-(199,71),1 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8395
	defb 059h,0efh,012h	;839c   Y=1
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;83a0   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;83a4   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;83bb   620
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;83bf   ST=STICK(0) OR STICK(1)
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;83d0   630
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;83d4   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;83e2    Y=1:
	defb 089h,020h,00eh,062h,002h	;83e7   GOTO 610
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;83ed   640
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;83f1   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;83ff    Y=2:
	defb 089h,020h,00eh,062h,002h	;8404   GOTO 610
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;840a   650
	defb 08dh,020h,00eh,088h,013h	;840e   GOSUB 5000
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8414   660
	defb 08bh,020h,054h,033h,020h,0dah	;8418   IF T3 THEN
	defb 020h,08eh	;841e    RETURN
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8421   670
	defb 089h,020h,00eh,06ch,002h	;8425   GOTO 620
	defb 000h
l670_fin:

; Espera una tecla o un rato, y otra vez al menu. FALLO: pone STIRG en vez de STRIG, asi que el boton del mando no cuenta
l700:	defw l700_fin,700		;842b   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;842f   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;8447
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8456   710
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;845a   FOR I=1 TO 50:
	defb 083h	;8465   NEXT
	defb 000h
l710_fin:
l715:	defw l715_fin,715		;8467   715
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;846b   FOR I=1 TO 200
	defb 000h
l715_fin:
l720:	defw l720_fin,720		;8476   720
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;847a   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0eeh,002h	;848e    750
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8493   730
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8497   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0eeh,002h	;84ab    750
	defb 000h
l730_fin:
l735:	defw l735_fin,735		;84b0   735
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;84b4   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0eeh,002h	;84c5    750
	defb 000h
l735_fin:
l740:	defw l740_fin,740		;84ca   740
	defb 083h	;84ce   NEXT
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;84d0   750
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;84d4   LINE(16,161)-(239,192),0,BF
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;84ea   760
	defb 089h,020h,00eh,090h,001h	;84ee   GOTO 400
	defb 000h
l760_fin:

; Lo mismo, pero vuelve a quien llamo. Con el mismo STIRG
l800:	defw l800_fin,800		;84f4   800   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;84f8   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;8510
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;851d   810   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8521   FOR I=1 TO 50:
	defb 083h	;852c   NEXT
	defb 000h
l810_fin:
l815:	defw l815_fin,815		;852e   815   (no se llega nunca)
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;8532   FOR I=1 TO 200
	defb 000h
l815_fin:
l820:	defw l820_fin,820		;853d   820   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;8541   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,052h,003h	;8555    850
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;855a   830   (no se llega nunca)
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;855e   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,052h,003h	;8572    850
	defb 000h
l830_fin:
l835:	defw l835_fin,835		;8577   835   (no se llega nunca)
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;857b   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,052h,003h	;858c    850
	defb 000h
l835_fin:
l840:	defw l840_fin,840		;8591   840   (no se llega nunca)
	defb 083h	;8595   NEXT
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8597   850   (no se llega nunca)
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;859b   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;85b1   A=USR(0)
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;85b8   860   (no se llega nunca)
	defb 08eh	;85bc   RETURN
	defb 000h
l860_fin:

; El taller: cuesta 2 GOLD por cada punto de danio
l1500:	defw l1500_fin,1500		;85be   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;85c2   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l1500_fin:
l1505:	defw l1505_fin,1505		;85d6   1505
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;85da   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;85f2
	defb 000h
l1505_fin:
l1510:	defw l1510_fin,1510		;85f7   1510
	defb 041h,0efh,015h	;85fb   A=4
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;85ff   1520
	defb 08ch,020h,00eh,03ah,020h	;8603   RESTORE 8250
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8609   1530
	defb 08dh,020h,00eh,0b8h,00bh	;860d   GOSUB 3000
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8613   1540
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8617   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8621    B$=ME$(3):
	defb 089h,020h,00eh,018h,006h	;862c   GOTO 1560
	defb 000h
l1540_fin:

; El taller mas caro: 20 GOLD por punto de danio
l1550:	defw l1550_fin,1550		;8632   1550
	defb 042h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0a1h,020h,09ch,08dh,093h,0f8h,0e3h,0deh,09dh,096h,092h,03fh,052h,093h	;8636   B$="いらっしゃい。 しゅうりて゛すかい?Rうーん、これた゛と"+STR$(H(2)*20)+"GOLDいるなあ。Rしゅうりするかい?E"
	defb 0b0h,0fdh,0a4h,09ah,0fah,0e0h,0deh,0e4h,022h,0f1h,0ffh,093h,028h,048h,028h,013h,029h,0f3h,00fh,014h,029h,0f1h,022h,047h	;864e
	defb 04fh,04ch,044h,092h,0f9h,0e5h,091h,0a1h,052h,09ch,08dh,093h,0f8h,09dh,0f9h,096h,092h,03fh,045h,022h	;8666
	defb 000h
l1550_fin:
;     Hola. A reparar? / Hum, esto seran
;     GOLD. / Te lo reparo?
l1560:	defw l1560_fin,1560		;867b   1560
	defb 08dh,020h,00eh,0eah,00bh	;867f   GOSUB 3050
	defb 000h
l1560_fin:
l1565:	defw l1565_fin,1565		;8685   1565
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8689   IF H(2)=0 THEN
	defb 020h,00eh,0bch,002h	;8693    700
	defb 000h
l1565_fin:
l1570:	defw l1570_fin,1570		;8698   1570
	defb 08dh,020h,00eh,044h,002h,03ah	;869c   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;86a2   GOSUB 530
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;86a8   1580
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;86ac   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,07ch,006h	;86ba    1660
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;86bf   1590
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0efh,011h,020h,0dah	;86c3   IF H(13)=0 THEN
	defb 020h,00eh,068h,006h	;86ce    1640
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;86d3   1600
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0f0h,048h,028h,013h,029h,0f3h,00fh,00ah,020h,0dah	;86d7   IF H(13)<H(2)*10 THEN
	defb 020h,00eh,068h,006h	;86e8    1640
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;86ed   1605
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,048h,028h,013h,029h,0f3h,00fh,014h,03ah	;86f1   H(13)=H(13)-H(2)*20:
	defb 048h,028h,013h,029h,0efh,011h	;8705   H(2)=0
	defb 000h
l1605_fin:

; Cobra y lo deja como nuevo
l1610:	defw l1610_fin,1610		;870c   1610
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8710   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8719   PRINT#1,USING"#####";H(13)
	defb 000h
l1610_fin:
l1615:	defw l1615_fin,1615		;872c   1615
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;8730   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8739   PRINT#1,USING"##%";H(2)
	defb 000h
l1615_fin:
l1620:	defw l1620_fin,1620		;8749   1620
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;874d   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh	;8757   GOSUB 3050
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;875d   1630
	defb 089h,020h,00eh,0bch,002h	;8761   GOTO 700
	defb 000h
l1630_fin:

; Sin nada de dinero, no
l1640:	defw l1640_fin,1640		;8767   1640
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;876b   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;8775   GOSUB 3050
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;877b   1650
	defb 089h,020h,00eh,0bch,002h	;877f   GOTO 700
	defb 000h
l1650_fin:

; "Vuelva otro dia"
l1660:	defw l1660_fin,1660		;8785   1660
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;8789   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;8793   GOSUB 3050
	defb 000h
l1660_fin:

; Al menu
l1670:	defw l1670_fin,1670		;8799   1670
	defb 089h,020h,00eh,0bch,002h	;879d   GOTO 700
	defb 000h
l1670_fin:

; La tienda HIT compra los puntos por 8 GOLD cada uno
l1700:	defw l1700_fin,1700		;87a3   1700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cbh,0afh,0c4h,020h,0bch,0aeh,0afh,0cch,0dfh	;87a7   '●●●●  ヒット ショッフ゜
	defb 000h
l1700_fin:
l1705:	defw l1705_fin,1705		;87ba   1705
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch	;87be   COPY(80,0)-(159,63),1 TO (32,48),0
	defb 00fh,030h,029h,02ch,011h	;87d6
	defb 000h
l1705_fin:
l1710:	defw l1710_fin,1710		;87dc   1710
	defb 041h,0efh,015h	;87e0   A=4
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;87e4   1720
	defb 08ch,020h,00eh,06ch,020h	;87e8   RESTORE 8300
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;87ee   1730
	defb 08dh,020h,00eh,0b8h,00bh	;87f2   GOSUB 3000
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;87f8   1740
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;87fc   IF H(11)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8807    B$=ME$(3):
	defb 089h,020h,00eh,026h,007h	;8812   GOTO 1830
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;8818   1750
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;881c   B$=ME$(1)
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;8826   1760
	defb 08dh,020h,00eh,0eah,00bh	;882a   GOSUB 3050
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;8830   1770
	defb 08dh,020h,00eh,044h,002h,03ah	;8834   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;883a   GOSUB 530
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;8840   1780
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8844   IF Y=2 OR T3=2 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;8852    B$=ME$(4):
	defb 089h,020h,00eh,026h,007h	;885d   GOTO 1830
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;8863   1790
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,019h,03ah	;8867   H(13)=H(13)+H(11)*8:
	defb 048h,028h,00fh,00bh,029h,0efh,011h	;887b   H(11)=0
	defb 000h
l1790_fin:
l1795:	defw l1795_fin,1795		;8883   1795
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;8887   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;8896    H(13)=99990
	defb 000h
l1795_fin:
l1800:	defw l1800_fin,1800		;88a3   1800
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;88a7   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;88b0   PRINT#1,USING"#####";H(13)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;88c3   1810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;88c7   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;88d0   PRINT#1,USING"#####";H(11)
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;88e3   1820
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;88e7   B$=ME$(2)
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;88f1   1830
	defb 08dh,020h,00eh,0eah,00bh	;88f5   GOSUB 3050
	defb 000h
l1830_fin:

; Llega: sube el rango, y gasta esos puntos
l1840:	defw l1840_fin,1840		;88fb   1840
	defb 089h,020h,00eh,0bch,002h	;88ff   GOTO 700
	defb 000h
l1840_fin:

; El hotel: guarda la partida en el disco
l1900:	defw l1900_fin,1900		;8905   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;8909   '●●●● ホテル FOR SAVING
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8920   1910
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h	;8924   COPY(72,64)-(143,127),1 TO (36,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;893c
	defb 000h
l1910_fin:

; "Bienvenido. Le importa que guardemos?"
l1920:	defw l1920_fin,1920		;8943   1920
	defb 042h,024h,0efh,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,0a1h,020h,0beh,0b0h,0cch,0deh,09ch,0e3h,0f3h,020h,0f6h,0fbh	;8947   B$="いらっしゃいませ。 セーフ゛しても よろしいて゛すか?E":
	defb 09ch,092h,0e3h,0deh,09dh,096h,03fh,045h,022h,03ah	;895f
	defb 08dh,020h,00eh,0eah,00bh	;8969   GOSUB 3050
	defb 000h
l1920_fin:
;     Bienvenido. Le importa que guardemos?

; El hotel: guarda la partida en el disco
l1930:	defw l1930_fin,1930		;896f   1930
	defb 08dh,020h,00eh,044h,002h,03ah	;8973   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8979   GOSUB 530
	defb 000h
l1930_fin:

; Borra la ventana de los textos
l1940:	defw l1940_fin,1940		;897f   1940
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8983   LINE(16,161)-(239,192),0,BF
	defb 000h
l1940_fin:

; El hotel: guarda la partida en el disco
l1950:	defw l1950_fin,1950		;8999   1950
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;899d   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,0c6h,007h	;89ab    1990
	defb 000h
l1950_fin:
l1955:	defw l1955_fin,1955		;89b0   1955
	defb 08dh,020h,00eh,054h,024h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;89b4   GOSUB 9300 '♦♦♦♦
	defb 000h
l1955_fin:
l1960:	defw l1960_fin,1960		;89c2   1960
	defb 0bdh,020h,018h,03ah	;89c6   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;89ca   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,00bh	;89dc   GOSUB 3050
	defb 000h
l1960_fin:
;     Guardando.
l1970:	defw l1970_fin,1970		;89e2   1970
	defb 0bdh,020h,016h,03ah	;89e6   COLOR 5:
	defb 08dh,020h,00eh,044h,016h	;89ea   GOSUB 5700
	defb 000h
l1970_fin:

; Y la vuelve a poner
l1975:	defw l1975_fin,1975		;89f0   1975
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;89f4   _SOUT(&HA,0)
	defb 000h
l1975_fin:

; El hotel: guarda la partida en el disco
l1980:	defw l1980_fin,1980		;8a01   1980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8a05   LINE(16,161)-(239,192),0,BF
	defb 000h
l1980_fin:

; "Muchas gracias. Vuelva a usarnos"
l1990:	defw l1990_fin,1990		;8a1b   1990
	defb 042h,024h,0efh,022h,091h,0f8h,096h,0deh,0e4h,093h,09ah,0deh,09bh,0deh,092h,0efh,09ch,0e0h,0a1h,052h,0efh,0e0h,0a4h,09ah	;8a1f   B$="ありか゛とうこ゛さ゛いました。Rまた、こ゛りようくた゛さい。E":
	defb 0deh,0f8h,0f6h,093h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h,03ah	;8a37
	defb 08dh,020h,00eh,0eah,00bh	;8a44   GOSUB 3050
	defb 000h
l1990_fin:
;     Muchas gracias. / Vuelva por aqui.

; Ya no hay mas que hablar
l2000:	defw l2000_fin,2000		;8a4a   2000
	defb 089h,020h,00eh,0bch,002h	;8a4e   GOTO 700
	defb 000h
l2000_fin:

; El puerto espacial: al espacio
l2400:	defw l2400_fin,2400		;8a54   2400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h	;8a58   '●●●● スヘ゜ースホ゜ート
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;8a6a   2410
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8a6e   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;8a86
	defb 000h
l2410_fin:

; "Sales al espacio?"
l2420:	defw l2420_fin,2420		;8a8c   2420
	defb 042h,024h,0efh,022h,093h,0e1h,08dh,093h,0edh,020h,0e3h,0deh,0f9h,0e9h,0e3h,0deh,09dh,096h,045h,022h,03ah	;8a90   B$="うちゅうへ て゛るのて゛すかE":
	defb 08dh,020h,00eh,0eah,00bh	;8aa5   GOSUB 3050
	defb 000h
l2420_fin:
;     Sale al espacio?

; El puerto espacial: al espacio
l2430:	defw l2430_fin,2430		;8aab   2430
	defb 08dh,020h,00eh,044h,002h,03ah	;8aaf   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8ab5   GOSUB 530
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;8abb   2440
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8abf   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;8acd    2590
	defb 000h
l2440_fin:

; Baja la musica poco a poco
l2445:	defw l2445_fin,2445		;8ad2   2445
	defb 08dh,020h,00eh,054h,024h	;8ad6   GOSUB 9300
	defb 000h
l2445_fin:

; El puerto espacial: al espacio
l2450:	defw l2450_fin,2450		;8adc   2450
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8ae0   LINE(16,161)-(239,192),0,BF
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;8af6   2460
	defb 08dh,020h,00eh,07ch,015h	;8afa   GOSUB 5500
	defb 000h
l2460_fin:
l2465:	defw l2465_fin,2465		;8b00   2465
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;8b04   ON ERROR GOTO 5900
	defb 000h
l2465_fin:

; Al espacio, el tercer mapa
l2470:	defw l2470_fin,2470		;8b0e   2470
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,033h,02eh,042h,041h,053h,022h	;8b12   RUN "SPACE3.BAS"
	defb 000h
l2470_fin:

; Salir del pueblo, al campo
l2500:	defw l2500_fin,2500		;8b21   2500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,0a6h,020h,0c3h,0deh,0d9h	;8b25   '●●●● マチヲ テ゛ル
	defb 000h
l2500_fin:
l2520:	defw l2520_fin,2520		;8b35   2520
	defb 042h,024h,0efh,022h,0efh,0e1h,086h,020h,0e3h,0deh,0efh,09dh,096h,03fh,045h,022h,03ah	;8b39   B$="まちを て゛ますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;8b4a   GOSUB 3050
	defb 000h
l2520_fin:
;     Sales del pueblo?
l2530:	defw l2530_fin,2530		;8b50   2530
	defb 08dh,020h,00eh,044h,002h,03ah	;8b54   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8b5a   GOSUB 530
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;8b60   2540
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8b64   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;8b72    2590
	defb 000h
l2540_fin:

; Baja la musica poco a poco
l2545:	defw l2545_fin,2545		;8b77   2545
	defb 08dh,020h,00eh,054h,024h	;8b7b   GOSUB 9300
	defb 000h
l2545_fin:

; Salir del pueblo, al campo
l2550:	defw l2550_fin,2550		;8b81   2550
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8b85   LINE(16,161)-(239,192),0,BF
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;8b9b   2560
	defb 08dh,020h,00eh,07ch,015h	;8b9f   GOSUB 5500
	defb 000h
l2560_fin:
l2565:	defw l2565_fin,2565		;8ba5   2565
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;8ba9   ON ERROR GOTO 5900
	defb 000h
l2565_fin:

; Sale al campo de Nantoka
l2570:	defw l2570_fin,2570		;8bb3   2570
	defb 08ah,020h,022h,04eh,041h,04eh,02dh,046h,02eh,042h,041h,053h,022h	;8bb7   RUN "NAN-F.BAS"
	defb 000h
l2570_fin:

; No sale: al menu
l2590:	defw l2590_fin,2590		;8bc5   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8bc9   LINE(16,161)-(239,192),0,BF
	defb 000h
l2590_fin:
l2595:	defw l2595_fin,2595		;8bdf   2595
	defb 089h,020h,00eh,090h,001h	;8be3   GOTO 400
	defb 000h
l2595_fin:

; Al menu
l2850:	defw l2850_fin,2850		;8be9   2850   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8bed   '
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;8bf1   2860   (no se llega nunca)
	defb 08dh,020h,00eh,012h,002h,03ah	;8bf5   GOSUB 530:
	defb 089h,020h,00eh,090h,001h	;8bfb   GOTO 400
	defb 000h
l2860_fin:

; No se llega nunca
l2900:	defw l2900_fin,2900		;8c01   2900   (no se llega nunca)
	defb 089h,020h,00eh,054h,00bh	;8c05   GOTO 2900
	defb 000h
l2900_fin:

; Lee las frases de la tienda
l3000:	defw l3000_fin,3000		;8c0b   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;8c0f   '●●●●  メッセーシ゛ リート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;8c24   3010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;8c28   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;8c32   ME$(I)="":
	defb 083h	;8c3c   NEXT
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;8c3e   3020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;8c42   FOR I=1 TO A
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;8c4c   3030
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;8c50   READ ME$(I):
	defb 083h,020h,049h	;8c59   NEXT I
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;8c5d   3040
	defb 08eh	;8c61   RETURN
	defb 000h
l3040_fin:

; Dice una frase, desde arriba
l3050:	defw l3050_fin,3050		;8c63   3050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;8c67   '●●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;8c7d   3060
	defb 051h,0efh,011h,03ah	;8c81   Q=0:
	defb 057h,0efh,011h,03ah	;8c85   W=0:
	defb 051h,057h,0efh,012h	;8c89   QW=1
	defb 000h
l3060_fin:

; Letra a letra: R es linea nueva, E el final, y con el punto grueso se para un momento. Si no cabe, sube el texto
l3070:	defw l3070_fin,3070		;8c8e   3070
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;8c92   A$=MID$(B$,QW,1)
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;8ca1   3080
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8ca5   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;8caf    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;8cb4   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;8cba   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;8cc1    W=3:
	defb 089h,020h,00eh,030h,00ch,020h	;8cc6   GOTO 3120 
	defb 03ah,0a1h,020h,00eh,026h,00ch	;8ccc   ELSE 3110
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;8cd3   3090
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8cd7   IF A$="E" THEN
	defb 020h,08eh	;8ce1    RETURN
	defb 000h
l3090_fin:
l3095:	defw l3095_fin,3095		;8ce4   3095
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;8ce8   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8cf2    FOR I=1 TO 100:
	defb 083h	;8cfe   NEXT
	defb 000h
l3095_fin:
l3100:	defw l3100_fin,3100		;8d00   3100
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;8d04   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8d17   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;8d1e   Q=Q+1
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;8d24   3110
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;8d28   QW=QW+1:
	defb 089h,020h,00eh,0feh,00bh	;8d30   GOTO 3070
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;8d36   3120
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;8d3a   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;8d52
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;8d59   3130
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8d5d   LINE(16,184)-(239,192),0,BF
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;8d73   3140
	defb 089h,020h,00eh,026h,00ch	;8d77   GOTO 3110
	defb 000h
l3140_fin:

; Los botones: 1 el de aceptar, 2 el de volver
l5000:	defw l5000_fin,5000		;8d7d   5000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;8d81   '●●●● STRIG(T1),(T2)
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;8d98   5010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8d9c   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8dae    T3=1:
	defb 089h,020h,00eh,0b0h,013h	;8db4   GOTO 5040
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;8dba   5020
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8dbe   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8dd3    T3=2:
	defb 089h,020h,00eh,0b0h,013h	;8dd9   GOTO 5040
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;8ddf   5030
	defb 054h,033h,0efh,011h,03ah	;8de3   T3=0:
	defb 08eh	;8de8   RETURN
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;8dea   5040
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8dee   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,013h	;8df7    5040
	defb 000h
l5040_fin:
l5050:	defw l5050_fin,5050		;8dfc   5050
	defb 08eh	;8e00   RETURN
	defb 000h
l5050_fin:

; Los cursores en un menu
l5060:	defw l5060_fin,5060		;8e02   5060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8e06   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8e1e
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;8e24   5070
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8e28   ST=STICK(0) OR STICK(1)
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;8e39   5080
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8e3d   IF ST<>0 THEN
	defb 020h,00eh,0ech,013h	;8e46    5100
	defb 000h
l5080_fin:
l5090:	defw l5090_fin,5090		;8e4b   5090
	defb 08eh	;8e4f   RETURN
	defb 000h
l5090_fin:
l5100:	defw l5100_fin,5100		;8e51   5100
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8e55   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8e63    Y=Y-1:
	defb 089h,020h,00eh,00ah,014h	;8e6a   GOTO 5130
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;8e70   5110
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;8e74   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8e83    Y=Y+1:
	defb 089h,020h,00eh,00ah,014h	;8e8a   GOTO 5130
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;8e90   5120
	defb 08eh	;8e94   RETURN
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;8e96   5130
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8e9a   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;8eb1   5140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8eb5   FOR I=1 TO 10:
	defb 083h,03ah	;8ec0   NEXT:
	defb 08eh	;8ec2   RETURN
	defb 000h
l5140_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5500:	defw l5500_fin,5500		;8ec4   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;8ec8   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;8ede   5505
	defb 058h,059h,0efh,00ch,065h,0d1h	;8ee2   XY=&HD165
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;8ee9   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;8eed   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;8f05
	defb 000h
l5510_fin:
l5515:	defw l5515_fin,5515		;8f07   5515
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8f0b   PRINT#2,NA$
	defb 000h
l5515_fin:
l5520:	defw l5520_fin,5520		;8f13   5520
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;8f17   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;8f2f
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;8f48   5530
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;8f4c   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;8f64
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;8f7a   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;8f7e   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;8f96
	defb 00fh,018h,029h	;8fae
	defb 000h
l5540_fin:

; Las ultimas variables, los mandos, el planeta (3 = Shizukani) y la casilla
l5550:	defw l5550_fin,5550		;8fb2   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;8fb6   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;8fce
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;8fe6
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;8ff0   5560
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,014h,03bh,058h,059h	;8ff4   PRINT#2,T1;T2;3;XY
	defb 000h
l5560_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5570:	defw l5570_fin,5570		;9003   5570
	defb 0b4h,020h,023h,013h	;9007   CLOSE #2
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;900c   5580
	defb 08eh	;9010   RETURN
	defb 000h
l5580_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;9012   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;9016   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;902c   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;9030   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5615:	defw l5615_fin,5615		;9049   5615
	defb 085h,023h,013h,02ch,04eh,041h,024h	;904d   INPUT#2,NA$
	defb 000h
l5615_fin:
l5620:	defw l5620_fin,5620		;9055   5620
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;9059   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;9071
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;908a   5630
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;908e   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;90a6
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;90bc   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h	;90c0   INPUT#2,H(17),H(18),H(19),H(20),H(21),H(22),H(23),H(24)
	defb 00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h	;90d8
	defb 00fh,018h,029h	;90f0
	defb 000h
l5640_fin:

; Lee las ultimas variables, los mandos y el planeta
l5650:	defw l5650_fin,5650		;90f4   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h	;90f8   INPUT#2,H(25),H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h	;9110
	defb 00fh,020h,029h,02ch,048h,028h,00fh,021h,029h	;9128
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;9132   5660
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;9136   INPUT#2,T1,T2,M4
	defb 000h
l5660_fin:

; Lee la partida del disco de la memoria
l5670:	defw l5670_fin,5670		;9143   5670
	defb 0b4h,020h,023h,013h	;9147   CLOSE #2
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;914c   5680
	defb 08eh	;9150   RETURN
	defb 000h
l5680_fin:

; La partida, al disco de verdad
l5700:	defw l5700_fin,5700		;9152   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9156   '●●●● DISK SAVE
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;9168   5705
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;916c   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;9184
	defb 000h
l5705_fin:
l5706:	defw l5706_fin,5706		;918e   5706
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;9192   ON ERROR GOTO 5800
	defb 000h
l5706_fin:
l5710:	defw l5710_fin,5710		;919c   5710
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;91a0   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;91af   5715
	defb 091h,023h,013h,02ch,04eh,041h,024h	;91b3   PRINT#2,NA$
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;91bb   5720
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;91bf   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;91d7
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;91f0   5730
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;91f4   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;920c
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;9222   5740
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;9226   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;923e
	defb 00fh,018h,029h	;9256
	defb 000h
l5740_fin:

; Lo mismo, al disco de verdad
l5750:	defw l5750_fin,5750		;925a   5750
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;925e   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;9276
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;928e
	defb 000h
l5750_fin:
l5760:	defw l5760_fin,5760		;9298   5760
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,017h	;929c   PRINT#2,T1;T2;6
	defb 000h
l5760_fin:

; La partida, al disco de verdad
l5770:	defw l5770_fin,5770		;92a8   5770
	defb 0b4h,020h,023h,013h	;92ac   CLOSE #2
	defb 000h
l5770_fin:
l5780:	defw l5780_fin,5780		;92b1   5780
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;92b5   ON ERROR GOTO 0:
	defb 08eh	;92bf   RETURN
	defb 000h
l5780_fin:

; Fallo del disco: dice el numero y pregunta si se repite
l5800:	defw l5800_fin,5800		;92c1   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,031h	;92c5   '●●●● ERROR 1
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;92d5   5810
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;92d9   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;92f1
	defb 000h
l5810_fin:
;     Error de disco! / Numero de error
l5820:	defw l5820_fin,5820		;9301   5820
	defb 051h,0efh,011h,03ah	;9305   Q=0:
	defb 057h,0efh,012h,03ah	;9309   W=1:
	defb 051h,057h,0efh,012h,03ah	;930d   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9312   GOSUB 3070
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;9318   5830
	defb 0a7h,020h,00eh,0d0h,016h	;931c   RESUME 5840
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;9322   5840
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;9326   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l5840_fin:
;     Lo intentamos otra vez?
l5850:	defw l5850_fin,5850		;933d   5850
	defb 051h,0efh,011h,03ah	;9341   Q=0:
	defb 057h,0efh,014h,03ah	;9345   W=3:
	defb 051h,057h,0efh,012h,03ah	;9349   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;934e   GOSUB 3070
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;9354   5860
	defb 08dh,020h,00eh,044h,002h,03ah	;9358   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;935e   GOSUB 530
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;9364   5870
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9368   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,002h,017h	;9376    5890
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;937b   5880
	defb 089h,020h,00eh,0a8h,007h	;937f   GOTO 1960
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;9385   5890
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9389   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0c6h,007h	;9393   GOTO 1990
	defb 000h
l5890_fin:

; Fallo del disco al salir: espera a que se meta el disco
l5900:	defw l5900_fin,5900		;9399   5900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;939d   '●●●● ERROR 2
	defb 000h
l5900_fin:
l5910:	defw l5910_fin,5910		;93ad   5910
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;93b1   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;93c9
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;93e1
	defb 000h
l5910_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l5920:	defw l5920_fin,5920		;93eb   5920
	defb 08dh,020h,00eh,0eah,00bh	;93ef   GOSUB 3050
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;93f5   5930
	defb 0a7h,020h,00eh,034h,017h	;93f9   RESUME 5940
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;93ff   5940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9403   FOR I=1 TO 100:
	defb 083h	;940e   NEXT
	defb 000h
l5940_fin:
l5950:	defw l5950_fin,5950		;9410   5950
	defb 041h,024h,0efh,0ech	;9414   A$=INKEY$
	defb 000h
l5950_fin:
l5960:	defw l5960_fin,5960		;9419   5960
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;941d   IF A$=CHR$(13) THEN
	defb 020h,00eh,052h,017h,020h	;942a    5970 
	defb 03ah,0a1h,020h,00eh,03eh,017h	;942f   ELSE 5950
	defb 000h
l5960_fin:
l5970:	defw l5970_fin,5970		;9436   5970
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;943a   IF INKEY$<>"" THEN
	defb 020h,00eh,052h,017h	;9443    5970
	defb 000h
l5970_fin:
l5980:	defw l5980_fin,5980		;9448   5980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;944c   LINE(16,161)-(239,192),0,BF
	defb 000h
l5980_fin:
l5990:	defw l5990_fin,5990		;9462   5990
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9466   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0a1h,009h	;9470   GOTO 2465
	defb 000h
l5990_fin:

; Los colores
l8000:	defw l8000_fin,8000		;9476   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;947a   '●●●● NOMAL PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;9493   8010
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;9497   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;94af
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;94c7
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;94d0   8020
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;94d4   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;94ec
	defb 030h	;9504
	defb 000h
l8020_fin:

; El dibujo del cursor
l8050:	defw l8050_fin,8050		;9506   8050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;950a   '●●●● SPRITE DATA
	defb 000h
l8050_fin:

; El dibujo de la flecha y el del boton de seguir
l8060:	defw l8060_fin,8060		;951e   8060
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;9522   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;953b   8070
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;953f   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8070_fin:

; Frases de la tienda de piezas
l8150:	defw l8150_fin,8150		;9557   8150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;955b   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l8150_fin:

; Frases del taller: habla del doctor Curry, de Uru
l8250:	defw l8250_fin,8250		;956f   8250
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;9573   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;9584   8260
	defb 084h,020h,022h,0eeh,0f7h,0a4h,09ch,08dh,093h,0f8h,095h,0fch,08fh,0e0h,0f6h,0a1h,052h,09fh,093h,092h,094h,0eah,0deh,0a4h	;9588   DATA "ほら、しゅうりおわったよ。Rそういえは゛、ウルせいにカリーとかいうRはかせか゛いたから、あってみたらと゛うた゛い。Rそれし゛ゃ、か゛んは゛ってくれよ!E"
	defb 0b3h,0d9h,09eh,092h,0e6h,0b6h,0d8h,0b0h,0e4h,096h,092h,093h,052h,0eah,096h,09eh,096h,0deh,092h,0e0h,096h,0f7h,0a4h,091h	;95a0
	defb 08fh,0e3h,0f0h,0e0h,0f7h,0e4h,0deh,093h,0e0h,0deh,092h,0a1h,052h,09fh,0fah,09ch,0deh,08ch,0a4h,096h,0deh,0fdh,0eah,0deh	;95b8
	defb 08fh,0e3h,098h,0fah,0f6h,021h,045h,022h	;95d0
	defb 000h
l8260_fin:
;     Hala, ya esta reparado. / Por cierto, en Uru habia un profesor / que se llama Curry: ve a verlo. / Y animo!
l8270:	defw l8270_fin,8270		;95d9   8270
	defb 084h,020h,022h,047h,04fh,04ch,044h,096h,0deh,020h,0e0h,0f7h,0e8h,094h,0e5h,091h,0a1h,052h,09dh,0efh,0e8h,094h,096h,0deh	;95dd   DATA "GOLDか゛ たらねえなあ。Rすまねえか゛、しゅうりて゛きないよ。E"
	defb 0a4h,09ch,08dh,093h,0f8h,0e3h,0deh,097h,0e5h,092h,0f6h,0a1h,045h,022h	;95f5
	defb 000h
l8270_fin:
;     Te falta GOLD. / Lo siento, no te lo puedo reparar.
l8280:	defw l8280_fin,8280		;9604   8280
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,09dh,0f9h,0ebh,0e2h,0f6h,093h,0eah,020h,0e8h,094h,0f6h,0a1h,045h,022h	;9608   DATA "しゅうりするひつようは ねえよ。E"
	defb 000h
l8280_fin:
;     No te hace falta reparar nada.

; Frases del taller
l8285:	defw l8285_fin,8285		;961e   8285
	defb 084h,020h,022h,0efh,0e0h,020h,097h,0e5h,0f6h,0a1h,045h,022h	;9622   DATA "また きなよ。E"
	defb 000h
l8285_fin:
;     Vuelve otro dia.

; Frases de la tienda HIT
l8300:	defw l8300_fin,8300		;962f   8300
	defb 03ah,08fh,0e6h,083h,083h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;9633   '♦♦ スヘ゜ースホ゜リス
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;9643   8310
	defb 084h,020h,022h,0f7h,08fh,09ch,08ch,092h,021h,052h,091h,0fdh,09bh,0fdh,0e9h,048h,049h,054h,0ceh,0dfh,0b2h,0ddh,0c4h,086h	;9647   DATA "らっしゃい!RあんさんのHITホ゜イントを 8は゛いて゛Rうってくれないかい?E"
	defb 020h,038h,0eah,0deh,092h,0e3h,0deh,052h,093h,08fh,0e3h,098h,0fah,0e5h,092h,096h,092h,03fh,045h,022h	;965f
	defb 000h
l8310_fin:
;     Hola! / Me vende sus puntos HIT / a ocho GOLD cada uno?
l8320:	defw l8320_fin,8320		;9674   8320
	defb 084h,020h,022h,0efh,092h,0e4h,0deh,020h,095h,095h,097h,0e6h,021h,052h,0efh,0e0h,0f6h,08fh,0e3h,098h,0e0h,0deh,09bh,092h	;9678   DATA "まいと゛ おおきに!Rまたよってくた゛さい。E"
	defb 0a1h,045h,022h	;9690
	defb 000h
l8320_fin:
;     Muchas gracias! / Vuelva otro dia.
l8330:	defw l8330_fin,8330		;9694   8330
	defb 084h,020h,022h,048h,049h,054h,0ceh,0dfh,0b2h,0ddh,0c4h,0e9h,0e5h,092h,0f4h,0e2h,0e6h,020h,0f6h,093h,0eah,0e8h,094h,0f6h	;9698   DATA "HITホ゜イントのないやつに ようはねえよ!E"
	defb 021h,045h,022h	;96b0
	defb 000h
l8330_fin:
;     Sin puntos HIT aqui no pintas nada!
l8340:	defw l8340_fin,8340		;96b4   8340
	defb 084h,020h,022h,0ebh,0f4h,096h,09ch,0e5h,0f7h,020h,0e3h,0deh,0e3h,099h,021h,021h,045h,022h	;96b8   DATA "ひやかしなら て゛てけ!!E"
	defb 000h
l8340_fin:
;     Si solo vienes a mirar, largo!

; Los rangos
l9200:	defw l9200_fin,9200		;96cb   9200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,04bh	;96cf   '●●●● RANK
	defb 000h
l9200_fin:

; Los cuatro rangos
l9210:	defw l9210_fin,9210		;96dc   9210
	defb 084h,020h,0c9h,0b0h,0cfh,0d9h,02ch,0d0h,0c4h,0deh,0d9h,02ch,0b1h,0afh,0cah,0dfh,0b0h,02ch,0b4h,0b8h,0beh,0dah,0ddh,0c4h	;96e0   DATA ノーマル,ミト゛ル,アッハ゜ー,エクセレント
	defb 000h
l9210_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Baja la musica poco a poco y la calla
l9300:	defw l9300_fin,9300		;96f9   9300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;96fd   '●●●● SOUND OFF
	defb 000h
l9300_fin:
l9310:	defw l9310_fin,9310		;970f   9310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;9713   _MGSND(4,128,32)
	defb 000h
l9310_fin:
l9320:	defw l9320_fin,9320		;9723   9320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;9727   FOR I=1 TO 600:
	defb 083h	;9733   NEXT
	defb 000h
l9320_fin:
l9330:	defw l9330_fin,9330		;9735   9330
	defb 05fh,043h,04ch,052h,053h,044h	;9739   _CLRSD
	defb 000h
l9330_fin:
l9340:	defw l9340_fin,9340		;9740   9340
	defb 08eh	;9744   RETURN
	defb 000h
l9340_fin:

; No hay mas lineas
	defw 00000h		;9746
