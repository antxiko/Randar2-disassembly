; RANDAR II - MSX2 (COMPILE, 1989) - SIZ-T.BAS: el pueblo y el castillo de Shizukani, 453 lineas
; Es el fichero SIZ-T.BAS. El mismo programa, solo en texto: src/siz_t.bas. Generado por tools/programa.py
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


; El pueblo del planeta Shizukani, con su castillo
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ SIZ-T.BAS ]
	defb 05bh,020h,053h,049h,05ah,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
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

; Los tres dibujos del pueblo: tiendas, castillo y gente
l81:	defw l81_fin,81		;807c   81
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8080   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,053h,049h,05ah,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;8088   BLOAD "T-SIZ1.COM",S
	defb 000h
l81_fin:
l82:	defw l82_fin,82		;8099   82
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;809d   _BIRON(3,0,1,0)
	defb 000h
l82_fin:
l83:	defw l83_fin,83		;80ad   83
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80b1   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,053h,049h,05ah,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;80b9   BLOAD "T-SIZ2.COM",S
	defb 000h
l83_fin:
l84:	defw l84_fin,84		;80ca   84
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80ce   _BIRON(3,0,2,0)
	defb 000h
l84_fin:
l85:	defw l85_fin,85		;80de   85
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e2   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,053h,049h,05ah,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,041h	;80ea   BLOAD "T-SIZ3.COM",S,&H4100
	defb 000h
l85_fin:

; Los dibujos de las tiendas, comprimidos, a las paginas de detras
l86:	defw l86_fin,86		;80ff   86
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,041h,02ch,014h,02ch,011h,029h	;8103   _BIRON(3,&H4100,3,0)
	defb 000h
l86_fin:
l87:	defw l87_fin,87		;8115   87
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8119   SETPAGE,0
	defb 000h
l87_fin:

; Lee la partida del disco de la memoria
l90:	defw l90_fin,90		;8121   90
	defb 08dh,020h,00eh,0e0h,015h	;8125   GOSUB 5600
	defb 000h
l90_fin:

; El codigo que borra la ventana
l100:	defw l100_fin,100		;812b   100
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;812f   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;8136   A=USR(0)
	defb 000h
l100_fin:

; Los colores
l270:	defw l270_fin,270		;813d   270
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8141   '●●●● PALET SET
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;8153   280
	defb 08ch,020h,00eh,040h,01fh	;8157   RESTORE 8000
	defb 000h
l280_fin:
l285:	defw l285_fin,285		;815d   285
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh	;8161   FOR I=1 TO 15
	defb 000h
l285_fin:
l286:	defw l286_fin,286		;816c   286
	defb 087h,020h,041h,02ch,042h,02ch,043h,03ah	;8170   READ A,B,C:
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;8178   COLOR=(I,A,B,C)
	defb 000h
l286_fin:
l287:	defw l287_fin,287		;8184   287
	defb 083h	;8188   NEXT
	defb 000h
l287_fin:

; El sprite del cursor
l290:	defw l290_fin,290		;818a   290
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;818e   '●●●● SPRITE SET
	defb 000h
l290_fin:

; Los dos sprites, leidos como dieciseis numeros en hexadecimal
l300:	defw l300_fin,300		;81a1   300
	defb 08ch,020h,00eh,072h,01fh	;81a5   RESTORE 8050
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;81ab   310
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;81af   FOR J=0 TO 1:
	defb 042h,024h,0efh,022h,022h	;81b9   B$=""
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;81bf   320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;81c3   FOR I=1 TO 8
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;81cd   330
	defb 087h,020h,041h,024h,03ah	;81d1   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;81d6   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;81ec   340
	defb 083h,03ah	;81f0   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;81f2   SPRITE$(J)=B$
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;81fb   350
	defb 083h	;81ff   NEXT
	defb 000h
l350_fin:

; La musica del pueblo
l360:	defw l360_fin,360		;8201   360
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;8205   _SOUT(&HA)
	defb 000h
l360_fin:

; El menu de los sitios. Con el profesor rescatado hay uno mas: el laboratorio
l400:	defw l400_fin,400		;8210   400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;8214   '●●●● COMMAND
	defb 000h
l400_fin:
l405:	defw l405_fin,405		;8224   405
	defb 041h,0efh,0ddh,028h,011h,029h	;8228   A=USR(0)
	defb 000h
l405_fin:
l406:	defw l406_fin,406		;822f   406
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8233   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;824b
	defb 000h
l406_fin:
l410:	defw l410_fin,410		;8251   410
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;8255   COPY(72,16)-(167,87),0 TO (140,108),3
	defb 02ch,00fh,06ch,029h,02ch,014h	;826d
	defb 000h
l410_fin:
l415:	defw l415_fin,415		;8274   415
	defb 0d6h,028h,00fh,088h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;8278   COPY(136,0)-(231,71),3 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8290
	defb 000h
l415_fin:

; La flecha, en la primera opcion
l420:	defw l420_fin,420		;8296   420
	defb 059h,044h,0efh,019h,03ah	;829a   YD=8:
	defb 059h,0efh,012h,03ah	;829f   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;82a3   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l420_fin:

; Se elige con los cursores
l430:	defw l430_fin,430		;82ba   430
	defb 08dh,020h,00eh,0c4h,013h	;82be   GOSUB 5060
	defb 000h
l430_fin:
l435:	defw l435_fin,435		;82c4   435
	defb 08dh,020h,00eh,088h,013h	;82c8   GOSUB 5000
	defb 000h
l435_fin:
l440:	defw l440_fin,440		;82ce   440
	defb 08bh,020h,054h,033h,020h,0dah	;82d2   IF T3 THEN
	defb 020h,00eh,0c2h,001h,020h	;82d8    450 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;82dd   ELSE 430
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;82e4   450
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;82e8   IF T3=2 THEN
	defb 020h,00eh,0aeh,001h	;82f0    430
	defb 000h
l450_fin:

; Salvo en las dos salidas, cierra el menu
l460:	defw l460_fin,460		;82f5   460
	defb 08dh,020h,00eh,012h,002h,03ah	;82f9   GOSUB 530:
	defb 08bh,020h,059h,0eeh,017h,020h,0dah	;82ff   IF Y>6 THEN
	defb 020h,00eh,0d6h,001h	;8306    470
	defb 000h
l460_fin:

; A la tienda que sea
l465:	defw l465_fin,465		;830b   465
	defb 041h,0efh,0ddh,028h,011h,029h	;830f   A=USR(0)
	defb 000h
l465_fin:
l470:	defw l470_fin,470		;8316   470
	defb 095h,020h,059h,020h,089h,020h,00eh,0e8h,003h,02ch,00eh,0dch,005h,02ch,00eh,0a4h,006h,02ch,00eh,028h,00ah,02ch,00eh,06ch	;831a   ON Y GOTO 1000,1500,1700,2600,1900,2100,2400,2500
	defb 007h,02ch,00eh,034h,008h,02ch,00eh,060h,009h,02ch,00eh,0c4h,009h	;8332
	defb 000h
l470_fin:

; No se llega nunca
l500:	defw l500_fin,500		;8340   500
	defb 089h,020h,00eh,0f4h,001h	;8344   GOTO 500
	defb 000h
l500_fin:

; Cierra el menu y limpia el texto
l530:	defw l530_fin,530		;834a   530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;834e   '●●●● COM CLOSE
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8360   540
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8364   PUTSPRITE 0,(0,215)
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8370   550
	defb 0d6h,028h,00fh,08ch,02ch,00fh,06ch,029h,0f2h,028h,00fh,0ebh,02ch,00fh,0b3h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h	;8374   COPY(140,108)-(235,179),3 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;838c
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8393   560
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8397   LINE(16,161)-(239,192),0,BF
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;83ad   570
	defb 08eh	;83b1   RETURN
	defb 000h
l570_fin:

; El recuadro de SI o NO
l580:	defw l580_fin,580		;83b3   580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;83b7   '●●●● COM [Y/N]
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;83c9   590
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;83cd   COPY(72,16)-(167,87),0 TO (140,108),3
	defb 02ch,00fh,06ch,029h,02ch,014h	;83e5
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;83ec   600
	defb 0d6h,028h,00fh,088h,02ch,00fh,048h,029h,0f2h,028h,00fh,0afh,02ch,00fh,05fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,04ch	;83f0   COPY(136,72)-(175,95),3 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8408
	defb 059h,0efh,012h	;840f   Y=1
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8413   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8417   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;842e   620
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8432   ST=STICK(0) OR STICK(1)
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8443   630
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8447   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8455    Y=1:
	defb 089h,020h,00eh,062h,002h	;845a   GOTO 610
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;8460   640
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8464   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8472    Y=2:
	defb 089h,020h,00eh,062h,002h	;8477   GOTO 610
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;847d   650
	defb 08dh,020h,00eh,088h,013h	;8481   GOSUB 5000
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8487   660
	defb 08bh,020h,054h,033h,020h,0dah	;848b   IF T3 THEN
	defb 020h,08eh	;8491    RETURN
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8494   670
	defb 089h,020h,00eh,06ch,002h	;8498   GOTO 620
	defb 000h
l670_fin:

; Espera una tecla o un rato, y otra vez al menu. FALLO: pone STIRG en vez de STRIG, asi que el boton del mando no cuenta
l700:	defw l700_fin,700		;849e   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;84a2   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;84ba
	defb 000h
l700_fin:
l715:	defw l715_fin,715		;84c9   715
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;84cd   FOR I=1 TO 200
	defb 000h
l715_fin:
l720:	defw l720_fin,720		;84d8   720
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;84dc   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0eeh,002h	;84f0    750
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;84f5   730
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;84f9   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0eeh,002h	;850d    750
	defb 000h
l730_fin:
l735:	defw l735_fin,735		;8512   735
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8516   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0eeh,002h	;8527    750
	defb 000h
l735_fin:
l740:	defw l740_fin,740		;852c   740
	defb 083h	;8530   NEXT
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8532   750
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8536   LINE(16,161)-(239,192),0,BF
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;854c   760
	defb 089h,020h,00eh,090h,001h	;8550   GOTO 400
	defb 000h
l760_fin:

; Lo mismo, pero vuelve a quien llamo. Con el mismo STIRG
l800:	defw l800_fin,800		;8556   800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;855a   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;8572
	defb 000h
l800_fin:
l815:	defw l815_fin,815		;857f   815
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;8583   FOR I=1 TO 200
	defb 000h
l815_fin:
l820:	defw l820_fin,820		;858e   820
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;8592   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,052h,003h	;85a6    850
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;85ab   830
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;85af   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,052h,003h	;85c3    850
	defb 000h
l830_fin:
l835:	defw l835_fin,835		;85c8   835
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;85cc   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,052h,003h	;85dd    850
	defb 000h
l835_fin:
l840:	defw l840_fin,840		;85e2   840
	defb 083h	;85e6   NEXT
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;85e8   850
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;85ec   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;8602   A=USR(0)
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8609   860
	defb 08eh	;860d   RETURN
	defb 000h
l860_fin:

; La tienda de piezas: el dependiente y su saludo
l1000:	defw l1000_fin,1000		;860f   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cah,0dfh,0b0h,0c2h,0bch,0aeh,0afh,0cch,0dfh	;8613   '●●●●  ハ゜ーツショッフ゜
	defb 000h
l1000_fin:
l1005:	defw l1005_fin,1005		;8626   1005
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;862a   COPY(80,0)-(143,63),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;8642
	defb 000h
l1005_fin:
l1010:	defw l1010_fin,1010		;8648   1010
	defb 041h,0efh,016h,03ah	;864c   A=5:
	defb 054h,04ah,0efh,011h	;8650   TJ=0
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8655   1020
	defb 08ch,020h,00eh,0e0h,01fh	;8659   RESTORE 8160
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;865f   1030
	defb 08dh,020h,00eh,0b8h,00bh	;8663   GOSUB 3000
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8669   1040
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;866d   B$=ME$(1)
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8677   1050
	defb 08dh,020h,00eh,0eah,00bh	;867b   GOSUB 3050
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8681   1060
	defb 050h,0efh,012h,03ah	;8685   P=1:
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;8689   COPY(72,16)-(207,103),0 TO (0,96),2
	defb 00fh,060h,029h,02ch,013h	;86a1
	defb 000h
l1060_fin:

; La primera pagina de la lista, y la flecha arriba
l1070:	defw l1070_fin,1070		;86a7   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;86ab   COPY(0,0)-(135,71),3 TO (72,16),0
	defb 010h,029h,02ch,011h	;86c3
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;86c8   1080
	defb 059h,044h,0efh,019h,03ah	;86cc   YD=8:
	defb 059h,0efh,012h,03ah	;86d1   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;86d5   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l1080_fin:

; Dos hojas de cosas en venta: la ultima linea pasa la hoja
l1085:	defw l1085_fin,1085		;86ec   1085
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;86f0   FOR I=1 TO 100:
	defb 083h	;86fb   NEXT
	defb 000h
l1085_fin:
l1090:	defw l1090_fin,1090		;86fd   1090
	defb 08dh,020h,00eh,0c4h,013h	;8701   GOSUB 5060
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8707   1100
	defb 08dh,020h,00eh,088h,013h	;870b   GOSUB 5000
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8711   1110
	defb 08bh,020h,054h,033h,020h,0dah	;8715   IF T3 THEN
	defb 020h,00eh,060h,004h,020h	;871b    1120 
	defb 03ah,0a1h,020h,00eh,042h,004h	;8720   ELSE 1090
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8727   1120
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;872b   IF T3=2 THEN
	defb 020h,00eh,07eh,004h	;8733    1150
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;8738   1130
	defb 08bh,020h,059h,0efh,019h,020h,0f6h,020h,050h,0efh,012h,020h,0dah	;873c   IF Y=8 AND P=1 THEN
	defb 020h,00eh,074h,004h,020h	;8749    1140 
	defb 03ah,0a1h,020h,00eh,09ch,004h	;874e   ELSE 1180
	defb 000h
l1130_fin:

; Pasa a la segunda pagina de la lista
l1140:	defw l1140_fin,1140		;8755   1140
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,083h,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;8759   COPY(0,72)-(131,143),3 TO (72,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;8771
	defb 050h,0efh,013h	;8777   P=2
	defb 000h
l1140_fin:
l1145:	defw l1145_fin,1145		;877b   1145
	defb 089h,020h,00eh,038h,004h	;877f   GOTO 1080
	defb 000h
l1145_fin:

; Dos hojas de cosas en venta: la ultima linea pasa la hoja
l1150:	defw l1150_fin,1150		;8785   1150
	defb 095h,020h,050h,020h,089h,020h,00eh,088h,004h,02ch,00eh,092h,004h	;8789   ON P GOTO 1160,1170
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8797   1160
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;879b   PUTSPRITE 0,(0,215)
	defb 000h
l1160_fin:
l1161:	defw l1161_fin,1161		;87a7   1161
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,087h,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;87ab   COPY(0,96)-(135,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;87c3
	defb 000h
l1161_fin:
l1165:	defw l1165_fin,1165		;87c9   1165
	defb 051h,0efh,011h,03ah	;87cd   Q=0:
	defb 057h,0efh,013h,03ah	;87d1   W=2:
	defb 051h,057h,0efh,012h,03ah	;87d5   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;87da   B$=ME$(4):
	defb 08dh,020h,00eh,0feh,00bh	;87e4   GOSUB 3070
	defb 000h
l1165_fin:
l1166:	defw l1166_fin,1166		;87ea   1166
	defb 089h,020h,00eh,0bch,002h	;87ee   GOTO 700
	defb 000h
l1166_fin:

; Vuelve a la primera pagina
l1170:	defw l1170_fin,1170		;87f4   1170
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;87f8   COPY(0,0)-(135,71),3 TO (72,16),0:
	defb 010h,029h,02ch,011h,03ah	;8810
	defb 050h,0efh,012h	;8815   P=1
	defb 000h
l1170_fin:

; Dos hojas de cosas en venta: la ultima linea pasa la hoja
l1175:	defw l1175_fin,1175		;8819   1175
	defb 089h,020h,00eh,038h,004h	;881d   GOTO 1080
	defb 000h
l1175_fin:
l1180:	defw l1180_fin,1180		;8823   1180
	defb 03ah,08fh,0e6h	;8827   '
	defb 000h
l1180_fin:

; La ultima de la segunda hoja es el Naoruze, que se vende por unidades
l1190:	defw l1190_fin,1190		;882b   1190
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;882f   PUTSPRITE 0,(0,215)
	defb 000h
l1190_fin:
l1191:	defw l1191_fin,1191		;883b   1191
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,087h,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;883f   COPY(0,96)-(135,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8857
	defb 000h
l1191_fin:
l1192:	defw l1192_fin,1192		;885d   1192
	defb 08bh,020h,050h,0efh,013h,020h,0f6h,020h,059h,0efh,019h,020h,0dah	;8861   IF P=2 AND Y=8 THEN
	defb 020h,00eh,0c8h,005h	;886e    1480
	defb 000h
l1192_fin:

; El precio, y si llega el dinero
l1200:	defw l1200_fin,1200		;8873   1200
	defb 08bh,020h,050h,0efh,013h,020h,0dah	;8877   IF P=2 THEN
	defb 020h,08ch,020h,00eh,078h,023h,020h	;887e    RESTORE 9080 
	defb 03ah,0a1h,020h,08ch,020h,00eh,06eh,023h	;8885   ELSE RESTORE 9070
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;888e   1210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,059h,03ah	;8892   FOR I=1 TO Y:
	defb 087h,020h,041h,03ah	;889c   READ A:
	defb 083h	;88a0   NEXT
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;88a2   1220
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,041h,0f2h,012h,020h,0dah	;88a6   IF H(13)>A-1 THEN
	defb 020h,00eh,014h,005h	;88b3    1300
	defb 000h
l1220_fin:

; No llega: algo mas?
l1230:	defw l1230_fin,1230		;88b8   1230
	defb 051h,0efh,011h,03ah	;88bc   Q=0:
	defb 057h,0efh,013h,03ah	;88c0   W=2:
	defb 051h,057h,0efh,012h,03ah	;88c4   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;88c9   B$=ME$(2)
	defb 000h
l1230_fin:
l1235:	defw l1235_fin,1235		;88d3   1235
	defb 08bh,020h,054h,04ah,020h,0dah	;88d7   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,020h	;88dd    GOSUB 3050 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0feh,00bh	;88e4   ELSE GOSUB 3070
	defb 000h
l1235_fin:
l1240:	defw l1240_fin,1240		;88ed   1240
	defb 051h,0efh,011h,03ah	;88f1   Q=0:
	defb 051h,057h,0efh,012h,03ah	;88f5   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;88fa   B$=ME$(3)
	defb 000h
l1240_fin:

; Saca el saludo de golpe o letra a letra
l1245:	defw l1245_fin,1245		;8904   1245
	defb 08bh,020h,054h,04ah,020h,0dah	;8908   IF TJ THEN
	defb 020h,057h,0efh,013h,03ah	;890e    W=2:
	defb 08dh,020h,00eh,0feh,00bh,020h	;8913   GOSUB 3070 
	defb 03ah,0a1h,020h,051h,057h,0efh,011h,03ah	;8919   ELSE QW=0:
	defb 08dh,020h,00eh,030h,00ch	;8921   GOSUB 3120
	defb 000h
l1245_fin:

; No llega: algo mas?
l1250:	defw l1250_fin,1250		;8927   1250
	defb 054h,04ah,0efh,012h,03ah	;892b   TJ=1:
	defb 08dh,020h,00eh,044h,002h	;8930   GOSUB 580
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;8936   1260
	defb 08dh,020h,00eh,012h,002h,03ah	;893a   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;8940   IF T3=2 THEN
	defb 020h,00eh,000h,005h	;8948    1280
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;894d   1270
	defb 095h,020h,059h,020h,089h,020h,00eh,024h,004h	;8951   ON Y GOTO 1060
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;895b   1280
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;895f   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;8969   GOSUB 3050
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;896f   1290
	defb 089h,020h,00eh,0bch,002h	;8973   GOTO 700
	defb 000h
l1290_fin:

; Lo que cuesta, y si se lo queda
l1300:	defw l1300_fin,1300		;8979   1300
	defb 03ah,08fh,0e6h	;897d   '
	defb 000h
l1300_fin:

; "Son tantos GOLD. Lo compra?"
l1310:	defw l1310_fin,1310		;8981   1310
	defb 042h,024h,0efh,022h,09fh,0fah,0eah,022h,0f1h,0ffh,093h,028h,041h,029h,0f1h,022h,047h,04fh,04ch,044h,0e3h,0deh,09dh,0f6h	;8985   B$="それは"+STR$(A)+"GOLDて゛すよ。Rかいますか?E":
	defb 0a1h,052h,096h,092h,0efh,09dh,096h,03fh,045h,022h,03ah	;899d
	defb 050h,031h,0efh,059h	;89a8   P1=Y
	defb 000h
l1310_fin:
;     Eso son
;     GOLD. / Lo compra?

; Lo que cuesta, y si se lo queda
l1311:	defw l1311_fin,1311		;89ad   1311
	defb 08bh,020h,054h,04ah,020h,0dah	;89b1   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,03ah	;89b7    GOSUB 3050:
	defb 089h,020h,00eh,028h,005h	;89be   GOTO 1320
	defb 000h
l1311_fin:
l1315:	defw l1315_fin,1315		;89c4   1315
	defb 051h,0efh,011h,03ah	;89c8   Q=0:
	defb 057h,0efh,013h,03ah	;89cc   W=2:
	defb 051h,057h,0efh,012h,03ah	;89d0   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;89d5   GOSUB 3070
	defb 000h
l1315_fin:
l1320:	defw l1320_fin,1320		;89db   1320
	defb 08dh,020h,00eh,044h,002h,03ah	;89df   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h,03ah	;89e5   GOSUB 530:
	defb 054h,04ah,0efh,012h	;89eb   TJ=1
	defb 000h
l1320_fin:
l1325:	defw l1325_fin,1325		;89f0   1325
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;89f4   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,032h,005h,020h	;8a02    1330 
	defb 03ah,0a1h,020h,00eh,03ch,005h	;8a07   ELSE 1340
	defb 000h
l1325_fin:
l1330:	defw l1330_fin,1330		;8a0e   1330
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8a12   B$=ME$(3):
	defb 08dh,020h,00eh,0eah,00bh,03ah	;8a1c   GOSUB 3050:
	defb 089h,020h,00eh,0e2h,004h	;8a22   GOTO 1250
	defb 000h
l1330_fin:

; Lo cobra
l1340:	defw l1340_fin,1340		;8a28   1340
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,041h	;8a2c   H(13)=H(13)-A
	defb 000h
l1340_fin:
l1345:	defw l1345_fin,1345		;8a3a   1345
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8a3e   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8a47   PRINT#1,USING"#####";H(13)
	defb 000h
l1345_fin:

; El nombre, de que clase es y que fuerza da
l1350:	defw l1350_fin,1350		;8a5a   1350
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8a5e   IF P=1 THEN
	defb 020h,08ch,020h,00eh,032h,023h,020h	;8a65    RESTORE 9010 
	defb 03ah,0a1h,020h,08ch,020h,00eh,046h,023h	;8a6c   ELSE RESTORE 9030
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8a75   1360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8a79   FOR I=1 TO P1:
	defb 087h,020h,041h,024h,03ah	;8a84   READ A$:
	defb 083h	;8a89   NEXT
	defb 000h
l1360_fin:
l1365:	defw l1365_fin,1365		;8a8b   1365
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8a8f   IF P=1 THEN
	defb 020h,08ch,020h,00eh,08ch,023h,020h	;8a96    RESTORE 9100 
	defb 03ah,0a1h,020h,08ch,020h,00eh,096h,023h	;8a9d   ELSE RESTORE 9110
	defb 000h
l1365_fin:
l1370:	defw l1370_fin,1370		;8aa6   1370
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8aaa   FOR I=1 TO P1:
	defb 087h,020h,042h,03ah	;8ab5   READ B:
	defb 083h	;8ab9   NEXT
	defb 000h
l1370_fin:
l1375:	defw l1375_fin,1375		;8abb   1375
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8abf   IF P=1 THEN
	defb 020h,08ch,020h,00eh,0aah,023h,020h	;8ac6    RESTORE 9130 
	defb 03ah,0a1h,020h,08ch,020h,00eh,0b4h,023h	;8acd   ELSE RESTORE 9140
	defb 000h
l1375_fin:
l1376:	defw l1376_fin,1376		;8ad6   1376
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8ada   FOR I=1 TO P1:
	defb 087h,020h,043h,02ch,044h,02ch,045h,03ah	;8ae5   READ C,D,E:
	defb 083h	;8aed   NEXT
	defb 000h
l1376_fin:

; Se pone en su sitio: arma, espada, armadura, escudo o motor. Lo que se llevaba se pierde
l1380:	defw l1380_fin,1380		;8aef   1380
	defb 095h,020h,042h,020h,089h,020h,00eh,06eh,005h,02ch,00eh,078h,005h,02ch,00eh,082h,005h,02ch,00eh,08ch,005h,02ch,00eh,096h	;8af3   ON B GOTO 1390,1400,1410,1420,1430,1440
	defb 005h,02ch,00eh,0a0h,005h	;8b0b
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8b11   1390
	defb 048h,028h,015h,029h,0efh,043h,03ah	;8b15   H(4)=C:
	defb 048h,028h,016h,029h,0efh,044h,03ah	;8b1c   H(5)=D:
	defb 048h,028h,00fh,012h,029h,0efh,045h,03ah	;8b23   H(18)=E:
	defb 089h,020h,00eh,0aah,005h	;8b2b   GOTO 1450
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8b31   1400
	defb 048h,028h,017h,029h,0efh,043h,03ah	;8b35   H(6)=C:
	defb 048h,028h,018h,029h,0efh,044h,03ah	;8b3c   H(7)=D:
	defb 048h,028h,00fh,013h,029h,0efh,045h,03ah	;8b43   H(19)=E:
	defb 089h,020h,00eh,0aah,005h	;8b4b   GOTO 1450
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8b51   1410
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00ch,029h,03ah	;8b55   H(10)=H(10)-H(12):
	defb 048h,028h,00fh,00ch,029h,0efh,043h,03ah	;8b67   H(12)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8b6f   H(10)=H(10)+C:
	defb 048h,028h,00fh,010h,029h,0efh,045h,03ah	;8b7d   H(16)=E:
	defb 089h,020h,00eh,0aah,005h	;8b85   GOTO 1450
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8b8b   1420
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00eh,029h,03ah	;8b8f   H(10)=H(10)-H(14):
	defb 048h,028h,00fh,00eh,029h,0efh,043h,03ah	;8ba1   H(14)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8ba9   H(10)=H(10)+C:
	defb 048h,028h,00fh,011h,029h,0efh,045h,03ah	;8bb7   H(17)=E:
	defb 089h,020h,00eh,0aah,005h	;8bbf   GOTO 1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8bc5   1430
	defb 048h,028h,012h,029h,0efh,043h,03ah	;8bc9   H(1)=C:
	defb 048h,028h,00fh,00fh,029h,0efh,045h,03ah	;8bd0   H(15)=E:
	defb 089h,020h,00eh,0aah,005h	;8bd8   GOTO 1450
	defb 000h
l1430_fin:

; El Naoruze: se suman los comprados
l1440:	defw l1440_fin,1440		;8bde   1440
	defb 048h,028h,019h,029h,0efh,043h,03ah	;8be2   H(8)=C:
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f1h,048h,03ah	;8be9   H(9)=H(9)+H:
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;8bf5   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;8bfe   PRINT#1,USING"##";H(9)
	defb 000h
l1440_fin:
l1445:	defw l1445_fin,1445		;8c0d   1445
	defb 089h,020h,00eh,0b4h,005h	;8c11   GOTO 1460
	defb 000h
l1445_fin:

; Y se escribe a la derecha
l1450:	defw l1450_fin,1450		;8c17   1450
	defb 0afh,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,0f2h,028h,00fh,0f7h,02ch,028h,042h,0f1h,012h,029h,0f3h,019h	;8c1b   LINE(160,B*8+48)-(247,(B+1)*8+47),0,BF
	defb 0f1h,00fh,02fh,029h,02ch,011h,02ch,042h,046h	;8c33
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8c3d   1460
	defb 0c2h,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,03ah	;8c41   PSET(160,B*8+48):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8c4e   PRINT#1,A$:
	defb 089h,020h,00eh,032h,005h	;8c55   GOTO 1330
	defb 000h
l1460_fin:

; Cuantos Naoruze: arriba y abajo, de 1 a 99
l1480:	defw l1480_fin,1480		;8c5b   1480
	defb 03ah,08fh,0e6h	;8c5f   '
	defb 000h
l1480_fin:
l1481:	defw l1481_fin,1481		;8c63   1481
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8c67   LINE(16,161)-(239,177),0,BF:
	defb 042h,024h,0efh,022h,0c5h,0b5h,0d9h,0beh,0deh,086h,020h,092h,098h,0e2h,096h,092h,0efh,09dh,096h,03fh,045h,022h,03ah	;8c7d   B$="ナオルセ゛を いくつかいますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;8c94   GOSUB 3050
	defb 000h
l1481_fin:
;     Cuantos Naoruze quiere?
l1482:	defw l1482_fin,1482		;8c9a   1482
	defb 041h,0efh,012h,03ah	;8c9e   A=1:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8ca2   PSET(16,169):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8cab   PRINT#1,USING"##";A:
	defb 054h,04ah,0efh,011h	;8cb7   TJ=0
	defb 000h
l1482_fin:
l1483:	defw l1483_fin,1483		;8cbc   1483
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8cc0   S=STICK(0) OR STICK(1)
	defb 000h
l1483_fin:
l1484:	defw l1484_fin,1484		;8cd0   1484
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,041h,0f0h,00fh,063h,020h,0dah	;8cd4   IF S=1 AND A<99 THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;8ce2    A=A+1:
	defb 089h,020h,00eh,0d2h,005h	;8ce9   GOTO 1490
	defb 000h
l1484_fin:
l1485:	defw l1485_fin,1485		;8cef   1485
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,041h,0eeh,012h,020h,0dah	;8cf3   IF S=5 AND A>1 THEN
	defb 020h,041h,0efh,041h,0f2h,012h,03ah	;8d00    A=A-1:
	defb 089h,020h,00eh,0d2h,005h	;8d07   GOTO 1490
	defb 000h
l1485_fin:
l1486:	defw l1486_fin,1486		;8d0d   1486
	defb 08dh,020h,00eh,088h,013h	;8d11   GOSUB 5000
	defb 000h
l1486_fin:
l1487:	defw l1487_fin,1487		;8d17   1487
	defb 08bh,020h,054h,033h,0efh,011h,020h,0dah	;8d1b   IF T3=0 THEN
	defb 020h,00eh,0cbh,005h	;8d23    1483
	defb 000h
l1487_fin:
l1488:	defw l1488_fin,1488		;8d28   1488
	defb 08bh,020h,054h,033h,0efh,012h,020h,0dah	;8d2c   IF T3=1 THEN
	defb 020h,048h,0efh,041h,03ah	;8d34    H=A:
	defb 089h,020h,00eh,0d3h,005h	;8d39   GOTO 1491
	defb 000h
l1488_fin:
l1489:	defw l1489_fin,1489		;8d3f   1489
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8d43   LINE(16,161)-(239,177),0,BF:
	defb 089h,020h,00eh,000h,005h	;8d59   GOTO 1280
	defb 000h
l1489_fin:
l1490:	defw l1490_fin,1490		;8d5f   1490
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,02ch,011h,03ah	;8d63   PSET(16,169),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8d6e   PRINT#1,USING"##";A:
	defb 089h,020h,00eh,0cbh,005h	;8d7a   GOTO 1483
	defb 000h
l1490_fin:

; Aqui el Naoruze cuesta 100
l1491:	defw l1491_fin,1491		;8d80   1491
	defb 08bh,020h,048h,028h,01ah,029h,0f1h,041h,0f0h,00fh,064h,020h,0dah	;8d84   IF H(9)+A<100 THEN
	defb 020h,041h,0efh,041h,0f3h,00fh,064h,03ah	;8d91    A=A*100:
	defb 089h,020h,00eh,0c4h,004h	;8d99   GOTO 1220
	defb 000h
l1491_fin:

; No caben mas de 99
l1492:	defw l1492_fin,1492		;8d9f   1492
	defb 042h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09fh,0fdh,0e5h,0e6h,0f3h,0e3h,0e5h,092h,0e3h,0deh,09dh,0f6h	;8da3   B$="おきゃくさんは そんなにもてないて゛すよ。E":
	defb 0a1h,045h,022h,03ah	;8dbb
	defb 051h,0efh,011h,03ah	;8dbf   Q=0:
	defb 057h,0efh,013h,03ah	;8dc3   W=2:
	defb 051h,057h,0efh,012h	;8dc7   QW=1
	defb 000h
l1492_fin:
;     No puede llevar tantos.
l1493:	defw l1493_fin,1493		;8dcc   1493
	defb 08dh,020h,00eh,0feh,00bh,03ah	;8dd0   GOSUB 3070:
	defb 089h,020h,00eh,0d8h,004h	;8dd6   GOTO 1240
	defb 000h
l1493_fin:

; El taller: cuesta 2 GOLD por cada punto de danio
l1500:	defw l1500_fin,1500		;8ddc   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;8de0   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l1500_fin:
l1505:	defw l1505_fin,1505		;8df4   1505
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;8df8   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;8e10
	defb 000h
l1505_fin:
l1510:	defw l1510_fin,1510		;8e15   1510
	defb 041h,0efh,015h	;8e19   A=4
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8e1d   1520
	defb 08ch,020h,00eh,03ah,020h	;8e21   RESTORE 8250
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8e27   1530
	defb 08dh,020h,00eh,0b8h,00bh	;8e2b   GOSUB 3000
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8e31   1540
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8e35   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8e3f    B$=ME$(3):
	defb 089h,020h,00eh,018h,006h	;8e4a   GOTO 1560
	defb 000h
l1540_fin:

; El taller, a 1 GOLD por punto de danio
l1550:	defw l1550_fin,1550		;8e50   1550
	defb 042h,024h,0efh,022h,09ch,08dh,093h,0f8h,09dh,0f9h,0e9h,0e6h,022h,0f1h,0ffh,093h,028h,048h,028h,013h,029h,029h,0f1h,022h	;8e54   B$="しゅうりするのに"+STR$(H(2))+"GOLDいりますよ。Rしゅうりしますか?E"
	defb 047h,04fh,04ch,044h,092h,0f8h,0efh,09dh,0f6h,0a1h,052h,09ch,08dh,093h,0f8h,09ch,0efh,09dh,096h,03fh,045h,022h	;8e6c
	defb 000h
l1550_fin:
;     Repararlo son
;     GOLD. / Se lo reparamos?
l1560:	defw l1560_fin,1560		;8e83   1560
	defb 08dh,020h,00eh,0eah,00bh	;8e87   GOSUB 3050
	defb 000h
l1560_fin:
l1565:	defw l1565_fin,1565		;8e8d   1565
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8e91   IF H(2)=0 THEN
	defb 020h,00eh,0bch,002h	;8e9b    700
	defb 000h
l1565_fin:
l1570:	defw l1570_fin,1570		;8ea0   1570
	defb 08dh,020h,00eh,044h,002h,03ah	;8ea4   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8eaa   GOSUB 530
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8eb0   1580
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8eb4   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,07ch,006h	;8ec2    1660
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8ec7   1590
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0efh,011h,020h,0dah	;8ecb   IF H(13)=0 THEN
	defb 020h,00eh,068h,006h	;8ed6    1640
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8edb   1600
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0f0h,048h,028h,013h,029h,020h,0dah	;8edf   IF H(13)<H(2) THEN
	defb 020h,048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,048h,028h,00fh,00dh,029h,03ah	;8eed    H(2)=H(2)-H(13):
	defb 048h,028h,00fh,00dh,029h,0efh,011h,03ah	;8efe   H(13)=0:
	defb 089h,020h,00eh,04ah,006h	;8f06   GOTO 1610
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;8f0c   1605
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,048h,028h,013h,029h,03ah	;8f10   H(13)=H(13)-H(2):
	defb 048h,028h,013h,029h,0efh,011h	;8f21   H(2)=0
	defb 000h
l1605_fin:

; Cobra y lo deja como nuevo
l1610:	defw l1610_fin,1610		;8f28   1610
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8f2c   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8f35   PRINT#1,USING"#####";H(13)
	defb 000h
l1610_fin:
l1615:	defw l1615_fin,1615		;8f48   1615
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;8f4c   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8f55   PRINT#1,USING"##%";H(2)
	defb 000h
l1615_fin:
l1620:	defw l1620_fin,1620		;8f65   1620
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;8f69   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh	;8f73   GOSUB 3050
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8f79   1630
	defb 089h,020h,00eh,0bch,002h	;8f7d   GOTO 700
	defb 000h
l1630_fin:

; Sin nada de dinero, no
l1640:	defw l1640_fin,1640		;8f83   1640
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;8f87   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;8f91   GOSUB 3050
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8f97   1650
	defb 089h,020h,00eh,0bch,002h	;8f9b   GOTO 700
	defb 000h
l1650_fin:

; "Vuelva otro dia"
l1660:	defw l1660_fin,1660		;8fa1   1660
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;8fa5   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;8faf   GOSUB 3050
	defb 000h
l1660_fin:

; Al menu
l1670:	defw l1670_fin,1670		;8fb5   1670
	defb 089h,020h,00eh,0bch,002h	;8fb9   GOTO 700
	defb 000h
l1670_fin:

; La policia del espacio: sin puntos no hay nada que hacer
l1700:	defw l1700_fin,1700		;8fbf   1700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;8fc3   '●●●●  スヘ゜ースホ゜リス
	defb 000h
l1700_fin:
l1705:	defw l1705_fin,1705		;8fd6   1705
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch	;8fda   COPY(144,0)-(223,63),1 TO (32,48),0
	defb 00fh,030h,029h,02ch,011h	;8ff2
	defb 000h
l1705_fin:
l1710:	defw l1710_fin,1710		;8ff8   1710
	defb 041h,0efh,015h	;8ffc   A=4
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9000   1720
	defb 08ch,020h,00eh,06ch,020h	;9004   RESTORE 8300
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;900a   1730
	defb 08dh,020h,00eh,0b8h,00bh	;900e   GOSUB 3000
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;9014   1740
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;9018   IF H(11)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;9023    B$=ME$(1):
	defb 089h,020h,00eh,0e0h,006h	;902e   GOTO 1760
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9034   1750
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;9038   B$=ME$(2)
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;9042   1760
	defb 08dh,020h,00eh,0eah,00bh	;9046   GOSUB 3050
	defb 000h
l1760_fin:
l1761:	defw l1761_fin,1761		;904c   1761
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;9050   IF H(11)=0 THEN
	defb 020h,00eh,0bch,002h	;905b    700
	defb 000h
l1761_fin:

; Lo que pide para subir de rango: 1.000, 5.000 y 10.000 puntos
l1765:	defw l1765_fin,1765		;9060   1765
	defb 051h,0efh,011h,03ah	;9064   Q=0:
	defb 057h,0efh,012h,03ah	;9068   W=1:
	defb 051h,057h,0efh,012h	;906c   QW=1
	defb 000h
l1765_fin:
l1770:	defw l1770_fin,1770		;9071   1770
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0ebh,006h,02ch,00eh,0ech,006h,02ch,00eh,0edh,006h,02ch,00eh,0efh,006h	;9075   ON H(3) GOTO 1771,1772,1773,1775
	defb 000h
l1770_fin:
l1771:	defw l1771_fin,1771		;908e   1771
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,022h,03ah	;9092   A$="1000":
	defb 089h,020h,00eh,0eeh,006h	;909c   GOTO 1774
	defb 000h
l1771_fin:
l1772:	defw l1772_fin,1772		;90a2   1772
	defb 041h,024h,0efh,022h,035h,030h,030h,030h,022h,03ah	;90a6   A$="5000":
	defb 089h,020h,00eh,0eeh,006h	;90b0   GOTO 1774
	defb 000h
l1772_fin:
l1773:	defw l1773_fin,1773		;90b6   1773
	defb 041h,024h,0efh,022h,031h,030h,030h,030h,030h,022h	;90ba   A$="10000"
	defb 000h
l1773_fin:
l1774:	defw l1774_fin,1774		;90c5   1774
	defb 08bh,020h,0ffh,094h,028h,041h,024h,029h,0f2h,012h,0f0h,048h,028h,00fh,00bh,029h,020h,0f6h,020h,048h,028h,014h,029h,0f0h	;90c9   IF VAL(A$)-1<H(11) AND H(3)<4 THEN
	defb 015h,020h,0dah	;90e1
	defb 020h,00eh,026h,007h	;90e4    1830
	defb 000h
l1774_fin:

; No llega: compra los puntos, y cuanto mas rango, mas paga: 1, 2, 5 o 10 GOLD por punto
l1775:	defw l1775_fin,1775		;90e9   1775
	defb 095h,020h,048h,028h,014h,029h,020h,089h,020h,00eh,0f0h,006h,02ch,00eh,0f1h,006h,02ch,00eh,0f2h,006h,02ch,00eh,0f3h,006h	;90ed   ON H(3) GOTO 1776,1777,1778,1779
	defb 000h
l1775_fin:
l1776:	defw l1776_fin,1776		;9106   1776
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,012h,03ah	;910a   H(13)=H(13)+H(11)*1:
	defb 089h,020h,00eh,0f4h,006h	;911e   GOTO 1780
	defb 000h
l1776_fin:
l1777:	defw l1777_fin,1777		;9124   1777
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,013h,03ah	;9128   H(13)=H(13)+H(11)*2:
	defb 089h,020h,00eh,0f4h,006h	;913c   GOTO 1780
	defb 000h
l1777_fin:
l1778:	defw l1778_fin,1778		;9142   1778
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,016h,03ah	;9146   H(13)=H(13)+H(11)*5:
	defb 089h,020h,00eh,0f4h,006h	;915a   GOTO 1780
	defb 000h
l1778_fin:
l1779:	defw l1779_fin,1779		;9160   1779
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,00fh,00ah,03ah	;9164   H(13)=H(13)+H(11)*10:
	defb 089h,020h,00eh,0f4h,006h	;9179   GOTO 1780
	defb 000h
l1779_fin:

; Los puntos se quedan a cero
l1780:	defw l1780_fin,1780		;917f   1780
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;9183   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;9192    H(13)=99990
	defb 000h
l1780_fin:
l1786:	defw l1786_fin,1786		;919f   1786
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;91a3   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h,03ah	;91ac   PRINT#1,USING"#####";H(13):
	defb 048h,028h,00fh,00bh,029h,0efh,011h	;91bf   H(11)=0
	defb 000h
l1786_fin:
l1787:	defw l1787_fin,1787		;91c7   1787
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;91cb   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;91d4   PRINT#1,USING"#####";H(11)
	defb 000h
l1787_fin:

; Y dice cuantos faltan para el siguiente
l1789:	defw l1789_fin,1789		;91e7   1789
	defb 08bh,020h,048h,028h,014h,029h,0efh,015h,020h,0dah	;91eb   IF H(3)=4 THEN
	defb 020h,00eh,008h,007h	;91f5    1800
	defb 000h
l1789_fin:

; "Si juntas tantos puntos te subo de rango"
l1790:	defw l1790_fin,1790		;91fa   1790
	defb 042h,024h,0efh,022h,09fh,093h,09fh,093h,0a4h,022h,0f1h,041h,024h,0f1h,022h,0ceh,0dfh,0b2h,0ddh,0c4h,0e0h,0f2h,0e3h,098h	;91fe   B$="そうそう、"+A$+"ホ゜イントためてくれは゛、Rきみのランクを あけ゛てあけ゛よう。E"
	defb 0fah,0eah,0deh,0a4h,052h,097h,0f0h,0e9h,0d7h,0ddh,0b8h,086h,020h,091h,099h,0deh,0e3h,091h,099h,0deh,0f6h,093h,0a1h,045h	;9216
	defb 022h	;922e
	defb 000h
l1790_fin:
;     Eso es: si juntas
;     puntos, / te subo de rango.

; Y dice cuantos faltan para el siguiente
l1792:	defw l1792_fin,1792		;9230   1792
	defb 08dh,020h,00eh,0feh,00bh	;9234   GOSUB 3070
	defb 000h
l1792_fin:
l1795:	defw l1795_fin,1795		;923a   1795
	defb 089h,020h,00eh,01ch,007h	;923e   GOTO 1820
	defb 000h
l1795_fin:
l1800:	defw l1800_fin,1800		;9244   1800
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;9248   B$=ME$(3)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9252   1810
	defb 051h,0efh,011h,03ah	;9256   Q=0:
	defb 057h,0efh,012h,03ah	;925a   W=1:
	defb 051h,057h,0efh,012h,03ah	;925e   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9263   GOSUB 3070
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;9269   1820
	defb 089h,020h,00eh,0bch,002h	;926d   GOTO 700
	defb 000h
l1820_fin:

; Llega: sube el rango, y gasta esos puntos
l1830:	defw l1830_fin,1830		;9273   1830
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f2h,0ffh,094h,028h,041h,024h,029h	;9277   H(11)=H(11)-VAL(A$)
	defb 000h
l1830_fin:
l1835:	defw l1835_fin,1835		;928a   1835
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;928e   B$=ME$(4):
	defb 048h,028h,014h,029h,0efh,048h,028h,014h,029h,0f1h,012h	;9298   H(3)=H(3)+1
	defb 000h
l1835_fin:
l1840:	defw l1840_fin,1840		;92a4   1840
	defb 051h,0efh,011h,03ah	;92a8   Q=0:
	defb 057h,0efh,012h,03ah	;92ac   W=1:
	defb 051h,057h,0efh,012h,03ah	;92b0   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;92b5   GOSUB 3070
	defb 000h
l1840_fin:
l1845:	defw l1845_fin,1845		;92bb   1845
	defb 08ch,020h,00eh,0f0h,023h,03ah	;92bf   RESTORE 9200:
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,014h,029h	;92c5   FOR I=1 TO H(3)
	defb 000h
l1845_fin:
l1846:	defw l1846_fin,1846		;92d2   1846
	defb 087h,020h,041h,024h,03ah	;92d6   READ A$:
	defb 083h	;92db   NEXT
	defb 000h
l1846_fin:
l1847:	defw l1847_fin,1847		;92dd   1847
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,018h,029h,03ah	;92e1   PSET(200,24):
	defb 091h,023h,012h,02ch,041h,024h	;92ea   PRINT#1,A$
	defb 000h
l1847_fin:
l1849:	defw l1849_fin,1849		;92f1   1849
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;92f5   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;92fe   PRINT#1,USING"#####";H(11)
	defb 000h
l1849_fin:
l1850:	defw l1850_fin,1850		;9311   1850
	defb 089h,020h,00eh,0bch,002h	;9315   GOTO 700
	defb 000h
l1850_fin:

; El hotel: guarda la partida en el disco
l1900:	defw l1900_fin,1900		;931b   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;931f   '●●●● ホテル FOR SAVING
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;9336   1910
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h	;933a   COPY(72,64)-(143,127),1 TO (36,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;9352
	defb 000h
l1910_fin:

; "Bienvenido. Guardamos los datos?"
l1920:	defw l1920_fin,1920		;9359   1920
	defb 042h,024h,0efh,022h,0f6h,093h,09ah,09fh,020h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09ch,0e0h,0a1h,052h,0c3h,0deh,0b0h,0c0h	;935d   B$="ようこそ いらっしゃいました。Rテ゛ータをセーフ゛しますか?E":
	defb 086h,0beh,0b0h,0cch,0deh,09ch,0efh,09dh,096h,03fh,045h,022h,03ah	;9375
	defb 08dh,020h,00eh,0eah,00bh	;9382   GOSUB 3050
	defb 000h
l1920_fin:
;     Bienvenido. / Guardamos los datos?

; El hotel: guarda la partida en el disco
l1930:	defw l1930_fin,1930		;9388   1930
	defb 08dh,020h,00eh,044h,002h,03ah	;938c   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;9392   GOSUB 530
	defb 000h
l1930_fin:

; Borra la ventana de los textos
l1940:	defw l1940_fin,1940		;9398   1940
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;939c   LINE(16,161)-(239,192),0,BF
	defb 000h
l1940_fin:

; El hotel: guarda la partida en el disco
l1950:	defw l1950_fin,1950		;93b2   1950
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;93b6   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,0c6h,007h	;93c4    1990
	defb 000h
l1950_fin:
l1955:	defw l1955_fin,1955		;93c9   1955
	defb 08dh,020h,00eh,048h,026h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;93cd   GOSUB 9800 '♦♦♦♦
	defb 000h
l1955_fin:
l1960:	defw l1960_fin,1960		;93db   1960
	defb 0bdh,020h,018h,03ah	;93df   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;93e3   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,00bh	;93f5   GOSUB 3050
	defb 000h
l1960_fin:
;     Guardando.
l1970:	defw l1970_fin,1970		;93fb   1970
	defb 0bdh,020h,016h,03ah	;93ff   COLOR 5:
	defb 08dh,020h,00eh,044h,016h	;9403   GOSUB 5700
	defb 000h
l1970_fin:
l1975:	defw l1975_fin,1975		;9409   1975
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h	;940d   _SOUT(&HA)
	defb 000h
l1975_fin:
l1980:	defw l1980_fin,1980		;9418   1980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;941c   LINE(16,161)-(239,192),0,BF
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;9432   1990
	defb 042h,024h,0efh,022h,0efh,0e0h,0e9h,09ah,0deh,0f8h,0f6h,093h,086h,020h,095h,0efh,0e1h,09ch,0e3h,095h,0f8h,0efh,09dh,0a1h	;9436   B$="またのこ゛りようを おまちしております。E":
	defb 045h,022h,03ah	;944e
	defb 08dh,020h,00eh,0eah,00bh	;9451   GOSUB 3050
	defb 000h
l1990_fin:
;     Esperamos volver a verle.
l2000:	defw l2000_fin,2000		;9457   2000
	defb 089h,020h,00eh,0bch,002h	;945b   GOTO 700
	defb 000h
l2000_fin:

; El castillo
l2100:	defw l2100_fin,2100		;9461   2100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b5h,0bch,0dbh	;9465   '●●●● オシロ
	defb 000h
l2100_fin:
l2101:	defw l2101_fin,2101		;9471   2101
	defb 0d6h,028h,00fh,090h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h	;9475   COPY(144,64)-(223,127),1 TO (32,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;948d
	defb 000h
l2101_fin:
l2105:	defw l2105_fin,2105		;9494   2105
	defb 08ch,020h,00eh,022h,024h,03ah	;9498   RESTORE 9250:
	defb 041h,0efh,01ah,03ah	;949e   A=9:
	defb 08dh,020h,00eh,0b8h,00bh	;94a2   GOSUB 3000
	defb 000h
l2105_fin:
l2115:	defw l2115_fin,2115		;94a8   2115
	defb 08bh,020h,048h,028h,00fh,017h,029h,020h,0dah	;94ac   IF H(23) THEN
	defb 020h,00eh,038h,009h	;94b5    2360
	defb 000h
l2115_fin:

; Sin el colgante no se pasa
l2120:	defw l2120_fin,2120		;94ba   2120
	defb 08bh,020h,048h,028h,00fh,014h,029h,020h,0dah	;94be   IF H(20) THEN
	defb 020h,00eh,05ch,008h	;94c7    2140
	defb 000h
l2120_fin:
l2125:	defw l2125_fin,2125		;94cc   2125
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;94d0   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh,03ah	;94da   GOSUB 3050:
	defb 089h,020h,00eh,0bch,002h	;94e0   GOTO 700
	defb 000h
l2125_fin:

; La reina no esta. Con el colgante, los guardias se ponen firmes
l2140:	defw l2140_fin,2140		;94e6   2140
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;94ea   B$=ME$(3):
	defb 08dh,020h,00eh,0eah,00bh	;94f4   GOSUB 3050
	defb 000h
l2140_fin:
l2145:	defw l2145_fin,2145		;94fa   2145
	defb 051h,0efh,011h,03ah	;94fe   Q=0:
	defb 057h,0efh,013h,03ah	;9502   W=2:
	defb 051h,057h,0efh,012h,03ah	;9506   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;950b   B$=ME$(4):
	defb 08dh,020h,00eh,0feh,00bh	;9515   GOSUB 3070
	defb 000h
l2145_fin:
l2150:	defw l2150_fin,2150		;951b   2150
	defb 08dh,020h,00eh,020h,003h	;951f   GOSUB 800
	defb 000h
l2150_fin:

; La reina Shizuka reconoce el colgante de su hermano
l2210:	defw l2210_fin,2210		;9525   2210
	defb 0d6h,028h,00fh,040h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h	;9529   COPY(64,16)-(127,95),2 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9541
	defb 000h
l2210_fin:
l2215:	defw l2215_fin,2215		;9548   2215
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;954c   FOR I=1 TO 400:
	defb 083h	;9558   NEXT
	defb 000h
l2215_fin:
l2220:	defw l2220_fin,2220		;955a   2220
	defb 042h,024h,0efh,04dh,045h,024h,028h,016h,029h,03ah	;955e   B$=ME$(5):
	defb 08dh,020h,00eh,0eah,00bh	;9568   GOSUB 3050
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;956e   2230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,020h,003h,03ah	;9572   FOR I=1 TO 800:
	defb 083h	;957e   NEXT
	defb 000h
l2230_fin:

; El colgante brilla
l2240:	defw l2240_fin,2240		;9580   2240
	defb 0bdh,020h,018h,03ah	;9584   COLOR 7:
	defb 051h,0efh,011h,03ah	;9588   Q=0:
	defb 057h,0efh,013h,03ah	;958c   W=2:
	defb 051h,057h,0efh,012h,03ah	;9590   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,017h,029h,03ah	;9595   B$=ME$(6):
	defb 08dh,020h,00eh,0feh,00bh	;959f   GOSUB 3070
	defb 000h
l2240_fin:
l2241:	defw l2241_fin,2241		;95a5   2241
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ch,000h,029h	;95a9   _SOUT(&HC)
	defb 000h
l2241_fin:
l2245:	defw l2245_fin,2245		;95b4   2245
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;95b8   FOR I=1 TO 10:
	defb 0bdh,0efh,028h,011h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;95c3   COLOR=(0,7,7,7):
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;95cf   COLOR=(0,0,0,0):
	defb 083h	;95db   NEXT
	defb 000h
l2245_fin:
l2250:	defw l2250_fin,2250		;95dd   2250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;95e1   FOR I=1 TO 600:
	defb 083h	;95ed   NEXT
	defb 000h
l2250_fin:

; Su retrato se cambia linea a linea por el de despues de curarse
l2260:	defw l2260_fin,2260		;95ef   2260
	defb 051h,0efh,00fh,010h,03ah	;95f3   Q=16:
	defb 057h,0efh,00fh,05fh,03ah	;95f8   W=95:
	defb 041h,0efh,00fh,028h,03ah	;95fd   A=40:
	defb 042h,0efh,00fh,077h	;9602   B=119
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9607   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,028h	;960b   FOR I=1 TO 40
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9616   2280
	defb 0d6h,028h,00fh,080h,02ch,051h,029h,0f2h,028h,00fh,0bfh,02ch,051h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,041h	;961a   COPY(128,Q)-(191,Q),2 TO (40,A),0
	defb 029h,02ch,011h	;9632
	defb 000h
l2280_fin:
l2285:	defw l2285_fin,2285		;9636   2285
	defb 0d6h,028h,00fh,080h,02ch,057h,029h,0f2h,028h,00fh,0bfh,02ch,057h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,042h	;963a   COPY(128,W)-(191,W),2 TO (40,B),0
	defb 029h,02ch,011h	;9652
	defb 000h
l2285_fin:
l2290:	defw l2290_fin,2290		;9656   2290
	defb 051h,0efh,051h,0f1h,013h,03ah	;965a   Q=Q+2:
	defb 057h,0efh,057h,0f2h,013h,03ah	;9660   W=W-2:
	defb 041h,0efh,041h,0f1h,013h,03ah	;9666   A=A+2:
	defb 042h,0efh,042h,0f2h,013h,03ah	;966c   B=B-2:
	defb 083h	;9672   NEXT
	defb 000h
l2290_fin:

; Borra la ventana de los textos
l2295:	defw l2295_fin,2295		;9674   2295
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9678   LINE(16,161)-(239,192),0,BF
	defb 000h
l2295_fin:

; Tiene los ojos curados, y da el Reflection: con el se entra en el Ombligo
l2300:	defw l2300_fin,2300		;968e   2300
	defb 0bdh,020h,016h,03ah	;9692   COLOR 5:
	defb 042h,024h,0efh,04dh,045h,024h,028h,018h,029h,03ah	;9696   B$=ME$(7):
	defb 08dh,020h,00eh,0eah,00bh	;96a0   GOSUB 3050
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;96a6   2310
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;96aa   FOR I=1 TO 600:
	defb 083h	;96b6   NEXT
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;96b8   2320
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;96bc   LINE(16,161)-(239,192),0,BF
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;96d2   2330
	defb 042h,024h,0efh,04dh,045h,024h,028h,019h,029h,03ah	;96d6   B$=ME$(8):
	defb 08dh,020h,00eh,0eah,00bh	;96e0   GOSUB 3050
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;96e6   2340
	defb 051h,0efh,011h,03ah	;96ea   Q=0:
	defb 057h,0efh,013h,03ah	;96ee   W=2:
	defb 051h,057h,0efh,012h,03ah	;96f2   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,01ah,029h,03ah	;96f7   B$=ME$(9):
	defb 08dh,020h,00eh,0feh,00bh	;9701   GOSUB 3070
	defb 000h
l2340_fin:
l2345:	defw l2345_fin,2345		;9707   2345
	defb 048h,028h,00fh,017h,029h,0efh,012h,03ah	;970b   H(23)=1:
	defb 0d6h,028h,00fh,0e0h,02ch,011h,029h,0f2h,028h,00fh,0efh,02ch,00fh,00fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,0d8h,02ch	;9713   COPY(224,0)-(239,15),1 TO (216,112),0
	defb 00fh,070h,029h,02ch,011h	;972b
	defb 000h
l2345_fin:
l2350:	defw l2350_fin,2350		;9731   2350
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;9735   FOR I=1 TO 300:
	defb 083h,03ah	;9741   NEXT:
	defb 089h,020h,00eh,0bch,002h	;9743   GOTO 700
	defb 000h
l2350_fin:

; Ya no hay mas que hablar
l2360:	defw l2360_fin,2360		;9749   2360
	defb 03ah,08fh,0e6h	;974d   '
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;9751   2370
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;9755   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;975f   GOSUB 3050
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;9765   2380
	defb 089h,020h,00eh,0bch,002h	;9769   GOTO 700
	defb 000h
l2380_fin:

; El puerto espacial: al espacio
l2400:	defw l2400_fin,2400		;976f   2400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h	;9773   '●●●● スヘ゜ースホ゜ート
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;9785   2410
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;9789   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;97a1
	defb 000h
l2410_fin:

; "Sales al espacio?"
l2420:	defw l2420_fin,2420		;97a7   2420
	defb 042h,024h,0efh,022h,093h,0e1h,08dh,093h,0e6h,020h,0e3h,0deh,096h,099h,0efh,09dh,096h,03fh,045h,022h,03ah	;97ab   B$="うちゅうに て゛かけますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;97c0   GOSUB 3050
	defb 000h
l2420_fin:
;     Sales al espacio?

; El puerto espacial: al espacio
l2430:	defw l2430_fin,2430		;97c6   2430
	defb 08dh,020h,00eh,044h,002h,03ah	;97ca   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;97d0   GOSUB 530
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;97d6   2440
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;97da   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;97e8    2590
	defb 000h
l2440_fin:
l2445:	defw l2445_fin,2445		;97ed   2445
	defb 08dh,020h,00eh,048h,026h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;97f1   GOSUB 9800 '♦♦♦♦
	defb 000h
l2445_fin:
l2450:	defw l2450_fin,2450		;97ff   2450
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9803   LINE(16,161)-(239,192),0,BF
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9819   2460
	defb 08dh,020h,00eh,07ch,015h	;981d   GOSUB 5500
	defb 000h
l2460_fin:
l2465:	defw l2465_fin,2465		;9823   2465
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;9827   ON ERROR GOTO 5900
	defb 000h
l2465_fin:
l2470:	defw l2470_fin,2470		;9831   2470
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;9835   RUN "SPACE1.BAS"
	defb 000h
l2470_fin:

; Salir del pueblo, al campo
l2500:	defw l2500_fin,2500		;9844   2500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,0a6h,020h,0c3h,0deh,0d9h	;9848   '●●●● マチヲ テ゛ル
	defb 000h
l2500_fin:
l2520:	defw l2520_fin,2520		;9858   2520
	defb 042h,024h,0efh,022h,0efh,0e1h,086h,020h,0e3h,0deh,0efh,09dh,096h,03fh,045h,022h,03ah	;985c   B$="まちを て゛ますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;986d   GOSUB 3050
	defb 000h
l2520_fin:
;     Sales del pueblo?
l2530:	defw l2530_fin,2530		;9873   2530
	defb 08dh,020h,00eh,044h,002h,03ah	;9877   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;987d   GOSUB 530
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;9883   2540
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9887   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9895    2590
	defb 000h
l2540_fin:
l2545:	defw l2545_fin,2545		;989a   2545
	defb 08dh,020h,00eh,048h,026h,020h,03ah,08fh,0e6h,083h,083h,083h,083h	;989e   GOSUB 9800 '♦♦♦♦
	defb 000h
l2545_fin:
l2550:	defw l2550_fin,2550		;98ac   2550
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;98b0   LINE(16,161)-(239,192),0,BF
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;98c6   2560
	defb 08dh,020h,00eh,07ch,015h	;98ca   GOSUB 5500
	defb 000h
l2560_fin:
l2565:	defw l2565_fin,2565		;98d0   2565
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;98d4   ON ERROR GOTO 5900
	defb 000h
l2565_fin:

; Sale al campo de Shizukani
l2570:	defw l2570_fin,2570		;98de   2570
	defb 08ah,020h,022h,053h,049h,05ah,02dh,046h,02eh,042h,041h,053h,022h	;98e2   RUN "SIZ-F.BAS"
	defb 000h
l2570_fin:

; No sale: al menu
l2590:	defw l2590_fin,2590		;98f0   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;98f4   LINE(16,161)-(239,192),0,BF
	defb 000h
l2590_fin:
l2595:	defw l2595_fin,2595		;990a   2595
	defb 089h,020h,00eh,090h,001h	;990e   GOTO 400
	defb 000h
l2595_fin:

; El bar. El tercer cliente habla de la enfermedad de la reina, y eso (H31) abre lo del pirata
l2600:	defw l2600_fin,2600		;9914   2600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;9918   '●●●● サカハ゛
	defb 000h
l2600_fin:
l2601:	defw l2601_fin,2601		;9925   2601
	defb 08ch,020h,00eh,086h,024h,03ah	;9929   RESTORE 9350:
	defb 041h,0efh,015h,03ah	;992f   A=4:
	defb 08dh,020h,00eh,0b8h,00bh	;9933   GOSUB 3000
	defb 000h
l2601_fin:
l2610:	defw l2610_fin,2610		;9939   2610
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;993d   COPY(0,128)-(63,191),1 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;9955
	defb 000h
l2610_fin:
l2615:	defw l2615_fin,2615		;995b   2615
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;995f   COPY(0,0)-(63,15),2 TO (40,104),0
	defb 068h,029h,02ch,011h	;9977
	defb 000h
l2615_fin:
l2630:	defw l2630_fin,2630		;997c   2630
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;9980   COPY(72,16)-(167,87),0 TO (140,108),3
	defb 02ch,00fh,06ch,029h,02ch,014h	;9998
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;999f   2640
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,037h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;99a3   COPY(192,16)-(239,55),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;99bb
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;99c2   2650
	defb 059h,044h,0efh,015h,03ah	;99c6   YD=4:
	defb 059h,0efh,012h,03ah	;99cb   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;99cf   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;99e6   2660
	defb 08dh,020h,00eh,0c4h,013h	;99ea   GOSUB 5060
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;99f0   2670
	defb 08dh,020h,00eh,088h,013h	;99f4   GOSUB 5000
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;99fa   2680
	defb 08bh,020h,054h,033h,020h,0dah	;99fe   IF T3 THEN
	defb 020h,00eh,082h,00ah,020h	;9a04    2690 
	defb 03ah,0a1h,020h,00eh,064h,00ah	;9a09   ELSE 2660
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9a10   2690
	defb 08dh,020h,00eh,012h,002h,03ah	;9a14   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;9a1a   IF T3=2 THEN
	defb 020h,00eh,022h,00bh	;9a22    2850
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9a27   2700
	defb 041h,0efh,0ddh,028h,011h,029h	;9a2b   A=USR(0)
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;9a32   2710
	defb 095h,020h,059h,020h,089h,020h,00eh,0a0h,00ah,02ch,00eh,0c8h,00ah,02ch,00eh,0e6h,00ah,02ch,00eh,004h,00bh	;9a36   ON Y GOTO 2720,2760,2790,2820
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;9a4c   2720
	defb 03ah,08fh,0e6h,083h,083h,020h,0cfh,0bdh,0c0h,0b0h	;9a50   '♦♦ マスター
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;9a5b   2730
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,03fh,02ch,00fh,05fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9a5f   COPY(0,16)-(63,95),2 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;9a77
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9a7d   2740
	defb 042h,024h,0efh,04dh,045h,024h,028h,059h,029h,03ah	;9a81   B$=ME$(Y):
	defb 08dh,020h,00eh,0eah,00bh	;9a8b   GOSUB 3050
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;9a91   2750
	defb 08dh,020h,00eh,020h,003h,03ah	;9a95   GOSUB 800:
	defb 089h,020h,00eh,032h,00ah	;9a9b   GOTO 2610
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;9aa1   2760
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,031h	;9aa5   '♦♦ キャク1
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;9ab0   2770
	defb 0d6h,028h,00fh,040h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9ab4   COPY(64,128)-(127,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9acc
	defb 000h
l2770_fin:
l2775:	defw l2775_fin,2775		;9ad3   2775
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9ad7   COPY(64,0)-(127,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9aef
	defb 000h
l2775_fin:
l2780:	defw l2780_fin,2780		;9af5   2780
	defb 089h,020h,00eh,0b4h,00ah	;9af9   GOTO 2740
	defb 000h
l2780_fin:
l2790:	defw l2790_fin,2790		;9aff   2790
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,032h	;9b03   '♦♦ キャク2
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;9b0e   2800
	defb 0d6h,028h,00fh,080h,02ch,00fh,080h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9b12   COPY(128,128)-(191,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9b2a
	defb 000h
l2800_fin:
l2805:	defw l2805_fin,2805		;9b31   2805
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9b35   COPY(128,0)-(191,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9b4d
	defb 000h
l2805_fin:
l2810:	defw l2810_fin,2810		;9b53   2810
	defb 089h,020h,00eh,0b4h,00ah	;9b57   GOTO 2740
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;9b5d   2820
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,033h	;9b61   '♦♦ キャク3
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;9b6c   2830
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,080h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9b70   COPY(192,128)-(255,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9b88
	defb 000h
l2830_fin:
l2835:	defw l2835_fin,2835		;9b8f   2835
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;9b93   COPY(192,0)-(255,15),2 TO (40,104),0
	defb 00fh,068h,029h,02ch,011h	;9bab
	defb 000h
l2835_fin:
l2840:	defw l2840_fin,2840		;9bb1   2840
	defb 048h,028h,00fh,01fh,029h,0efh,012h,03ah	;9bb5   H(31)=1:
	defb 089h,020h,00eh,0b4h,00ah	;9bbd   GOTO 2740
	defb 000h
l2840_fin:

; Al menu
l2850:	defw l2850_fin,2850		;9bc3   2850
	defb 03ah,08fh,0e6h	;9bc7   '
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;9bcb   2860
	defb 08dh,020h,00eh,012h,002h,03ah	;9bcf   GOSUB 530:
	defb 089h,020h,00eh,090h,001h	;9bd5   GOTO 400
	defb 000h
l2860_fin:

; No se llega nunca
l2900:	defw l2900_fin,2900		;9bdb   2900   (no se llega nunca)
	defb 089h,020h,00eh,054h,00bh	;9bdf   GOTO 2900
	defb 000h
l2900_fin:

; Lee las frases de la tienda
l3000:	defw l3000_fin,3000		;9be5   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;9be9   '●●●●  メッセーシ゛ リート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9bfe   3010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;9c02   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;9c0c   ME$(I)="":
	defb 083h	;9c16   NEXT
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9c18   3020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;9c1c   FOR I=1 TO A
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;9c26   3030
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;9c2a   READ ME$(I):
	defb 083h,020h,049h	;9c33   NEXT I
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9c37   3040
	defb 08eh	;9c3b   RETURN
	defb 000h
l3040_fin:

; Dice una frase, desde arriba
l3050:	defw l3050_fin,3050		;9c3d   3050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;9c41   '●●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9c57   3060
	defb 051h,0efh,011h,03ah	;9c5b   Q=0:
	defb 057h,0efh,011h,03ah	;9c5f   W=0:
	defb 051h,057h,0efh,012h	;9c63   QW=1
	defb 000h
l3060_fin:

; Letra a letra: R es linea nueva, E el final, y con el punto grueso se para un momento. Si no cabe, sube el texto
l3070:	defw l3070_fin,3070		;9c68   3070
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;9c6c   A$=MID$(B$,QW,1)
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9c7b   3080
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;9c7f   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;9c89    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;9c8e   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;9c94   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;9c9b    W=3:
	defb 089h,020h,00eh,030h,00ch,020h	;9ca0   GOTO 3120 
	defb 03ah,0a1h,020h,00eh,026h,00ch	;9ca6   ELSE 3110
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9cad   3090
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;9cb1   IF A$="E" THEN
	defb 020h,08eh	;9cbb    RETURN
	defb 000h
l3090_fin:
l3095:	defw l3095_fin,3095		;9cbe   3095
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;9cc2   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ccc    FOR I=1 TO 100:
	defb 083h	;9cd8   NEXT
	defb 000h
l3095_fin:
l3100:	defw l3100_fin,3100		;9cda   3100
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;9cde   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;9cf1   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;9cf8   Q=Q+1
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9cfe   3110
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;9d02   QW=QW+1:
	defb 089h,020h,00eh,0feh,00bh	;9d0a   GOTO 3070
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9d10   3120
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;9d14   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;9d2c
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9d33   3130
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9d37   LINE(16,184)-(239,192),0,BF
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9d4d   3140
	defb 089h,020h,00eh,026h,00ch	;9d51   GOTO 3110
	defb 000h
l3140_fin:

; Los botones: 1 el de aceptar, 2 el de volver
l5000:	defw l5000_fin,5000		;9d57   5000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;9d5b   '●●●● STRIG(T1),(T2)
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;9d72   5010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;9d76   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;9d88    T3=1:
	defb 089h,020h,00eh,0b0h,013h	;9d8e   GOTO 5040
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;9d94   5020
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;9d98   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9dad    T3=2:
	defb 089h,020h,00eh,0b0h,013h	;9db3   GOTO 5040
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;9db9   5030
	defb 054h,033h,0efh,011h,03ah	;9dbd   T3=0:
	defb 08eh	;9dc2   RETURN
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;9dc4   5040
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9dc8   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,013h	;9dd1    5040
	defb 000h
l5040_fin:
l5050:	defw l5050_fin,5050		;9dd6   5050
	defb 08eh	;9dda   RETURN
	defb 000h
l5050_fin:

; Los cursores en un menu
l5060:	defw l5060_fin,5060		;9ddc   5060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9de0   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9df8
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;9dfe   5070
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;9e02   ST=STICK(0) OR STICK(1)
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;9e13   5080
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9e17   IF ST<>0 THEN
	defb 020h,00eh,0ech,013h	;9e20    5100
	defb 000h
l5080_fin:
l5090:	defw l5090_fin,5090		;9e25   5090
	defb 08eh	;9e29   RETURN
	defb 000h
l5090_fin:
l5100:	defw l5100_fin,5100		;9e2b   5100
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9e2f   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9e3d    Y=Y-1:
	defb 089h,020h,00eh,00ah,014h	;9e44   GOTO 5130
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;9e4a   5110
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;9e4e   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;9e5d    Y=Y+1:
	defb 089h,020h,00eh,00ah,014h	;9e64   GOTO 5130
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;9e6a   5120
	defb 08eh	;9e6e   RETURN
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;9e70   5130
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9e74   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;9e8b   5140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;9e8f   FOR I=1 TO 10:
	defb 083h,03ah	;9e9a   NEXT:
	defb 08eh	;9e9c   RETURN
	defb 000h
l5140_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5500:	defw l5500_fin,5500		;9e9e   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9ea2   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;9eb8   5505
	defb 058h,059h,0efh,00ch,061h,0d5h	;9ebc   XY=&HD561
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;9ec3   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;9ec7   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;9edf
	defb 000h
l5510_fin:
l5515:	defw l5515_fin,5515		;9ee1   5515
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9ee5   PRINT#2,NA$
	defb 000h
l5515_fin:
l5520:	defw l5520_fin,5520		;9eed   5520
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;9ef1   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9f09
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;9f22   5530
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;9f26   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;9f3e
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;9f54   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;9f58   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;9f70
	defb 00fh,018h,029h	;9f88
	defb 000h
l5540_fin:

; Las ultimas variables, los mandos, el planeta (3 = Shizukani) y la casilla
l5550:	defw l5550_fin,5550		;9f8c   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;9f90   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;9fa8
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;9fc0
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;9fca   5560
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,014h,03bh,058h,059h	;9fce   PRINT#2,T1;T2;3;XY
	defb 000h
l5560_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5570:	defw l5570_fin,5570		;9fdd   5570
	defb 0b4h,020h,023h,013h	;9fe1   CLOSE #2
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;9fe6   5580
	defb 08eh	;9fea   RETURN
	defb 000h
l5580_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;9fec   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;9ff0   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a006   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a00a   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5615:	defw l5615_fin,5615		;a023   5615
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a027   INPUT#2,NA$
	defb 000h
l5615_fin:
l5620:	defw l5620_fin,5620		;a02f   5620
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a033   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a04b
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a064   5630
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a068   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;a080
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a096   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h	;a09a   INPUT#2,H(17),H(18),H(19),H(20),H(21),H(22),H(23),H(24)
	defb 00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h	;a0b2
	defb 00fh,018h,029h	;a0ca
	defb 000h
l5640_fin:

; Lee las ultimas variables, los mandos y el planeta
l5650:	defw l5650_fin,5650		;a0ce   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h	;a0d2   INPUT#2,H(25),H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h	;a0ea
	defb 00fh,020h,029h,02ch,048h,028h,00fh,021h,029h	;a102
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a10c   5660
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;a110   INPUT#2,T1,T2,M4
	defb 000h
l5660_fin:

; Lee la partida del disco de la memoria
l5670:	defw l5670_fin,5670		;a11d   5670
	defb 0b4h,020h,023h,013h	;a121   CLOSE #2
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;a126   5680
	defb 08eh	;a12a   RETURN
	defb 000h
l5680_fin:

; La partida, al disco de verdad
l5700:	defw l5700_fin,5700		;a12c   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;a130   '●●●● DISK SAVE
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;a142   5705
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;a146   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;a15e
	defb 000h
l5705_fin:
l5706:	defw l5706_fin,5706		;a168   5706
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;a16c   ON ERROR GOTO 5800
	defb 000h
l5706_fin:
l5710:	defw l5710_fin,5710		;a176   5710
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;a17a   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;a189   5715
	defb 091h,023h,013h,02ch,04eh,041h,024h	;a18d   PRINT#2,NA$
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;a195   5720
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;a199   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;a1b1
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;a1ca   5730
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;a1ce   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;a1e6
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;a1fc   5740
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;a200   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;a218
	defb 00fh,018h,029h	;a230
	defb 000h
l5740_fin:

; Lo mismo, al disco de verdad
l5750:	defw l5750_fin,5750		;a234   5750
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;a238   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;a250
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;a268
	defb 000h
l5750_fin:
l5760:	defw l5760_fin,5760		;a272   5760
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,014h	;a276   PRINT#2,T1;T2;3
	defb 000h
l5760_fin:

; La partida, al disco de verdad
l5770:	defw l5770_fin,5770		;a282   5770
	defb 0b4h,020h,023h,013h	;a286   CLOSE #2
	defb 000h
l5770_fin:
l5780:	defw l5780_fin,5780		;a28b   5780
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a28f   ON ERROR GOTO 0:
	defb 08eh	;a299   RETURN
	defb 000h
l5780_fin:

; Fallo del disco: dice el numero y pregunta si se repite
l5800:	defw l5800_fin,5800		;a29b   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,031h	;a29f   '●●●● ERROR 1
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;a2af   5810
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;a2b3   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;a2cb
	defb 000h
l5810_fin:
;     Error de disco! / Numero de error
l5820:	defw l5820_fin,5820		;a2db   5820
	defb 051h,0efh,011h,03ah	;a2df   Q=0:
	defb 057h,0efh,012h,03ah	;a2e3   W=1:
	defb 051h,057h,0efh,012h,03ah	;a2e7   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;a2ec   GOSUB 3070
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;a2f2   5830
	defb 0a7h,020h,00eh,0d0h,016h	;a2f6   RESUME 5840
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;a2fc   5840
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;a300   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l5840_fin:
;     Lo intentamos otra vez?
l5850:	defw l5850_fin,5850		;a317   5850
	defb 051h,0efh,011h,03ah	;a31b   Q=0:
	defb 057h,0efh,014h,03ah	;a31f   W=3:
	defb 051h,057h,0efh,012h,03ah	;a323   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;a328   GOSUB 3070
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;a32e   5860
	defb 08dh,020h,00eh,044h,002h,03ah	;a332   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;a338   GOSUB 530
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;a33e   5870
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;a342   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,002h,017h	;a350    5890
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;a355   5880
	defb 089h,020h,00eh,0a8h,007h	;a359   GOTO 1960
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a35f   5890
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a363   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0b7h,007h	;a36d   GOTO 1975
	defb 000h
l5890_fin:

; Fallo del disco al salir: espera a que se meta el disco
l5900:	defw l5900_fin,5900		;a373   5900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;a377   '●●●● ERROR 2
	defb 000h
l5900_fin:
l5910:	defw l5910_fin,5910		;a387   5910
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;a38b   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;a3a3
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;a3bb
	defb 000h
l5910_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l5920:	defw l5920_fin,5920		;a3c5   5920
	defb 08dh,020h,00eh,0eah,00bh	;a3c9   GOSUB 3050
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;a3cf   5930
	defb 0a7h,020h,00eh,034h,017h	;a3d3   RESUME 5940
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;a3d9   5940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a3dd   FOR I=1 TO 100:
	defb 083h	;a3e8   NEXT
	defb 000h
l5940_fin:
l5950:	defw l5950_fin,5950		;a3ea   5950
	defb 041h,024h,0efh,0ech	;a3ee   A$=INKEY$
	defb 000h
l5950_fin:
l5960:	defw l5960_fin,5960		;a3f3   5960
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;a3f7   IF A$=CHR$(13) THEN
	defb 020h,00eh,052h,017h,020h	;a404    5970 
	defb 03ah,0a1h,020h,00eh,03eh,017h	;a409   ELSE 5950
	defb 000h
l5960_fin:
l5970:	defw l5970_fin,5970		;a410   5970
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;a414   IF INKEY$<>"" THEN
	defb 020h,00eh,052h,017h	;a41d    5970
	defb 000h
l5970_fin:
l5980:	defw l5980_fin,5980		;a422   5980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a426   LINE(16,161)-(239,192),0,BF
	defb 000h
l5980_fin:
l5990:	defw l5990_fin,5990		;a43c   5990
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;a440   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0a1h,009h	;a44a   GOTO 2465
	defb 000h
l5990_fin:

; Los colores
l8000:	defw l8000_fin,8000		;a450   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;a454   '●●●● NOMAL PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;a46d   8010
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;a471   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;a489
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;a4a1
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a4aa   8020
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a4ae   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a4c6
	defb 030h	;a4de
	defb 000h
l8020_fin:

; El dibujo del cursor
l8050:	defw l8050_fin,8050		;a4e0   8050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a4e4   '●●●● SPRITE DATA
	defb 000h
l8050_fin:

; El dibujo de la flecha y el del boton de seguir
l8060:	defw l8060_fin,8060		;a4f8   8060
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a4fc   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a515   8070
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;a519   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8070_fin:

; Frases de la tienda de piezas
l8150:	defw l8150_fin,8150		;a531   8150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;a535   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l8150_fin:
l8160:	defw l8160_fin,8160		;a549   8160
	defb 03ah,08fh,0e6h,083h,083h,020h,0cah,0dfh,0b0h,0c2h,0bch,0aeh,0afh,0cch,0dfh	;a54d   '♦♦ ハ゜ーツショッフ゜
	defb 000h
l8160_fin:
l8170:	defw l8170_fin,8170		;a55d   8170
	defb 084h,020h,022h,092h,0f7h,08fh,09ch,08ch,092h,021h,020h,092h,092h,0f3h,0e9h,096h,0deh,020h,091h,0f8h,0efh,09dh,0f6h,021h	;a561   DATA "いらっしゃい! いいものか゛ ありますよ!Rと゛れに しましょうか?E"
	defb 052h,0e4h,0deh,0fah,0e6h,020h,09ch,0efh,09ch,08eh,093h,096h,03fh,045h,022h	;a579
	defb 000h
l8170_fin:
;     Bienvenido! Tenemos cosas buenas! / Que le pongo?
l8180:	defw l8180_fin,8180		;a589   8180
	defb 084h,020h,022h,095h,097h,08ch,098h,09bh,0fdh,0a4h,09ah,0efh,0f8h,0efh,09dh,0e8h,094h,0a1h,052h,047h,04fh,04ch,044h,096h	;a58d   DATA "おきゃくさん、こまりますねえ。RGOLDか゛ たりませんよ。E"
	defb 0deh,020h,0e0h,0f8h,0efh,09eh,0fdh,0f6h,0a1h,045h,022h	;a5a5
	defb 000h
l8180_fin:
;     Me pone en un apuro, oiga. / No le llega el GOLD.
l8190:	defw l8190_fin,8190		;a5b1   8190
	defb 084h,020h,022h,0efh,0e0h,0deh,020h,096h,092h,0efh,09dh,096h,03fh,045h,022h,02ch,022h,0efh,0e0h,097h,0e3h,098h,0e0h,0deh	;a5b5   DATA "また゛ かいますか?E","またきてくた゛さい!E"
	defb 09bh,092h,021h,045h,022h	;a5cd
	defb 000h
l8190_fin:
;     Compra algo mas?
;     Vuelva otro dia!
l8200:	defw l8200_fin,8200		;a5d3   8200
	defb 084h,020h,022h,0efh,092h,0e4h,0deh,021h,045h,022h	;a5d7   DATA "まいと゛!E"
	defb 000h
l8200_fin:
;     Gracias!

; Frases del taller
l8250:	defw l8250_fin,8250		;a5e2   8250
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;a5e6   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;a5f7   8260
	defb 084h,020h,022h,09ch,08dh,093h,0f8h,096h,0fdh,0f8h,08eh,093h,09ch,0efh,09ch,0e0h,0a1h,052h,0efh,0e0h,097h,0e3h,098h,0e0h	;a5fb   DATA "しゅうりかんりょうしました。Rまたきてくた゛さい。E"
	defb 0deh,09bh,092h,0a1h,045h,022h	;a613
	defb 000h
l8260_fin:
;     Reparacion terminada. / Vuelva otro dia.
l8270:	defw l8270_fin,8270		;a61a   8270
	defb 084h,020h,022h,047h,04fh,04ch,044h,096h,0deh,020h,0e5h,092h,0e9h,0e5h,0f7h,0a4h,09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh	;a61e   DATA "GOLDか゛ ないのなら、しゅうりて゛きません。Rと゛うそ゛ おかえりくた゛さい。E"
	defb 09eh,0fdh,0a1h,052h,0e4h,0deh,093h,09fh,0deh,020h,095h,096h,094h,0f8h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;a636
	defb 000h
l8270_fin:
;     Si no tiene GOLD no se lo puedo reparar. / Haga el favor de marcharse.
l8280:	defw l8280_fin,8280		;a64d   8280
	defb 084h,020h,022h,091h,0e5h,0e0h,0e9h,020h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,0eah,020h,09ch,08dh,093h,0f8h,09dh,0f9h	;a651   DATA "あなたの モヒ゛ルシャーツは しゅうりするRひつようか゛ ありません。E"
	defb 052h,0ebh,0e2h,0f6h,093h,096h,0deh,020h,091h,0f8h,0efh,09eh,0fdh,0a1h,045h,022h	;a669
	defb 000h
l8280_fin:
;     A tu Mobile Shirts no le / hace falta reparacion.
l8285:	defw l8285_fin,8285		;a67a   8285
	defb 084h,020h,022h,0efh,0e0h,020h,097h,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;a67e   DATA "また きてくた゛さい。E"
	defb 000h
l8285_fin:
;     Vuelva otro dia.

; Frases de la policia
l8300:	defw l8300_fin,8300		;a68f   8300
	defb 03ah,08fh,0e6h,083h,083h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;a693   '♦♦ スヘ゜ースホ゜リス
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;a6a3   8310
	defb 084h,020h,022h,097h,0f0h,0eah,020h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,0e5h,092h,0f6h,0a1h,052h,09ch,08fh,096h,0f8h,020h	;a6a7   DATA "きみは ホ゜イントか゛ないよ。Rしっかり かせいて゛きなさい。E"
	defb 096h,09eh,092h,0e3h,0deh,097h,0e5h,09bh,092h,0a1h,045h,022h	;a6bf
	defb 000h
l8310_fin:
;     No tienes puntos. / Ponte a ganarlos de verdad.
l8320:	defw l8320_fin,8320		;a6cc   8320
	defb 084h,020h,022h,09ah,0deh,098h,0fbh,093h,09bh,0fdh,0a1h,045h,022h	;a6d0   DATA "こ゛くろうさん。E"
	defb 000h
l8320_fin:
;     Buen trabajo.
l8330:	defw l8330_fin,8330		;a6de   8330
	defb 084h,020h,022h,097h,0f0h,0eah,020h,09bh,092h,09ah,093h,0d7h,0ddh,0b8h,0e6h,0e0h,08fh,09ch,0e3h,092h,0f9h,0a1h,052h,09ah	;a6e2   DATA "きみは さいこうランクにたっしている。Rこれからも か゛んは゛りたまえ。E"
	defb 0fah,096h,0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;a6fa
	defb 000h
l8330_fin:
;     Ya tienes el rango mas alto. / Sigue asi.
l8340:	defw l8340_fin,8340		;a70c   8340
	defb 084h,020h,022h,097h,0f0h,0e9h,020h,0d7h,0ddh,0b8h,096h,0deh,020h,091h,096h,0deh,08fh,0e0h,0f6h,0a1h,052h,09ah,0fah,096h	;a710   DATA "きみの ランクか゛ あか゛ったよ。Rこれからも か゛んは゛りたまえ。E"
	defb 0f7h,0f3h,020h,096h,0deh,0fdh,0eah,0deh,0f8h,0e0h,0efh,094h,0a1h,045h,022h	;a728
	defb 000h
l8340_fin:
;     Has subido de rango. / Sigue asi.

; Lo que se vende. El Light Shield esta mal escrito: ライトシルート
l9000:	defw l9000_fin,9000		;a738   9000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,041h,04dh,045h	;a73c   '●●●● PARTS NAME
	defb 000h
l9000_fin:

; Las quince cosas que vende la tienda
l9010:	defw l9010_fin,9010		;a74f   9010
	defb 084h,020h,0cbh,0afh,0c4h,0b6h,0deh,0ddh,02ch,0dah,0b2h,0b6h,0deh,0ddh,02ch,0c0h,0deh,0cch,0deh,0d9h,0d7h,0b2h,0cch,0d9h	;a753   DATA ヒットカ゛ン,レイカ゛ン,タ゛フ゛ルライフル,シャーフ゜ソート゛,クイックカッター
	defb 02ch,0bch,0ach,0b0h,0cch,0dfh,0bfh,0b0h,0c4h,0deh,02ch,0b8h,0b2h,0afh,0b8h,0b6h,0afh,0c0h,0b0h	;a76b
	defb 000h
l9010_fin:
;     Hit Gun
;     Ray Gun
;     Double Rifle
;     Sharp Sword
;     Quick Cutter
l9020:	defw l9020_fin,9020		;a77f   9020
	defb 084h,020h,0dah,0b0h,0bbh,0deh,0b0h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch,0bch,0deh,0aah,0c8h,0d7h,0d9h,0b1h,0b0h,0cfh,0b0h	;a783   DATA レーサ゛ートマホーク,シ゛ェネラルアーマー
	defb 000h
l9020_fin:
;     Laser Tomahawk
;     General Armor
l9030:	defw l9030_fin,9030		;a79b   9030
	defb 084h,020h,0bch,0afh,0b8h,0b1h,0b0h,0cfh,0b0h,02ch,0b8h,0deh,0dah,0b0h,0c4h,0b1h,0b0h,0cfh,0b0h,02ch,0bdh,0d3h,0b0h,0d9h	;a79f   DATA シックアーマー,ク゛レートアーマー,スモールシールト゛,スクウェアシールト゛
	defb 0bch,0b0h,0d9h,0c4h,0deh,02ch,0bdh,0b8h,0b3h,0aah,0b1h,0bch,0b0h,0d9h,0c4h,0deh	;a7b7
	defb 000h
l9030_fin:
;     Thick Armor
;     Great Armor
;     Small Shield
;     Square Shield
l9040:	defw l9040_fin,9040		;a7c8   9040
	defb 084h,020h,0d3h,0cbh,0deh,0d9h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0dbh,0ddh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0b8h,0b2h	;a7cc   DATA モヒ゛ルシールト゛,ロンク゛エンシ゛ン,クイックエンシ゛ン,ナオルセ゛
	defb 0afh,0b8h,0b4h,0ddh,0bch,0deh,0ddh,02ch,0c5h,0b5h,0d9h,0beh,0deh	;a7e4
	defb 000h
l9040_fin:
;     Mobile Shield
;     Long Engine
;     Quick Engine
;     Naoruze ("Te arreglo!")

; Los precios
l9060:	defw l9060_fin,9060		;a7f2   9060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,047h,04fh,04ch,044h,053h	;a7f6   '●●●● PARTS GOLDS
	defb 000h
l9060_fin:
l9070:	defw l9070_fin,9070		;a80a   9070
	defb 084h,020h,031h,030h,030h,02ch,032h,030h,030h,02ch,035h,030h,030h,030h,02ch,035h,030h,02ch,031h,030h,030h,02ch,035h,030h	;a80e   DATA 100,200,5000,50,100,500,100
	defb 030h,02ch,031h,030h,030h	;a826
	defb 000h
l9070_fin:

; Los precios de la segunda pagina y del final de la primera
l9080:	defw l9080_fin,9080		;a82c   9080
	defb 084h,020h,035h,030h,030h,02ch,034h,030h,030h,030h,02ch,031h,030h,030h,02ch,031h,030h,030h,030h,02ch,036h,030h,030h,030h	;a830   DATA 500,4000,100,1000,6000,200,9800,100
	defb 02ch,032h,030h,030h,02ch,039h,038h,030h,030h,02ch,031h,030h,030h	;a848
	defb 000h
l9080_fin:

; De que clase es cada cosa
l9090:	defw l9090_fin,9090		;a856   9090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,055h,04dh,042h,045h,052h,020h,020h,020h,031h	;a85a   '●●●● PARTS NUMBER   1:GUN 2:SHORD 3:ARM 4:SHILD 5:EN 6:OPT
	defb 03ah,047h,055h,04eh,020h,032h,03ah,053h,048h,04fh,052h,044h,020h,033h,03ah,041h,052h,04dh,020h,034h,03ah,053h,048h,049h	;a872
	defb 04ch,044h,020h,035h,03ah,045h,04eh,020h,036h,03ah,04fh,050h,054h	;a88a
	defb 000h
l9090_fin:
l9100:	defw l9100_fin,9100		;a898   9100
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,032h,02ch,032h,02ch,032h,02ch,033h	;a89c   DATA 1,1,1,2,2,2,3
	defb 000h
l9100_fin:

; Que es cada cosa: 1 arma, 2 espada, 3 armadura, 4 escudo, 5 motor, 6 reparacion
l9110:	defw l9110_fin,9110		;a8ac   9110
	defb 084h,020h,033h,02ch,033h,02ch,034h,02ch,034h,02ch,034h,02ch,035h,02ch,035h,02ch,036h	;a8b0   DATA 3,3,4,4,4,5,5,6
	defb 000h
l9110_fin:

; Fuerza, multiplicador y numero de cada cosa
l9120:	defw l9120_fin,9120		;a8c2   9120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,050h,04fh,057h,045h,052h	;a8c6   '●●●● PARTS POWER
	defb 000h
l9120_fin:
l9130:	defw l9130_fin,9130		;a8da   9130
	defb 084h,020h,032h,038h,030h,02ch,030h,02ch,032h,02ch,020h,033h,034h,030h,02ch,030h,02ch,033h,02ch,020h,038h,030h,030h,02ch	;a8de   DATA 280,0,2, 340,0,3, 800,0,8, 200,0,1, 260,0,2, 440,0,4, 20,0,1
	defb 030h,02ch,038h,02ch,020h,032h,030h,030h,02ch,030h,02ch,031h,02ch,020h,032h,036h,030h,02ch,030h,02ch,032h,02ch,020h,034h	;a8f6
	defb 034h,030h,02ch,030h,02ch,034h,02ch,020h,032h,030h,02ch,030h,02ch,031h	;a90e
	defb 000h
l9130_fin:

; Por cada cosa: su fuerza o su defensa, su correccion y su numero
l9140:	defw l9140_fin,9140		;a91d   9140
	defb 084h,020h,035h,030h,02ch,030h,02ch,032h,02ch,020h,031h,038h,030h,02ch,030h,02ch,034h,02ch,020h,033h,030h,02ch,030h,02ch	;a921   DATA 50,0,2, 180,0,4, 30,0,1, 80,0,3, 240,0,5, 2,0,2, 4,0,4, 5,0,0
	defb 031h,02ch,020h,038h,030h,02ch,030h,02ch,033h,02ch,020h,032h,034h,030h,02ch,030h,02ch,035h,02ch,020h,032h,02ch,030h,02ch	;a939
	defb 032h,02ch,020h,034h,02ch,030h,02ch,034h,02ch,020h,035h,02ch,030h,02ch,030h	;a951
	defb 000h
l9140_fin:

; Los rangos
l9200:	defw l9200_fin,9200		;a961   9200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,04bh	;a965   '●●●● RANK
	defb 000h
l9200_fin:
l9210:	defw l9210_fin,9210		;a972   9210
	defb 084h,020h,022h,0c9h,0b0h,0cfh,0d9h,020h,020h,022h,02ch,022h,0d0h,0c4h,0deh,0d9h,020h,020h,022h,02ch,022h,0b1h,0afh,0cah	;a976   DATA "ノーマル  ","ミト゛ル  ","アッハ゜ー ","エクセレント"
	defb 0dfh,0b0h,020h,022h,02ch,022h,0b4h,0b8h,0beh,0dah,0ddh,0c4h,022h	;a98e
	defb 000h
l9210_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Lo que se dice en el castillo
l9250:	defw l9250_fin,9250		;a99c   9250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b5h,0bch,0dbh	;a9a0   '●●●● オシロ
	defb 000h
l9250_fin:
l9260:	defw l9260_fin,9260		;a9ac   9260
	defb 084h,020h,022h,09ah,09ah,096h,0f7h,09bh,097h,0eah,020h,0e4h,095h,0fah,0e7h,09fh,0deh,0a1h,045h,022h	;a9b0   DATA "ここからさきは とおれぬそ゛。E"
	defb 000h
l9260_fin:
;     De aqui no se pasa.
l9270:	defw l9270_fin,9270		;a9c5   9270
	defb 084h,020h,022h,0e0h,0e0h,0deh,092h,0efh,020h,09ch,0deh,08eh,093h,095h,093h,09bh,0efh,0eah,020h,0f9h,09dh,0e3h,0deh,09dh	;a9c9   DATA "たた゛いま し゛ょうおうさまは るすて゛す。Rきっと めのひ゛ょうきか゛ なおられたのて゛Rおて゛かけになったのて゛しょう。E"
	defb 0a1h,052h,097h,08fh,0e4h,020h,0f2h,0e9h,0ebh,0deh,08eh,093h,097h,096h,0deh,020h,0e5h,095h,0f7h,0fah,0e0h,0e9h,0e3h,0deh	;a9e1
	defb 052h,095h,0e3h,0deh,096h,099h,0e6h,0e5h,08fh,0e0h,0e9h,0e3h,0deh,09ch,08eh,093h,0a1h,045h,022h	;a9f9
	defb 000h
l9270_fin:
;     La reina no esta. / Se le habra curado la vista / y habra salido.
l9280:	defw l9280_fin,9280		;aa0d   9280
	defb 084h,020h,022h,091h,08fh,0a4h,09fh,0fah,0eah,020h,095h,093h,099h,0e9h,0cdh,0dfh,0ddh,0c0h,0deh,0ddh,0c4h,0e3h,0deh,0eah	;aa11   DATA "あっ、それは おうけのヘ゜ンタ゛ントて゛は・・・。Rあなたか゛ おうけのかたとは しりませんて゛した。E"
	defb 0a5h,0a5h,0a5h,0a1h,052h,091h,0e5h,0e0h,096h,0deh,020h,095h,093h,099h,0e9h,096h,0e0h,0e4h,0eah,020h,09ch,0f8h,0efh,09eh	;aa29
	defb 0fdh,0e3h,0deh,09ch,0e0h,0a1h,045h,022h	;aa41
	defb 000h
l9280_fin:
;     Ese es el colgante de la familia real...! / No sabia que fuera usted de la familia.
l9290:	defw l9290_fin,9290		;aa4a   9290
	defb 084h,020h,022h,09fh,0fah,0e3h,0deh,0eah,0a4h,09ch,0deh,08eh,093h,095h,093h,09bh,0efh,0e9h,095h,0edh,0f4h,0efh,0e3h,0deh	;aa4e   DATA "それて゛は、し゛ょうおうさまのおへやまて゛Rあんないします。 と゛うそ゛こちらへ。E"
	defb 052h,091h,0fdh,0e5h,092h,09ch,0efh,09dh,0a1h,020h,0e4h,0deh,093h,09fh,0deh,09ah,0e1h,0f7h,0edh,0a1h,045h,022h	;aa66
	defb 000h
l9290_fin:
;     Le acompanio a los aposentos / de la reina. Por aqui.
l9300:	defw l9300_fin,9300		;aa7d   9300
	defb 084h,020h,022h,09ah,0e9h,0cdh,0dfh,0ddh,0c0h,0deh,0ddh,0c4h,0eah,020h,091h,0e6h,0e9h,0f3h,0e9h,0e3h,0deh,0eah,03fh,052h	;aa81   DATA "このヘ゜ンタ゛ントは あにのものて゛は?Rそうて゛すか、あにか゛ これをあなたに・・・。E"
	defb 09fh,093h,0e3h,0deh,09dh,096h,0a4h,091h,0e6h,096h,0deh,020h,09ah,0fah,086h,091h,0e5h,0e0h,0e6h,0a5h,0a5h,0a5h,0a1h,045h	;aa99
	defb 022h	;aab1
	defb 000h
l9300_fin:
;     No es este el colgante de mi hermano? / Ya veo: te lo ha dado el...
l9310:	defw l9310_fin,9310		;aab3   9310
	defb 084h,020h,022h,09fh,0e9h,0e4h,097h,0a4h,0cdh,0dfh,0ddh,0c0h,0deh,0ddh,0c4h,096h,0deh,020h,096h,096h,0deh,0f4h,092h,0e0h	;aab7   DATA "そのとき、ヘ゜ンタ゛ントか゛ かか゛やいたE"
	defb 045h,022h	;aacf
	defb 000h
l9310_fin:
;     En ese momento, el colgante brillo
l9320:	defw l9320_fin,9320		;aad2   9320
	defb 084h,020h,022h,091h,08fh,021h,020h,0f2h,0a4h,0f2h,096h,0deh,020h,0e5h,095h,08fh,0e3h,092h,0f9h,0fch,021h,052h,097h,08fh	;aad6   DATA "あっ! め、めか゛ なおっているわ!Rきっと、いまのひかりの おかけ゛た゛わ!Rありか゛とうこ゛さ゛います。E"
	defb 0e4h,0a4h,092h,0efh,0e9h,0ebh,096h,0f8h,0e9h,020h,095h,096h,099h,0deh,0e0h,0deh,0fch,021h,052h,091h,0f8h,096h,0deh,0e4h	;aaee
	defb 093h,09ah,0deh,09bh,0deh,092h,0efh,09dh,0a1h,045h,022h	;ab06
	defb 000h
l9320_fin:
;     Ah! Mis ojos se han curado! / Ha sido esa luz, seguro! / Muchas gracias.
l9330:	defw l9330_fin,9330		;ab12   9330
	defb 084h,020h,022h,095h,0fah,092h,0e6h,0a4h,0d8h,0cch,0dah,0b8h,0bch,0aeh,0ddh,086h,091h,099h,0deh,0efh,09ch,08eh,093h,0a1h	;ab16   DATA "おれいに、リフレクションをあけ゛ましょう。Rこれか゛あれは゛、うちゅうのヘソに はいれます。E"
	defb 052h,09ah,0fah,096h,0deh,091h,0fah,0eah,0deh,0a4h,093h,0e1h,08dh,093h,0e9h,0cdh,0bfh,0e6h,020h,0eah,092h,0fah,0efh,09dh	;ab2e
	defb 0a1h,045h,022h	;ab46
	defb 000h
l9330_fin:
;     Como agradecimiento te doy el Reflection. / Con el se puede entrar en el Ombligo del Espacio.
l9340:	defw l9340_fin,9340		;ab4a   9340
	defb 084h,020h,022h,0fch,0e0h,09ch,0e6h,0e3h,0deh,097h,0f9h,0e9h,0eah,0a4h,09ah,09ah,0efh,0e3h,0deh,0e3h,0deh,09dh,0a1h,052h	;ab4e   DATA "わたしにて゛きるのは、ここまて゛て゛す。Rか゛んは゛ってくた゛さい。E"
	defb 096h,0deh,0fdh,0eah,0deh,08fh,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;ab66
	defb 000h
l9340_fin:
;     No puedo hacer mas por ti. / Mucho animo.

; Lo que cuentan en el bar
l9350:	defw l9350_fin,9350		;ab76   9350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;ab7a   '●●●● サカハ゛
	defb 000h
l9350_fin:
l9360:	defw l9360_fin,9360		;ab87   9360
	defb 084h,020h,022h,09dh,0efh,0e5h,092h,096h,0deh,0a4h,0b1h,0d9h,0b6h,0d8h,09eh,092h,0e9h,09ch,0deh,08eh,093h,0eeh,093h,0eah	;ab8b   DATA "すまないか゛、アルカリせいのし゛ょうほうはRなにもはいってないね。E"
	defb 052h,0e5h,0e6h,0f3h,0eah,092h,08fh,0e3h,0e5h,092h,0e8h,0a1h,045h,022h	;aba3
	defb 000h
l9360_fin:
;     Lo siento, de Alcali no me ha llegado / ninguna noticia.
l9670:	defw l9670_fin,9670		;abb2   9670
	defb 084h,020h,022h,0eeh,0fdh,0e9h,09dh,093h,09ch,0deh,0e2h,0efh,094h,0e6h,0a4h,0b1h,0d9h,0b6h,0d8h,09eh,092h,0e9h,0e1h,096h	;abb6   DATA "ほんのすうし゛つまえに、アルカリせいのちかくて゛Rて゛かいせんかんをみたせ゛。E"
	defb 098h,0e3h,0deh,052h,0e3h,0deh,096h,092h,09eh,0fdh,096h,0fdh,086h,0f0h,0e0h,09eh,0deh,0a1h,045h,022h	;abce
	defb 000h
l9670_fin:
;     Hace solo unos dias vi una nave de guerra / enorme cerca de Alcali.
l9680:	defw l9680_fin,9680		;abe3   9680
	defb 084h,020h,022h,0b5h,0afh,0c4h,09eh,092h,0e9h,0e4h,0deh,093h,098h,0e2h,0e6h,0eah,0a4h,0bch,0b0h,0b6h,0b0h,0e4h,092h,093h	;abe7   DATA "オットせいのと゛うくつには、シーカーというRたんちきか゛あるらしい。E"
	defb 052h,0e0h,0fdh,0e1h,097h,096h,0deh,091h,0f9h,0f7h,09ch,092h,0a1h,045h,022h	;abff
	defb 000h
l9680_fin:
;     Dicen que en la cueva de Otto hay / un detector que se llama Seeker.
l9690:	defw l9690_fin,9690		;ac0f   9690
	defb 084h,020h,022h,097h,092h,0e0h,020h,0eah,0e5h,09ch,0e0h,0deh,096h,0deh,0a4h,09ah,0e9h,0eeh,09ch,0e9h,09ch,0deh,08eh,093h	;ac13   DATA "きいた はなした゛か゛、このほしのし゛ょうおうはRめか゛たれさか゛るひ゛ょうきに かかっているんた゛と。Rかわいそうによう。E"
	defb 095h,093h,0eah,052h,0f2h,096h,0deh,0e0h,0fah,09bh,096h,0deh,0f9h,0ebh,0deh,08eh,093h,097h,0e6h,020h,096h,096h,08fh,0e3h	;ac2b
	defb 092h,0f9h,0fdh,0e0h,0deh,0e4h,0a1h,052h,096h,0fch,092h,09fh,093h,0e6h,0f6h,093h,0a1h,045h,022h	;ac43
	defb 000h
l9690_fin:
;     Me han contado que la reina de este planeta / tiene la enfermedad de los ojos caidos. / Pobrecilla.

; Baja la musica poco a poco y la calla
l9800:	defw l9800_fin,9800		;ac57   9800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;ac5b   '●●●● SOUND OFF
	defb 000h
l9800_fin:
l9810:	defw l9810_fin,9810		;ac6d   9810
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;ac71   _MGSND(4,128,32)
	defb 000h
l9810_fin:
l9820:	defw l9820_fin,9820		;ac81   9820
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;ac85   FOR I=1 TO 600:
	defb 083h	;ac91   NEXT
	defb 000h
l9820_fin:
l9830:	defw l9830_fin,9830		;ac93   9830
	defb 05fh,043h,04ch,052h,053h,044h	;ac97   _CLRSD
	defb 000h
l9830_fin:
l9840:	defw l9840_fin,9840		;ac9e   9840
	defb 08eh	;aca2   RETURN
	defb 000h
l9840_fin:

; No hay mas lineas
	defw 00000h		;aca4
