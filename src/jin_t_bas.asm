; RANDAR II - MSX2 (COMPILE, 1989) - JIN-T.BAS: el pueblo de Jin, 396 lineas
; Es el fichero JIN-T.BAS. El mismo programa, solo en texto: src/jin_t.bas. Generado por tools/programa.py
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


; El pueblo del planeta Jin, en el otro universo
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ JIN-T.BAS ]
	defb 05bh,020h,04ah,049h,04eh,02dh,054h,02eh,042h,041h,053h,020h,05dh	;8043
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

; Los tres dibujos del pueblo
l81:	defw l81_fin,81		;807c   81
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8080   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,04ah,049h,04eh,031h,02eh,043h,04fh,04dh,022h,02ch,053h	;8088   BLOAD "T-JIN1.COM",S
	defb 000h
l81_fin:
l82:	defw l82_fin,82		;8099   82
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;809d   _BIRON(3,0,1,0)
	defb 000h
l82_fin:
l83:	defw l83_fin,83		;80ad   83
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80b1   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,04ah,049h,04eh,032h,02eh,043h,04fh,04dh,022h,02ch,053h	;80b9   BLOAD "T-JIN2.COM",S
	defb 000h
l83_fin:
l84:	defw l84_fin,84		;80ca   84
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;80ce   _BIRON(3,0,2,0)
	defb 000h
l84_fin:
l85:	defw l85_fin,85		;80de   85
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;80e2   SETPAGE,3:
	defb 0cfh,020h,022h,054h,02dh,04ah,049h,04eh,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,041h	;80ea   BLOAD "T-JIN3.COM",S,&H4100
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
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;8205   _SOUT(&HA,0)
	defb 000h
l360_fin:

; El menu de los sitios. Con el profesor rescatado hay uno mas: el laboratorio
l400:	defw l400_fin,400		;8212   400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,04dh,041h,04eh,044h	;8216   '●●●● COMMAND
	defb 000h
l400_fin:
l405:	defw l405_fin,405		;8226   405
	defb 041h,0efh,0ddh,028h,011h,029h	;822a   A=USR(0)
	defb 000h
l405_fin:
l406:	defw l406_fin,406		;8231   406
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;8235   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;824d
	defb 000h
l406_fin:
l410:	defw l410_fin,410		;8253   410
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;8257   COPY(72,16)-(167,87),0 TO (140,108),2
	defb 02ch,00fh,06ch,029h,02ch,013h	;826f
	defb 000h
l410_fin:
l415:	defw l415_fin,415		;8276   415
	defb 0d6h,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;827a   COPY(152,0)-(247,63),3 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;8292
	defb 000h
l415_fin:

; La flecha, en la primera opcion
l420:	defw l420_fin,420		;8298   420
	defb 059h,044h,0efh,018h,03ah	;829c   YD=7:
	defb 059h,0efh,012h,03ah	;82a1   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;82a5   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l420_fin:

; Se elige con los cursores
l430:	defw l430_fin,430		;82bc   430
	defb 08dh,020h,00eh,0c4h,013h	;82c0   GOSUB 5060
	defb 000h
l430_fin:
l435:	defw l435_fin,435		;82c6   435
	defb 08dh,020h,00eh,088h,013h	;82ca   GOSUB 5000
	defb 000h
l435_fin:
l440:	defw l440_fin,440		;82d0   440
	defb 08bh,020h,054h,033h,020h,0dah	;82d4   IF T3 THEN
	defb 020h,00eh,0c2h,001h,020h	;82da    450 
	defb 03ah,0a1h,020h,00eh,0aeh,001h	;82df   ELSE 430
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;82e6   450
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;82ea   IF T3=2 THEN
	defb 020h,00eh,0aeh,001h	;82f2    430
	defb 000h
l450_fin:

; Salvo en las dos salidas, cierra el menu
l460:	defw l460_fin,460		;82f7   460
	defb 08dh,020h,00eh,012h,002h,03ah	;82fb   GOSUB 530:
	defb 08bh,020h,059h,0eeh,016h,020h,0dah	;8301   IF Y>5 THEN
	defb 020h,00eh,0d6h,001h	;8308    470
	defb 000h
l460_fin:

; A la tienda que sea
l465:	defw l465_fin,465		;830d   465
	defb 041h,0efh,0ddh,028h,011h,029h	;8311   A=USR(0)
	defb 000h
l465_fin:

; Siete opciones: tienda, puntos, policia, taller, hotel, puerto y campo
l470:	defw l470_fin,470		;8318   470
	defb 095h,020h,059h,020h,089h,020h,00eh,0e8h,003h,02ch,00eh,0dch,005h,02ch,00eh,0a4h,006h,02ch,00eh,028h,00ah,02ch,00eh,06ch	;831c   ON Y GOTO 1000,1500,1700,2600,1900,2400,2500
	defb 007h,02ch,00eh,060h,009h,02ch,00eh,0c4h,009h	;8334
	defb 000h
l470_fin:

; No se llega nunca
l500:	defw l500_fin,500		;833e   500
	defb 089h,020h,00eh,0f4h,001h	;8342   GOTO 500
	defb 000h
l500_fin:

; Cierra el menu y limpia el texto
l530:	defw l530_fin,530		;8348   530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;834c   '●●●● COM CLOSE
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;835e   540
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8362   PUTSPRITE 0,(0,215)
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;836e   550
	defb 0d6h,028h,00fh,08ch,02ch,00fh,06ch,029h,0f2h,028h,00fh,0ebh,02ch,00fh,0b3h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h	;8372   COPY(140,108)-(235,179),2 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;838a
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8391   560
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8395   LINE(16,161)-(239,192),0,BF
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;83ab   570
	defb 08eh	;83af   RETURN
	defb 000h
l570_fin:

; El recuadro de SI o NO
l580:	defw l580_fin,580		;83b1   580
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;83b5   '●●●● COM [Y/N]
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;83c7   590
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;83cb   COPY(72,16)-(167,87),0 TO (140,108),2
	defb 02ch,00fh,06ch,029h,02ch,013h	;83e3
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;83ea   600
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,057h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,04ch	;83ee   COPY(160,64)-(199,87),3 TO (76,16),0:
	defb 02ch,00fh,010h,029h,02ch,011h,03ah	;8406
	defb 059h,0efh,012h	;840d   Y=1
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;8411   610
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8415   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;842c   620
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8430   ST=STICK(0) OR STICK(1)
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8441   630
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;8445   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;8453    Y=1:
	defb 089h,020h,00eh,062h,002h	;8458   GOTO 610
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;845e   640
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;8462   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8470    Y=2:
	defb 089h,020h,00eh,062h,002h	;8475   GOTO 610
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;847b   650
	defb 08dh,020h,00eh,088h,013h	;847f   GOSUB 5000
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8485   660
	defb 08bh,020h,054h,033h,020h,0dah	;8489   IF T3 THEN
	defb 020h,08eh	;848f    RETURN
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;8492   670
	defb 089h,020h,00eh,06ch,002h	;8496   GOTO 620
	defb 000h
l670_fin:

; Espera una tecla o un rato, y otra vez al menu. FALLO: pone STIRG en vez de STRIG, asi que el boton del mando no cuenta
l700:	defw l700_fin,700		;849c   700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;84a0   '●●●● HIT STRIG OR STICK TO MAIN COM
	defb 043h,04bh,020h,054h,04fh,020h,04dh,041h,049h,04eh,020h,043h,04fh,04dh	;84b8
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;84c7   710
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;84cb   FOR I=1 TO 50:
	defb 083h	;84d6   NEXT
	defb 000h
l710_fin:
l715:	defw l715_fin,715		;84d8   715
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;84dc   FOR I=1 TO 200
	defb 000h
l715_fin:
l720:	defw l720_fin,720		;84e7   720
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;84eb   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,0eeh,002h	;84ff    750
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8504   730
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;8508   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,0eeh,002h	;851c    750
	defb 000h
l730_fin:
l735:	defw l735_fin,735		;8521   735
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;8525   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,0eeh,002h	;8536    750
	defb 000h
l735_fin:
l740:	defw l740_fin,740		;853b   740
	defb 083h	;853f   NEXT
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8541   750
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8545   LINE(16,161)-(239,192),0,BF
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;855b   760
	defb 089h,020h,00eh,090h,001h	;855f   GOTO 400
	defb 000h
l760_fin:

; Lo mismo, pero vuelve a quien llamo. Con el mismo STIRG
l800:	defw l800_fin,800		;8565   800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,048h,049h,054h,020h,053h,054h,052h,049h,047h,020h,04fh,052h,020h,053h,054h,049h	;8569   '●●●● HIT STRIG OR STICK TO RETURN
	defb 043h,04bh,020h,054h,04fh,020h,052h,045h,054h,055h,052h,04eh	;8581
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;858e   810
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8592   FOR I=1 TO 50:
	defb 083h	;859d   NEXT
	defb 000h
l810_fin:
l815:	defw l815_fin,815		;859f   815
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h	;85a3   FOR I=1 TO 200
	defb 000h
l815_fin:
l820:	defw l820_fin,820		;85ae   820
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,053h,054h,049h,052h,047h,028h,012h,029h,020h,0dah	;85b2   IF STRIG(0) OR STIRG(1) THEN
	defb 020h,00eh,052h,003h	;85c6    850
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;85cb   830
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0f7h,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;85cf   IF STRIG(3) OR INKEY$=CHR$(13) THEN
	defb 020h,00eh,052h,003h	;85e3    850
	defb 000h
l830_fin:
l835:	defw l835_fin,835		;85e8   835
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h,020h,0dah	;85ec   IF STICK(0) OR STICK(1) THEN
	defb 020h,00eh,052h,003h	;85fd    850
	defb 000h
l835_fin:
l840:	defw l840_fin,840		;8602   840
	defb 083h	;8606   NEXT
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8608   850
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h,03ah	;860c   LINE(16,161)-(239,192),0,BF:
	defb 041h,0efh,0ddh,028h,011h,029h	;8622   A=USR(0)
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8629   860
	defb 08eh	;862d   RETURN
	defb 000h
l860_fin:

; La chatarreria: lo mejor y lo mas caro
l1000:	defw l1000_fin,1000		;862f   1000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0bch,0deh,0ach,0ddh,0b8h,020h,0bch,0aeh,0afh,0cch,0dfh	;8633   '●●●●  シ゛ャンク ショッフ゜
	defb 000h
l1000_fin:
l1005:	defw l1005_fin,1005		;8648   1005
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;864c   COPY(80,0)-(143,63),1 TO (40,48),0
	defb 00fh,030h,029h,02ch,011h	;8664
	defb 000h
l1005_fin:
l1010:	defw l1010_fin,1010		;866a   1010
	defb 041h,0efh,016h,03ah	;866e   A=5:
	defb 054h,04ah,0efh,011h	;8672   TJ=0
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8677   1020
	defb 08ch,020h,00eh,0e0h,01fh	;867b   RESTORE 8160
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8681   1030
	defb 08dh,020h,00eh,0b8h,00bh	;8685   GOSUB 3000
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;868b   1040
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;868f   B$=ME$(1)
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8699   1050
	defb 08dh,020h,00eh,0eah,00bh	;869d   GOSUB 3050
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;86a3   1060
	defb 050h,0efh,012h,03ah	;86a7   P=1:
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0f5h,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;86ab   COPY(72,16)-(245,103),0 TO (0,96),2
	defb 00fh,060h,029h,02ch,013h	;86c3
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;86c9   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,097h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;86cd   COPY(0,0)-(151,71),3 TO (72,16),0:
	defb 010h,029h,02ch,011h,03ah	;86e5
	defb 059h,044h,0efh,019h	;86ea   YD=8
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;86ef   1080
	defb 059h,0efh,012h,03ah	;86f3   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;86f7   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l1080_fin:
l1085:	defw l1085_fin,1085		;870e   1085
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8712   FOR I=1 TO 100:
	defb 083h	;871d   NEXT
	defb 000h
l1085_fin:
l1090:	defw l1090_fin,1090		;871f   1090
	defb 08dh,020h,00eh,0c4h,013h	;8723   GOSUB 5060
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;8729   1100
	defb 08dh,020h,00eh,088h,013h	;872d   GOSUB 5000
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;8733   1110
	defb 08bh,020h,054h,033h,020h,0dah	;8737   IF T3 THEN
	defb 020h,00eh,060h,004h,020h	;873d    1120 
	defb 03ah,0a1h,020h,00eh,042h,004h	;8742   ELSE 1090
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;8749   1120
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;874d   IF T3=2 THEN
	defb 020h,00eh,07eh,004h	;8755    1150
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;875a   1130
	defb 08bh,020h,059h,0efh,019h,020h,0f6h,020h,050h,0efh,012h,020h,0dah	;875e   IF Y=8 AND P=1 THEN
	defb 020h,00eh,074h,004h,020h	;876b    1140 
	defb 03ah,0a1h,020h,00eh,09ch,004h	;8770   ELSE 1180
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;8777   1140
	defb 0d6h,028h,011h,02ch,00fh,098h,029h,0f2h,028h,00fh,0abh,02ch,00fh,0a9h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;877b   COPY(0,152)-(171,169),2 TO (72,72),0
	defb 00fh,048h,029h,02ch,011h	;8793
	defb 000h
l1140_fin:
l1141:	defw l1141_fin,1141		;8799   1141
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,09fh,02ch,00fh,087h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch	;879d   COPY(0,72)-(159,135),3 TO (72,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;87b5
	defb 050h,0efh,013h,03ah	;87bb   P=2:
	defb 059h,044h,0efh,018h	;87bf   YD=7
	defb 000h
l1141_fin:
l1145:	defw l1145_fin,1145		;87c4   1145
	defb 089h,020h,00eh,038h,004h	;87c8   GOTO 1080
	defb 000h
l1145_fin:
l1150:	defw l1150_fin,1150		;87ce   1150
	defb 095h,020h,050h,020h,089h,020h,00eh,088h,004h,02ch,00eh,092h,004h	;87d2   ON P GOTO 1160,1170
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;87e0   1160
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;87e4   PUTSPRITE 0,(0,215)
	defb 000h
l1160_fin:
l1161:	defw l1161_fin,1161		;87f0   1161
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,0abh,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;87f4   COPY(0,96)-(171,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;880c
	defb 000h
l1161_fin:
l1165:	defw l1165_fin,1165		;8812   1165
	defb 051h,0efh,011h,03ah	;8816   Q=0:
	defb 057h,0efh,013h,03ah	;881a   W=2:
	defb 051h,057h,0efh,012h,03ah	;881e   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;8823   B$=ME$(4):
	defb 08dh,020h,00eh,0feh,00bh	;882d   GOSUB 3070
	defb 000h
l1165_fin:
l1166:	defw l1166_fin,1166		;8833   1166
	defb 089h,020h,00eh,0bch,002h	;8837   GOTO 700
	defb 000h
l1166_fin:
l1170:	defw l1170_fin,1170		;883d   1170
	defb 0d6h,028h,00fh,098h,02ch,00fh,060h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0a9h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,0e0h	;8841   COPY(152,96)-(159,169),2 TO (224,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8859
	defb 000h
l1170_fin:
l1172:	defw l1172_fin,1172		;8860   1172
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,097h,02ch,00fh,047h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,048h,02ch,00fh	;8864   COPY(0,0)-(151,71),3 TO (72,16),0:
	defb 010h,029h,02ch,011h,03ah	;887c
	defb 050h,0efh,012h,03ah	;8881   P=1:
	defb 059h,044h,0efh,019h	;8885   YD=8
	defb 000h
l1172_fin:
l1175:	defw l1175_fin,1175		;888a   1175
	defb 089h,020h,00eh,038h,004h	;888e   GOTO 1080
	defb 000h
l1175_fin:
l1180:	defw l1180_fin,1180		;8894   1180
	defb 03ah,08fh,0e6h	;8898   '
	defb 000h
l1180_fin:

; La ultima de la segunda hoja es el Naoruze, que se vende por unidades
l1190:	defw l1190_fin,1190		;889c   1190
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;88a0   PUTSPRITE 0,(0,215)
	defb 000h
l1190_fin:
l1191:	defw l1191_fin,1191		;88ac   1191
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0b7h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,048h,02ch	;88b0   COPY(0,96)-(159,183),2 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;88c8
	defb 000h
l1191_fin:
l1192:	defw l1192_fin,1192		;88ce   1192
	defb 08bh,020h,050h,0efh,013h,020h,0f6h,020h,059h,0efh,018h,020h,0dah	;88d2   IF P=2 AND Y=7 THEN
	defb 020h,00eh,0c8h,005h	;88df    1480
	defb 000h
l1192_fin:

; El precio, y si llega el dinero
l1200:	defw l1200_fin,1200		;88e4   1200
	defb 08bh,020h,050h,0efh,013h,020h,0dah	;88e8   IF P=2 THEN
	defb 020h,08ch,020h,00eh,078h,023h,020h	;88ef    RESTORE 9080 
	defb 03ah,0a1h,020h,08ch,020h,00eh,06eh,023h	;88f6   ELSE RESTORE 9070
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;88ff   1210
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,059h,03ah	;8903   FOR I=1 TO Y:
	defb 087h,020h,041h,03ah	;890d   READ A:
	defb 083h	;8911   NEXT
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8913   1220
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,041h,0f2h,012h,020h,0dah	;8917   IF H(13)>A-1 THEN
	defb 020h,00eh,014h,005h	;8924    1300
	defb 000h
l1220_fin:

; No llega: algo mas?
l1230:	defw l1230_fin,1230		;8929   1230
	defb 051h,0efh,011h,03ah	;892d   Q=0:
	defb 057h,0efh,013h,03ah	;8931   W=2:
	defb 051h,057h,0efh,012h,03ah	;8935   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;893a   B$=ME$(2)
	defb 000h
l1230_fin:
l1235:	defw l1235_fin,1235		;8944   1235
	defb 08bh,020h,054h,04ah,020h,0dah	;8948   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,020h	;894e    GOSUB 3050 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0feh,00bh	;8955   ELSE GOSUB 3070
	defb 000h
l1235_fin:
l1240:	defw l1240_fin,1240		;895e   1240
	defb 051h,0efh,011h,03ah	;8962   Q=0:
	defb 051h,057h,0efh,012h,03ah	;8966   QW=1:
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h	;896b   B$=ME$(3)
	defb 000h
l1240_fin:

; Saca el saludo de golpe o letra a letra
l1245:	defw l1245_fin,1245		;8975   1245
	defb 08bh,020h,054h,04ah,020h,0dah	;8979   IF TJ THEN
	defb 020h,057h,0efh,013h,03ah	;897f    W=2:
	defb 08dh,020h,00eh,0feh,00bh,020h	;8984   GOSUB 3070 
	defb 03ah,0a1h,020h,051h,057h,0efh,011h,03ah	;898a   ELSE QW=0:
	defb 08dh,020h,00eh,030h,00ch	;8992   GOSUB 3120
	defb 000h
l1245_fin:

; No llega: algo mas?
l1250:	defw l1250_fin,1250		;8998   1250
	defb 054h,04ah,0efh,012h,03ah	;899c   TJ=1:
	defb 08dh,020h,00eh,044h,002h	;89a1   GOSUB 580
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;89a7   1260
	defb 08dh,020h,00eh,012h,002h,03ah	;89ab   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;89b1   IF T3=2 THEN
	defb 020h,00eh,000h,005h	;89b9    1280
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;89be   1270
	defb 095h,020h,059h,020h,089h,020h,00eh,024h,004h	;89c2   ON Y GOTO 1060
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;89cc   1280
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;89d0   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;89da   GOSUB 3050
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;89e0   1290
	defb 089h,020h,00eh,0bch,002h	;89e4   GOTO 700
	defb 000h
l1290_fin:

; Lo que cuesta, y si se lo queda
l1300:	defw l1300_fin,1300		;89ea   1300
	defb 03ah,08fh,0e6h	;89ee   '
	defb 000h
l1300_fin:

; "Pues son tantos GOLD. Lo compras?"
l1310:	defw l1310_fin,1310		;89f2   1310
	defb 042h,024h,0efh,022h,09fh,0fah,0e0h,0deh,0e4h,022h,0f1h,0ffh,093h,028h,041h,029h,0f1h,022h,047h,04fh,04ch,044h,0e0h,0deh	;89f6   B$="それた゛と"+STR$(A)+"GOLDた゛ね。Rかうかい?E":
	defb 0e8h,0a1h,052h,096h,093h,096h,092h,03fh,045h,022h,03ah	;8a0e
	defb 050h,031h,0efh,059h	;8a19   P1=Y
	defb 000h
l1310_fin:
;     Pues eso son
;     GOLD. / Lo compras?

; Lo que cuesta, y si se lo queda
l1311:	defw l1311_fin,1311		;8a1e   1311
	defb 08bh,020h,054h,04ah,020h,0dah	;8a22   IF TJ THEN
	defb 020h,08dh,020h,00eh,0eah,00bh,03ah	;8a28    GOSUB 3050:
	defb 089h,020h,00eh,028h,005h	;8a2f   GOTO 1320
	defb 000h
l1311_fin:
l1315:	defw l1315_fin,1315		;8a35   1315
	defb 051h,0efh,011h,03ah	;8a39   Q=0:
	defb 057h,0efh,013h,03ah	;8a3d   W=2:
	defb 051h,057h,0efh,012h,03ah	;8a41   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;8a46   GOSUB 3070
	defb 000h
l1315_fin:
l1320:	defw l1320_fin,1320		;8a4c   1320
	defb 08dh,020h,00eh,044h,002h,03ah	;8a50   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h,03ah	;8a56   GOSUB 530:
	defb 054h,04ah,0efh,012h	;8a5c   TJ=1
	defb 000h
l1320_fin:
l1325:	defw l1325_fin,1325		;8a61   1325
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8a65   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,032h,005h,020h	;8a73    1330 
	defb 03ah,0a1h,020h,00eh,03ch,005h	;8a78   ELSE 1340
	defb 000h
l1325_fin:
l1330:	defw l1330_fin,1330		;8a7f   1330
	defb 042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8a83   B$=ME$(3):
	defb 08dh,020h,00eh,0eah,00bh,03ah	;8a8d   GOSUB 3050:
	defb 089h,020h,00eh,0e2h,004h	;8a93   GOTO 1250
	defb 000h
l1330_fin:

; Lo cobra
l1340:	defw l1340_fin,1340		;8a99   1340
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,041h	;8a9d   H(13)=H(13)-A
	defb 000h
l1340_fin:
l1345:	defw l1345_fin,1345		;8aab   1345
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8aaf   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8ab8   PRINT#1,USING"#####";H(13)
	defb 000h
l1345_fin:

; El nombre, de que clase es y que fuerza da
l1350:	defw l1350_fin,1350		;8acb   1350
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8acf   IF P=1 THEN
	defb 020h,08ch,020h,00eh,032h,023h,020h	;8ad6    RESTORE 9010 
	defb 03ah,0a1h,020h,08ch,020h,00eh,046h,023h	;8add   ELSE RESTORE 9030
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8ae6   1360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8aea   FOR I=1 TO P1:
	defb 087h,020h,041h,024h,03ah	;8af5   READ A$:
	defb 083h	;8afa   NEXT
	defb 000h
l1360_fin:
l1365:	defw l1365_fin,1365		;8afc   1365
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8b00   IF P=1 THEN
	defb 020h,08ch,020h,00eh,08ch,023h,020h	;8b07    RESTORE 9100 
	defb 03ah,0a1h,020h,08ch,020h,00eh,096h,023h	;8b0e   ELSE RESTORE 9110
	defb 000h
l1365_fin:
l1370:	defw l1370_fin,1370		;8b17   1370
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8b1b   FOR I=1 TO P1:
	defb 087h,020h,042h,03ah	;8b26   READ B:
	defb 083h	;8b2a   NEXT
	defb 000h
l1370_fin:
l1375:	defw l1375_fin,1375		;8b2c   1375
	defb 08bh,020h,050h,0efh,012h,020h,0dah	;8b30   IF P=1 THEN
	defb 020h,08ch,020h,00eh,0aah,023h,020h	;8b37    RESTORE 9130 
	defb 03ah,0a1h,020h,08ch,020h,00eh,0b4h,023h	;8b3e   ELSE RESTORE 9140
	defb 000h
l1375_fin:
l1376:	defw l1376_fin,1376		;8b47   1376
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,050h,031h,03ah	;8b4b   FOR I=1 TO P1:
	defb 087h,020h,043h,02ch,044h,02ch,045h,03ah	;8b56   READ C,D,E:
	defb 083h	;8b5e   NEXT
	defb 000h
l1376_fin:

; Se pone en su sitio: arma, espada, armadura, escudo o motor. Lo que se llevaba se pierde
l1380:	defw l1380_fin,1380		;8b60   1380
	defb 095h,020h,042h,020h,089h,020h,00eh,06eh,005h,02ch,00eh,078h,005h,02ch,00eh,082h,005h,02ch,00eh,08ch,005h,02ch,00eh,096h	;8b64   ON B GOTO 1390,1400,1410,1420,1430,1440
	defb 005h,02ch,00eh,0a0h,005h	;8b7c
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8b82   1390
	defb 048h,028h,015h,029h,0efh,043h,03ah	;8b86   H(4)=C:
	defb 048h,028h,016h,029h,0efh,044h,03ah	;8b8d   H(5)=D:
	defb 048h,028h,00fh,012h,029h,0efh,045h,03ah	;8b94   H(18)=E:
	defb 089h,020h,00eh,0aah,005h	;8b9c   GOTO 1450
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8ba2   1400
	defb 048h,028h,017h,029h,0efh,043h,03ah	;8ba6   H(6)=C:
	defb 048h,028h,018h,029h,0efh,044h,03ah	;8bad   H(7)=D:
	defb 048h,028h,00fh,013h,029h,0efh,045h,03ah	;8bb4   H(19)=E:
	defb 089h,020h,00eh,0aah,005h	;8bbc   GOTO 1450
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8bc2   1410
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00ch,029h,03ah	;8bc6   H(10)=H(10)-H(12):
	defb 048h,028h,00fh,00ch,029h,0efh,043h,03ah	;8bd8   H(12)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8be0   H(10)=H(10)+C:
	defb 048h,028h,00fh,010h,029h,0efh,045h,03ah	;8bee   H(16)=E:
	defb 089h,020h,00eh,0aah,005h	;8bf6   GOTO 1450
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8bfc   1420
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f2h,048h,028h,00fh,00eh,029h,03ah	;8c00   H(10)=H(10)-H(14):
	defb 048h,028h,00fh,00eh,029h,0efh,043h,03ah	;8c12   H(14)=C:
	defb 048h,028h,00fh,00ah,029h,0efh,048h,028h,00fh,00ah,029h,0f1h,043h,03ah	;8c1a   H(10)=H(10)+C:
	defb 048h,028h,00fh,011h,029h,0efh,045h,03ah	;8c28   H(17)=E:
	defb 089h,020h,00eh,0aah,005h	;8c30   GOTO 1450
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8c36   1430
	defb 048h,028h,012h,029h,0efh,043h,03ah	;8c3a   H(1)=C:
	defb 048h,028h,00fh,00fh,029h,0efh,045h,03ah	;8c41   H(15)=E:
	defb 089h,020h,00eh,0aah,005h	;8c49   GOTO 1450
	defb 000h
l1430_fin:

; El Naoruze: se suman los comprados
l1440:	defw l1440_fin,1440		;8c4f   1440
	defb 048h,028h,019h,029h,0efh,043h,03ah	;8c53   H(8)=C:
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f1h,048h,03ah	;8c5a   H(9)=H(9)+H:
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;8c66   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;8c6f   PRINT#1,USING"##";H(9)
	defb 000h
l1440_fin:
l1445:	defw l1445_fin,1445		;8c7e   1445
	defb 089h,020h,00eh,0b4h,005h	;8c82   GOTO 1460
	defb 000h
l1445_fin:

; Y se escribe a la derecha
l1450:	defw l1450_fin,1450		;8c88   1450
	defb 0afh,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,0f2h,028h,00fh,0f7h,02ch,028h,042h,0f1h,012h,029h,0f3h,019h	;8c8c   LINE(160,B*8+48)-(247,(B+1)*8+47),0,BF
	defb 0f1h,00fh,02fh,029h,02ch,011h,02ch,042h,046h	;8ca4
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8cae   1460
	defb 0c2h,028h,00fh,0a0h,02ch,042h,0f3h,019h,0f1h,00fh,030h,029h,03ah	;8cb2   PSET(160,B*8+48):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;8cbf   PRINT#1,A$:
	defb 089h,020h,00eh,032h,005h	;8cc6   GOTO 1330
	defb 000h
l1460_fin:

; Cuantos Naoruze: arriba y abajo, de 1 a 99
l1480:	defw l1480_fin,1480		;8ccc   1480
	defb 03ah,08fh,0e6h	;8cd0   '
	defb 000h
l1480_fin:
l1481:	defw l1481_fin,1481		;8cd4   1481
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8cd8   LINE(16,161)-(239,177),0,BF:
	defb 042h,024h,0efh,022h,0c5h,0b5h,0d9h,0beh,0deh,086h,020h,092h,098h,0e2h,096h,092h,0efh,09dh,096h,03fh,045h,022h,03ah	;8cee   B$="ナオルセ゛を いくつかいますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;8d05   GOSUB 3050
	defb 000h
l1481_fin:
;     Cuantos Naoruze quiere?
l1482:	defw l1482_fin,1482		;8d0b   1482
	defb 041h,0efh,012h,03ah	;8d0f   A=1:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8d13   PSET(16,169):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8d1c   PRINT#1,USING"##";A:
	defb 054h,04ah,0efh,011h	;8d28   TJ=0
	defb 000h
l1482_fin:
l1483:	defw l1483_fin,1483		;8d2d   1483
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8d31   S=STICK(0) OR STICK(1)
	defb 000h
l1483_fin:
l1484:	defw l1484_fin,1484		;8d41   1484
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,041h,0f0h,00fh,063h,020h,0dah	;8d45   IF S=1 AND A<99 THEN
	defb 020h,041h,0efh,041h,0f1h,012h,03ah	;8d53    A=A+1:
	defb 089h,020h,00eh,0d2h,005h	;8d5a   GOTO 1490
	defb 000h
l1484_fin:
l1485:	defw l1485_fin,1485		;8d60   1485
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,041h,0eeh,012h,020h,0dah	;8d64   IF S=5 AND A>1 THEN
	defb 020h,041h,0efh,041h,0f2h,012h,03ah	;8d71    A=A-1:
	defb 089h,020h,00eh,0d2h,005h	;8d78   GOTO 1490
	defb 000h
l1485_fin:
l1486:	defw l1486_fin,1486		;8d7e   1486
	defb 08dh,020h,00eh,088h,013h	;8d82   GOSUB 5000
	defb 000h
l1486_fin:
l1487:	defw l1487_fin,1487		;8d88   1487
	defb 08bh,020h,054h,033h,0efh,011h,020h,0dah	;8d8c   IF T3=0 THEN
	defb 020h,00eh,0cbh,005h	;8d94    1483
	defb 000h
l1487_fin:
l1488:	defw l1488_fin,1488		;8d99   1488
	defb 08bh,020h,054h,033h,0efh,012h,020h,0dah	;8d9d   IF T3=1 THEN
	defb 020h,048h,0efh,041h,03ah	;8da5    H=A:
	defb 089h,020h,00eh,0d3h,005h	;8daa   GOTO 1491
	defb 000h
l1488_fin:
l1489:	defw l1489_fin,1489		;8db0   1489
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0b1h,029h,02ch,011h,02ch,042h,046h,03ah	;8db4   LINE(16,161)-(239,177),0,BF:
	defb 089h,020h,00eh,000h,005h	;8dca   GOTO 1280
	defb 000h
l1489_fin:
l1490:	defw l1490_fin,1490		;8dd0   1490
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,02ch,011h,03ah	;8dd4   PSET(16,169),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,041h,03ah	;8ddf   PRINT#1,USING"##";A:
	defb 089h,020h,00eh,0cbh,005h	;8deb   GOTO 1483
	defb 000h
l1490_fin:

; Aqui el Naoruze cuesta 7.400
l1491:	defw l1491_fin,1491		;8df1   1491
	defb 08bh,020h,048h,028h,01ah,029h,0f1h,041h,0f0h,00fh,064h,020h,0dah	;8df5   IF H(9)+A<100 THEN
	defb 020h,041h,0efh,041h,0f3h,01ch,0e8h,01ch,03ah	;8e02    A=A*7400:
	defb 089h,020h,00eh,0c4h,004h	;8e0b   GOTO 1220
	defb 000h
l1491_fin:

; No caben mas de 99
l1492:	defw l1492_fin,1492		;8e11   1492
	defb 042h,024h,0efh,022h,095h,097h,08ch,098h,09bh,0fdh,0eah,020h,09fh,0fdh,0e5h,0e6h,0f3h,0e3h,0e5h,092h,0e3h,0deh,09dh,0f6h	;8e15   B$="おきゃくさんは そんなにもてないて゛すよ。E":
	defb 0a1h,045h,022h,03ah	;8e2d
	defb 051h,0efh,011h,03ah	;8e31   Q=0:
	defb 057h,0efh,013h,03ah	;8e35   W=2:
	defb 051h,057h,0efh,012h	;8e39   QW=1
	defb 000h
l1492_fin:
;     No puede llevar tantos.
l1493:	defw l1493_fin,1493		;8e3e   1493
	defb 08dh,020h,00eh,0feh,00bh,03ah	;8e42   GOSUB 3070:
	defb 089h,020h,00eh,0d8h,004h	;8e48   GOTO 1240
	defb 000h
l1493_fin:

; El taller: cuesta 2 GOLD por cada punto de danio
l1500:	defw l1500_fin,1500		;8e4e   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;8e52   '●●●●  リヘ゜アーショッフ゜
	defb 000h
l1500_fin:
l1505:	defw l1505_fin,1505		;8e66   1505
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h,02ch,00fh	;8e6a   COPY(0,0)-(79,63),1 TO (32,48),0
	defb 030h,029h,02ch,011h	;8e82
	defb 000h
l1505_fin:
l1510:	defw l1510_fin,1510		;8e87   1510
	defb 041h,0efh,015h	;8e8b   A=4
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8e8f   1520
	defb 08ch,020h,00eh,03ah,020h	;8e93   RESTORE 8250
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8e99   1530
	defb 08dh,020h,00eh,0b8h,00bh	;8e9d   GOSUB 3000
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8ea3   1540
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8ea7   IF H(2)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;8eb1    B$=ME$(3):
	defb 089h,020h,00eh,018h,006h	;8ebc   GOTO 1560
	defb 000h
l1540_fin:

; El taller, a 10 GOLD por punto de danio, y si no llega el dinero no arregla nada
l1550:	defw l1550_fin,1550		;8ec2   1550
	defb 042h,024h,0efh,022h,09ah,0f8h,08ch,091h,0a4h,09ch,08dh,093h,0f8h,09dh,0f9h,0e9h,0e6h,022h,0f1h,0ffh,093h,028h,048h,028h	;8ec6   B$="こりゃあ、しゅうりするのに"+STR$(H(2)*10)+"GOLDかかるせ゛。Rしゅうりするかい?E"
	defb 013h,029h,0f3h,00fh,00ah,029h,0f1h,022h,047h,04fh,04ch,044h,096h,096h,0f9h,09eh,0deh,0a1h,052h,09ch,08dh,093h,0f8h,09dh	;8ede
	defb 0f9h,096h,092h,03fh,045h,022h	;8ef6
	defb 000h
l1550_fin:
;     Uf, repararlo te va a costar
;     GOLD. / Te lo reparo?
l1560:	defw l1560_fin,1560		;8efd   1560
	defb 08dh,020h,00eh,0eah,00bh	;8f01   GOSUB 3050
	defb 000h
l1560_fin:
l1565:	defw l1565_fin,1565		;8f07   1565
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;8f0b   IF H(2)=0 THEN
	defb 020h,00eh,0bch,002h	;8f15    700
	defb 000h
l1565_fin:
l1570:	defw l1570_fin,1570		;8f1a   1570
	defb 08dh,020h,00eh,044h,002h,03ah	;8f1e   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;8f24   GOSUB 530
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8f2a   1580
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;8f2e   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,07ch,006h	;8f3c    1660
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8f41   1590
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0efh,011h,020h,0dah	;8f45   IF H(13)=0 THEN
	defb 020h,00eh,068h,006h	;8f50    1640
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;8f55   1600
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0f0h,048h,028h,013h,029h,0f3h,00fh,00ah,020h,0dah	;8f59   IF H(13)<H(2)*10 THEN
	defb 020h,00eh,068h,006h	;8f6a    1640
	defb 000h
l1600_fin:
l1605:	defw l1605_fin,1605		;8f6f   1605
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f2h,048h,028h,013h,029h,0f3h,00fh,00ah,03ah	;8f73   H(13)=H(13)-H(2)*10:
	defb 048h,028h,013h,029h,0efh,011h	;8f87   H(2)=0
	defb 000h
l1605_fin:

; Cobra y lo deja como nuevo
l1610:	defw l1610_fin,1610		;8f8e   1610
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8f92   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8f9b   PRINT#1,USING"#####";H(13)
	defb 000h
l1610_fin:
l1615:	defw l1615_fin,1615		;8fae   1615
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;8fb2   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;8fbb   PRINT#1,USING"##%";H(2)
	defb 000h
l1615_fin:
l1620:	defw l1620_fin,1620		;8fcb   1620
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h,03ah	;8fcf   B$=ME$(1):
	defb 08dh,020h,00eh,0eah,00bh	;8fd9   GOSUB 3050
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8fdf   1630
	defb 089h,020h,00eh,0bch,002h	;8fe3   GOTO 700
	defb 000h
l1630_fin:

; Sin nada de dinero, no
l1640:	defw l1640_fin,1640		;8fe9   1640
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h,03ah	;8fed   B$=ME$(2):
	defb 08dh,020h,00eh,0eah,00bh	;8ff7   GOSUB 3050
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8ffd   1650
	defb 089h,020h,00eh,0bch,002h	;9001   GOTO 700
	defb 000h
l1650_fin:

; "Vuelva otro dia"
l1660:	defw l1660_fin,1660		;9007   1660
	defb 042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;900b   B$=ME$(4):
	defb 08dh,020h,00eh,0eah,00bh	;9015   GOSUB 3050
	defb 000h
l1660_fin:

; Al menu
l1670:	defw l1670_fin,1670		;901b   1670
	defb 089h,020h,00eh,0bch,002h	;901f   GOTO 700
	defb 000h
l1670_fin:

; La tienda HIT compra los puntos por 8 GOLD cada uno
l1700:	defw l1700_fin,1700		;9025   1700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0cbh,0afh,0c4h,020h,0bch,0aeh,0afh,0cch,0dfh	;9029   '●●●●  ヒット ショッフ゜
	defb 000h
l1700_fin:
l1705:	defw l1705_fin,1705		;903c   1705
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,020h	;9040   COPY(144,80)-(223,143),1 TO (32,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;9058
	defb 000h
l1705_fin:
l1710:	defw l1710_fin,1710		;905f   1710
	defb 041h,0efh,015h	;9063   A=4
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9067   1720
	defb 08ch,020h,00eh,06ch,020h	;906b   RESTORE 8300
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9071   1730
	defb 08dh,020h,00eh,0b8h,00bh	;9075   GOSUB 3000
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;907b   1740
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0efh,011h,020h,0dah	;907f   IF H(11)=0 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,014h,029h,03ah	;908a    B$=ME$(3):
	defb 089h,020h,00eh,026h,007h	;9095   GOTO 1830
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;909b   1750
	defb 042h,024h,0efh,04dh,045h,024h,028h,012h,029h	;909f   B$=ME$(1)
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;90a9   1760
	defb 08dh,020h,00eh,0eah,00bh	;90ad   GOSUB 3050
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;90b3   1770
	defb 08dh,020h,00eh,044h,002h,03ah	;90b7   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;90bd   GOSUB 530
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;90c3   1780
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;90c7   IF Y=2 OR T3=2 THEN
	defb 020h,042h,024h,0efh,04dh,045h,024h,028h,015h,029h,03ah	;90d5    B$=ME$(4):
	defb 089h,020h,00eh,026h,007h	;90e0   GOTO 1830
	defb 000h
l1780_fin:
l1790:	defw l1790_fin,1790		;90e6   1790
	defb 048h,028h,00fh,00dh,029h,0efh,048h,028h,00fh,00dh,029h,0f1h,048h,028h,00fh,00bh,029h,0f3h,019h,03ah	;90ea   H(13)=H(13)+H(11)*8:
	defb 048h,028h,00fh,00bh,029h,0efh,011h	;90fe   H(11)=0
	defb 000h
l1790_fin:
l1795:	defw l1795_fin,1795		;9106   1795
	defb 08bh,020h,048h,028h,00fh,00dh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;910a   IF H(13)>99999 THEN
	defb 020h,048h,028h,00fh,00dh,029h,0efh,01dh,045h,099h,099h,000h	;9119    H(13)=99990
	defb 000h
l1795_fin:
l1800:	defw l1800_fin,1800		;9126   1800
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;912a   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;9133   PRINT#1,USING"#####";H(13)
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;9146   1810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;914a   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;9153   PRINT#1,USING"#####";H(11)
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;9166   1820
	defb 042h,024h,0efh,04dh,045h,024h,028h,013h,029h	;916a   B$=ME$(2)
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;9174   1830
	defb 08dh,020h,00eh,0eah,00bh	;9178   GOSUB 3050
	defb 000h
l1830_fin:

; Llega: sube el rango, y gasta esos puntos
l1840:	defw l1840_fin,1840		;917e   1840
	defb 089h,020h,00eh,0bch,002h	;9182   GOTO 700
	defb 000h
l1840_fin:

; El hotel: guarda la partida en el disco
l1900:	defw l1900_fin,1900		;9188   1900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0ceh,0c3h,0d9h,020h,046h,04fh,052h,020h,053h,041h,056h,049h,04eh,047h	;918c   '●●●● ホテル FOR SAVING
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;91a3   1910
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,08fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h	;91a7   COPY(72,64)-(143,127),1 TO (36,48),0
	defb 02ch,00fh,030h,029h,02ch,011h	;91bf
	defb 000h
l1910_fin:

; "Gracias por venir de tan lejos. Guardamos los datos?"
l1920:	defw l1920_fin,1920		;91c6   1920
	defb 042h,024h,0efh,022h,0e4h,095h,092h,0e4h,09ah,0fbh,096h,0f7h,020h,0f6h,098h,092h,0f7h,08fh,09ch,08ch,092h,0efh,09ch,0e0h	;91ca   B$="とおいところから よくいらっしゃいました。Rそれて゛は、セーフ゛しますか?E":
	defb 0a1h,052h,09fh,0fah,0e3h,0deh,0eah,0a4h,0beh,0b0h,0cch,0deh,09ch,0efh,09dh,096h,03fh,045h,022h,03ah	;91e2
	defb 08dh,020h,00eh,0eah,00bh	;91f6   GOSUB 3050
	defb 000h
l1920_fin:
;     Gracias por venir de tan lejos. / Guardamos, entonces?

; El hotel: guarda la partida en el disco
l1930:	defw l1930_fin,1930		;91fc   1930
	defb 08dh,020h,00eh,044h,002h,03ah	;9200   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;9206   GOSUB 530
	defb 000h
l1930_fin:

; Borra la ventana de los textos
l1940:	defw l1940_fin,1940		;920c   1940
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9210   LINE(16,161)-(239,192),0,BF
	defb 000h
l1940_fin:

; El hotel: guarda la partida en el disco
l1950:	defw l1950_fin,1950		;9226   1950
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;922a   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,0c6h,007h	;9238    1990
	defb 000h
l1950_fin:

; Baja la musica poco a poco
l1955:	defw l1955_fin,1955		;923d   1955
	defb 08dh,020h,00eh,048h,026h	;9241   GOSUB 9800
	defb 000h
l1955_fin:

; El hotel: guarda la partida en el disco
l1960:	defw l1960_fin,1960		;9247   1960
	defb 0bdh,020h,018h,03ah	;924b   COLOR 7:
	defb 042h,024h,0efh,022h,0beh,0b0h,0cch,0deh,0e1h,08dh,093h,0e3h,0deh,09dh,0a1h,045h,022h,03ah	;924f   B$="セーフ゛ちゅうて゛す。E":
	defb 08dh,020h,00eh,0eah,00bh	;9261   GOSUB 3050
	defb 000h
l1960_fin:
;     Guardando.
l1970:	defw l1970_fin,1970		;9267   1970
	defb 0bdh,020h,016h,03ah	;926b   COLOR 5:
	defb 08dh,020h,00eh,044h,016h	;926f   GOSUB 5700
	defb 000h
l1970_fin:

; Y la vuelve a poner
l1975:	defw l1975_fin,1975		;9275   1975
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,02ch,011h,029h	;9279   _SOUT(&HA,0)
	defb 000h
l1975_fin:

; El hotel: guarda la partida en el disco
l1980:	defw l1980_fin,1980		;9286   1980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;928a   LINE(16,161)-(239,192),0,BF
	defb 000h
l1980_fin:

; "Vuelva por aqui"
l1990:	defw l1990_fin,1990		;92a0   1990
	defb 042h,024h,0efh,022h,0efh,0e0h,0a4h,092h,0f7h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h,03ah	;92a4   B$="また、いらしてくた゛さい。E":
	defb 08dh,020h,00eh,0eah,00bh	;92b8   GOSUB 3050
	defb 000h
l1990_fin:
;     Vuelva por aqui.

; Ya no hay mas que hablar
l2000:	defw l2000_fin,2000		;92be   2000
	defb 089h,020h,00eh,0bch,002h	;92c2   GOTO 700
	defb 000h
l2000_fin:

; El puerto espacial: al espacio
l2400:	defw l2400_fin,2400		;92c8   2400
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0b0h,0c4h	;92cc   '●●●● スヘ゜ースホ゜ート
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;92de   2410
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,024h,02ch	;92e2   COPY(0,64)-(71,127),1 TO (36,48),0
	defb 00fh,030h,029h,02ch,011h	;92fa
	defb 000h
l2410_fin:

; "Sales al espacio?"
l2420:	defw l2420_fin,2420		;9300   2420
	defb 042h,024h,0efh,022h,093h,0e1h,08dh,093h,0edh,020h,0e3h,0deh,0f9h,0e9h,0e3h,0deh,09dh,096h,045h,022h,03ah	;9304   B$="うちゅうへ て゛るのて゛すかE":
	defb 08dh,020h,00eh,0eah,00bh	;9319   GOSUB 3050
	defb 000h
l2420_fin:
;     Sale al espacio?

; El puerto espacial: al espacio
l2430:	defw l2430_fin,2430		;931f   2430
	defb 08dh,020h,00eh,044h,002h,03ah	;9323   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;9329   GOSUB 530
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;932f   2440
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9333   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;9341    2590
	defb 000h
l2440_fin:

; Baja la musica poco a poco
l2445:	defw l2445_fin,2445		;9346   2445
	defb 08dh,020h,00eh,048h,026h	;934a   GOSUB 9800
	defb 000h
l2445_fin:

; El puerto espacial: al espacio
l2450:	defw l2450_fin,2450		;9350   2450
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9354   LINE(16,161)-(239,192),0,BF
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;936a   2460
	defb 08dh,020h,00eh,07ch,015h	;936e   GOSUB 5500
	defb 000h
l2460_fin:
l2465:	defw l2465_fin,2465		;9374   2465
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;9378   ON ERROR GOTO 5900
	defb 000h
l2465_fin:

; Al espacio, el segundo mapa
l2470:	defw l2470_fin,2470		;9382   2470
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,032h,02eh,042h,041h,053h,022h	;9386   RUN "SPACE2.BAS"
	defb 000h
l2470_fin:

; Salir del pueblo, al campo
l2500:	defw l2500_fin,2500		;9395   2500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cfh,0c1h,0a6h,020h,0c3h,0deh,0d9h	;9399   '●●●● マチヲ テ゛ル
	defb 000h
l2500_fin:
l2520:	defw l2520_fin,2520		;93a9   2520
	defb 042h,024h,0efh,022h,0efh,0e1h,086h,020h,0e3h,0deh,0efh,09dh,096h,03fh,045h,022h,03ah	;93ad   B$="まちを て゛ますか?E":
	defb 08dh,020h,00eh,0eah,00bh	;93be   GOSUB 3050
	defb 000h
l2520_fin:
;     Sales del pueblo?
l2530:	defw l2530_fin,2530		;93c4   2530
	defb 08dh,020h,00eh,044h,002h,03ah	;93c8   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;93ce   GOSUB 530
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;93d4   2540
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;93d8   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,01eh,00ah	;93e6    2590
	defb 000h
l2540_fin:

; Baja la musica poco a poco
l2545:	defw l2545_fin,2545		;93eb   2545
	defb 08dh,020h,00eh,048h,026h	;93ef   GOSUB 9800
	defb 000h
l2545_fin:

; Salir del pueblo, al campo
l2550:	defw l2550_fin,2550		;93f5   2550
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;93f9   LINE(16,161)-(239,192),0,BF
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;940f   2560
	defb 08dh,020h,00eh,07ch,015h	;9413   GOSUB 5500
	defb 000h
l2560_fin:
l2565:	defw l2565_fin,2565		;9419   2565
	defb 095h,020h,0a6h,020h,089h,020h,00eh,00ch,017h	;941d   ON ERROR GOTO 5900
	defb 000h
l2565_fin:

; Sale al campo de Jin
l2570:	defw l2570_fin,2570		;9427   2570
	defb 08ah,020h,022h,04ah,049h,04eh,02dh,046h,02eh,042h,041h,053h,022h	;942b   RUN "JIN-F.BAS"
	defb 000h
l2570_fin:

; No sale: al menu
l2590:	defw l2590_fin,2590		;9439   2590
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;943d   LINE(16,161)-(239,192),0,BF
	defb 000h
l2590_fin:
l2595:	defw l2595_fin,2595		;9453   2595
	defb 089h,020h,00eh,090h,001h	;9457   GOTO 400
	defb 000h
l2595_fin:

; El bar. El tercer cliente habla de la enfermedad de la reina, y eso (H31) abre lo del pirata
l2600:	defw l2600_fin,2600		;945d   2600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;9461   '●●●● サカハ゛
	defb 000h
l2600_fin:
l2601:	defw l2601_fin,2601		;946e   2601
	defb 08ch,020h,00eh,086h,024h,03ah	;9472   RESTORE 9350:
	defb 041h,0efh,015h,03ah	;9478   A=4:
	defb 08dh,020h,00eh,0b8h,00bh	;947c   GOSUB 3000
	defb 000h
l2601_fin:
l2610:	defw l2610_fin,2610		;9482   2610
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;9486   COPY(192,144)-(255,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;949e
	defb 000h
l2610_fin:
l2615:	defw l2615_fin,2615		;94a5   2615
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;94a9   COPY(192,0)-(255,31),2 TO (40,88),0
	defb 00fh,058h,029h,02ch,011h	;94c1
	defb 000h
l2615_fin:
l2630:	defw l2630_fin,2630		;94c7   2630
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,057h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,08ch	;94cb   COPY(72,16)-(167,87),0 TO (140,108),2
	defb 02ch,00fh,06ch,029h,02ch,013h	;94e3
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;94ea   2640
	defb 0d6h,028h,00fh,0d0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,027h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h,02ch	;94ee   COPY(208,0)-(255,39),1 TO (72,16),0
	defb 00fh,010h,029h,02ch,011h	;9506
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;950c   2650
	defb 059h,044h,0efh,015h,03ah	;9510   YD=4:
	defb 059h,0efh,012h,03ah	;9515   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;9519   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2650_fin:

; Se elige con quien hablar
l2655:	defw l2655_fin,2655		;9530   2655
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;9534   FOR I=1 TO 50:
	defb 083h	;953f   NEXT
	defb 000h
l2655_fin:

; El bar. El tercer cliente habla de la enfermedad de la reina, y eso (H31) abre lo del pirata
l2660:	defw l2660_fin,2660		;9541   2660
	defb 08dh,020h,00eh,0c4h,013h	;9545   GOSUB 5060
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;954b   2670
	defb 08dh,020h,00eh,088h,013h	;954f   GOSUB 5000
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9555   2680
	defb 08bh,020h,054h,033h,020h,0dah	;9559   IF T3 THEN
	defb 020h,00eh,082h,00ah,020h	;955f    2690 
	defb 03ah,0a1h,020h,00eh,064h,00ah	;9564   ELSE 2660
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;956b   2690
	defb 08dh,020h,00eh,012h,002h,03ah	;956f   GOSUB 530:
	defb 08bh,020h,054h,033h,0efh,013h,020h,0dah	;9575   IF T3=2 THEN
	defb 020h,00eh,022h,00bh	;957d    2850
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;9582   2700
	defb 041h,0efh,0ddh,028h,011h,029h	;9586   A=USR(0)
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;958d   2710
	defb 095h,020h,059h,020h,089h,020h,00eh,0a0h,00ah,02ch,00eh,0c8h,00ah,02ch,00eh,0e6h,00ah,02ch,00eh,004h,00bh	;9591   ON Y GOTO 2720,2760,2790,2820
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;95a7   2720
	defb 03ah,08fh,0e6h,083h,083h,020h,0cfh,0bdh,0c0h,0b0h	;95ab   '♦♦ マスター
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;95b6   2730
	defb 0d6h,028h,00fh,090h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;95ba   COPY(144,0)-(207,79),1 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;95d2
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;95d8   2740
	defb 042h,024h,0efh,04dh,045h,024h,028h,059h,029h,03ah	;95dc   B$=ME$(Y):
	defb 08dh,020h,00eh,0eah,00bh	;95e6   GOSUB 3050
	defb 000h
l2740_fin:
l2750:	defw l2750_fin,2750		;95ec   2750
	defb 08dh,020h,00eh,020h,003h,03ah	;95f0   GOSUB 800:
	defb 089h,020h,00eh,032h,00ah	;95f6   GOTO 2610
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;95fc   2760
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,031h	;9600   '♦♦ キャク1
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;960b   2770
	defb 0d6h,028h,011h,02ch,00fh,090h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;960f   COPY(0,144)-(63,191),1 TO (40,40),0
	defb 00fh,028h,029h,02ch,011h	;9627
	defb 000h
l2770_fin:
l2775:	defw l2775_fin,2775		;962d   2775
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh	;9631   COPY(0,0)-(63,31),2 TO (40,87),0
	defb 057h,029h,02ch,011h	;9649
	defb 000h
l2775_fin:
l2780:	defw l2780_fin,2780		;964e   2780
	defb 089h,020h,00eh,0b4h,00ah	;9652   GOTO 2740
	defb 000h
l2780_fin:
l2790:	defw l2790_fin,2790		;9658   2790
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,032h	;965c   '♦♦ キャク2
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;9667   2800
	defb 0d6h,028h,00fh,040h,02ch,00fh,090h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;966b   COPY(64,144)-(127,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;9683
	defb 000h
l2800_fin:
l2805:	defw l2805_fin,2805		;968a   2805
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;968e   COPY(64,0)-(127,31),2 TO (40,88),0
	defb 00fh,058h,029h,02ch,011h	;96a6
	defb 000h
l2805_fin:
l2810:	defw l2810_fin,2810		;96ac   2810
	defb 089h,020h,00eh,0b4h,00ah	;96b0   GOTO 2740
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;96b6   2820
	defb 03ah,08fh,0e6h,083h,083h,020h,0b7h,0ach,0b8h,033h	;96ba   '♦♦ キャク3
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;96c5   2830
	defb 0d6h,028h,00fh,080h,02ch,00fh,090h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h	;96c9   COPY(128,144)-(191,191),1 TO (40,40),0
	defb 02ch,00fh,028h,029h,02ch,011h	;96e1
	defb 000h
l2830_fin:
l2835:	defw l2835_fin,2835		;96e8   2835
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch	;96ec   COPY(128,0)-(191,31),2 TO (40,88),0
	defb 00fh,058h,029h,02ch,011h	;9704
	defb 000h
l2835_fin:
l2840:	defw l2840_fin,2840		;970a   2840
	defb 048h,028h,00fh,01fh,029h,0efh,012h,03ah	;970e   H(31)=1:
	defb 089h,020h,00eh,0b4h,00ah	;9716   GOTO 2740
	defb 000h
l2840_fin:

; Al menu
l2850:	defw l2850_fin,2850		;971c   2850
	defb 03ah,08fh,0e6h	;9720   '
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;9724   2860
	defb 08dh,020h,00eh,012h,002h,03ah	;9728   GOSUB 530:
	defb 089h,020h,00eh,090h,001h	;972e   GOTO 400
	defb 000h
l2860_fin:

; No se llega nunca
l2900:	defw l2900_fin,2900		;9734   2900   (no se llega nunca)
	defb 089h,020h,00eh,054h,00bh	;9738   GOTO 2900
	defb 000h
l2900_fin:

; Lee las frases de la tienda
l3000:	defw l3000_fin,3000		;973e   3000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0d8h,0b0h,0c4h,0deh	;9742   '●●●●  メッセーシ゛ リート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9757   3010
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ah,03ah	;975b   FOR I=1 TO 9:
	defb 04dh,045h,024h,028h,049h,029h,0efh,022h,022h,03ah	;9765   ME$(I)="":
	defb 083h	;976f   NEXT
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9771   3020
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h	;9775   FOR I=1 TO A
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;977f   3030
	defb 087h,020h,04dh,045h,024h,028h,049h,029h,03ah	;9783   READ ME$(I):
	defb 083h,020h,049h	;978c   NEXT I
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9790   3040
	defb 08eh	;9794   RETURN
	defb 000h
l3040_fin:

; Dice una frase, desde arriba
l3050:	defw l3050_fin,3050		;9796   3050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cbh,0aeh,0b3h,0bch,0deh	;979a   '●●●●  メッセーシ゛ ヒョウシ゛
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;97b0   3060
	defb 051h,0efh,011h,03ah	;97b4   Q=0:
	defb 057h,0efh,011h,03ah	;97b8   W=0:
	defb 051h,057h,0efh,012h	;97bc   QW=1
	defb 000h
l3060_fin:

; Letra a letra: R es linea nueva, E el final, y con el punto grueso se para un momento. Si no cabe, sube el texto
l3070:	defw l3070_fin,3070		;97c1   3070
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,057h,02ch,012h,029h	;97c5   A$=MID$(B$,QW,1)
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;97d4   3080
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;97d8   IF A$="R" THEN
	defb 020h,051h,0efh,011h,03ah	;97e2    Q=0:
	defb 057h,0efh,057h,0f1h,012h,03ah	;97e7   W=W+1:
	defb 08bh,020h,057h,0efh,015h,020h,0dah	;97ed   IF W=4 THEN
	defb 020h,057h,0efh,014h,03ah	;97f4    W=3:
	defb 089h,020h,00eh,030h,00ch,020h	;97f9   GOTO 3120 
	defb 03ah,0a1h,020h,00eh,026h,00ch	;97ff   ELSE 3110
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9806   3090
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;980a   IF A$="E" THEN
	defb 020h,08eh	;9814    RETURN
	defb 000h
l3090_fin:
l3095:	defw l3095_fin,3095		;9817   3095
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;981b   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9825    FOR I=1 TO 100:
	defb 083h	;9831   NEXT
	defb 000h
l3095_fin:
l3100:	defw l3100_fin,3100		;9833   3100
	defb 0c2h,028h,051h,0f3h,019h,0f1h,00fh,010h,02ch,057h,0f3h,019h,0f1h,00fh,0a1h,029h,02ch,011h,03ah	;9837   PSET(Q*8+16,W*8+161),0:
	defb 091h,023h,012h,02ch,041h,024h,03ah	;984a   PRINT#1,A$:
	defb 051h,0efh,051h,0f1h,012h	;9851   Q=Q+1
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;9857   3110
	defb 051h,057h,0efh,051h,057h,0f1h,012h,03ah	;985b   QW=QW+1:
	defb 089h,020h,00eh,0feh,00bh	;9863   GOTO 3070
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;9869   3120
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a9h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,010h	;986d   COPY(16,169)-(239,192),0 TO (16,161),0
	defb 02ch,00fh,0a1h,029h,02ch,011h	;9885
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;988c   3130
	defb 0afh,028h,00fh,010h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9890   LINE(16,184)-(239,192),0,BF
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;98a6   3140
	defb 089h,020h,00eh,026h,00ch	;98aa   GOTO 3110
	defb 000h
l3140_fin:

; Los botones: 1 el de aceptar, 2 el de volver
l5000:	defw l5000_fin,5000		;98b0   5000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;98b4   '●●●● STRIG(T1),(T2)
	defb 000h
l5000_fin:
l5010:	defw l5010_fin,5010		;98cb   5010
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;98cf   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;98e1    T3=1:
	defb 089h,020h,00eh,0b0h,013h	;98e7   GOTO 5040
	defb 000h
l5010_fin:
l5020:	defw l5020_fin,5020		;98ed   5020
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;98f1   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;9906    T3=2:
	defb 089h,020h,00eh,0b0h,013h	;990c   GOTO 5040
	defb 000h
l5020_fin:
l5030:	defw l5030_fin,5030		;9912   5030
	defb 054h,033h,0efh,011h,03ah	;9916   T3=0:
	defb 08eh	;991b   RETURN
	defb 000h
l5030_fin:
l5040:	defw l5040_fin,5040		;991d   5040
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9921   IF INKEY$<>"" THEN
	defb 020h,00eh,0b0h,013h	;992a    5040
	defb 000h
l5040_fin:
l5050:	defw l5050_fin,5050		;992f   5050
	defb 08eh	;9933   RETURN
	defb 000h
l5050_fin:

; Los cursores en un menu
l5060:	defw l5060_fin,5060		;9935   5060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;9939   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;9951
	defb 000h
l5060_fin:
l5070:	defw l5070_fin,5070		;9957   5070
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;995b   ST=STICK(0) OR STICK(1)
	defb 000h
l5070_fin:
l5080:	defw l5080_fin,5080		;996c   5080
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;9970   IF ST<>0 THEN
	defb 020h,00eh,0ech,013h	;9979    5100
	defb 000h
l5080_fin:
l5090:	defw l5090_fin,5090		;997e   5090
	defb 08eh	;9982   RETURN
	defb 000h
l5090_fin:
l5100:	defw l5100_fin,5100		;9984   5100
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;9988   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;9996    Y=Y-1:
	defb 089h,020h,00eh,00ah,014h	;999d   GOTO 5130
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;99a3   5110
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,044h,0eeh,059h,020h,0dah	;99a7   IF ST=5 AND YD>Y THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;99b6    Y=Y+1:
	defb 089h,020h,00eh,00ah,014h	;99bd   GOTO 5130
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;99c3   5120
	defb 08eh	;99c7   RETURN
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;99c9   5130
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;99cd   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;99e4   5140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;99e8   FOR I=1 TO 10:
	defb 083h,03ah	;99f3   NEXT:
	defb 08eh	;99f5   RETURN
	defb 000h
l5140_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5500:	defw l5500_fin,5500		;99f7   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;99fb   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5505:	defw l5505_fin,5505		;9a11   5505
	defb 058h,059h,0efh,00ch,065h,0d1h	;9a15   XY=&HD165
	defb 000h
l5505_fin:
l5510:	defw l5510_fin,5510		;9a1c   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;9a20   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;9a38
	defb 000h
l5510_fin:
l5515:	defw l5515_fin,5515		;9a3a   5515
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9a3e   PRINT#2,NA$
	defb 000h
l5515_fin:
l5520:	defw l5520_fin,5520		;9a46   5520
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;9a4a   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9a62
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;9a7b   5530
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;9a7f   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;9a97
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;9aad   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;9ab1   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;9ac9
	defb 00fh,018h,029h	;9ae1
	defb 000h
l5540_fin:

; Las ultimas variables, los mandos, el planeta (3 = Shizukani) y la casilla
l5550:	defw l5550_fin,5550		;9ae5   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;9ae9   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;9b01
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;9b19
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;9b23   5560
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,014h,03bh,058h,059h	;9b27   PRINT#2,T1;T2;3;XY
	defb 000h
l5560_fin:

; La partida, al disco de la memoria. XY es la casilla del campo en la que se sale
l5570:	defw l5570_fin,5570		;9b36   5570
	defb 0b4h,020h,023h,013h	;9b3a   CLOSE #2
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;9b3f   5580
	defb 08eh	;9b43   RETURN
	defb 000h
l5580_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;9b45   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;9b49   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;9b5f   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;9b63   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5615:	defw l5615_fin,5615		;9b7c   5615
	defb 085h,023h,013h,02ch,04eh,041h,024h	;9b80   INPUT#2,NA$
	defb 000h
l5615_fin:
l5620:	defw l5620_fin,5620		;9b88   5620
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;9b8c   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;9ba4
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;9bbd   5630
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;9bc1   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h	;9bd9
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;9bef   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,011h,029h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h	;9bf3   INPUT#2,H(17),H(18),H(19),H(20),H(21),H(22),H(23),H(24)
	defb 00fh,014h,029h,02ch,048h,028h,00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h	;9c0b
	defb 00fh,018h,029h	;9c23
	defb 000h
l5640_fin:

; Lee las ultimas variables, los mandos y el planeta
l5650:	defw l5650_fin,5650		;9c27   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,019h,029h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h	;9c2b   INPUT#2,H(25),H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01ch,029h,02ch,048h,028h,00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h	;9c43
	defb 00fh,020h,029h,02ch,048h,028h,00fh,021h,029h	;9c5b
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;9c65   5660
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;9c69   INPUT#2,T1,T2,M4
	defb 000h
l5660_fin:

; Lee la partida del disco de la memoria
l5670:	defw l5670_fin,5670		;9c76   5670
	defb 0b4h,020h,023h,013h	;9c7a   CLOSE #2
	defb 000h
l5670_fin:
l5680:	defw l5680_fin,5680		;9c7f   5680
	defb 08eh	;9c83   RETURN
	defb 000h
l5680_fin:

; La partida, al disco de verdad
l5700:	defw l5700_fin,5700		;9c85   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9c89   '●●●● DISK SAVE
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;9c9b   5705
	defb 041h,024h,0efh,022h,052h,041h,04eh,022h,0f1h,0ffh,083h,028h,0ffh,093h,028h,048h,028h,00fh,01eh,029h,029h,02ch,013h,02ch	;9c9f   A$="RAN"+MID$(STR$(H(30)),2,1)+".DAT"
	defb 012h,029h,0f1h,022h,02eh,044h,041h,054h,022h	;9cb7
	defb 000h
l5705_fin:
l5706:	defw l5706_fin,5706		;9cc1   5706
	defb 095h,020h,0a6h,020h,089h,020h,00eh,0a8h,016h	;9cc5   ON ERROR GOTO 5800
	defb 000h
l5706_fin:
l5710:	defw l5710_fin,5710		;9ccf   5710
	defb 0b0h,020h,041h,024h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h,013h	;9cd3   OPEN A$ FOR OUTPUT AS#2
	defb 000h
l5710_fin:
l5715:	defw l5715_fin,5715		;9ce2   5715
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9ce6   PRINT#2,NA$
	defb 000h
l5715_fin:
l5720:	defw l5720_fin,5720		;9cee   5720
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;9cf2   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9d0a
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;9d23   5730
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;9d27   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h	;9d3f
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;9d55   5740
	defb 091h,023h,013h,02ch,048h,028h,00fh,011h,029h,03bh,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h	;9d59   PRINT#2,H(17);H(18);H(19);H(20);H(21);H(22);H(23);H(24)
	defb 00fh,014h,029h,03bh,048h,028h,00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h	;9d71
	defb 00fh,018h,029h	;9d89
	defb 000h
l5740_fin:

; Lo mismo, al disco de verdad
l5750:	defw l5750_fin,5750		;9d8d   5750
	defb 091h,023h,013h,02ch,048h,028h,00fh,019h,029h,03bh,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h	;9d91   PRINT#2,H(25);H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01ch,029h,03bh,048h,028h,00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h	;9da9
	defb 00fh,020h,029h,03bh,048h,028h,00fh,021h,029h	;9dc1
	defb 000h
l5750_fin:
l5760:	defw l5760_fin,5760		;9dcb   5760
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,015h	;9dcf   PRINT#2,T1;T2;4
	defb 000h
l5760_fin:

; La partida, al disco de verdad
l5770:	defw l5770_fin,5770		;9ddb   5770
	defb 0b4h,020h,023h,013h	;9ddf   CLOSE #2
	defb 000h
l5770_fin:
l5780:	defw l5780_fin,5780		;9de4   5780
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9de8   ON ERROR GOTO 0:
	defb 08eh	;9df2   RETURN
	defb 000h
l5780_fin:

; Fallo del disco: dice el numero y pregunta si se repite
l5800:	defw l5800_fin,5800		;9df4   5800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,031h	;9df8   '●●●● ERROR 1
	defb 000h
l5800_fin:
l5810:	defw l5810_fin,5810		;9e08   5810
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0b4h,0d7h,0b0h,0eah,0deh	;9e0c   B$="テ゛ィスクエラーはっせい!!Rエラーは゛んこ゛う"+STR$(ERR)+"E"
	defb 0fdh,09ah,0deh,093h,022h,0f1h,0ffh,093h,028h,0e2h,029h,0f1h,022h,045h,022h	;9e24
	defb 000h
l5810_fin:
;     Error de disco! / Numero de error
l5820:	defw l5820_fin,5820		;9e34   5820
	defb 051h,0efh,011h,03ah	;9e38   Q=0:
	defb 057h,0efh,012h,03ah	;9e3c   W=1:
	defb 051h,057h,0efh,012h,03ah	;9e40   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9e45   GOSUB 3070
	defb 000h
l5820_fin:
l5830:	defw l5830_fin,5830		;9e4b   5830
	defb 0a7h,020h,00eh,0d0h,016h	;9e4f   RESUME 5840
	defb 000h
l5830_fin:
l5840:	defw l5840_fin,5840		;9e55   5840
	defb 042h,024h,0efh,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0e5h,095h,09ch,0efh,09dh,096h,03fh,045h,022h	;9e59   B$="もういちと゛ やりなおしますか?E"
	defb 000h
l5840_fin:
;     Lo intentamos otra vez?
l5850:	defw l5850_fin,5850		;9e70   5850
	defb 051h,0efh,011h,03ah	;9e74   Q=0:
	defb 057h,0efh,014h,03ah	;9e78   W=3:
	defb 051h,057h,0efh,012h,03ah	;9e7c   QW=1:
	defb 08dh,020h,00eh,0feh,00bh	;9e81   GOSUB 3070
	defb 000h
l5850_fin:
l5860:	defw l5860_fin,5860		;9e87   5860
	defb 08dh,020h,00eh,044h,002h,03ah	;9e8b   GOSUB 580:
	defb 08dh,020h,00eh,012h,002h	;9e91   GOSUB 530
	defb 000h
l5860_fin:
l5870:	defw l5870_fin,5870		;9e97   5870
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9e9b   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,002h,017h	;9ea9    5890
	defb 000h
l5870_fin:
l5880:	defw l5880_fin,5880		;9eae   5880
	defb 089h,020h,00eh,0a8h,007h	;9eb2   GOTO 1960
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;9eb8   5890
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9ebc   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0c6h,007h	;9ec6   GOTO 1990
	defb 000h
l5890_fin:

; Fallo del disco al salir: espera a que se meta el disco
l5900:	defw l5900_fin,5900		;9ecc   5900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,052h,052h,04fh,052h,020h,032h	;9ed0   '●●●● ERROR 2
	defb 000h
l5900_fin:
l5910:	defw l5910_fin,5910		;9ee0   5910
	defb 042h,024h,0efh,022h,0c3h,0deh,0a8h,0bdh,0b8h,0b4h,0d7h,0b0h,0eah,08fh,09eh,092h,021h,021h,052h,0c3h,0deh,0a8h,0bdh,0b8h	;9ee4   B$="テ゛ィスクエラーはっせい!!Rテ゛ィスクを ト゛ライフ゛1にいれてRリターンキーを おしてくた゛さい。E"
	defb 086h,020h,0c4h,0deh,0d7h,0b2h,0cch,0deh,031h,0e6h,092h,0fah,0e3h,052h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch	;9efc
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,045h,022h	;9f14
	defb 000h
l5910_fin:
;     Error de disco! / Mete el disco en la unidad 1 / y pulsa RETURN.
l5920:	defw l5920_fin,5920		;9f1e   5920
	defb 08dh,020h,00eh,0eah,00bh	;9f22   GOSUB 3050
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;9f28   5930
	defb 0a7h,020h,00eh,034h,017h	;9f2c   RESUME 5940
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;9f32   5940
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9f36   FOR I=1 TO 100:
	defb 083h	;9f41   NEXT
	defb 000h
l5940_fin:
l5950:	defw l5950_fin,5950		;9f43   5950
	defb 041h,024h,0efh,0ech	;9f47   A$=INKEY$
	defb 000h
l5950_fin:
l5960:	defw l5960_fin,5960		;9f4c   5960
	defb 08bh,020h,041h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9f50   IF A$=CHR$(13) THEN
	defb 020h,00eh,052h,017h,020h	;9f5d    5970 
	defb 03ah,0a1h,020h,00eh,03eh,017h	;9f62   ELSE 5950
	defb 000h
l5960_fin:
l5970:	defw l5970_fin,5970		;9f69   5970
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;9f6d   IF INKEY$<>"" THEN
	defb 020h,00eh,052h,017h	;9f76    5970
	defb 000h
l5970_fin:
l5980:	defw l5980_fin,5980		;9f7b   5980
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9f7f   LINE(16,161)-(239,192),0,BF
	defb 000h
l5980_fin:
l5990:	defw l5990_fin,5990		;9f95   5990
	defb 095h,020h,0a6h,020h,089h,020h,00eh,000h,000h,03ah	;9f99   ON ERROR GOTO 0:
	defb 089h,020h,00eh,0a1h,009h	;9fa3   GOTO 2465
	defb 000h
l5990_fin:

; Los colores
l8000:	defw l8000_fin,8000		;9fa9   8000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04eh,04fh,04dh,041h,04ch,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;9fad   '●●●● NOMAL PALET DATA
	defb 000h
l8000_fin:
l8010:	defw l8010_fin,8010		;9fc6   8010
	defb 084h,020h,035h,02ch,035h,02ch,035h,02ch,020h,031h,02ch,035h,02ch,030h,02ch,020h,031h,02ch,033h,02ch,030h,02ch,020h,036h	;9fca   DATA 5,5,5, 1,5,0, 1,3,0, 6,4,3, 7,7,7, 5,0,0, 7,6,0, 3,0,0
	defb 02ch,034h,02ch,033h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;9fe2
	defb 030h,02ch,020h,033h,02ch,030h,02ch,030h	;9ffa
	defb 000h
l8010_fin:
l8020:	defw l8020_fin,8020		;a003   8020
	defb 084h,020h,037h,02ch,035h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h,02ch,033h,02ch,037h,02ch,020h,030h	;a007   DATA 7,5,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,030h,02ch,030h,02ch	;a01f
	defb 030h	;a037
	defb 000h
l8020_fin:

; El dibujo del cursor
l8050:	defw l8050_fin,8050		;a039   8050
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a03d   '●●●● SPRITE DATA
	defb 000h
l8050_fin:

; El dibujo de la flecha y el del boton de seguir
l8060:	defw l8060_fin,8060		;a051   8060
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a055   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8060_fin:
l8070:	defw l8070_fin,8070		;a06e   8070
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;a072   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8070_fin:

; Frases de la tienda de piezas
l8150:	defw l8150_fin,8150		;a08a   8150
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0c3h,0deh,0b0h,0c0h	;a08e   '●●●● メッセーシ゛ テ゛ータ
	defb 000h
l8150_fin:
l8160:	defw l8160_fin,8160		;a0a2   8160
	defb 03ah,08fh,0e6h,083h,083h,020h,0cah,0dfh,0b0h,0c2h,0bch,0aeh,0afh,0cch,0dfh	;a0a6   '♦♦ ハ゜ーツショッフ゜
	defb 000h
l8160_fin:

; Frases de la tienda de piezas, con acento de barrio
l8170:	defw l8170_fin,8170		;a0b6   8170
	defb 084h,020h,022h,0edh,092h,0f7h,08fh,09ch,08ch,092h,021h,052h,0e4h,0deh,0fah,0e6h,020h,09ch,0f4h,09ch,08eh,093h,096h,03fh	;a0ba   DATA "へいらっしゃい!Rと゛れに しやしょうか?E"
	defb 045h,022h	;a0d2
	defb 000h
l8170_fin:
;     Pasa, pasa! / Que va a ser?
l8180:	defw l8180_fin,8180		;a0d5   8180
	defb 084h,020h,022h,0e1h,08eh,08fh,0e4h,0e1h,08eh,08fh,0e4h,0a4h,095h,097h,08ch,098h,09bh,0fdh,0a1h,052h,047h,04fh,04ch,044h	;a0d9   DATA "ちょっとちょっと、おきゃくさん。RGOLDか゛ たらんよ。E"
	defb 096h,0deh,020h,0e0h,0f7h,0fdh,0f6h,0a1h,045h,022h	;a0f1
	defb 000h
l8180_fin:
;     Eh, eh, jefe. / Te falta GOLD.
l8190:	defw l8190_fin,8190		;a0fc   8190
	defb 084h,020h,022h,0eeh,096h,0e6h,020h,092h,0f9h,0e9h,096h,092h,03fh,045h,022h,02ch,022h,0efh,0e0h,097h,0e3h,098h,0fah,0f6h	;a100   DATA "ほかに いるのかい?E","またきてくれよな!E"
	defb 0e5h,021h,045h,022h	;a118
	defb 000h
l8190_fin:
;     Quieres algo mas?
;     Vuelve cuando quieras!
l8200:	defw l8200_fin,8200		;a11d   8200
	defb 084h,020h,022h,095h,095h,097h,0e6h,0a4h,0e4h,0deh,093h,0f3h,021h,045h,022h	;a121   DATA "おおきに、と゛うも!E"
	defb 000h
l8200_fin:
;     Muchas gracias!

; Frases del taller
l8250:	defw l8250_fin,8250		;a131   8250
	defb 03ah,08fh,0e6h,083h,083h,020h,0d8h,0cdh,0dfh,0b1h,0b0h,0bch,0aeh,0afh,0cch,0dfh	;a135   '♦♦ リヘ゜アーショッフ゜
	defb 000h
l8250_fin:
l8260:	defw l8260_fin,8260		;a146   8260
	defb 084h,020h,022h,0f6h,08fh,09ch,08ch,021h,020h,09ch,08dh,093h,0f8h,0e3h,0deh,097h,0e0h,09eh,0deh,0a1h,052h,096h,0deh,0fdh	;a14a   DATA "よっしゃ! しゅうりて゛きたせ゛。Rか゛んは゛れよ!E"
	defb 0eah,0deh,0fah,0f6h,021h,045h,022h	;a162
	defb 000h
l8260_fin:
;     Hala, reparado! / Animo!
l8270:	defw l8270_fin,8270		;a16a   8270
	defb 084h,020h,022h,047h,04fh,04ch,044h,096h,0deh,020h,0e0h,0f8h,0fdh,099h,094h,0a4h,09ch,08dh,093h,0f8h,0e3h,0deh,097h,0fdh	;a16e   DATA "GOLDか゛ たりんけえ、しゅうりて゛きんそ゛。E"
	defb 09fh,0deh,0a1h,045h,022h	;a186
	defb 000h
l8270_fin:
;     Te falta GOLD, asi que no te lo reparo.
l8280:	defw l8280_fin,8280		;a18c   8280
	defb 084h,020h,022h,0e4h,0deh,09ah,0f3h,020h,09ah,0fch,0fah,0e3h,0e8h,094h,09eh,0deh,0a1h,045h,022h	;a190   DATA "と゛こも こわれてねえせ゛。E"
	defb 000h
l8280_fin:
;     No tienes nada roto.
l8285:	defw l8285_fin,8285		;a1a4   8285
	defb 084h,020h,022h,0efh,0e0h,020h,097h,0e5h,0f6h,0a1h,045h,022h	;a1a8   DATA "また きなよ。E"
	defb 000h
l8285_fin:
;     Vuelve otro dia.

; Frases de la policia
l8300:	defw l8300_fin,8300		;a1b5   8300
	defb 03ah,08fh,0e6h,083h,083h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0ceh,0dfh,0d8h,0bdh	;a1b9   '♦♦ スヘ゜ースホ゜リス
	defb 000h
l8300_fin:

; El que compra puntos HIT: paga ocho GOLD por cada uno, y echa a gritos al que no trae
l8310:	defw l8310_fin,8310		;a1c9   8310
	defb 084h,020h,022h,0f6h,093h,021h,020h,09dh,0efh,0e8h,094h,096h,0deh,0a4h,095h,0efh,094h,09bh,0fdh,0e9h,048h,049h,054h,0ceh	;a1cd   DATA "よう! すまねえか゛、おまえさんのHITホ゜イントをR8は゛いて゛うってくれねえかい?E"
	defb 0dfh,0b2h,0ddh,0c4h,086h,052h,038h,0eah,0deh,092h,0e3h,0deh,093h,08fh,0e3h,098h,0fah,0e8h,094h,096h,092h,03fh,045h,022h	;a1e5
	defb 000h
l8310_fin:
;     Hola! Perdona, me vendes tus / puntos HIT a ocho GOLD cada uno?
l8320:	defw l8320_fin,8320		;a1fe   8320
	defb 084h,020h,022h,091h,0f8h,096h,0deh,0e4h,0f6h,0a1h,020h,0efh,0e0h,097h,0e3h,098h,0fah,0e5h,021h,045h,022h	;a202   DATA "ありか゛とよ。 またきてくれな!E"
	defb 000h
l8320_fin:
;     Gracias. Vuelve por aqui!
l8330:	defw l8330_fin,8330		;a218   8330
	defb 084h,020h,022h,048h,049h,054h,0ceh,0dfh,0b2h,0ddh,0c4h,0e9h,0e8h,094h,0f4h,0e2h,0eah,020h,0e4h,08fh,0e4h,0e4h,097h,094h	;a21c   DATA "HITホ゜イントのねえやつは とっとときえな!E"
	defb 0e5h,021h,045h,022h	;a234
	defb 000h
l8330_fin:
;     El que no tenga puntos HIT, fuera!
l8340:	defw l8340_fin,8340		;a239   8340
	defb 084h,020h,022h,093h,0f9h,097h,096h,0deh,0e8h,094h,0fdh,0e5h,0f7h,020h,0eah,092h,08fh,0e3h,098h,0f9h,0fdh,09ch,0deh,08ch	;a23d   DATA "うるきか゛ねえんなら はいってくるんし゛ゃねえ!Rふ゛っとは゛すそ゛!!E"
	defb 0e8h,094h,021h,052h,0ech,0deh,08fh,0e4h,0eah,0deh,09dh,09fh,0deh,021h,021h,045h,022h	;a255
	defb 000h
l8340_fin:
;     Si no vas a vender, no entres! / Que te parto la cara!

; Lo que se vende. El Light Shield esta mal escrito: ライトシルート
l9000:	defw l9000_fin,9000		;a267   9000
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,041h,04dh,045h	;a26b   '●●●● PARTS NAME
	defb 000h
l9000_fin:

; Lo que se vende
l9010:	defw l9010_fin,9010		;a27e   9010
	defb 084h,020h,0bdh,0cfh,0b0h,0c4h,0ceh,0deh,0ddh,0cah,0deh,0b0h,02ch,0cah,0dfh,0b0h,0c3h,0a8h,0b8h,0d9h,0b7h,0ach,0c9h,0ddh	;a282   DATA スマートホ゛ンハ゛ー,ハ゜ーティクルキャノン,ファイナルキャノン,スキャッターレーサ゛ー
	defb 02ch,0cch,0a7h,0b2h,0c5h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0bdh,0b7h,0ach,0afh,0c0h,0b0h,0dah,0b0h,0bbh,0deh,0b0h	;a29a
	defb 000h
l9010_fin:
;     Smart Bomber
;     Particle Cannon
;     Final Cannon
;     Scatter Laser
l9020:	defw l9020_fin,9020		;a2b1   9020
	defb 084h,020h,0cah,0deh,0b2h,0b5h,0dah,0ddh,0c4h,0bfh,0b0h,0c4h,0deh,02ch,0cdh,0cbh,0deh,0b0h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch	;a2b5   DATA ハ゛イオレントソート゛,ヘヒ゛ートマホーク,アトミックソート゛
	defb 0b1h,0c4h,0d0h,0afh,0b8h,0bfh,0b0h,0c4h,0deh	;a2cd
	defb 000h
l9020_fin:
;     Violent Sword
;     Heavy Tomahawk
;     Atomic Sword
l9030:	defw l9030_fin,9030		;a2d7   9030
	defb 084h,020h,0cch,0d9h,0b1h,0b0h,0cfh,0b0h,02ch,0bdh,0c4h,0dbh,0ddh,0b8h,0deh,0b1h,0b0h,0cfh,0b0h,02ch,0b1h,0d2h,0b0h,0bch	;a2db   DATA フルアーマー,ストロンク゛アーマー,アメーシ゛ンク゛アーマ,フ゜ロテクトシールト゛
	defb 0deh,0ddh,0b8h,0deh,0b1h,0b0h,0cfh,02ch,0cch,0dfh,0dbh,0c3h,0b8h,0c4h,0bch,0b0h,0d9h,0c4h,0deh	;a2f3
	defb 000h
l9030_fin:
;     Full Armor
;     Strong Armor
;     Amazing Armor
;     Protect Shield
l9040:	defw l9040_fin,9040		;a307   9040
	defb 084h,020h,0bdh,0b0h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0b8h,0deh,0dah,0b0h,0c4h,0b4h,0ddh,0bch,0deh,0ddh,02ch	;a30b   DATA スーハ゜ーシールト゛,ク゛レートエンシ゛ン,ナオルセ゛
	defb 0c5h,0b5h,0d9h,0beh,0deh	;a323
	defb 000h
l9040_fin:
;     Super Shield
;     Great Engine
;     Naoruze ("Te arreglo!")

; Los precios
l9060:	defw l9060_fin,9060		;a329   9060
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,047h,04fh,04ch,044h,053h	;a32d   '●●●● PARTS GOLDS
	defb 000h
l9060_fin:

; Los precios: el Scatter Laser cuesta 80.000
l9070:	defw l9070_fin,9070		;a341   9070
	defb 084h,020h,031h,030h,030h,030h,030h,02ch,032h,030h,030h,030h,030h,02ch,034h,030h,030h,030h,030h,02ch,038h,030h,030h,030h	;a345   DATA 10000,20000,40000,80000,20000,30000,50000
	defb 030h,02ch,032h,030h,030h,030h,030h,02ch,033h,030h,030h,030h,030h,02ch,035h,030h,030h,030h,030h	;a35d
	defb 000h
l9070_fin:
l9080:	defw l9080_fin,9080		;a371   9080
	defb 084h,020h,031h,032h,030h,030h,030h,02ch,032h,038h,030h,030h,030h,02ch,036h,032h,030h,030h,030h,02ch,031h,035h,030h,030h	;a375   DATA 12000,28000,62000,15000,36000,28000,7400
	defb 030h,02ch,033h,036h,030h,030h,030h,02ch,032h,038h,030h,030h,030h,02ch,037h,034h,030h,030h	;a38d
	defb 000h
l9080_fin:

; De que clase es cada cosa
l9090:	defw l9090_fin,9090		;a3a0   9090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,04eh,055h,04dh,042h,045h,052h,020h,020h,020h,031h	;a3a4   '●●●● PARTS NUMBER   1:GUN 2:SHORD 3:ARM 4:SHILD 5:EN 6:OPT
	defb 03ah,047h,055h,04eh,020h,032h,03ah,053h,048h,04fh,052h,044h,020h,033h,03ah,041h,052h,04dh,020h,034h,03ah,053h,048h,049h	;a3bc
	defb 04ch,044h,020h,035h,03ah,045h,04eh,020h,036h,03ah,04fh,050h,054h	;a3d4
	defb 000h
l9090_fin:
l9100:	defw l9100_fin,9100		;a3e2   9100
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,032h,02ch,032h,02ch,032h	;a3e6   DATA 1,1,1,1,2,2,2
	defb 000h
l9100_fin:
l9110:	defw l9110_fin,9110		;a3f6   9110
	defb 084h,020h,033h,02ch,033h,02ch,033h,02ch,034h,02ch,034h,02ch,035h,02ch,036h	;a3fa   DATA 3,3,3,4,4,5,6
	defb 000h
l9110_fin:

; Fuerza, multiplicador y numero de cada cosa
l9120:	defw l9120_fin,9120		;a40a   9120
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,052h,054h,053h,020h,050h,04fh,057h,045h,052h	;a40e   '●●●● PARTS POWER
	defb 000h
l9120_fin:

; Por cada cosa: su fuerza o su defensa, su correccion y su numero
l9130:	defw l9130_fin,9130		;a422   9130
	defb 084h,020h,031h,030h,030h,030h,02ch,030h,02ch,039h,02ch,020h,031h,032h,030h,030h,02ch,030h,02ch,031h,032h,02ch,020h,031h	;a426   DATA 1000,0,9, 1200,0,12, 1420,0,14, 1750,0,15
	defb 034h,032h,030h,02ch,030h,02ch,031h,034h,02ch,020h,031h,037h,035h,030h,02ch,030h,02ch,031h,035h	;a43e
	defb 000h
l9130_fin:
l9135:	defw l9135_fin,9135		;a452   9135
	defb 084h,020h,031h,031h,035h,030h,02ch,031h,030h,030h,02ch,039h,02ch,020h,031h,033h,030h,030h,02ch,030h,02ch,031h,030h,02ch	;a456   DATA 1150,100,9, 1300,0,10, 1580,0,13
	defb 020h,031h,035h,038h,030h,02ch,030h,02ch,031h,033h	;a46e
	defb 000h
l9135_fin:
l9140:	defw l9140_fin,9140		;a479   9140
	defb 084h,020h,034h,030h,030h,02ch,030h,02ch,036h,02ch,020h,036h,038h,030h,02ch,030h,02ch,037h,02ch,020h,031h,030h,030h,030h	;a47d   DATA 400,0,6, 680,0,7, 1000,0,8, 500,0,6
	defb 02ch,030h,02ch,038h,02ch,020h,035h,030h,030h,02ch,030h,02ch,036h	;a495
	defb 000h
l9140_fin:
l9145:	defw l9145_fin,9145		;a4a3   9145
	defb 084h,020h,037h,036h,030h,02ch,030h,02ch,037h,02ch,020h,038h,02ch,030h,02ch,035h,02ch,020h,035h,02ch,030h,02ch,030h	;a4a7   DATA 760,0,7, 8,0,5, 5,0,0
	defb 000h
l9145_fin:

; Los rangos
l9200:	defw l9200_fin,9200		;a4bf   9200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,04bh	;a4c3   '●●●● RANK
	defb 000h
l9200_fin:

; Los cuatro rangos
l9210:	defw l9210_fin,9210		;a4d0   9210
	defb 084h,020h,0c9h,0b0h,0cfh,0d9h,02ch,0d0h,0c4h,0deh,0d9h,02ch,0b1h,0afh,0cah,0dfh,0b0h,02ch,0b4h,0b8h,0beh,0dah,0ddh,0c4h	;a4d4   DATA ノーマル,ミト゛ル,アッハ゜ー,エクセレント
	defb 000h
l9210_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Lo que cuentan en el bar
l9350:	defw l9350_fin,9350		;a4ed   9350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bbh,0b6h,0cah,0deh	;a4f1   '●●●● サカハ゛
	defb 000h
l9350_fin:
l9360:	defw l9360_fin,9360		;a4fe   9360
	defb 084h,020h,022h,095h,0efh,094h,09bh,0fdh,0a4h,0f0h,096h,099h,0e5h,092h,096h,095h,0e0h,0deh,0e8h,094h,0a1h,052h,0f6h,09fh	;a502   DATA "おまえさん、みかけないかおた゛ねえ。Rよそのうちゅうからきたのかい?E"
	defb 0e9h,093h,0e1h,08dh,093h,096h,0f7h,097h,0e0h,0e9h,096h,092h,03fh,045h,022h	;a51a
	defb 000h
l9360_fin:
;     No me suena tu cara. / Vienes de otro universo?
l9670:	defw l9670_fin,9670		;a52a   9670
	defb 084h,020h,022h,0d0h,0b6h,0ddh,09eh,092h,0e6h,0eah,020h,09eh,092h,0ech,0deh,0e2h,096h,0deh,09dh,0fdh,0e3h,0deh,092h,0f9h	;a52e   DATA "ミカンせいには せいふ゛つか゛すんて゛いるそうた゛。E"
	defb 09fh,093h,0e0h,0deh,0a1h,045h,022h	;a546
	defb 000h
l9670_fin:
;     Dicen que en Mikan hay seres vivos.
l9680:	defw l9680_fin,9680		;a54e   9680
	defb 084h,020h,022h,09ah,09ah,0e9h,0e4h,0deh,093h,098h,0e2h,0e6h,0eah,0a4h,0e3h,0fdh,09fh,093h,09fh,093h,0e1h,096h,0deh,091h	;a552   DATA "ここのと゛うくつには、てんそうそうちか゛あるせ゛。E"
	defb 0f9h,09eh,0deh,0a1h,045h,022h	;a56a
	defb 000h
l9680_fin:
;     En la cueva de aqui hay un teletransporte.
l9690:	defw l9690_fin,9690		;a571   9690
	defb 084h,020h,022h,0e1h,096h,09ah,0deh,0fbh,020h,097h,0f0h,08eh,093h,0e5h,0d2h,0b6h,086h,0f6h,098h,0f0h,0f9h,096h,0deh,0a4h	;a575   DATA "ちかこ゛ろ きみょうなメカをよくみるか゛、Rいったい と゛こからきてるのか・・・。Rあんたしらないか?E"
	defb 052h,092h,08fh,0e0h,092h,020h,0e4h,0deh,09ah,096h,0f7h,097h,0e3h,0f9h,0e9h,096h,0a5h,0a5h,0a5h,0a1h,052h,091h,0fdh,0e0h	;a58d
	defb 09ch,0f7h,0e5h,092h,096h,03fh,045h,022h	;a5a5
	defb 000h
l9690_fin:
;     Ultimamente se ven robots muy raros. / De donde saldran...? / Tu sabes algo?

; Baja la musica poco a poco y la calla
l9800:	defw l9800_fin,9800		;a5ae   9800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,020h,04fh,046h,046h	;a5b2   '●●●● SOUN OFF
	defb 000h
l9800_fin:
l9810:	defw l9810_fin,9810		;a5c3   9810
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;a5c7   _MGSND(4,128,32)
	defb 000h
l9810_fin:
l9820:	defw l9820_fin,9820		;a5d7   9820
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;a5db   FOR I=1 TO 600:
	defb 083h	;a5e7   NEXT
	defb 000h
l9820_fin:
l9830:	defw l9830_fin,9830		;a5e9   9830
	defb 05fh,043h,04ch,052h,053h,044h	;a5ed   _CLRSD
	defb 000h
l9830_fin:
l9840:	defw l9840_fin,9840		;a5f4   9840
	defb 08eh	;a5f8   RETURN
	defb 000h
l9840_fin:

; No hay mas lineas
	defw 00000h		;a5fa
