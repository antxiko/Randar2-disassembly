; RANDAR II - MSX2 (COMPILE, 1989) - OTO-T.BAS: el pueblo de Otto, 463 lineas
; Es el fichero OTO-T.BAS. El mismo programa, solo en texto: src/oto_t.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   B     cuentas; que enemigo sale
;   B$    la frase que se va a escribir letra a letra; el dibujo de un sprite
;   C     cuentas; un color; la fuerza de una pieza
;   D     el danio de un golpe, en %
;   E     el numero de una pieza
;   H     cuantos Naoruze se compran
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   J     cuentas
;   M4    el planeta en el que se esta
;   ME$() las frases del que atiende
;   NA$   el nombre del jugador
;   P     la hoja de la lista de la tienda; en los mapas, 1 con el mapa ya puesto
;   P1    la pieza elegida
;   Q     por que letra de la frase va, o en que columna
;   QW    por que letra de la frase va, en los pueblos
;   S     hacia donde se empuja el mando
;   ST    hacia donde se empuja el mando, en los menus
;   ST()  no es una variable: es STRIG(1) mal escrito, STIRG(1), y el BASIC lo toma por una matriz vacia
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   T3    1 si se ha pulsado aceptar, 2 si se ha pulsado cancelar
;   TJ    si la frase se escribe de golpe o letra a letra
;   W     el renglon de la frase, en los pueblos
;   XY    la casilla del heroe: su direccion en el mapa
;   Y     donde se pinta: fila; o la opcion elegida
;   YD    cuantas opciones tiene la lista

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El pueblo del planeta Otto
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ OTO-T.BAS ]
	defb 05bh,020h,04fh,054h,04fh,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8051   30
	defb 03ah,08fh,0e6h	;8055   '
	defb 000h
l30_fin:

; Sitio para dos ficheros, los numeros del heroe, y el canal de las letras
l50:	defw l50_fin,50		;8059   50
	defb 0cdh,0b7h,0efh,013h,03ah	;805d   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h	;8062   DIM H(35)
	defb 000h
l50_fin:
l80:	defw l80_fin,80		;806a   80
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;806e   OPEN "GRP:" AS#1
	defb 000h
l80_fin:

; Los dibujos de las tiendas, comprimidos, a las paginas de detras
l81:	defw l81_fin,81		;807c   81
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8080   SETPAGE,3:
	defb 09fh,03ah	;8088   CLS:
	defb 0cfh,020h,022h,054h,02dh,053h,049h,05ah,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;808a   BLOAD "T-SIZ1.COM",S
	defb 000h
l81_fin:
l82:	defw l82_fin,82		;809b   82
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;809f   _BIRON(3,0,1,0)
	defb 000h
l82_fin:
l83:	defw l83_fin,83		;80af   83
	defb 0d6h,020h,022h,054h,02dh,04fh,054h,04fh,031h,02eh,042h,047h,022h,020h,0d9h,020h,028h,00fh,090h,02ch,00fh,040h,029h,02ch	;80b3   COPY "T-OTO1.BG" TO (144,64),1
	defb 012h	;80cb
	defb 000h
l83_fin:
l84:	defw l84_fin,84		;80cd   84
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80d1   SETPAGE,3:
	defb 09fh,03ah	;80d9   CLS:
	defb 0cfh,020h,022h,054h,02dh,04fh,054h,04fh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;80db   BLOAD "T-OTO2.COM",S
	defb 000h
l84_fin:
l85:	defw l85_fin,85		;80ec   85
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80f0   _BIRON(3,0,2,0)
	defb 000h
l85_fin:
l86:	defw l86_fin,86		;8100   86
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8104   SETPAGE,3:
	defb 09fh,03ah	;810c   CLS:
	defb 0cfh,020h,022h,054h,02dh,04fh,054h,04fh,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,041h	;810e   BLOAD "T-OTO3.COM",S,&H4100
	defb 000h
l86_fin:
l87:	defw l87_fin,87		;8123   87
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,041h,02ch,014h,02ch,011h,029h	;8127   _BIRON(3,&H4100,3,0)
	defb 000h
l87_fin:
l88:	defw l88_fin,88		;8139   88
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;813d   SETPAGE,0
	defb 000h
l88_fin:

; Lee la partida del disco de la memoria
l90:	defw l90_fin,90		;8145   90
	defb 08dh,020h,00eh,0e0h,015h	;8149   GOSUB 5600
	defb 000h
l90_fin:

; El codigo que borra la ventana
l100:	defw l100_fin,100		;814f   100
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8153   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;815a   A=USR(0)
	defb 000h
l100_fin:

; Los colores
l270:	defw l270_fin,270		;8161   270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8165   '●●●● PALET SET
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;8177   280
	defb 08ch,020h,00eh,040h,01fh	;817b   RESTORE 8000
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;8181   285
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;8185   FOR I=1 TO 15
	defb 000h
l285_fin:
l286:	defw l286_fin,286		;8190   286
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;8194   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;819c   COLOR=(I,A,B,C)
	defb 000h
l286_fin:
l287:	defw l287_fin,287		;81a8   287
	defb 083h	;81ac   NEXT
	defb 000h
l287_fin:

; El sprite del cursor
l290:	defw l290_fin,290		;81ae   290
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;81b2   '●●●● SPRITE SET
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;81c5   300
	defb 08ch,020h,00eh,072h,01fh,03ah	;81c9   RESTORE 8050:
	defb 042h,024h,0efh,022h,022h	;81cf   B$=""
	defb 000h
l300_fin:
l320:	defw l320_fin,320		;81d5   320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;81d9   FOR I=1 TO 32
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;81e4   330
	defb 087h,020h,041h,024h,03ah	;81e8   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;81ed   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8203   340
	defb 083h,03ah	;8207   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;8209   SPRITE$(J)=B$
	defb 000h
l340_fin:

; La musica del pueblo
l350:	defw l350_fin,350		;8212   350
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;8216   _SOUT(&HA)
	defb 000h
l350_fin:

; El menu de los sitios. Con el profesor rescatado hay uno mas: el laboratorio
l400:	defw l400_fin,400		;8221   400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;8225   '●●●● COMMAND
	defb 000h
l400_fin:
l405:	defw l405_fin,405		;8235   405
	defb 041h,0efh,0ddh,028h,011h,029h	;8239   A=USR(0)
	defb 000h
l405_fin:
l406:	defw l406_fin,406		;8240   406
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8244   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;825c
	defb 000h
l406_fin:
l410:	defw l410_fin,410		;8262   410
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;8266   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;827e
	defb 000h
l410_fin:
l411:	defw l411_fin,411		;8285   411
	defb 08bh,020h,048h,028h,00fh,01ch,029h,0f0h,0eeh,012h,020h,0dah	;8289   IF H(28)<>1 THEN
	defb 020h,00eh,09fh,001h	;8295    415
	defb 000h
l411_fin:
l412:	defw l412_fin,412		;829a   412
	defb 0d6h,028h,00fh,088h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;829e   COPY(136,0)-(231,71),3 TO (72,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;82b6
	defb 059h,044h,0efh,019h,03ah	;82bc   YD=8:
	defb 089h,020h,00eh,0a4h,001h	;82c1   GOTO 420
	defb 000h
l412_fin:
l415:	defw l415_fin,415		;82c7   415
	defb 0d6h,028h,00fh,088h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,03bh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;82cb   COPY(136,0)-(231,59),3 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;82e3
	defb 000h
l415_fin:
l416:	defw l416_fin,416		;82e9   416
	defb 0d6h,028h,00fh,088h,02ch,00fh,044h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h	;82ed   COPY(136,68)-(231,71),3 TO (72,76),0:
	defb 02ch,00fh,04ch,029h,02ch,011h,03ah	;8305
	defb 059h,044h,0efh,018h	;830c   YD=7
	defb 000h
l416_fin:

; Se elige con los cursores
l420:	defw l420_fin,420		;8311   420
	defb 059h,0efh,012h,03ah	;8315   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8319   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8330   430
	defb 08dh,020h,00eh,0c4h,013h	;8334   GOSUB 5060
	defb 000h
l430_fin:
l435:	defw l435_fin,435		;833a   435
	defb 08dh,020h,00eh,088h,013h	;833e   GOSUB 5000
	defb 000h
l435_fin:
l440:	defw l440_fin,440		;8344   440
	defb 08bh,020h,054h,033h,020h,0dah	;8348   IF T3 THEN
	defb 020h,00eh,0c2h,001h,020h	;834e    450 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;8353   ELSE 430
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;835a   450
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;835e   IF T3=2 THEN
	defb 020h,00eh,0aeh,001h	;8366    430
	defb 000h
l450_fin:

; A la tienda que sea
l460:	defw l460_fin,460		;836b   460
	defb 08dh,020h,00eh,012h,002h,03ah	;836f   GOSUB 530:
	defb 08bh,020h,059h,0efh,017h,020h,0f7h,020h,059h,0efh,018h,020h,0dah	;8375   IF Y=6 OR Y=7 THEN
	defb 020h,00eh,0d6h,001h	;8382    470
	defb 000h
l460_fin:
l465:	defw l465_fin,465		;8387   465
	defb 041h,0efh,0ddh,028h,011h,029h	;838b   A=USR(0)
	defb 000h
l465_fin:
l470:	defw l470_fin,470		;8392   470
	defb 095h,020h,059h,020h,089h,020h,00eh,0e8h,003h,02ch,00eh,0dch,005h,02ch,00eh,0a4h,006h,02ch,00eh,028h,00ah,02ch,00eh,06ch	;8396   ON Y GOTO 1000,1500,1700,2600,1900,2400,2500,2000
	defb 007h,02ch,00eh,060h,009h,02ch,00eh,0c4h,009h,02ch,00eh,0d0h,007h	;83ae
	defb 000h
l470_fin:

; No se llega nunca
l500:	defw l500_fin,500		;83bc   500
	defb 089h,020h,00eh,0f4h,001h	;83c0   GOTO 500
	defb 000h
l500_fin:

; Cierra el menu y limpia el texto
l530:	defw l530_fin,530		;83c6   530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;83ca   '●●●● COM CLOSE
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;83dc   540
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;83e0   PUTSPRITE 0,(0,215)
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;83ec   550
	defb 0d6h,028h,00fh,088h,02ch,00fh,060h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0a7h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h	;83f0   COPY(136,96)-(231,167),3 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8408
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;840f   560
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8413   LINE(16,161)-(239,192),0,BF
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8429   570
	defb 08eh	;842d   RETURN
	defb 000h
l570_fin:

; El recuadro de SI o NO
l580:	defw l580_fin,580		;842f   580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;8433   '●●●● COM [Y/N]
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8445   590
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;8449   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;8461
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8468   600
	defb 0d6h,028h,00fh,088h,02ch,00fh,048h,029h,0f2h,028h,00fh,0afh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,04ch	;846c   COPY(136,72)-(175,95),3 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8484
	defb 059h,0efh,012h	;848b   Y=1
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;848f   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8493   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;84aa   620
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;84ae   ST=STICK(0) OR STICK(1)
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;84bf   630
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;84c3   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;84d1    Y=1:
	defb 089h,020h,00eh,062h,002h	;84d6   GOTO 610
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;84dc   640
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;84e0   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;84ee    Y=2:
	defb 089h,020h,00eh,062h,002h	;84f3   GOTO 610
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;84f9   650
	defb 08dh,020h,00eh,088h,013h	;84fd   GOSUB 5000
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8503   660
	defb 08bh,020h,054h,033h,020h,0dah	;8507   IF T3 THEN
	defb 020h,08eh	;850d    RETURN
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8510   670
	defb 089h,020h,00eh,06ch,002h	;8514   GOTO 620
	defb 000h
l670_fin:

; Espera una tecla o un rato, y otra vez al menu. FALLO: pone STIRG en vez de STRIG, asi que el boton del mando no cuenta
l700:	defw l700_fin,700		;851a   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;851e   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;8536
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8545   710
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8549   FOR I=1 TO 100:
	defb 083h	;8554   NEXT
	defb 000h
l710_fin:
l715:	defw l715_fin,715		;8556   715
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;855a   FOR I=1 TO 200
	defb 000h
l715_fin:
l720:	defw l720_fin,720		;8565   720
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;8569   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0eeh,002h	;857d    750
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8582   730
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8586   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0eeh,002h	;859a    750
	defb 000h
l730_fin:
l735:	defw l735_fin,735		;859f   735
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;85a3   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0eeh,002h	;85b4    750
	defb 000h
l735_fin:
l740:	defw l740_fin,740		;85b9   740
	defb 083h	;85bd   NEXT
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;85bf   750
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;85c3   LINE(16,161)-(239,192),0,BF
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;85d9   760
	defb 089h,020h,00eh,090h,001h	;85dd   GOTO 400
	defb 000h
l760_fin:

; Lo mismo, pero vuelve a quien llamo. Con el mismo STIRG
l800:	defw l800_fin,800		;85e3   800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;85e7   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;85ff
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;860c   810
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8610   FOR I=1 TO 100:
	defb 083h	;861b   NEXT
	defb 000h
l810_fin:
l815:	defw l815_fin,815		;861d   815
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;8621   FOR I=1 TO 200
	defb 000h
l815_fin:
l820:	defw l820_fin,820		;862c   820
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;8630   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,052h,003h	;8644    850
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8649   830
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;864d   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,052h,003h	;8661    850
	defb 000h
l830_fin:
l835:	defw l835_fin,835		;8666   835
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;866a   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,052h,003h	;867b    850
	defb 000h
l835_fin:
l840:	defw l840_fin,840		;8680   840
	defb 083h	;8684   NEXT
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8686   850
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;868a   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;86a0   A=USR(0)
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;86a7   860
	defb 08eh	;86ab   RETURN
	defb 000h
l860_fin:

; La tienda de piezas: el dependiente y su saludo
l1000:	defw l1000_fin,1000		;86ad   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cah,0dfh,0b0h,0c2h,0bch,0aeh,0afh,0cch,0dfh	;86b1   '●●●●  ハ゜ーツショッフ゜
	defb 000h
l1000_fin:
l1005:	defw l1005_fin,1005		;86c4   1005
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;86c8   COPY(80,0)-(143,63),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;86e0
	defb 000h
l1005_fin:
l1010:	defw l1010_fin,1010		;86e6   1010
	defb 041h,0efh,016h,03ah	;86ea   A=5:
	defb 054h,04ah,0efh,011h	;86ee   TJ=0
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;86f3   1020
	defb 08ch,020h,00eh,0e0h,01fh	;86f7   RESTORE 8160
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;86fd   1030
	defb 08dh,020h,00eh,0b8h,00bh	;8701   GOSUB 3000
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8707   1040
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;870b   B$=ME$(1)
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8715   1050
	defb 08dh,020h,00eh,0eah,00bh	;8719   GOSUB 3050
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;871f   1060
	defb 050h,0efh,012h,03ah	;8723   P=1:
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8727   COPY(72,16)-(207,103),0 TO (0,96),2
	defb 00fh,060h,029h,02ch,013h	;873f
	defb 000h
l1060_fin:

; Dos hojas de cosas en venta: la ultima linea pasa la hoja
l1070:	defw l1070_fin,1070		;8745   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;8749   COPY(0,0)-(135,71),3 TO (72,16),0:
	defb 010h,029h,02ch,011h,03ah	;8761
	defb 059h,044h,0efh,019h	;8766   YD=8
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;876b   1080
	defb 059h,0efh,012h,03ah	;876f   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8773   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l1080_fin:
l1085:	defw l1085_fin,1085		;878a   1085
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;878e   FOR I=1 TO 100:
	defb 083h	;8799   NEXT
	defb 000h
l1085_fin:
l1090:	defw l1090_fin,1090		;879b   1090
	defb 08dh,020h,00eh,0c4h,013h	;879f   GOSUB 5060
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;87a5   1100
	defb 08dh,020h,00eh,088h,013h	;87a9   GOSUB 5000
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;87af   1110
	defb 08bh,020h,054h,033h,020h,0dah	;87b3   IF T3 THEN
	defb 020h,00eh,060h,004h,020h	;87b9    1120 
	defb 03ah,0a1h,020h,00eh,042h,004h	;87be   ELSE 1090
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;87c5   1120
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;87c9   IF T3=2 THEN
	defb 020h,00eh,07eh,004h	;87d1    1150
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;87d6   1130
	defb 08bh,020h,059h,0efh,019h,020h,0f6h,020h,050h,0efh,012h,020h,0dah	;87da   IF Y=8 AND P=1 THEN
	defb 020h,00eh,074h,004h,020h	;87e7    1140 
	defb 03ah,0a1h,020h,00eh,09ch,004h	;87ec   ELSE 1180
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;87f3   1140
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,087h,02ch,00fh,087h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;87f7   COPY(0,72)-(135,135),3 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;880f
	defb 000h
l1140_fin:
l1141:	defw l1141_fin,1141		;8815   1141
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,087h,02ch,00fh,0a7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;8819   COPY(0,160)-(135,167),2 TO (72,80),0
	defb 00fh,050h,029h,02ch,011h	;8831
	defb 000h
l1141_fin:
l1145:	defw l1145_fin,1145		;8837   1145
	defb 050h,0efh,013h,03ah	;883b   P=2:
	defb 059h,044h,0efh,018h,03ah	;883f   YD=7:
	defb 089h,020h,00eh,038h,004h	;8844   GOTO 1080
	defb 000h
l1145_fin:
l1150:	defw l1150_fin,1150		;884a   1150
	defb 095h,020h,050h,020h,089h,020h,00eh,088h,004h,02ch,00eh,092h,004h	;884e   ON P GOTO 1160,1170
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;885c   1160
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8860   PUTSPRITE 0,(0,215)
	defb 000h
l1160_fin:
l1161:	defw l1161_fin,1161		;886c   1161
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,087h,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;8870   COPY(0,96)-(135,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8888
	defb 000h
l1161_fin:
l1165:	defw l1165_fin,1165		;888e   1165
	defb 051h,0efh,011h,03ah	;8892   Q=0:
	defb 057h,0efh,013h,03ah	;8896   W=2:
	defb 051h,057h,0efh,012h,03ah	;889a   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;889f   B$=ME$(4):
	defb 08dh,020h,00eh,0feh,00bh	;88a9   GOSUB 3070
	defb 000h
l1165_fin:
l1166:	defw l1166_fin,1166		;88af   1166
	defb 089h,020h,00eh,0bch,002h	;88b3   GOTO 700
	defb 000h
l1166_fin:
l1170:	defw l1170_fin,1170		;88b9   1170
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;88bd   COPY(0,0)-(135,71),3 TO (72,16),0:
	defb 010h,029h,02ch,011h,03ah	;88d5
	defb 050h,0efh,012h,03ah	;88da   P=1:
	defb 059h,044h,0efh,019h	;88de   YD=8
	defb 000h
l1170_fin:
l1175:	defw l1175_fin,1175		;88e3   1175
	defb 089h,020h,00eh,038h,004h	;88e7   GOTO 1080
	defb 000h
l1175_fin:
l1180:	defw l1180_fin,1180		;88ed   1180
	defb 03ah,08fh,0e6h	;88f1   '
	defb 000h
l1180_fin:

; La ultima de la segunda hoja es el Naoruze, que se vende por unidades
l1190:	defw l1190_fin,1190		;88f5   1190
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;88f9   PUTSPRITE 0,(0,215)
	defb 000h
l1190_fin:
l1191:	defw l1191_fin,1191		;8905   1191
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,087h,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;8909   COPY(0,96)-(135,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8921
	defb 000h
l1191_fin:
l1192:	defw l1192_fin,1192		;8927   1192
	defb 08bh,020h,050h,0efh,013h,020h,0f6h,020h,059h,0efh,018h,020h,0dah	;892b   IF P=2 AND Y=7 THEN
	defb 020h,00eh,0c8h,005h	;8938    1480
	defb 000h
l1192_fin:

; El precio, y si llega el dinero
l1200:	defw l1200_fin,1200		;893d   1200
	defb 08bh,020h,050h,0efh,013h,020h,0dah	;8941   IF P=2 THEN
	defb 020h,08ch,020h,00eh,078h,023h,020h	;8948    RESTORE 9080 
	defb 03ah,0a1h,020h,08ch,020h,00eh,06eh,023h	;894f   ELSE RESTORE 9070
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8958   1210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,059h,03ah	;895c   FOR I=1 TO Y:
	defb 087h,020h,041h,03ah	;8966   READ A:
	defb 083h	;896a   NEXT
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;896c   1220
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,041h,0f2h,012h,020h,0dah	;8970   IF H(13)>A-1 THEN
	defb 020h,00eh,014h,005h	;897d    1300
	defb 000h
l1220_fin:

; No llega: algo mas?
l1230:	defw l1230_fin,1230		;8982   1230
	defb 051h,0efh,011h,03ah	;8986   Q=0:
	defb 057h,0efh,013h,03ah	;898a   W=2:
	defb 051h,057h,0efh,012h,03ah	;898e   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;8993   B$=ME$(2)
	defb 000h
l1230_fin:
l1235:	defw l1235_fin,1235		;899d   1235
	defb 08bh,020h,054h,04ah,020h,0dah	;89a1   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,020h	;89a7    GOSUB 3050 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0feh,00bh	;89ae   ELSE GOSUB 3070
	defb 000h
l1235_fin:
l1240:	defw l1240_fin,1240		;89b7   1240
	defb 051h,0efh,011h,03ah	;89bb   Q=0:
	defb 051h,057h,0efh,012h,03ah	;89bf   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;89c4   B$=ME$(3)
	defb 000h
l1240_fin:
l1245:	defw l1245_fin,1245		;89ce   1245
	defb 08bh,020h,054h,04ah,020h,0dah	;89d2   IF TJ THEN
	defb 020h,057h,0efh,012h,03ah	;89d8    W=1:
	defb 08dh,020h,00eh,0feh,00bh,020h	;89dd   GOSUB 3070 
	defb 03ah,0a1h,020h,057h,0efh,014h,03ah	;89e3   ELSE W=3:
	defb 08dh,020h,00eh,0feh,00bh	;89ea   GOSUB 3070
	defb 000h
l1245_fin:
l1250:	defw l1250_fin,1250		;89f0   1250
	defb 054h,04ah,0efh,012h,03ah	;89f4   TJ=1:
	defb 08dh,020h,00eh,044h,002h	;89f9   GOSUB 580
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;89ff   1260
	defb 08dh,020h,00eh,012h,002h,03ah	;8a03   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;8a09   IF T3=2 THEN
	defb 020h,00eh,000h,005h	;8a11    1280
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;8a16   1270
	defb 095h,020h,059h,020h,089h,020h,00eh,024h,004h	;8a1a   ON Y GOTO 1060
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;8a24   1280
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;8a28   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;8a32   GOSUB 3050
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;8a38   1290
	defb 089h,020h,00eh,0bch,002h	;8a3c   GOTO 700
	defb 000h
l1290_fin:

; Lo que cuesta, y si se lo queda
l1300:	defw l1300_fin,1300		;8a42   1300
	defb 03ah,08fh,0e6h	;8a46   '
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8a4a   1310
	defb 042h,024h,0efh,022h,09fh,092h,0e2h,0eah,022h,0f1h,0ffh,093h,028h,041h,029h,0f1h,022h,047h,04fh,04ch,044h,0e3h,0deh,09dh	;8a4e   B$="そいつは"+STR$(A)+"GOLDて゛すよ。Rいいて゛すか?E":
	defb 0f6h,0a1h,052h,092h,092h,0e3h,0deh,09dh,096h,03fh,045h,022h,03ah	;8a66
	defb 050h,031h,0efh,059h	;8a73   P1=Y
	defb 000h
l1310_fin:
;     Eso son
;     GOLD. / Le parece bien?
l1311:	defw l1311_fin,1311		;8a78   1311
	defb 08bh,020h,054h,04ah,020h,0dah	;8a7c   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,03ah	;8a82    GOSUB 3050:
	defb 089h,020h,00eh,028h,005h	;8a89   GOTO 1320
	defb 000h
l1311_fin:
l1315:	defw l1315_fin,1315		;8a8f   1315
	defb 051h,0efh,011h,03ah	;8a93   Q=0:
	defb 057h,0efh,013h,03ah	;8a97   W=2:
	defb 051h,057h,0efh,012h,03ah	;8a9b   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;8aa0   GOSUB 3070
	defb 000h
l1315_fin:
l1320:	defw l1320_fin,1320		;8aa6   1320
	defb 08dh,020h,00eh,044h,002h,03ah	;8aaa   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h,03ah	;8ab0   GOSUB 530:
	defb 054h,04ah,0efh,012h	;8ab6   TJ=1
	defb 000h
l1320_fin:
l1325:	defw l1325_fin,1325		;8abb   1325
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8abf   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,032h,005h,020h	;8acd    1330 
	defb 03ah,0a1h,020h,00eh,03ch,005h	;8ad2   ELSE 1340
	defb 000h
l1325_fin:
l1330:	defw l1330_fin,1330		;8ad9   1330
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8add   B$=ME$(3):
	defb 08dh,020h,00eh,0eah,00bh,03ah	;8ae7   GOSUB 3050:
	defb 089h,020h,00eh,0e2h,004h	;8aed   GOTO 1250
	defb 000h
l1330_fin:

; Lo cobra
l1340:	defw l1340_fin,1340		;8af3   1340
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,041h	;8af7   H(13)=H(13)-A
	defb 000h
l1340_fin:
l1345:	defw l1345_fin,1345		;8b05   1345
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8b09   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8b12   PRINT#1,USING"#####";H(13)
	defb 000h
l1345_fin:

; El nombre, de que clase es y que fuerza da
l1350:	defw l1350_fin,1350		;8b25   1350
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8b29   IF P=1 THEN
	defb 020h,08ch,020h,00eh,032h,023h,020h	;8b30    RESTORE 9010 
	defb 03ah,0a1h,020h,08ch,020h,00eh,046h,023h	;8b37   ELSE RESTORE 9030
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8b40   1360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8b44   FOR I=1 TO P1:
	defb 087h,020h,041h,024h,03ah	;8b4f   READ A$:
	defb 083h	;8b54   NEXT
	defb 000h
l1360_fin:
l1365:	defw l1365_fin,1365		;8b56   1365
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8b5a   IF P=1 THEN
	defb 020h,08ch,020h,00eh,08ch,023h,020h	;8b61    RESTORE 9100 
	defb 03ah,0a1h,020h,08ch,020h,00eh,096h,023h	;8b68   ELSE RESTORE 9110
	defb 000h
l1365_fin:
l1370:	defw l1370_fin,1370		;8b71   1370
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8b75   FOR I=1 TO P1:
	defb 087h,020h,042h,03ah	;8b80   READ B:
	defb 083h	;8b84   NEXT
	defb 000h
l1370_fin:
l1375:	defw l1375_fin,1375		;8b86   1375
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8b8a   IF P=1 THEN
	defb 020h,08ch,020h,00eh,0aah,023h,020h	;8b91    RESTORE 9130 
	defb 03ah,0a1h,020h,08ch,020h,00eh,0b4h,023h	;8b98   ELSE RESTORE 9140
	defb 000h
l1375_fin:
l1376:	defw l1376_fin,1376		;8ba1   1376
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8ba5   FOR I=1 TO P1:
	defb 087h,020h,043h,02ch,044h,02ch,045h,03ah	;8bb0   READ C,D,E:
	defb 083h	;8bb8   NEXT
	defb 000h
l1376_fin:

; Se pone en su sitio: arma, espada, armadura, escudo o motor. Lo que se llevaba se pierde
l1380:	defw l1380_fin,1380		;8bba   1380
	defb 095h,020h,042h,020h,089h,020h,00eh,06eh,005h,02ch,00eh,078h,005h,02ch,00eh,082h,005h,02ch,00eh,08ch,005h,02ch,00eh,096h	;8bbe   ON B GOTO 1390,1400,1410,1420,1430,1440
	defb 005h,02ch,00eh,0a0h,005h	;8bd6
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8bdc   1390
	defb 048h,028h,015h,029h,0efh,043h,03ah	;8be0   H(4)=C:
	defb 048h,028h,016h,029h,0efh,044h,03ah	;8be7   H(5)=D:
	defb 048h,028h,00fh,012h,029h,0efh,045h,03ah	;8bee   H(18)=E:
	defb 089h,020h,00eh,0aah,005h	;8bf6   GOTO 1450
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8bfc   1400
	defb 048h,028h,017h,029h,0efh,043h,03ah	;8c00   H(6)=C:
	defb 048h,028h,018h,029h,0efh,044h,03ah	;8c07   H(7)=D:
	defb 048h,028h,00fh,013h,029h,0efh,045h,03ah	;8c0e   H(19)=E:
	defb 089h,020h,00eh,0aah,005h	;8c16   GOTO 1450
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8c1c   1410
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00ch,029h,03ah	;8c20   H(10)=H(10)-H(12):
	defb 048h,028h,00fh,00ch,029h,0efh,043h,03ah	;8c32   H(12)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8c3a   H(10)=H(10)+C:
	defb 048h,028h,00fh,010h,029h,0efh,045h,03ah	;8c48   H(16)=E:
	defb 089h,020h,00eh,0aah,005h	;8c50   GOTO 1450
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8c56   1420
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00eh,029h,03ah	;8c5a   H(10)=H(10)-H(14):
	defb 048h,028h,00fh,00eh,029h,0efh,043h,03ah	;8c6c   H(14)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8c74   H(10)=H(10)+C:
	defb 048h,028h,00fh,011h,029h,0efh,045h,03ah	;8c82   H(17)=E:
	defb 089h,020h,00eh,0aah,005h	;8c8a   GOTO 1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8c90   1430
	defb 048h,028h,012h,029h,0efh,043h,03ah	;8c94   H(1)=C:
	defb 048h,028h,00fh,00fh,029h,0efh,045h,03ah	;8c9b   H(15)=E:
	defb 089h,020h,00eh,0aah,005h	;8ca3   GOTO 1450
	defb 000h
l1430_fin:

; El Naoruze: se suman los comprados
l1440:	defw l1440_fin,1440		;8ca9   1440
	defb 048h,028h,019h,029h,0efh,043h,03ah	;8cad   H(8)=C:
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f1h,048h,03ah	;8cb4   H(9)=H(9)+H:
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;8cc0   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;8cc9   PRINT#1,USING"##";H(9)
	defb 000h
l1440_fin:
l1445:	defw l1445_fin,1445		;8cd8   1445
	defb 089h,020h,00eh,0b4h,005h	;8cdc   GOTO 1460
	defb 000h
l1445_fin:

; Y se escribe a la derecha
l1450:	defw l1450_fin,1450		;8ce2   1450
	defb 0afh,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,0f2h,028h,00fh,0f7h,02ch,028h,042h,0f1h,012h,029h,0f3h,019h	;8ce6   LINE(160,B*8+48)-(247,(B+1)*8+47),0,BF
	defb 0f1h,00fh,02fh,029h,02ch,011h,02ch,042h,046h	;8cfe
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8d08   1460
	defb 0c2h,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,03ah	;8d0c   PSET(160,B*8+48):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8d19   PRINT#1,A$:
	defb 089h,020h,00eh,032h,005h	;8d20   GOTO 1330
	defb 000h
l1460_fin:

; Cuantos Naoruze: arriba y abajo, de 1 a 99
l1480:	defw l1480_fin,1480		;8d26   1480
	defb 03ah,08fh,0e6h	;8d2a   '
	defb 000h
l1480_fin:
l1481:	defw l1481_fin,1481		;8d2e   1481
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8d32   LINE(16,161)-(239,177),0,BF:
	defb 042h,024h,0efh,022h,0c5h,0b5h,0d9h,0beh,0deh,086h,020h,092h,098h,0e2h,096h,092h,0efh,09dh,096h,03fh,045h,022h,03ah	;8d48   B$="ナオルセ゛を いくつかいますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;8d5f   GOSUB 3050
	defb 000h
l1481_fin:
;     Cuantos Naoruze quiere?
l1482:	defw l1482_fin,1482		;8d65   1482
	defb 041h,0efh,012h,03ah	;8d69   A=1:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8d6d   PSET(16,169):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8d76   PRINT#1,USING"##";A:
	defb 054h,04ah,0efh,011h	;8d82   TJ=0
	defb 000h
l1482_fin:
l1483:	defw l1483_fin,1483		;8d87   1483
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d8b   S=STICK(0) OR STICK(1)
	defb 000h
l1483_fin:
l1484:	defw l1484_fin,1484		;8d9b   1484
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,041h,0f0h,00fh,063h,020h,0dah	;8d9f   IF S=1 AND A<99 THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;8dad    A=A+1:
	defb 089h,020h,00eh,0d2h,005h	;8db4   GOTO 1490
	defb 000h
l1484_fin:
l1485:	defw l1485_fin,1485		;8dba   1485
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,041h,0eeh,012h,020h,0dah	;8dbe   IF S=5 AND A>1 THEN
	defb 020h,041h,0efh,041h,0f2h,012h,03ah	;8dcb    A=A-1:
	defb 089h,020h,00eh,0d2h,005h	;8dd2   GOTO 1490
	defb 000h
l1485_fin:
l1486:	defw l1486_fin,1486		;8dd8   1486
	defb 08dh,020h,00eh,088h,013h	;8ddc   GOSUB 5000
	defb 000h
l1486_fin:
l1487:	defw l1487_fin,1487		;8de2   1487
	defb 08bh,020h,054h,033h,0efh,011h,020h,0dah	;8de6   IF T3=0 THEN
	defb 020h,00eh,0cbh,005h	;8dee    1483
	defb 000h
l1487_fin:
l1488:	defw l1488_fin,1488		;8df3   1488
	defb 08bh,020h,054h,033h,0efh,012h,020h,0dah	;8df7   IF T3=1 THEN
	defb 020h,048h,0efh,041h,03ah	;8dff    H=A:
	defb 089h,020h,00eh,0d3h,005h	;8e04   GOTO 1491
	defb 000h
l1488_fin:
l1489:	defw l1489_fin,1489		;8e0a   1489
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8e0e   LINE(16,161)-(239,177),0,BF:
	defb 089h,020h,00eh,000h,005h	;8e24   GOTO 1280
	defb 000h
l1489_fin:
l1490:	defw l1490_fin,1490		;8e2a   1490
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,02ch,011h,03ah	;8e2e   PSET(16,169),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8e39   PRINT#1,USING"##";A:
	defb 089h,020h,00eh,0cbh,005h	;8e45   GOTO 1483
	defb 000h
l1490_fin:
l1491:	defw l1491_fin,1491		;8e4b   1491
	defb 08bh,020h,048h,028h,01ah,029h,0f1h,041h,0f0h,00fh,064h,020h,0dah	;8e4f   IF H(9)+A<100 THEN
	defb 020h,041h,0efh,041h,0f3h,00fh,096h,03ah	;8e5c    A=A*150:
	defb 089h,020h,00eh,0c4h,004h	;8e64   GOTO 1220
	defb 000h
l1491_fin:

; No caben mas de 99
l1492:	defw l1492_fin,1492		;8e6a   1492
	defb 042h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09fh,0fdh,0e5h,0e6h,0f3h,0e3h,0e5h,092h,0e3h,0deh,09dh,0f6h	;8e6e   B$="おきゃくさんは そんなにもてないて゛すよ。E":
	defb 0a1h,045h,022h,03ah	;8e86
	defb 051h,0efh,011h,03ah	;8e8a   Q=0:
	defb 057h,0efh,013h,03ah	;8e8e   W=2:
	defb 051h,057h,0efh,012h	;8e92   QW=1
	defb 000h
l1492_fin:
;     No puede llevar tantos.
l1493:	defw l1493_fin,1493		;8e97   1493
	defb 08dh,020h,00eh,0feh,00bh,03ah	;8e9b   GOSUB 3070:
	defb 089h,020h,00eh,0d8h,004h	;8ea1   GOTO 1240
	defb 000h
l1493_fin:

; El taller: cuesta 2 GOLD por cada punto de danio
l1500:	defw l1500_fin,1500		;8ea7   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;8eab   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l1500_fin:
l1505:	defw l1505_fin,1505		;8ebf   1505
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;8ec3   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;8edb
	defb 000h
l1505_fin:
l1510:	defw l1510_fin,1510		;8ee0   1510
	defb 041h,0efh,014h	;8ee4   A=3
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8ee8   1520
	defb 08ch,020h,00eh,03ah,020h	;8eec   RESTORE 8250
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8ef2   1530
	defb 08dh,020h,00eh,0b8h,00bh	;8ef6   GOSUB 3000
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8efc   1540
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8f00   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8f0a    B$=ME$(3):
	defb 089h,020h,00eh,018h,006h	;8f15   GOTO 1560
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;8f1b   1550
	defb 042h,024h,0efh,022h,09ch,08dh,093h,0f8h,0ebh,0f6h,093h,096h,0deh,022h,0f1h,0ffh,093h,028h,048h,028h,013h,029h,0f3h,013h	;8f1f   B$="しゅうりひようか゛"+STR$(H(2)*2)+"GOLDかかりますよ。Rしゅうりするんて゛すか?E"
	defb 029h,0f1h,022h,047h,04fh,04ch,044h,096h,096h,0f8h,0efh,09dh,0f6h,0a1h,052h,09ch,08dh,093h,0f8h,09dh,0f9h,0fdh,0e3h,0deh	;8f37
	defb 09dh,096h,03fh,045h,022h	;8f4f
	defb 000h
l1550_fin:
;     La reparacion cuesta
;     GOLD. / Se la hacemos?
l1560:	defw l1560_fin,1560		;8f55   1560
	defb 08dh,020h,00eh,0eah,00bh	;8f59   GOSUB 3050
	defb 000h
l1560_fin:
l1565:	defw l1565_fin,1565		;8f5f   1565
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8f63   IF H(2)=0 THEN
	defb 020h,00eh,0bch,002h	;8f6d    700
	defb 000h
l1565_fin:

; Lo arregla?
l1570:	defw l1570_fin,1570		;8f72   1570
	defb 08dh,020h,00eh,044h,002h,03ah	;8f76   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8f7c   GOSUB 530
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8f82   1580
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8f86   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,07ch,006h	;8f94    1660
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8f99   1590
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0efh,011h,020h,0dah	;8f9d   IF H(13)=0 THEN
	defb 020h,00eh,068h,006h	;8fa8    1640
	defb 000h
l1590_fin:

; Si no llega el dinero, arregla lo que alcance
l1600:	defw l1600_fin,1600		;8fad   1600
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0f0h,048h,028h,013h,029h,0f3h,013h,020h,0dah	;8fb1   IF H(13)<H(2)*2 THEN
	defb 020h,048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,0ffh,085h,028h,048h,028h,00fh,00dh,029h,0f4h,013h,029h,03ah	;8fc1    H(2)=H(2)-INT(H(13)/2):
	defb 048h,028h,00fh,00dh,029h,0efh,011h,03ah	;8fd8   H(13)=0:
	defb 089h,020h,00eh,04ah,006h	;8fe0   GOTO 1610
	defb 000h
l1600_fin:

; Cobra y lo deja como nuevo
l1605:	defw l1605_fin,1605		;8fe6   1605
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,048h,028h,013h,029h,0f3h,013h,03ah	;8fea   H(13)=H(13)-H(2)*2:
	defb 048h,028h,013h,029h,0efh,011h	;8ffd   H(2)=0
	defb 000h
l1605_fin:
l1610:	defw l1610_fin,1610		;9004   1610
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;9008   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;9011   PRINT#1,USING"#####";H(13)
	defb 000h
l1610_fin:
l1615:	defw l1615_fin,1615		;9024   1615
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9028   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9031   PRINT#1,USING"##%";H(2)
	defb 000h
l1615_fin:
l1620:	defw l1620_fin,1620		;9041   1620
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;9045   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh	;904f   GOSUB 3050
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;9055   1630
	defb 089h,020h,00eh,0bch,002h	;9059   GOTO 700
	defb 000h
l1630_fin:

; Sin nada de dinero, no
l1640:	defw l1640_fin,1640		;905f   1640
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;9063   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;906d   GOSUB 3050
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9073   1650
	defb 089h,020h,00eh,0bch,002h	;9077   GOTO 700
	defb 000h
l1650_fin:

; Al menu
l1660:	defw l1660_fin,1660		;907d   1660
	defb 089h,020h,00eh,090h,001h	;9081   GOTO 400
	defb 000h
l1660_fin:

; La policia del espacio: sin puntos no hay nada que hacer
l1700:	defw l1700_fin,1700		;9087   1700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;908b   '●●●●  スヘ゜ースホ゜リス
	defb 000h
l1700_fin:
l1705:	defw l1705_fin,1705		;909e   1705
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch	;90a2   COPY(144,0)-(223,63),1 TO (32,48),0
	defb 00fh,030h,029h,02ch,011h	;90ba
	defb 000h
l1705_fin:
l1710:	defw l1710_fin,1710		;90c0   1710
	defb 041h,0efh,015h	;90c4   A=4
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;90c8   1720
	defb 08ch,020h,00eh,06ch,020h	;90cc   RESTORE 8300
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;90d2   1730
	defb 08dh,020h,00eh,0b8h,00bh	;90d6   GOSUB 3000
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;90dc   1740
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;90e0   IF H(11)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;90eb    B$=ME$(1):
	defb 089h,020h,00eh,0e0h,006h	;90f6   GOTO 1760
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;90fc   1750
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;9100   B$=ME$(2)
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;910a   1760
	defb 08dh,020h,00eh,0eah,00bh	;910e   GOSUB 3050
	defb 000h
l1760_fin:
l1761:	defw l1761_fin,1761		;9114   1761
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;9118   IF H(11)=0 THEN
	defb 020h,00eh,0bch,002h	;9123    700
	defb 000h
l1761_fin:

; Lo que pide para subir de rango: 1.000, 5.000 y 10.000 puntos
l1765:	defw l1765_fin,1765		;9128   1765
	defb 051h,0efh,011h,03ah	;912c   Q=0:
	defb 057h,0efh,012h,03ah	;9130   W=1:
	defb 051h,057h,0efh,012h	;9134   QW=1
	defb 000h
l1765_fin:
l1770:	defw l1770_fin,1770		;9139   1770
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0ebh,006h,02ch,00eh,0ech,006h,02ch,00eh,0edh,006h,02ch,00eh,0efh,006h	;913d   ON H(3) GOTO 1771,1772,1773,1775
	defb 000h
l1770_fin:
l1771:	defw l1771_fin,1771		;9156   1771
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,022h,03ah	;915a   A$="1000":
	defb 089h,020h,00eh,0eeh,006h	;9164   GOTO 1774
	defb 000h
l1771_fin:
l1772:	defw l1772_fin,1772		;916a   1772
	defb 041h,024h,0efh,022h,035h,030h,030h,030h,022h,03ah	;916e   A$="5000":
	defb 089h,020h,00eh,0eeh,006h	;9178   GOTO 1774
	defb 000h
l1772_fin:
l1773:	defw l1773_fin,1773		;917e   1773
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,030h,022h	;9182   A$="10000"
	defb 000h
l1773_fin:
l1774:	defw l1774_fin,1774		;918d   1774
	defb 08bh,020h,0ffh,094h,028h,041h,024h,029h,0f2h,012h,0f0h,048h,028h,00fh,00bh,029h,020h,0f6h,020h,048h,028h,014h,029h,0f0h	;9191   IF VAL(A$)-1<H(11) AND H(3)<4 THEN
	defb 015h,020h,0dah	;91a9
	defb 020h,00eh,026h,007h	;91ac    1830
	defb 000h
l1774_fin:

; No llega: compra los puntos, y cuanto mas rango, mas paga: 1, 2, 5 o 10 GOLD por punto
l1775:	defw l1775_fin,1775		;91b1   1775
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0f0h,006h,02ch,00eh,0f1h,006h,02ch,00eh,0f2h,006h,02ch,00eh,0f3h,006h	;91b5   ON H(3) GOTO 1776,1777,1778,1779
	defb 000h
l1775_fin:
l1776:	defw l1776_fin,1776		;91ce   1776
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,012h,03ah	;91d2   H(13)=H(13)+H(11)*1:
	defb 089h,020h,00eh,0f4h,006h	;91e6   GOTO 1780
	defb 000h
l1776_fin:
l1777:	defw l1777_fin,1777		;91ec   1777
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,013h,03ah	;91f0   H(13)=H(13)+H(11)*2:
	defb 089h,020h,00eh,0f4h,006h	;9204   GOTO 1780
	defb 000h
l1777_fin:
l1778:	defw l1778_fin,1778		;920a   1778
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,016h,03ah	;920e   H(13)=H(13)+H(11)*5:
	defb 089h,020h,00eh,0f4h,006h	;9222   GOTO 1780
	defb 000h
l1778_fin:
l1779:	defw l1779_fin,1779		;9228   1779
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,00fh,00ah,03ah	;922c   H(13)=H(13)+H(11)*10:
	defb 089h,020h,00eh,0f4h,006h	;9241   GOTO 1780
	defb 000h
l1779_fin:

; Los puntos se quedan a cero
l1780:	defw l1780_fin,1780		;9247   1780
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;924b   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;925a    H(13)=99990
	defb 000h
l1780_fin:
l1786:	defw l1786_fin,1786		;9267   1786
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;926b   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h,03ah	;9274   PRINT#1,USING"#####";H(13):
	defb 048h,028h,00fh,00bh,029h,0efh,011h	;9287   H(11)=0
	defb 000h
l1786_fin:
l1787:	defw l1787_fin,1787		;928f   1787
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;9293   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;929c   PRINT#1,USING"#####";H(11)
	defb 000h
l1787_fin:

; Y dice cuantos faltan para el siguiente
l1789:	defw l1789_fin,1789		;92af   1789
	defb 08bh,020h,048h,028h,014h,029h,0efh,015h,020h,0dah	;92b3   IF H(3)=4 THEN
	defb 020h,00eh,008h,007h	;92bd    1800
	defb 000h
l1789_fin:
l1790:	defw l1790_fin,1790		;92c2   1790
	defb 042h,024h,0efh,022h,097h,0f0h,096h,0deh,0a4h,022h,0f1h,041h,024h,0f1h,022h,0ceh,0dfh,0b2h,0ddh,0c4h,0e0h,0f2h,0e3h,097h	;92c6   B$="きみか゛、"+A$+"ホ゜イントためてきたら、Rランクを あけ゛てあけ゛よう。E"
	defb 0e0h,0f7h,0a4h,052h,0d7h,0ddh,0b8h,086h,020h,091h,099h,0deh,0e3h,091h,099h,0deh,0f6h,093h,0a1h,045h,022h	;92de
	defb 000h
l1790_fin:
;     Cuando hayas juntado
;     puntos, / te subire de rango.
l1792:	defw l1792_fin,1792		;92f4   1792
	defb 08dh,020h,00eh,0feh,00bh	;92f8   GOSUB 3070
	defb 000h
l1792_fin:
l1795:	defw l1795_fin,1795		;92fe   1795
	defb 089h,020h,00eh,01ch,007h	;9302   GOTO 1820
	defb 000h
l1795_fin:
l1800:	defw l1800_fin,1800		;9308   1800
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;930c   B$=ME$(3)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9316   1810
	defb 051h,0efh,011h,03ah	;931a   Q=0:
	defb 057h,0efh,012h,03ah	;931e   W=1:
	defb 051h,057h,0efh,012h,03ah	;9322   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9327   GOSUB 3070
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;932d   1820
	defb 089h,020h,00eh,0bch,002h	;9331   GOTO 700
	defb 000h
l1820_fin:

; Llega: sube el rango, y gasta esos puntos
l1830:	defw l1830_fin,1830		;9337   1830
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f2h,0ffh,094h,028h,041h,024h,029h	;933b   H(11)=H(11)-VAL(A$)
	defb 000h
l1830_fin:
l1835:	defw l1835_fin,1835		;934e   1835
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;9352   B$=ME$(4):
	defb 048h,028h,014h,029h,0efh,048h,028h,014h,029h,0f1h,012h	;935c   H(3)=H(3)+1
	defb 000h
l1835_fin:
l1840:	defw l1840_fin,1840		;9368   1840
	defb 051h,0efh,011h,03ah	;936c   Q=0:
	defb 057h,0efh,012h,03ah	;9370   W=1:
	defb 051h,057h,0efh,012h,03ah	;9374   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9379   GOSUB 3070
	defb 000h
l1840_fin:
l1845:	defw l1845_fin,1845		;937f   1845
	defb 08ch,020h,00eh,0f0h,023h,03ah	;9383   RESTORE 9200:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,014h,029h	;9389   FOR I=1 TO H(3)
	defb 000h
l1845_fin:
l1846:	defw l1846_fin,1846		;9396   1846
	defb 087h,020h,041h,024h,03ah	;939a   READ A$:
	defb 083h	;939f   NEXT
	defb 000h
l1846_fin:
l1847:	defw l1847_fin,1847		;93a1   1847
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,018h,029h,03ah	;93a5   PSET(200,24):
	defb 091h,023h,012h,02ch,041h,024h	;93ae   PRINT#1,A$
	defb 000h
l1847_fin:
l1849:	defw l1849_fin,1849		;93b5   1849
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;93b9   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;93c2   PRINT#1,USING"#####";H(11)
	defb 000h
l1849_fin:
l1850:	defw l1850_fin,1850		;93d5   1850
	defb 089h,020h,00eh,01ch,007h	;93d9   GOTO 1820
	defb 000h
l1850_fin:

; El hotel: guarda la partida en el disco
l1900:	defw l1900_fin,1900		;93df   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;93e3   '●●●● ホテル FOR SAVING
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;93fa   1910
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h	;93fe   COPY(72,64)-(143,127),1 TO (36,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;9416
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;941d   1920
	defb 042h,024h,0efh,022h,0f6h,093h,09ah,09fh,020h,0b5h,0afh,0c4h,0ceh,0c3h,0d9h,0edh,092h,0f7h,08fh,09ch,08ch,092h,0efh,09ch	;9421   B$="ようこそ オットホテルへいらっしゃいました。Rテ゛ータをセーフ゛しますか?E":
	defb 0e0h,0a1h,052h,0c3h,0deh,0b0h,0c0h,086h,0beh,0b0h,0cch,0deh,09ch,0efh,09dh,096h,03fh,045h,022h,03ah	;9439
	defb 08dh,020h,00eh,0eah,00bh	;944d   GOSUB 3050
	defb 000h
l1920_fin:
;     Bienvenido al hotel Otto. / Guardamos los datos?
l1930:	defw l1930_fin,1930		;9453   1930
	defb 08dh,020h,00eh,044h,002h,03ah	;9457   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;945d   GOSUB 530
	defb 000h
l1930_fin:
l1940:	defw l1940_fin,1940		;9463   1940
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9467   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,0c6h,007h	;9475    1990
	defb 000h
l1940_fin:
l1945:	defw l1945_fin,1945		;947a   1945
	defb 08dh,020h,00eh,070h,017h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;947e   GOSUB 6000 '♦♦♦♦
	defb 000h
l1945_fin:
l1950:	defw l1950_fin,1950		;948c   1950
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9490   LINE(16,161)-(239,192),0,BF
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;94a6   1960
	defb 0bdh,020h,018h,03ah	;94aa   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;94ae   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,00bh	;94c0   GOSUB 3050
	defb 000h
l1960_fin:
;     Guardando.
l1970:	defw l1970_fin,1970		;94c6   1970
	defb 0bdh,020h,016h,03ah	;94ca   COLOR 5:
	defb 08dh,020h,00eh,044h,016h	;94ce   GOSUB 5700
	defb 000h
l1970_fin:
l1975:	defw l1975_fin,1975		;94d4   1975
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;94d8   _SOUT(&HA)
	defb 000h
l1975_fin:
l1980:	defw l1980_fin,1980		;94e3   1980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;94e7   LINE(16,161)-(239,192),0,BF
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;94fd   1990
	defb 042h,024h,0efh,022h,0efh,0e0h,0e9h,09ah,0deh,0f8h,0f6h,093h,086h,020h,095h,0efh,0e1h,09ch,0e3h,095h,0f8h,0efh,09dh,0a1h	;9501   B$="またのこ゛りようを おまちしております。E":
	defb 045h,022h,03ah	;9519
	defb 08dh,020h,00eh,0eah,00bh	;951c   GOSUB 3050
	defb 000h
l1990_fin:
;     Esperamos volver a verle.
l1995:	defw l1995_fin,1995		;9522   1995
	defb 089h,020h,00eh,0bch,002h	;9526   GOTO 700
	defb 000h
l1995_fin:

; El laboratorio: segun lo que ya haya pasado con el profesor Mirin
l2000:	defw l2000_fin,2000		;952c   2000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d0h,0d8h,0ddh,0b9h,0ddh,0b7h,0adh,0b3h,0bch,0deh,0aeh,020h,031h	;9530   '●●●●  ミリンケンキュウシ゛ョ 1
	defb 000h
l2000_fin:
l2005:	defw l2005_fin,2005		;9547   2005
	defb 08ch,020h,00eh,016h,026h,03ah	;954b   RESTORE 9750:
	defb 041h,0efh,01ah,03ah	;9551   A=9:
	defb 08dh,020h,00eh,0b8h,00bh	;9555   GOSUB 3000
	defb 000h
l2005_fin:
l2010:	defw l2010_fin,2010		;955b   2010
	defb 08bh,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0f6h,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0dah	;955f   IF H(24)=1 AND H(29)>0 THEN
	defb 020h,00eh,05eh,00bh	;9574    2910
	defb 000h
l2010_fin:
l2015:	defw l2015_fin,2015		;9579   2015
	defb 0d6h,028h,00fh,080h,02ch,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;957d   COPY(128,16)-(191,95),2 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9595
	defb 000h
l2015_fin:
l2016:	defw l2016_fin,2016		;959c   2016
	defb 08bh,020h,048h,028h,00fh,018h,029h,0efh,013h,020h,0dah	;95a0   IF H(24)=2 THEN
	defb 020h,00eh,016h,008h	;95ab    2070
	defb 000h
l2016_fin:
l2017:	defw l2017_fin,2017		;95b0   2017
	defb 08bh,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0dah	;95b4   IF H(24)=1 THEN
	defb 020h,00eh,034h,008h	;95bf    2100
	defb 000h
l2017_fin:

; Primera visita: da las gracias y pide Sasanishiki, un metal, para hacer un escudo
l2020:	defw l2020_fin,2020		;95c4   2020
	defb 03ah,08fh,0e6h,083h,083h,020h,0cah,0b6h,0beh,020h,0c2h,0dah,0b6h,0b4h,0afh,0c0h	;95c8   '♦♦ ハカセ ツレカエッタ
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;95d9   2030
	defb 042h,024h,0efh,04dh,045h,024h,028h,016h,029h,03ah	;95dd   B$=ME$(5):
	defb 08dh,020h,00eh,0eah,00bh	;95e7   GOSUB 3050
	defb 000h
l2030_fin:
l2035:	defw l2035_fin,2035		;95ed   2035
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;95f1   FOR I=1 TO 500:
	defb 083h	;95fd   NEXT
	defb 000h
l2035_fin:
l2040:	defw l2040_fin,2040		;95ff   2040
	defb 051h,0efh,011h,03ah	;9603   Q=0:
	defb 057h,0efh,014h,03ah	;9607   W=3:
	defb 051h,057h,0efh,012h,03ah	;960b   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,017h,029h,03ah	;9610   B$=ME$(6):
	defb 08dh,020h,00eh,0feh,00bh	;961a   GOSUB 3070
	defb 000h
l2040_fin:
l2045:	defw l2045_fin,2045		;9620   2045
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;9624   FOR I=1 TO 500:
	defb 083h	;9630   NEXT
	defb 000h
l2045_fin:
l2050:	defw l2050_fin,2050		;9632   2050
	defb 051h,0efh,011h,03ah	;9636   Q=0:
	defb 057h,0efh,014h,03ah	;963a   W=3:
	defb 051h,057h,0efh,012h,03ah	;963e   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,018h,029h,03ah	;9643   B$=ME$(7):
	defb 08dh,020h,00eh,0feh,00bh	;964d   GOSUB 3070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;9653   2060
	defb 048h,028h,00fh,018h,029h,0efh,013h,03ah	;9657   H(24)=2:
	defb 089h,020h,00eh,0bch,002h	;965f   GOTO 700
	defb 000h
l2060_fin:

; Aun no se lo has traido
l2070:	defw l2070_fin,2070		;9665   2070
	defb 03ah,08fh,0e6h,083h,083h,020h,0bbh,0bbh,0c6h,0bch,0b7h,020h,0c0h,0ddh,0bbh,0b8h,0c1h,0adh,0b3h	;9669   '♦♦ ササニシキ タンサクチュウ
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;967d   2080
	defb 042h,024h,0efh,04dh,045h,024h,028h,01ah,029h,03ah	;9681   B$=ME$(9):
	defb 08dh,020h,00eh,0eah,00bh	;968b   GOSUB 3050
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;9691   2090
	defb 089h,020h,00eh,0bch,002h	;9695   GOTO 700
	defb 000h
l2090_fin:

; Se lo das: se pone a trabajar. Desde aqui cuentan las peleas ganadas
l2100:	defw l2100_fin,2100		;969b   2100
	defb 03ah,08fh,0e6h,083h,083h,020h,0bbh,0bbh,0c6h,0bch,0b7h,020h,0cah,0afh,0b9h,0ddh,0bch,0c0h	;969f   '♦♦ ササニシキ ハッケンシタ
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;96b2   2110
	defb 042h,024h,0efh,04dh,045h,024h,028h,019h,029h,03ah	;96b6   B$=ME$(8):
	defb 08dh,020h,00eh,0eah,00bh	;96c0   GOSUB 3050
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;96c6   2120
	defb 048h,028h,00fh,01dh,029h,0efh,012h,03ah	;96ca   H(29)=1:
	defb 089h,020h,00eh,0bch,002h	;96d2   GOTO 700
	defb 000h
l2120_fin:

; No se llega nunca
l2300:	defw l2300_fin,2300		;96d8   2300   (no se llega nunca)
	defb 089h,020h,00eh,0fch,008h	;96dc   GOTO 2300
	defb 000h
l2300_fin:

; El puerto espacial: al espacio
l2400:	defw l2400_fin,2400		;96e2   2400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h	;96e6   '●●●● スヘ゜ースホ゜ート
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;96f8   2410
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;96fc   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;9714
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;971a   2420
	defb 042h,024h,0efh,022h,09fh,0fbh,09fh,0fbh,020h,093h,0e1h,08dh,093h,0e6h,020h,0e3h,0deh,096h,099h,0efh,09dh,096h,03fh,045h	;971e   B$="そろそろ うちゅうに て゛かけますか?E":
	defb 022h,03ah	;9736
	defb 08dh,020h,00eh,0eah,00bh	;9738   GOSUB 3050
	defb 000h
l2420_fin:
;     Sales ya al espacio?
l2430:	defw l2430_fin,2430		;973e   2430
	defb 08dh,020h,00eh,044h,002h,03ah	;9742   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;9748   GOSUB 530
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;974e   2440
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9752   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9760    2590
	defb 000h
l2440_fin:
l2445:	defw l2445_fin,2445		;9765   2445
	defb 08dh,020h,00eh,070h,017h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;9769   GOSUB 6000 '♦♦♦♦
	defb 000h
l2445_fin:
l2450:	defw l2450_fin,2450		;9777   2450
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;977b   LINE(16,161)-(239,192),0,BF
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9791   2460
	defb 08dh,020h,00eh,07ch,015h	;9795   GOSUB 5500
	defb 000h
l2460_fin:
l2465:	defw l2465_fin,2465		;979b   2465
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;979f   ON ERROR GOTO 5900
	defb 000h
l2465_fin:
l2470:	defw l2470_fin,2470		;97a9   2470
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;97ad   RUN "SPACE1.BAS"
	defb 000h
l2470_fin:

; Salir del pueblo, al campo
l2500:	defw l2500_fin,2500		;97bc   2500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,0a6h,020h,0c3h,0deh,0d9h	;97c0   '●●●● マチヲ テ゛ル
	defb 000h
l2500_fin:
l2520:	defw l2520_fin,2520		;97d0   2520
	defb 042h,024h,0efh,022h,0efh,0e1h,086h,020h,0e3h,0deh,0efh,09dh,096h,03fh,045h,022h,03ah	;97d4   B$="まちを て゛ますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;97e5   GOSUB 3050
	defb 000h
l2520_fin:
;     Sales del pueblo?
l2530:	defw l2530_fin,2530		;97eb   2530
	defb 08dh,020h,00eh,044h,002h,03ah	;97ef   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;97f5   GOSUB 530
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;97fb   2540
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;97ff   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;980d    2590
	defb 000h
l2540_fin:
l2545:	defw l2545_fin,2545		;9812   2545
	defb 08dh,020h,00eh,070h,017h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;9816   GOSUB 6000 '♦♦♦♦
	defb 000h
l2545_fin:
l2550:	defw l2550_fin,2550		;9824   2550
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9828   LINE(16,161)-(239,192),0,BF
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;983e   2560
	defb 08dh,020h,00eh,07ch,015h	;9842   GOSUB 5500
	defb 000h
l2560_fin:
l2565:	defw l2565_fin,2565		;9848   2565
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;984c   ON ERROR GOTO 5900
	defb 000h
l2565_fin:
l2570:	defw l2570_fin,2570		;9856   2570
	defb 08ah,020h,022h,04fh,054h,04fh,02dh,046h,02eh,042h,041h,053h,022h	;985a   RUN "OTO-F.BAS"
	defb 000h
l2570_fin:

; No sale: al menu
l2590:	defw l2590_fin,2590		;9868   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;986c   LINE(16,161)-(239,192),0,BF
	defb 000h
l2590_fin:
l2595:	defw l2595_fin,2595		;9882   2595
	defb 089h,020h,00eh,096h,001h	;9886   GOTO 406
	defb 000h
l2595_fin:

; El bar: el camarero y cuatro clientes
l2600:	defw l2600_fin,2600		;988c   2600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;9890   '●●●● サカハ゛
	defb 000h
l2600_fin:
l2601:	defw l2601_fin,2601		;989d   2601
	defb 08ch,020h,00eh,086h,024h,03ah	;98a1   RESTORE 9350:
	defb 041h,0efh,016h,03ah	;98a7   A=5:
	defb 08dh,020h,00eh,0b8h,00bh	;98ab   GOSUB 3000
	defb 000h
l2601_fin:
l2610:	defw l2610_fin,2610		;98b1   2610
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;98b5   COPY(0,128)-(63,191),1 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;98cd
	defb 000h
l2610_fin:
l2615:	defw l2615_fin,2615		;98d3   2615
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;98d7   COPY(0,0)-(63,15),2 TO (40,104),0
	defb 068h,029h,02ch,011h	;98ef
	defb 000h
l2615_fin:
l2630:	defw l2630_fin,2630		;98f4   2630
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,088h	;98f8   COPY(72,16)-(167,87),0 TO (136,96),3
	defb 02ch,00fh,060h,029h,02ch,014h	;9910
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9917   2640
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;991b   COPY(192,16)-(239,63),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;9933
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;993a   2650
	defb 059h,044h,0efh,016h,03ah	;993e   YD=5:
	defb 059h,0efh,012h,03ah	;9943   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9947   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2650_fin:

; Se elige con quien hablar
l2655:	defw l2655_fin,2655		;995e   2655
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9962   FOR I=1 TO 100:
	defb 083h	;996d   NEXT
	defb 000h
l2655_fin:
l2660:	defw l2660_fin,2660		;996f   2660
	defb 08dh,020h,00eh,0c4h,013h	;9973   GOSUB 5060
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;9979   2670
	defb 08dh,020h,00eh,088h,013h	;997d   GOSUB 5000
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9983   2680
	defb 08bh,020h,054h,033h,020h,0dah	;9987   IF T3 THEN
	defb 020h,00eh,082h,00ah,020h	;998d    2690 
	defb 03ah,0a1h,020h,00eh,064h,00ah	;9992   ELSE 2660
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9999   2690
	defb 08dh,020h,00eh,012h,002h,03ah	;999d   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;99a3   IF T3=2 THEN
	defb 020h,00eh,022h,00bh	;99ab    2850
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;99b0   2700
	defb 041h,0efh,0ddh,028h,011h,029h	;99b4   A=USR(0)
	defb 000h
l2700_fin:

; Cada uno, con su dibujo y su frase
l2710:	defw l2710_fin,2710		;99bb   2710
	defb 095h,020h,059h,020h,089h,020h,00eh,0a0h,00ah,02ch,00eh,0c8h,00ah,02ch,00eh,0e6h,00ah,02ch,00eh,004h,00bh,02ch,00eh,019h	;99bf   ON Y GOTO 2720,2760,2790,2820,2841
	defb 00bh	;99d7
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;99d9   2720
	defb 03ah,08fh,0e6h,083h,083h,020h,0cfh,0bdh,0c0h,0b0h	;99dd   '♦♦ マスター
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;99e8   2730
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;99ec   COPY(0,16)-(63,95),2 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;9a04
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9a0a   2740
	defb 042h,024h,0efh,04dh,045h,024h,028h,059h,029h,03ah	;9a0e   B$=ME$(Y):
	defb 08dh,020h,00eh,0eah,00bh	;9a18   GOSUB 3050
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;9a1e   2750
	defb 08dh,020h,00eh,020h,003h,03ah	;9a22   GOSUB 800:
	defb 089h,020h,00eh,032h,00ah	;9a28   GOTO 2610
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;9a2e   2760
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,031h	;9a32   '♦♦ キャク1
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;9a3d   2770
	defb 0d6h,028h,00fh,040h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9a41   COPY(64,128)-(127,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9a59
	defb 000h
l2770_fin:
l2775:	defw l2775_fin,2775		;9a60   2775
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9a64   COPY(64,0)-(127,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9a7c
	defb 000h
l2775_fin:
l2780:	defw l2780_fin,2780		;9a82   2780
	defb 089h,020h,00eh,0b4h,00ah	;9a86   GOTO 2740
	defb 000h
l2780_fin:
l2790:	defw l2790_fin,2790		;9a8c   2790
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,032h	;9a90   '♦♦ キャク2
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;9a9b   2800
	defb 0d6h,028h,00fh,080h,02ch,00fh,080h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9a9f   COPY(128,128)-(191,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9ab7
	defb 000h
l2800_fin:
l2805:	defw l2805_fin,2805		;9abe   2805
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9ac2   COPY(128,0)-(191,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9ada
	defb 000h
l2805_fin:
l2810:	defw l2810_fin,2810		;9ae0   2810
	defb 089h,020h,00eh,0b4h,00ah	;9ae4   GOTO 2740
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;9aea   2820
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,033h	;9aee   '♦♦ キャク3
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;9af9   2830
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,080h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9afd   COPY(192,128)-(255,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9b15
	defb 000h
l2830_fin:
l2835:	defw l2835_fin,2835		;9b1c   2835
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9b20   COPY(192,0)-(255,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9b38
	defb 000h
l2835_fin:
l2840:	defw l2840_fin,2840		;9b3e   2840
	defb 089h,020h,00eh,0b4h,00ah	;9b42   GOTO 2740
	defb 000h
l2840_fin:
l2841:	defw l2841_fin,2841		;9b48   2841
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,034h	;9b4c   '♦♦ キャク4
	defb 000h
l2841_fin:
l2842:	defw l2842_fin,2842		;9b57   2842
	defb 0d6h,028h,00fh,040h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;9b5b   COPY(64,16)-(127,95),2 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9b73
	defb 000h
l2842_fin:
l2844:	defw l2844_fin,2844		;9b7a   2844
	defb 089h,020h,00eh,0b4h,00ah	;9b7e   GOTO 2740
	defb 000h
l2844_fin:

; Al menu
l2850:	defw l2850_fin,2850		;9b84   2850
	defb 03ah,08fh,0e6h	;9b88   '
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;9b8c   2860
	defb 08dh,020h,00eh,012h,002h,03ah	;9b90   GOSUB 530:
	defb 089h,020h,00eh,090h,001h	;9b96   GOTO 400
	defb 000h
l2860_fin:

; No se llega nunca
l2900:	defw l2900_fin,2900		;9b9c   2900   (no se llega nunca)
	defb 089h,020h,00eh,054h,00bh	;9ba0   GOTO 2900
	defb 000h
l2900_fin:

; Con menos de cinco peleas ganadas, aun no esta
l2910:	defw l2910_fin,2910		;9ba6   2910
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d0h,0d8h,0ddh,0b9h,0ddh,0b7h,0adh,0b3h,0bch,0deh,0aeh,020h,032h	;9baa   '●●●●  ミリンケンキュウシ゛ョ 2
	defb 000h
l2910_fin:
l2920:	defw l2920_fin,2920		;9bc1   2920
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,015h,020h,0dah	;9bc5   IF H(29)>4 THEN
	defb 020h,00eh,07ch,00bh	;9bd0    2940
	defb 000h
l2920_fin:
l2925:	defw l2925_fin,2925		;9bd5   2925
	defb 0d6h,028h,00fh,080h,02ch,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;9bd9   COPY(128,16)-(191,95),2 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9bf1
	defb 000h
l2925_fin:
l2926:	defw l2926_fin,2926		;9bf8   2926
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;9bfc   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh	;9c06   GOSUB 3050
	defb 000h
l2926_fin:
l2930:	defw l2930_fin,2930		;9c0c   2930
	defb 08dh,020h,00eh,020h,003h,03ah	;9c10   GOSUB 800:
	defb 089h,020h,00eh,096h,001h	;9c16   GOTO 406
	defb 000h
l2930_fin:

; Le han robado el escudo especial, y lo han dejado malherido. Lo cuenta y muere
l2940:	defw l2940_fin,2940		;9c1c   2940
	defb 0d6h,028h,00fh,090h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h	;9c20   COPY(144,64)-(223,127),1 TO (32,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;9c38
	defb 000h
l2940_fin:
l2945:	defw l2945_fin,2945		;9c3f   2945
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,02ch,011h,029h	;9c43   _SOUT(&HE,0)
	defb 000h
l2945_fin:
l2950:	defw l2950_fin,2950		;9c50   2950
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;9c54   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;9c5e   GOSUB 3050
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;9c64   2960
	defb 051h,0efh,011h,03ah	;9c68   Q=0:
	defb 057h,0efh,013h,03ah	;9c6c   W=2:
	defb 051h,057h,0efh,012h,03ah	;9c70   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;9c75   B$=ME$(3):
	defb 08dh,020h,00eh,0feh,00bh	;9c7f   GOSUB 3070
	defb 000h
l2960_fin:
l2970:	defw l2970_fin,2970		;9c85   2970
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,020h,003h,03ah	;9c89   FOR I=1 TO 800:
	defb 083h	;9c95   NEXT
	defb 000h
l2970_fin:
l2980:	defw l2980_fin,2980		;9c97   2980
	defb 051h,0efh,011h,03ah	;9c9b   Q=0:
	defb 057h,0efh,014h,03ah	;9c9f   W=3:
	defb 051h,057h,0efh,012h,03ah	;9ca3   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;9ca8   B$=ME$(4):
	defb 08dh,020h,00eh,0feh,00bh	;9cb2   GOSUB 3070
	defb 000h
l2980_fin:
l2981:	defw l2981_fin,2981		;9cb8   2981
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;9cbc   COPY(192,64)-(231,95),2 TO (72,80),0
	defb 02ch,00fh,050h,029h,02ch,011h	;9cd4
	defb 000h
l2981_fin:
l2982:	defw l2982_fin,2982		;9cdb   2982
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;9cdf   FOR I=1 TO 500:
	defb 083h	;9ceb   NEXT
	defb 000h
l2982_fin:

; Desde ahora hay que buscar al ladron
l2985:	defw l2985_fin,2985		;9ced   2985
	defb 048h,028h,00fh,01ch,029h,0efh,013h,03ah	;9cf1   H(28)=2:
	defb 08dh,020h,00eh,070h,017h	;9cf9   GOSUB 6000
	defb 000h
l2985_fin:
l2990:	defw l2990_fin,2990		;9cff   2990
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h,03ah	;9d03   _SOUT(&HA,0):
	defb 089h,020h,00eh,072h,00bh	;9d10   GOTO 2930
	defb 000h
l2990_fin:

; Lee las frases de la tienda
l3000:	defw l3000_fin,3000		;9d16   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;9d1a   '●●●●  メッセーシ゛ リート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9d2f   3010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;9d33   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;9d3d   ME$(I)="":
	defb 083h	;9d47   NEXT
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9d49   3020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;9d4d   FOR I=1 TO A
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;9d57   3030
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;9d5b   READ ME$(I):
	defb 083h,020h,049h	;9d64   NEXT I
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9d68   3040
	defb 08eh	;9d6c   RETURN
	defb 000h
l3040_fin:

; Dice una frase, desde arriba
l3050:	defw l3050_fin,3050		;9d6e   3050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;9d72   '●●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9d88   3060
	defb 051h,0efh,011h,03ah	;9d8c   Q=0:
	defb 057h,0efh,011h,03ah	;9d90   W=0:
	defb 051h,057h,0efh,012h	;9d94   QW=1
	defb 000h
l3060_fin:

; Letra a letra: R es linea nueva, E el final, y con el punto grueso se para un momento. Si no cabe, sube el texto
l3070:	defw l3070_fin,3070		;9d99   3070
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;9d9d   A$=MID$(B$,QW,1)
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9dac   3080
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;9db0   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;9dba    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;9dbf   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;9dc5   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;9dcc    W=3:
	defb 089h,020h,00eh,030h,00ch,020h	;9dd1   GOTO 3120 
	defb 03ah,0a1h,020h,00eh,026h,00ch	;9dd7   ELSE 3110
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9dde   3090
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;9de2   IF A$="E" THEN
	defb 020h,08eh	;9dec    RETURN
	defb 000h
l3090_fin:
l3095:	defw l3095_fin,3095		;9def   3095
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;9df3   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9dfd    FOR I=1 TO 100:
	defb 083h	;9e09   NEXT
	defb 000h
l3095_fin:
l3100:	defw l3100_fin,3100		;9e0b   3100
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;9e0f   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;9e22   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;9e29   Q=Q+1
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9e2f   3110
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;9e33   QW=QW+1:
	defb 089h,020h,00eh,0feh,00bh	;9e3b   GOTO 3070
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9e41   3120
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;9e45   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;9e5d
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9e64   3130
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9e68   LINE(16,184)-(239,192),0,BF
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9e7e   3140
	defb 089h,020h,00eh,026h,00ch	;9e82   GOTO 3110
	defb 000h
l3140_fin:

; Los botones: 1 el de aceptar, 2 el de volver
l5000:	defw l5000_fin,5000		;9e88   5000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9e8c   '●●●● STRIG(T1),(T2)
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;9ea3   5010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;9ea7   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;9eb9    T3=1:
	defb 089h,020h,00eh,0b0h,013h	;9ebf   GOTO 5040
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;9ec5   5020
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;9ec9   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9ede    T3=2:
	defb 089h,020h,00eh,0b0h,013h	;9ee4   GOTO 5040
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;9eea   5030
	defb 054h,033h,0efh,011h,03ah	;9eee   T3=0:
	defb 08eh	;9ef3   RETURN
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;9ef5   5040
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9ef9   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,013h	;9f02    5040
	defb 000h
l5040_fin:
l5050:	defw l5050_fin,5050		;9f07   5050
	defb 08eh	;9f0b   RETURN
	defb 000h
l5050_fin:

; Los cursores en un menu
l5060:	defw l5060_fin,5060		;9f0d   5060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9f11   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9f29
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;9f2f   5070
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;9f33   ST=STICK(0) OR STICK(1)
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;9f44   5080
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9f48   IF ST<>0 THEN
	defb 020h,00eh,0ech,013h	;9f51    5100
	defb 000h
l5080_fin:
l5090:	defw l5090_fin,5090		;9f56   5090
	defb 08eh	;9f5a   RETURN
	defb 000h
l5090_fin:
l5100:	defw l5100_fin,5100		;9f5c   5100
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9f60   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9f6e    Y=Y-1:
	defb 089h,020h,00eh,00ah,014h	;9f75   GOTO 5130
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;9f7b   5110
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;9f7f   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9f8e    Y=Y+1:
	defb 089h,020h,00eh,00ah,014h	;9f95   GOTO 5130
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;9f9b   5120
	defb 08eh	;9f9f   RETURN
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;9fa1   5130
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9fa5   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;9fbc   5140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;9fc0   FOR I=1 TO 10:
	defb 083h,03ah	;9fcb   NEXT:
	defb 08eh	;9fcd   RETURN
	defb 000h
l5140_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5500:	defw l5500_fin,5500		;9fcf   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9fd3   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;9fe9   5505
	defb 058h,059h,0efh,00ch,076h,0d3h	;9fed   XY=&HD376
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;9ff4   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;9ff8   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;a010
	defb 000h
l5510_fin:
l5515:	defw l5515_fin,5515		;a012   5515
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a016   PRINT#2,NA$
	defb 000h
l5515_fin:
l5520:	defw l5520_fin,5520		;a01e   5520
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a022   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a03a
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;a053   5530
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a057   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;a06f
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;a085   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;a089   PRINT#2,H(17);H(18);H(19)
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a09f   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;a0a3   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;a0bb
	defb 00fh,01bh,029h	;a0d3
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a0d7   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;a0db   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;2;XY
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,013h,03bh	;a0f3
	defb 058h,059h	;a10b
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;a10e   5570
	defb 0b4h,020h,023h,013h	;a112   CLOSE #2
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;a117   5580
	defb 08eh	;a11b   RETURN
	defb 000h
l5580_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a11d   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a121   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a137   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a13b   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5615:	defw l5615_fin,5615		;a154   5615
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a158   INPUT#2,NA$
	defb 000h
l5615_fin:
l5620:	defw l5620_fin,5620		;a160   5620
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a164   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a17c
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a195   5630
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a199   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;a1b1
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a1c7   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h	;a1cb   INPUT#2,H(17),H(18),H(19)
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a1e1   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h	;a1e5   INPUT#2,H(20),H(21),H(22),H(23),H(24),H(25),H(26),H(27)
	defb 00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h	;a1fd
	defb 00fh,01bh,029h	;a215
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a219   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h	;a21d   INPUT#2,H(28),H(29),H(30),H(31),H(32),H(33),T1,T2,M4
	defb 00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h,00fh,021h,029h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;a235
	defb 000h
l5660_fin:
l5670:	defw l5670_fin,5670		;a24e   5670
	defb 0b4h,020h,023h,013h	;a252   CLOSE #2
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;a257   5680
	defb 08eh	;a25b   RETURN
	defb 000h
l5680_fin:

; La partida, al disco de verdad
l5700:	defw l5700_fin,5700		;a25d   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a261   '●●●● DISK SAVE
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;a273   5705
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;a277   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;a28f
	defb 000h
l5705_fin:
l5706:	defw l5706_fin,5706		;a299   5706
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a29d   ON ERROR GOTO 5800
	defb 000h
l5706_fin:
l5710:	defw l5710_fin,5710		;a2a7   5710
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;a2ab   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;a2ba   5715
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a2be   PRINT#2,NA$
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;a2c6   5720
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a2ca   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a2e2
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;a2fb   5730
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a2ff   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;a317
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;a32d   5740
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h	;a331   PRINT#2,H(17);H(18);H(19)
	defb 000h
l5740_fin:
l5750:	defw l5750_fin,5750		;a347   5750
	defb 091h,023h,013h,02ch,048h,028h,00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h	;a34b   PRINT#2,H(20);H(21);H(22);H(23);H(24);H(25);H(26);H(27)
	defb 00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h	;a363
	defb 00fh,01bh,029h	;a37b
	defb 000h
l5750_fin:
l5760:	defw l5760_fin,5760		;a37f   5760
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h	;a383   PRINT#2,H(28);H(29);H(30);H(31);H(32);H(33);T1;T2;2
	defb 00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h,00fh,021h,029h,03bh,054h,031h,03bh,054h,032h,03bh,013h	;a39b
	defb 000h
l5760_fin:
l5770:	defw l5770_fin,5770		;a3b3   5770
	defb 0b4h,020h,023h,013h	;a3b7   CLOSE #2
	defb 000h
l5770_fin:
l5780:	defw l5780_fin,5780		;a3bc   5780
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a3c0   ON ERROR GOTO 0:
	defb 08eh	;a3ca   RETURN
	defb 000h
l5780_fin:

; Fallo del disco: dice el numero y pregunta si se repite
l5800:	defw l5800_fin,5800		;a3cc   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,031h	;a3d0   '●●●● ERROR 1
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;a3e0   5810
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;a3e4   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;a3fc
	defb 000h
l5810_fin:
;     Error de disco! / Numero de error
l5820:	defw l5820_fin,5820		;a40c   5820
	defb 051h,0efh,011h,03ah	;a410   Q=0:
	defb 057h,0efh,012h,03ah	;a414   W=1:
	defb 051h,057h,0efh,012h,03ah	;a418   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;a41d   GOSUB 3070
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;a423   5830
	defb 0a7h,020h,00eh,0d0h,016h	;a427   RESUME 5840
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;a42d   5840
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;a431   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l5840_fin:
;     Lo intentamos otra vez?
l5850:	defw l5850_fin,5850		;a448   5850
	defb 051h,0efh,011h,03ah	;a44c   Q=0:
	defb 057h,0efh,014h,03ah	;a450   W=3:
	defb 051h,057h,0efh,012h,03ah	;a454   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;a459   GOSUB 3070
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;a45f   5860
	defb 08dh,020h,00eh,044h,002h,03ah	;a463   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;a469   GOSUB 530
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;a46f   5870
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a473   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,002h,017h	;a481    5890
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;a486   5880
	defb 089h,020h,00eh,0a8h,007h	;a48a   GOTO 1960
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a490   5890
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a494   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0b7h,007h	;a49e   GOTO 1975
	defb 000h
l5890_fin:

; Fallo del disco al salir: espera a que se meta el disco
l5900:	defw l5900_fin,5900		;a4a4   5900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;a4a8   '●●●● ERROR 2
	defb 000h
l5900_fin:
l5910:	defw l5910_fin,5910		;a4b8   5910
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;a4bc   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;a4d4
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;a4ec
	defb 000h
l5910_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l5920:	defw l5920_fin,5920		;a4f6   5920
	defb 08dh,020h,00eh,0eah,00bh	;a4fa   GOSUB 3050
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;a500   5930
	defb 0a7h,020h,00eh,034h,017h	;a504   RESUME 5940
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;a50a   5940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a50e   FOR I=1 TO 100:
	defb 083h	;a519   NEXT
	defb 000h
l5940_fin:
l5950:	defw l5950_fin,5950		;a51b   5950
	defb 041h,024h,0efh,0ech	;a51f   A$=INKEY$
	defb 000h
l5950_fin:
l5960:	defw l5960_fin,5960		;a524   5960
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a528   IF A$=CHR$(13) THEN
	defb 020h,00eh,052h,017h,020h	;a535    5970 
	defb 03ah,0a1h,020h,00eh,03eh,017h	;a53a   ELSE 5950
	defb 000h
l5960_fin:
l5970:	defw l5970_fin,5970		;a541   5970
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a545   IF INKEY$<>"" THEN
	defb 020h,00eh,052h,017h	;a54e    5970
	defb 000h
l5970_fin:
l5980:	defw l5980_fin,5980		;a553   5980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a557   LINE(16,161)-(239,192),0,BF
	defb 000h
l5980_fin:
l5990:	defw l5990_fin,5990		;a56d   5990
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a571   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0a1h,009h	;a57b   GOTO 2465
	defb 000h
l5990_fin:

; Baja la musica poco a poco y la calla
l6000:	defw l6000_fin,6000		;a581   6000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;a585   '●●●● SOUND OFF
	defb 000h
l6000_fin:
l6010:	defw l6010_fin,6010		;a597   6010
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;a59b   _MGSND(4,128,32)
	defb 000h
l6010_fin:
l6020:	defw l6020_fin,6020		;a5ab   6020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;a5af   FOR I=1 TO 600:
	defb 083h	;a5bb   NEXT
	defb 000h
l6020_fin:
l6030:	defw l6030_fin,6030		;a5bd   6030
	defb 05fh,043h,04ch,052h,053h,044h	;a5c1   _CLRSD
	defb 000h
l6030_fin:
l6040:	defw l6040_fin,6040		;a5c8   6040
	defb 08eh	;a5cc   RETURN
	defb 000h
l6040_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a5ce   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;a5d2   '●●●● NOMAL PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a5eb   8010
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;a5ef   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;a607
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;a61f
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a628   8020
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a62c   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a644
	defb 030h	;a65c
	defb 000h
l8020_fin:

; El dibujo del cursor
l8050:	defw l8050_fin,8050		;a65e   8050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a662   '●●●● SPRITE DATA
	defb 000h
l8050_fin:
l8060:	defw l8060_fin,8060		;a676   8060
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a67a   DATA 0,10,18,1C,1E,1C,18,10,0,0,0,0,0,0,0,0
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a692
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a6a3   8070
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch	;a6a7   DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;a6bf
	defb 000h
l8070_fin:

; Frases de la tienda de piezas
l8150:	defw l8150_fin,8150		;a6c9   8150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;a6cd   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l8150_fin:
l8160:	defw l8160_fin,8160		;a6e1   8160
	defb 03ah,08fh,0e6h,083h,083h,020h,0cah,0dfh,0b0h,0c2h,0bch,0aeh,0afh,0cch,0dfh	;a6e5   '♦♦ ハ゜ーツショッフ゜
	defb 000h
l8160_fin:
l8170:	defw l8170_fin,8170		;a6f5   8170
	defb 084h,020h,022h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09eh,021h,052h,0e4h,0deh,0fah,096h,0deh,020h,092h,0f8h,0efh,09dh,096h	;a6f9   DATA "いらっしゃいませ!Rと゛れか゛ いりますか?E"
	defb 03fh,045h,022h	;a711
	defb 000h
l8170_fin:
;     Bienvenido! / Que necesita?
l8180:	defw l8180_fin,8180		;a715   8180
	defb 084h,020h,022h,095h,097h,08ch,098h,09bh,0fdh,0a4h,047h,04fh,04ch,044h,096h,0deh,020h,0e0h,0f8h,0efh,09eh,0fdh,0f6h,021h	;a719   DATA "おきゃくさん、GOLDか゛ たりませんよ!E"
	defb 045h,022h	;a731
	defb 000h
l8180_fin:
;     No le llega el GOLD!
l8190:	defw l8190_fin,8190		;a734   8190
	defb 084h,020h,022h,0eeh,096h,0e6h,020h,092h,0f8h,0efh,09dh,096h,03fh,045h,022h,02ch,022h,0efh,0e0h,0e9h,095h,09ah,09ch,086h	;a738   DATA "ほかに いりますか?E","またのおこしを おまちしております。E"
	defb 020h,095h,0efh,0e1h,09ch,0e3h,095h,0f8h,0efh,09dh,0a1h,045h,022h	;a750
	defb 000h
l8190_fin:
;     Algo mas?
;     Esperamos volver a verle.
l8200:	defw l8200_fin,8200		;a75e   8200
	defb 084h,020h,022h,0efh,092h,0e4h,0deh,020h,091h,0f8h,096h,0deh,0e4h,093h,09ah,0deh,09bh,0deh,092h,0efh,09dh,0a1h,045h,022h	;a762   DATA "まいと゛ ありか゛とうこ゛さ゛います。E"
	defb 000h
l8200_fin:
;     Muchas gracias.

; Frases del taller
l8250:	defw l8250_fin,8250		;a77b   8250
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;a77f   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;a790   8260
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,096h,0deh,020h,095h,0fch,0f8h,0efh,09ch,0e0h,0a1h,052h,091h,0f8h,096h,0deh,0e4h,093h	;a794   DATA "しゅうりか゛ おわりました。Rありか゛とう こ゛さ゛いました。E"
	defb 020h,09ah,0deh,09bh,0deh,092h,0efh,09ch,0e0h,0a1h,045h,022h	;a7ac
	defb 000h
l8260_fin:
;     La reparacion esta terminada. / Muchas gracias.
l8270:	defw l8270_fin,8270		;a7b9   8270
	defb 084h,020h,022h,047h,04fh,04ch,044h,096h,0deh,020h,0e0h,0f8h,0e5h,092h,0e3h,0deh,09dh,0f6h,021h,045h,022h	;a7bd   DATA "GOLDか゛ たりないて゛すよ!E"
	defb 000h
l8270_fin:
;     No le llega el GOLD!
l8280:	defw l8280_fin,8280		;a7d3   8280
	defb 084h,020h,022h,091h,0e5h,0e0h,0e9h,020h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,0eah,020h,09ch,08dh,093h,0f8h,09dh,0f9h	;a7d7   DATA "あなたの モヒ゛ルシャーツは しゅうりするRひつようか゛ ありません。E"
	defb 052h,0ebh,0e2h,0f6h,093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,0a1h,045h,022h	;a7ef
	defb 000h
l8280_fin:
;     A tu Mobile Shirts no le / hace falta reparacion.

; Frases de la policia
l8300:	defw l8300_fin,8300		;a800   8300
	defb 03ah,08fh,0e6h,083h,083h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;a804   '♦♦ スヘ゜ースホ゜リス
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;a814   8310
	defb 084h,020h,022h,097h,0f0h,0eah,020h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,0e5h,092h,0f6h,0a1h,052h,09ch,08fh,096h,0f8h,020h	;a818   DATA "きみは ホ゜イントか゛ないよ。Rしっかり かせいて゛きなさい。E"
	defb 096h,09eh,092h,0e3h,0deh,097h,0e5h,09bh,092h,0a1h,045h,022h	;a830
	defb 000h
l8310_fin:
;     No tienes puntos. / Ponte a ganarlos de verdad.
l8320:	defw l8320_fin,8320		;a83d   8320
	defb 084h,020h,022h,09ah,0deh,098h,0fbh,093h,09bh,0fdh,0a1h,045h,022h	;a841   DATA "こ゛くろうさん。E"
	defb 000h
l8320_fin:
;     Buen trabajo.
l8330:	defw l8330_fin,8330		;a84f   8330
	defb 084h,020h,022h,097h,0f0h,0eah,020h,09bh,092h,09ah,093h,0d7h,0ddh,0b8h,0e6h,0e0h,08fh,09ch,0e3h,092h,0f9h,0a1h,052h,09ah	;a853   DATA "きみは さいこうランクにたっしている。Rこれからも か゛んは゛りたまえ。E"
	defb 0fah,096h,0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;a86b
	defb 000h
l8330_fin:
;     Ya tienes el rango mas alto. / Sigue asi.
l8340:	defw l8340_fin,8340		;a87d   8340
	defb 084h,020h,022h,097h,0f0h,0e9h,020h,0d7h,0ddh,0b8h,096h,0deh,020h,091h,096h,0deh,08fh,0e0h,0f6h,0a1h,052h,09ah,0fah,096h	;a881   DATA "きみの ランクか゛ あか゛ったよ。Rこれからも か゛んは゛りたまえ。E"
	defb 0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;a899
	defb 000h
l8340_fin:
;     Has subido de rango. / Sigue asi.

; Lo que se vende. El Light Shield esta mal escrito: ライトシルート
l9000:	defw l9000_fin,9000		;a8a9   9000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,041h,04dh,045h	;a8ad   '●●●● PARTS NAME
	defb 000h
l9000_fin:
l9010:	defw l9010_fin,9010		;a8c0   9010
	defb 084h,020h,0dah,0b0h,0bbh,0deh,0b0h,0d7h,0b2h,0cch,0d9h,02ch,0d0h,0bbh,0b2h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0dah,0b0h,0bbh	;a8c4   DATA レーサ゛ーライフル,ミサイルキャノン,レーサ゛ーキャノン,レーサ゛ーソート゛
	defb 0deh,0b0h,0b7h,0ach,0c9h,0ddh,02ch,0dah,0b0h,0bbh,0deh,0b0h,0bfh,0b0h,0c4h,0deh	;a8dc
	defb 000h
l9010_fin:
;     Laser Rifle
;     Missile Cannon
;     Laser Cannon
;     Laser Sword
l9020:	defw l9020_fin,9020		;a8ed   9020
	defb 084h,020h,0cch,0deh,0dah,0b0h,0b8h,0bfh,0b0h,0c4h,0deh,02ch,0d2h,0c0h,0d9h,0beh,0b2h,0cah,0deh,0b0h,02ch,0bch,0afh,0b8h	;a8f1   DATA フ゛レークソート゛,メタルセイハ゛ー,シックアーマー
	defb 0b1h,0b0h,0cfh,0b0h	;a909
	defb 000h
l9020_fin:
;     Break Sword
;     Metal Saber
;     Thick Armor
l9030:	defw l9030_fin,9030		;a90e   9030
	defb 084h,020h,0cch,0a7h,0b2h,0ddh,0b1h,0b0h,0cfh,0b0h,02ch,0cah,0b2h,0cah,0dfh,0b0h,0b1h,0b0h,0cfh,0b0h,02ch,0d7h,0b2h,0c4h	;a912   DATA ファインアーマー,ハイハ゜ーアーマー,ライトシルート゛,スクウェアシールト゛
	defb 0bch,0d9h,0b0h,0c4h,0deh,02ch,0bdh,0b8h,0b3h,0aah,0b1h,0bch,0b0h,0d9h,0c4h,0deh	;a92a
	defb 000h
l9030_fin:
;     Fine Armor
;     Hyper Armor
;     Light Shield (mal escrito: "Light Shirudo")
;     Square Shield
l9040:	defw l9040_fin,9040		;a93b   9040
	defb 084h,020h,0d7h,0b0h,0bch,0deh,0bch,0b0h,0d9h,0c4h,0deh,02ch,0cbh,0deh,0afh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0c5h	;a93f   DATA ラーシ゛シールト゛,ヒ゛ック゛エンシ゛ン,ナオルセ゛
	defb 0b5h,0d9h,0beh,0deh	;a957
	defb 000h
l9040_fin:
;     Large Shield
;     Big Engine
;     Naoruze ("Te arreglo!")

; Los precios
l9060:	defw l9060_fin,9060		;a95c   9060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,047h,04fh,04ch,044h,053h	;a960   '●●●● PARTS GOLDS
	defb 000h
l9060_fin:
l9070:	defw l9070_fin,9070		;a974   9070
	defb 084h,020h,035h,030h,030h,02ch,031h,030h,030h,030h,02ch,033h,030h,030h,030h,02ch,033h,030h,030h,02ch,032h,030h,030h,030h	;a978   DATA 500,1000,3000,300,2000,4000,300
	defb 02ch,034h,030h,030h,030h,02ch,033h,030h,030h	;a990
	defb 000h
l9070_fin:
l9080:	defw l9080_fin,9080		;a99a   9080
	defb 084h,020h,031h,036h,030h,030h,02ch,038h,030h,030h,030h,02ch,034h,030h,030h,02ch,031h,038h,030h,030h,02ch,033h,030h,030h	;a99e   DATA 1600,8000,400,1800,3000,2400,150
	defb 030h,02ch,032h,034h,030h,030h,02ch,031h,035h,030h	;a9b6
	defb 000h
l9080_fin:

; De que clase es cada cosa
l9090:	defw l9090_fin,9090		;a9c1   9090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,055h,04dh,042h,045h,052h,020h,020h,020h,031h	;a9c5   '●●●● PARTS NUMBER   1:GUN 2:SHORD 3:ARM 4:SHILD 5:EN 6:OPT
	defb 03ah,047h,055h,04eh,020h,032h,03ah,053h,048h,04fh,052h,044h,020h,033h,03ah,041h,052h,04dh,020h,034h,03ah,053h,048h,049h	;a9dd
	defb 04ch,044h,020h,035h,03ah,045h,04eh,020h,036h,03ah,04fh,050h,054h	;a9f5
	defb 000h
l9090_fin:
l9100:	defw l9100_fin,9100		;aa03   9100
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,032h,02ch,032h,02ch,032h,02ch,033h	;aa07   DATA 1,1,1,2,2,2,3
	defb 000h
l9100_fin:
l9110:	defw l9110_fin,9110		;aa17   9110
	defb 084h,020h,033h,02ch,033h,02ch,034h,02ch,034h,02ch,034h,02ch,035h,02ch,036h	;aa1b   DATA 3,3,4,4,4,5,6
	defb 000h
l9110_fin:

; Fuerza, multiplicador y numero de cada cosa
l9120:	defw l9120_fin,9120		;aa2b   9120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,050h,04fh,057h,045h,052h	;aa2f   '●●●● PARTS POWER
	defb 000h
l9120_fin:
l9130:	defw l9130_fin,9130		;aa43   9130
	defb 084h,020h,034h,032h,030h,02ch,030h,02ch,034h,02ch,020h,035h,032h,030h,02ch,030h,02ch,036h,02ch,020h,036h,030h,030h,02ch	;aa47   DATA 420,0,4, 520,0,6, 600,50,7, 380,0,3, 500,0,7, 700,80,8, 50,0,2
	defb 035h,030h,02ch,037h,02ch,020h,033h,038h,030h,02ch,030h,02ch,033h,02ch,020h,035h,030h,030h,02ch,030h,02ch,037h,02ch,020h	;aa5f
	defb 037h,030h,030h,02ch,038h,030h,02ch,038h,02ch,020h,035h,030h,02ch,030h,02ch,032h	;aa77
	defb 000h
l9130_fin:
l9140:	defw l9140_fin,9140		;aa88   9140
	defb 084h,020h,031h,030h,030h,02ch,030h,02ch,033h,02ch,020h,033h,032h,030h,02ch,030h,02ch,035h,02ch,020h,034h,030h,02ch,030h	;aa8c   DATA 100,0,3, 320,0,5, 40,0,2, 80,0,3, 150,0,3, 3,0,3, 5,0,0
	defb 02ch,032h,02ch,020h,038h,030h,02ch,030h,02ch,033h,02ch,020h,031h,035h,030h,02ch,030h,02ch,033h,02ch,020h,033h,02ch,030h	;aaa4
	defb 02ch,033h,02ch,020h,035h,02ch,030h,02ch,030h	;aabc
	defb 000h
l9140_fin:

; Los rangos
l9200:	defw l9200_fin,9200		;aac6   9200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,04bh	;aaca   '●●●● RANK
	defb 000h
l9200_fin:
l9210:	defw l9210_fin,9210		;aad7   9210
	defb 084h,020h,022h,0c9h,0b0h,0cfh,0d9h,020h,020h,022h,02ch,022h,0d0h,0c4h,0deh,0d9h,020h,020h,022h,02ch,022h,0b1h,0afh,0cah	;aadb   DATA "ノーマル  ","ミト゛ル  ","アッハ゜ー ","エクセレント"
	defb 0dfh,0b0h,020h,022h,02ch,022h,0b4h,0b8h,0beh,0dah,0ddh,0c4h,022h	;aaf3
	defb 000h
l9210_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Lo que cuentan en el bar
l9350:	defw l9350_fin,9350		;ab01   9350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;ab05   '●●●● サカハ゛
	defb 000h
l9350_fin:
l9360:	defw l9360_fin,9360		;ab12   9360
	defb 084h,020h,022h,093h,0e1h,08dh,093h,0e9h,0cdh,0bfh,0e6h,0eah,020h,0e1h,096h,09dh,0deh,096h,0e5h,092h,0eeh,093h,096h,0deh	;ab16   DATA "うちゅうのヘソには ちかす゛かないほうか゛いい。E"
	defb 092h,092h,0a1h,045h,022h	;ab2e
	defb 000h
l9360_fin:
;     Mas vale no acercarse al Ombligo del Espacio.
l9670:	defw l9670_fin,9670		;ab34   9670
	defb 084h,020h,022h,0bch,0bdh,0deh,0b6h,0c6h,09eh,092h,0e9h,0e4h,0deh,09ah,096h,0e6h,020h,0c0h,0deh,0b0h,0b8h,0d7h,0b2h,0c4h	;ab38   DATA "シス゛カニせいのと゛こかに タ゛ークライトっていうRライトか゛ あるんた゛と!E"
	defb 08fh,0e3h,092h,093h,052h,0d7h,0b2h,0c4h,096h,0deh,020h,091h,0f9h,0fdh,0e0h,0deh,0e4h,021h,045h,022h	;ab50
	defb 000h
l9670_fin:
;     Dicen que en algun sitio de Shizukani hay / una luz que se llama Dark Light!
l9680:	defw l9680_fin,9680		;ab65   9680
	defb 084h,020h,022h,09ah,0e9h,0efh,094h,020h,093h,0e1h,08dh,093h,0e9h,0cdh,0bfh,0e9h,0e1h,096h,098h,0e3h,0deh,0a4h,020h,0f0h	;ab69   DATA "このまえ うちゅうのヘソのちかくて゛、 みたこともないRメカをみたせ゛!E"
	defb 0e0h,09ah,0e4h,0f3h,0e5h,092h,052h,0d2h,0b6h,086h,0f0h,0e0h,09eh,0deh,021h,045h,022h	;ab81
	defb 000h
l9680_fin:
;     El otro dia, cerca del Ombligo del Espacio, vi / un robot que no habia visto nunca!
l9690:	defw l9690_fin,9690		;ab93   9690
	defb 084h,020h,022h,09ah,0e9h,0eeh,09ch,0e9h,0e1h,096h,098h,0e3h,0deh,020h,09eh,0fdh,096h,0fdh,0e4h,020h,09ch,08eh,093h,0e4h	;ab97   DATA "このほしのちかくて゛ せんかんと しょうとつしそうにRなったんた゛けと゛、そのせんかんのなかに あんたみたいなRいきものを たくさんみたせ゛。E
	defb 0e2h,09ch,09fh,093h,0e6h,052h,0e5h,08fh,0e0h,0fdh,0e0h,0deh,099h,0e4h,0deh,0a4h,09fh,0e9h,09eh,0fdh,096h,0fdh,0e9h,0e5h	;abaf
	defb 096h,0e6h,020h,091h,0fdh,0e0h,0f0h,0e0h,092h,0e5h,052h,092h,097h,0f3h,0e9h,086h,020h,0e0h,098h,09bh,0fdh,0f0h,0e0h,09eh	;abc7
	defb 0deh,0a1h,045h	;abdf
	defb 000h
l9690_fin:
;     Cerca de este planeta casi choco con una nave / de guerra, y dentro vi un monton de / seres como tu.
l9700:	defw l9700_fin,9700		;abe3   9700
	defb 084h,020h,022h,0d0h,0d8h,0ddh,0eah,096h,09eh,0eah,020h,0e4h,0deh,09ah,0e6h,092h,08fh,0e0h,0fdh,096h,0e9h,093h,0a1h,020h	;abe7   DATA "ミリンはかせは と゛こにいったんかのう。 あいつしかRササニシキをあつかえるやつは いねえのによう。E"
	defb 091h,092h,0e2h,09ch,096h,052h,0bbh,0bbh,0c6h,0bch,0b7h,086h,091h,0e2h,096h,094h,0f9h,0f4h,0e2h,0eah,020h,092h,0e8h,094h	;abff
	defb 0e9h,0e6h,0f6h,093h,0a1h,045h,022h	;ac17
	defb 000h
l9700_fin:
;     Donde se habra metido el profesor Mirin? Nadie / mas que el sabe trabajar el Sasanishiki.

; Lo que dice el profesor Mirin
l9750:	defw l9750_fin,9750		;ac1f   9750
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d0h,0d8h,0ddh	;ac23   '●●●●  ミリン
	defb 000h
l9750_fin:
l9760:	defw l9760_fin,9760		;ac30   9760
	defb 084h,020h,022h,092h,0efh,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h,0deh,086h,020h,0e2h,098h,08fh,0e3h,092h,0f9h	;ac34   DATA "いまスヘ゜シャルシールト゛を つくっているところた゛か゛Rしょうしょう てまか゛かかるわい。E"
	defb 0e4h,09ah,0fbh,0e0h,0deh,096h,0deh,052h,09ch,08eh,093h,09ch,08eh,093h,020h,0e3h,0efh,096h,0deh,096h,096h,0f9h,0fch,092h	;ac4c
	defb 0a1h,045h,022h	;ac64
	defb 000h
l9760_fin:
;     Estoy haciendo el escudo especial, / pero lleva su trabajo.
l9770:	defw l9770_fin,9770		;ac68   9770
	defb 084h,020h,022h,09dh,0a4h,09dh,0efh,0e5h,092h,0a5h,0a5h,0a5h,0a1h,020h,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h	;ac6c   DATA "す、すまない・・・。 スヘ゜シャルシールト゛をRなにものかに ぬすまれてしまった。E"
	defb 0deh,086h,052h,0e5h,0e6h,0f3h,0e9h,096h,0e6h,020h,0e7h,09dh,0efh,0fah,0e3h,09ch,0efh,08fh,0e0h,0a1h,045h,022h	;ac84
	defb 000h
l9770_fin:
;     P-perdona... Me han robado / el escudo especial.
l9780:	defw l9780_fin,9780		;ac9b   9780
	defb 084h,020h,022h,0e0h,0ech,0deh,0fdh,0a4h,0edh,0deh,0e2h,0e9h,09eh,096h,092h,0e9h,0f4h,0e2h,0e0h,0deh,0e4h,0a5h,0a5h,0a5h	;ac9f   DATA "たふ゛ん、へ゛つのせかいのやつた゛と・・・コ゛フッ!Rは、はやく とりもと゛すんた゛・・・E"
	defb 0bah,0deh,0cch,0afh,021h,052h,0eah,0a4h,0eah,0f4h,098h,020h,0e4h,0f8h,0f3h,0e4h,0deh,09dh,0fdh,0e0h,0deh,0a5h,0a5h,0a5h	;acb7
	defb 045h,022h	;accf
	defb 000h
l9780_fin:
;     Ha sido alguien de otro mundo... Cof! / Re-recuperalo, rapido...
l9790:	defw l9790_fin,9790		;acd2   9790
	defb 084h,020h,022h,052h,0eah,096h,09eh,0eah,020h,09fh,093h,092h,092h,0e9h,09ah,09ch,0e3h,02eh,092h,097h,086h,0ebh,097h,0e4h	;acd6   DATA "Rはかせは そういいのこして.いきをひきとった。E"
	defb 08fh,0e0h,0a1h,045h,022h	;acee
	defb 000h
l9790_fin:
;     Con esas palabras, el profesor murio.
l9800:	defw l9800_fin,9800		;acf4   9800
	defb 084h,020h,022h,0eeh,0fdh,0e4h,093h,0e6h,020h,091h,0f8h,096h,0deh,0e4h,093h,0a1h,020h,0fch,0e0h,09ch,0e9h,0e5h,0eah,020h	;acf8   DATA "ほんとうに ありか゛とう。 わたしのなは ミリン。Rおれいに シールト゛をつくってあけ゛たいか゛、Rさいこうのきんそ゛くて゛ある ササニシキか゛ない。E"
	defb 0d0h,0d8h,0ddh,0a1h,052h,095h,0fah,092h,0e6h,020h,0bch,0b0h,0d9h,0c4h,0deh,086h,0e2h,098h,08fh,0e3h,091h,099h,0deh,0e0h	;ad10
	defb 092h,096h,0deh,0a4h,052h,09bh,092h,09ah,093h,0e9h,097h,0fdh,09fh,0deh,098h,0e3h,0deh,091h,0f9h,020h,0bbh,0bbh,0c6h,0bch	;ad28
	defb 0b7h,096h,0deh,0e5h,092h,0a1h,045h,022h	;ad40
	defb 000h
l9800_fin:
;     Muchas gracias. Me llamo Mirin. / Te haria un escudo para agradecertelo, / pero no tengo Sasanishiki, el mejor metal que hay.
l9810:	defw l9810_fin,9810		;ad49   9810
	defb 084h,020h,022h,0bbh,0bbh,0c6h,0bch,0b7h,0eah,020h,0d0h,0b6h,0ddh,09eh,092h,0e6h,091h,0f9h,0fdh,0e0h,0deh,096h,0deh,0a4h	;ad4d   DATA "ササニシキは ミカンせいにあるんた゛か゛、Rそれをとってきてくれたら、さいきょうのRシールト゛を つくってあけ゛よう。E"
	defb 052h,09fh,0fah,086h,0e4h,08fh,0e3h,097h,0e3h,098h,0fah,0e0h,0f7h,0a4h,09bh,092h,097h,08eh,093h,0e9h,052h,0bch,0b0h,0d9h	;ad65
	defb 0c4h,0deh,086h,020h,0e2h,098h,08fh,0e3h,091h,099h,0deh,0f6h,093h,0a1h,045h,022h	;ad7d
	defb 000h
l9810_fin:
;     El Sasanishiki esta en Mikan. / Si me lo traes, te hare / el escudo mas fuerte de todos.
l9820:	defw l9820_fin,9820		;ad8e   9820
	defb 084h,020h,022h,052h,0fch,0e0h,09ch,0eah,020h,099h,0fdh,097h,08dh,093h,09ch,0deh,08eh,0e6h,092h,0f9h,096h,0f7h,0a4h,052h	;ad92   DATA "Rわたしは けんきゅうし゛ょにいるから、Rいつて゛もきてくれ。E"
	defb 092h,0e2h,0e3h,0deh,0f3h,097h,0e3h,098h,0fah,0a1h,045h,022h	;adaa
	defb 000h
l9820_fin:
;     Estare en el laboratorio: / ven cuando quieras.
l9830:	defw l9830_fin,9830		;adb7   9830
	defb 084h,020h,022h,095h,095h,0a4h,09ah,0fah,0eeh,0e4h,0deh,0e9h,0bbh,0bbh,0c6h,0bch,0b7h,0eah,020h,0f0h,0e0h,09ah,0e4h,096h	;adbb   DATA "おお、これほと゛のササニシキは みたことか゛ない!Rよし、さっそく さき゛ょうにはいろう。E"
	defb 0deh,0e5h,092h,021h,052h,0f6h,09ch,0a4h,09bh,08fh,09fh,098h,020h,09bh,097h,0deh,08eh,093h,0e6h,0eah,092h,0fbh,093h,0a1h	;add3
	defb 045h,022h	;adeb
	defb 000h
l9830_fin:
;     Vaya, no habia visto un Sasanishiki como este! / Me pongo a trabajar ahora mismo.
l9840:	defw l9840_fin,9840		;adee   9840
	defb 084h,020h,022h,0f6h,098h,097h,0e0h,0e9h,0a1h,052h,0bbh,0bbh,0c6h,0bch,0b7h,0eah,020h,0f4h,08fh,0eah,0dfh,0f8h,0f1h,0f8h	;adf2   DATA "よくきたの。Rササニシキは やっは゜りむりなようし゛ゃな。E"
	defb 0e5h,0f6h,093h,09ch,0deh,08ch,0e5h,0a1h,045h,022h	;ae0a
	defb 000h
l9840_fin:
;     Has venido. / Ya veo que lo del Sasanishiki era imposible.

; No hay mas lineas
	defw 00000h		;ae15
