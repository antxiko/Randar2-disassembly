; RANDAR II - MSX2 (COMPILE, 1989) - TITLE.BAS: el titulo, el nombre y la partida guardada, 190 lineas
; Es el fichero TITLE.BAS. El mismo programa, solo en texto: src/title.bas. Generado por tools/programa.py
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
;   KK    la tecla, en numero
;   KK$   la tecla
;   M4    el planeta en el que se esta
;   MM$   lo que se va tecleando
;   N     cuentas de los colores
;   NA$   el nombre del jugador
;   Q     por que letra de la frase va, o en que columna
;   S     hacia donde se empuja el mando
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   W     el renglon de la frase, en los pueblos
;   Y     donde se pinta: fila; o la opcion elegida

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Firma: Randar II, Revenge of Death, presentado por Compile, 1989
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8005   '●●●●                 revenge of death
	defb 072h,065h,076h,065h,06eh,067h,065h,020h,06fh,066h,020h,064h,065h,061h,074h,068h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;802e   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8032   '●●●●                    RANDAR  II
	defb 020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,020h,049h,049h	;804a
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;8058   30
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,050h,072h,065h	;805c   '●●●●              Presented by    COMPILE
	defb 073h,065h,06eh,074h,065h,064h,020h,062h,079h,020h,020h,020h,020h,043h,04fh,04dh,050h,049h,04ch,045h	;8074
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;8089   40
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h	;808d   '●●●●                1989   (C) COMPILE
	defb 039h,038h,039h,020h,020h,020h,028h,043h,029h,020h,043h,04fh,04dh,050h,049h,04ch,045h	;80a5
	defb 000h
l40_fin:

; El titulo
l50:	defw l50_fin,50		;80b7   50
	defb 03ah,08fh,0e6h	;80bb   '
	defb 000h
l50_fin:

; SCREEN 5, un disco en la memoria para pasar la partida de un programa a otro, y el canal 1 para escribir letras en la pantalla
l60:	defw l60_fin,60		;80bf   60
	defb 0c5h,020h,016h,02ch,013h	;80c3   SCREEN 5,2
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;80c9   70
	defb 0bdh,020h,016h,02ch,011h,02ch,011h,03ah	;80cd   COLOR 5,0,0:
	defb 09fh	;80d5   CLS
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;80d7   80
	defb 0cdh,0b7h,0efh,013h,03ah	;80db   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h	;80e0   DIM H(35)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;80e8   90
	defb 05fh,020h,04dh,045h,04dh,049h,04eh,049h,028h,01ch,000h,005h,029h	;80ec   _ MEMINI(1280)
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;80fa   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;80fe   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; Colores
l110:	defw l110_fin,110		;810c   110
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;8110   '●●●● PALET SET
	defb 000h
l110_fin:

; Los colores, con la pantalla apagada
l120:	defw l120_fin,120		;8122   120
	defb 08ch,020h,00eh,086h,006h	;8126   RESTORE 1670
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;812c   130
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;8130   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;813b   READ A,B,C
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;8143   140
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h	;8147   COLOR=(I,A,B,C)
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;8153   150
	defb 083h	;8157   NEXT
	defb 000h
l150_fin:
l160:	defw l160_fin,160		;8159   160
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,026h,042h,031h,030h,031h,031h,031h,031h,031h,031h	;815d   VDP(1)=VDP(1) AND &B10111111
	defb 000h
l160_fin:

; El titulo, dibujado
l170:	defw l170_fin,170		;8174   170
	defb 03ah,08fh,0e6h	;8178   '
	defb 000h
l170_fin:

; El sprite del cursor
l180:	defw l180_fin,180		;817c   180
	defb 08ch,020h,00eh,0a4h,006h	;8180   RESTORE 1700
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8186   190
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;818a   FOR I=1 TO 8
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8194   200
	defb 087h,020h,041h,024h,03ah	;8198   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,042h,022h,0f1h,041h,024h,029h,029h	;819d   B$=B$+CHR$(VAL("&B"+A$))
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;81b3   210
	defb 083h,03ah	;81b7   NEXT:
	defb 0c7h,024h,028h,011h,029h,0efh,042h,024h,03ah	;81b9   SPRITE$(0)=B$:
	defb 042h,024h,0efh,022h,022h	;81c2   B$=""
	defb 000h
l210_fin:

; El dibujo del titulo, comprimido, y su musica
l220:	defw l220_fin,220		;81c8   220
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,054h,049h,054h,04ch,045h	;81cc   '●●●● PUT TITLE
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;81de   230
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;81e2   SETPAGE,3
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;81ea   240
	defb 0cfh,020h,022h,054h,049h,054h,04ch,045h,02eh,043h,04fh,04dh,022h,02ch,053h	;81ee   BLOAD "TITLE.COM",S
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;81fe   250
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8202   SETPAGE,0
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;820a   260
	defb 05fh,042h,049h,052h,04fh,04eh,020h,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;820e   _BIRON (3,0,0,0)
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;821f   270
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,026h,042h,030h,031h,030h,030h,030h,030h,030h,030h	;8223   VDP(1)=VDP(1) OR &B01000000
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;823a   280
	defb 05fh,053h,04fh,055h,054h,028h,012h,029h	;823e   _SOUT(1)
	defb 000h
l280_fin:

; Espera el boton, o el segundo del mando
l290:	defw l290_fin,290		;8247   290
	defb 03ah,08fh,0e6h	;824b   '
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;824f   300
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8253   FOR I=1 TO 100:
	defb 083h	;825e   NEXT
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8260   310
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;8264   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,054h,001h	;8275    340
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;827a   320
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;827e   IF STRIG(3) THEN
	defb 020h,00eh,054h,001h	;8287    340
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;828c   330
	defb 089h,020h,00eh,036h,001h	;8290   GOTO 310
	defb 000h
l330_fin:

; El cartel de START y CONTINUE, por la pagina de detras
l340:	defw l340_fin,340		;8296   340
	defb 03ah,08fh,0e6h	;829a   '
	defb 000h
l340_fin:
l345:	defw l345_fin,345		;829e   345
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;82a2   FOR I=1 TO 100:
	defb 083h	;82ad   NEXT
	defb 000h
l345_fin:
l346:	defw l346_fin,346		;82af   346
	defb 0d2h,050h,041h,047h,045h,02ch,012h	;82b3   SETPAGE,1
	defb 000h
l346_fin:
l350:	defw l350_fin,350		;82bb   350
	defb 0afh,028h,00fh,04ch,02ch,00fh,0a8h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0c7h,029h,02ch,012h,02ch,042h,046h	;82bf   LINE(76,168)-(159,199),1,BF
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;82d5   360
	defb 0afh,028h,00fh,04ch,02ch,00fh,0a8h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0c7h,029h,02ch,00fh,00fh,02ch,042h	;82d9   LINE(76,168)-(159,199),15,B
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;82ef   370
	defb 0bdh,020h,018h	;82f3   COLOR 7
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;82f7   380
	defb 0c2h,028h,00fh,05ah,02ch,00fh,0afh,029h,03ah	;82fb   PSET(90,175):
	defb 091h,023h,012h,02ch,022h,053h,054h,041h,052h,054h,022h	;8304   PRINT#1,"START"
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;8310   390
	defb 0c2h,028h,00fh,05ah,02ch,00fh,0b9h,029h,03ah	;8314   PSET(90,185):
	defb 091h,023h,012h,02ch,022h,043h,04fh,04eh,054h,049h,04eh,055h,045h,022h	;831d   PRINT#1,"CONTINUE"
	defb 000h
l390_fin:
l391:	defw l391_fin,391		;832c   391
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;8330   SETPAGE,0
	defb 000h
l391_fin:
l392:	defw l392_fin,392		;8338   392
	defb 0d6h,028h,00fh,04ch,02ch,00fh,0a8h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0c7h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch	;833c   COPY(76,168)-(159,199),1 TO (76,168),0
	defb 02ch,00fh,0a8h,029h,02ch,011h	;8354
	defb 000h
l392_fin:

; Elegir con los cursores
l400:	defw l400_fin,400		;835b   400
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04fh,02ch,00fh,0adh,029h,02ch,014h,02ch,011h,03ah	;835f   PUTSPRITE 0,(79,173),3,0:
	defb 059h,0efh,012h	;8370   Y=1
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;8374   410
	defb 053h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8378   S=STICK(0) OR STICK(1)
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8388   420
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;838c   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,0e0h,001h	;839d    480
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;83a2   430
	defb 08bh,020h,053h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;83a6   IF S=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;83b3    Y=1:
	defb 089h,020h,00eh,0cch,001h	;83b8   GOTO 460
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;83be   440
	defb 08bh,020h,053h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;83c2   IF S=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;83cf    Y=2:
	defb 089h,020h,00eh,0cch,001h	;83d4   GOTO 460
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;83da   450
	defb 089h,020h,00eh,09ah,001h	;83de   GOTO 410
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;83e4   460
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04fh,02ch,00fh,0adh,0f1h,028h,059h,0f2h,012h,029h,0f3h,00fh,00ah,029h,02ch,014h,02ch	;83e8   PUTSPRITE 0,(79,173+(Y-1)*10),3,0
	defb 011h	;8400
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8402   470
	defb 089h,020h,00eh,09ah,001h	;8406   GOTO 410
	defb 000h
l470_fin:

; A una partida nueva o a la guardada
l480:	defw l480_fin,480		;840c   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8410   PUTSPRITE 0,(0,215):
	defb 09fh	;841c   CLS
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;841e   490
	defb 095h,020h,059h,020h,089h,020h,00eh,0f4h,001h,02ch,00eh,076h,002h	;8422   ON Y GOTO 500,630
	defb 000h
l490_fin:

; El nombre se escribe en kana. Si se teclean letras latinas, rinie: "Te he dicho que lo escribas en kana!"
l500:	defw l500_fin,500		;8430   500
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,049h,04eh,050h,055h,054h,020h,04eh,041h,04dh,045h	;8434   '●●● INPUT NAME
	defb 000h
l500_fin:
l505:	defw l505_fin,505		;8446   505
	defb 098h,020h,00ch,0ach,0fch,02ch,012h	;844a   POKE &HFCAC,1
	defb 000h
l505_fin:
l510:	defw l510_fin,510		;8452   510
	defb 0c2h,028h,00fh,034h,02ch,00fh,01eh,029h,03ah	;8456   PSET(52,30):
	defb 091h,023h,012h,02ch,022h,0e5h,0efh,094h,086h,020h,096h,0e5h,0e3h,0deh,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h	;845f   PRINT#1,"なまえを かなて゛いれてくた゛さい。"
	defb 000h
l510_fin:
;     Escribe tu nombre en kana.
l520:	defw l520_fin,520		;8478   520
	defb 0afh,028h,00fh,064h,02ch,00fh,050h,029h,0f2h,028h,00fh,090h,02ch,00fh,050h,029h,02ch,00fh,00fh	;847c   LINE(100,80)-(144,80),15
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8490   530
	defb 0c2h,028h,00fh,018h,02ch,00fh,096h,029h,03ah	;8494   PSET(24,150):
	defb 091h,023h,012h,02ch,022h,093h,0e1h,095h,0fch,08fh,0e0h,0f7h,020h,0d8h,0c0h,0b0h,0ddh,0b7h,0b0h,086h,020h,095h,09ch,0e3h	;849d   PRINT#1,"うちおわったら リターンキーを おしてくた゛さい。"
	defb 098h,0e0h,0deh,09bh,092h,0a1h,022h	;84b5
	defb 000h
l530_fin:
;     Cuando acabes, pulsa RETURN.
l540:	defw l540_fin,540		;84bd   540
	defb 0bdh,020h,00fh,00fh,03ah	;84c1   COLOR 15:
	defb 089h,020h,00eh,026h,002h	;84c6   GOTO 550
	defb 000h
l540_fin:
l541:	defw l541_fin,541		;84cc   541
	defb 0c2h,028h,00fh,040h,02ch,00fh,064h,029h,03ah	;84d0   PSET(64,100):
	defb 091h,023h,012h,02ch,022h,096h,0e5h,0e3h,0deh,093h,0e3h,08fh,0e3h,020h,092h,08fh,0e0h,0e3h,0deh,09ch,08eh,021h,022h	;84d9   PRINT#1,"かなて゛うてって いったて゛しょ!"
	defb 000h
l541_fin:
;     Que lo escribas en kana, te he dicho!

; Y al rato lo borra y vuelve a poner el kana
l542:	defw l542_fin,542		;84f1   542
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,02ch,001h,03ah	;84f5   FOR I=1 TO 300:
	defb 083h,03ah	;8501   NEXT:
	defb 0afh,028h,00fh,040h,02ch,00fh,064h,029h,0f2h,028h,00fh,0e6h,02ch,00fh,06eh,029h,02ch,011h,02ch,042h,046h	;8503   LINE(64,100)-(230,110),0,BF
	defb 000h
l542_fin:
l543:	defw l543_fin,543		;8519   543
	defb 098h,020h,00ch,0ach,0fch,02ch,012h,03ah	;851d   POKE &HFCAC,1:
	defb 04bh,04bh,024h,0efh,022h,022h,03ah	;8525   KK$="":
	defb 089h,020h,00eh,03ah,002h	;852c   GOTO 570
	defb 000h
l543_fin:

; Una tecla
l550:	defw l550_fin,550		;8532   550
	defb 04bh,04bh,024h,0efh,0ech,03ah	;8536   KK$=INKEY$:
	defb 08bh,020h,04bh,04bh,024h,0efh,022h,022h,020h,0dah	;853c   IF KK$="" THEN
	defb 020h,00eh,026h,002h	;8546    550
	defb 000h
l550_fin:
l555:	defw l555_fin,555		;854b   555
	defb 08bh,020h,0ffh,095h,028h,04bh,04bh,024h,029h,0eeh,00ch,040h,000h,020h,0f6h,020h,0ffh,095h,028h,04bh,04bh,024h,029h,0f0h	;854f   IF ASC(KK$)>&H40 AND ASC(KK$)<&H7B THEN
	defb 00ch,07bh,000h,020h,0dah	;8567
	defb 020h,00eh,01dh,002h	;856c    541
	defb 000h
l555_fin:

; RETURN acaba, la de borrar borra, y lo demas se aniade: caben ocho, pero solo se ven seis
l560:	defw l560_fin,560		;8571   560
	defb 04bh,04bh,0efh,0ffh,095h,028h,04bh,04bh,024h,029h,03ah	;8575   KK=ASC(KK$):
	defb 08bh,020h,04bh,04bh,0efh,00fh,00dh,020h,0dah	;8580   IF KK=13 THEN
	defb 020h,00eh,062h,002h	;8589    610
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;858e   570
	defb 08bh,020h,04bh,04bh,0efh,019h,020h,0f6h,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0eeh,011h,020h,0dah	;8592   IF KK=8 AND LEN(MM$)>0 THEN
	defb 020h,04dh,04dh,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,02ch,0ffh,092h,028h,04dh,04dh,024h,029h,0f2h,012h,029h,03ah	;85a6    MM$=LEFT$(MM$,LEN(MM$)-1):
	defb 089h,020h,00eh,04eh,002h	;85bd   GOTO 590
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;85c3   580
	defb 08bh,020h,0ffh,092h,028h,04dh,04dh,024h,029h,0f0h,019h,020h,0f6h,020h,04bh,04bh,0eeh,00fh,020h,020h,0dah	;85c7   IF LEN(MM$)<8 AND KK>32 THEN
	defb 020h,04dh,04dh,024h,0efh,04dh,04dh,024h,0f1h,04bh,04bh,024h	;85dc    MM$=MM$+KK$
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;85e9   590
	defb 041h,024h,0efh,0ffh,081h,028h,04dh,04dh,024h,0f1h,022h,020h,020h,020h,020h,020h,020h,022h,02ch,017h,029h	;85ed   A$=LEFT$(MM$+"      ",6)
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;8603   600
	defb 0c2h,028h,00fh,064h,02ch,00fh,046h,029h,02ch,011h,03ah	;8607   PSET(100,70),0:
	defb 091h,020h,023h,012h,02ch,041h,024h,03ah	;8612   PRINT #1,A$:
	defb 089h,020h,00eh,026h,002h	;861a   GOTO 550
	defb 000h
l600_fin:

; Quita los blancos de detras
l610:	defw l610_fin,610		;8620   610
	defb 04eh,041h,024h,0efh,041h,024h,03ah	;8624   NA$=A$:
	defb 09fh,03ah	;862b   CLS:
	defb 059h,0efh,011h	;862d   Y=0
	defb 000h
l610_fin:
l611:	defw l611_fin,611		;8631   611
	defb 051h,0efh,012h,03ah	;8635   Q=1:
	defb 098h,020h,00ch,0ach,0fch,02ch,011h	;8639   POKE &HFCAC,0
	defb 000h
l611_fin:
l612:	defw l612_fin,612		;8641   612
	defb 08bh,020h,0ffh,083h,028h,04eh,041h,024h,02ch,051h,02ch,012h,029h,0efh,022h,020h,022h,020h,020h,0f7h,020h,051h,0efh,018h	;8645   IF MID$(NA$,Q,1)=" "  OR Q=7 THEN
	defb 020h,0dah	;865d
	defb 020h,00eh,065h,002h,020h	;865f    613 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8664   ELSE Q=Q+1:
	defb 089h,020h,00eh,064h,002h	;866d   GOTO 612
	defb 000h
l612_fin:
l613:	defw l613_fin,613		;8673   613
	defb 051h,0efh,051h,0f2h,012h,03ah	;8677   Q=Q-1:
	defb 04eh,041h,024h,0efh,0ffh,083h,028h,04eh,041h,024h,02ch,012h,02ch,051h,029h	;867d   NA$=MID$(NA$,1,Q)
	defb 000h
l613_fin:

; Calla la musica y a preparar la pantalla del juego
l620:	defw l620_fin,620		;868d   620
	defb 08dh,020h,00eh,054h,006h	;8691   GOSUB 1620
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;8697   630
	defb 08dh,020h,00eh,054h,006h	;869b   GOSUB 1620
	defb 000h
l630_fin:

; La pantalla con el marco, comprimida, y sus colores
l640:	defw l640_fin,640		;86a1   640
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,026h,042h,031h,030h,031h,031h,031h,031h,031h,031h	;86a5   VDP(1)=VDP(1) AND &B10111111
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;86bc   650
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;86c0   SETPAGE,3:
	defb 0cfh,020h,022h,053h,043h,052h,02eh,043h,04fh,04dh,022h,02ch,053h	;86c8   BLOAD "SCR.COM",S
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;86d6   660
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;86da   _BIRON(3,0,0,0)
	defb 000h
l660_fin:
l670:	defw l670_fin,670		;86ea   670
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;86ee   SETPAGE,0
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;86f6   680
	defb 08ch,020h,00eh,032h,005h	;86fa   RESTORE 1330
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8700   690
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00fh,03ah	;8704   FOR I=1 TO 15:
	defb 087h,020h,041h,02ch,042h,02ch,043h	;870f   READ A,B,C
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;8717   700
	defb 0bdh,0efh,028h,049h,02ch,041h,02ch,042h,02ch,043h,029h,03ah	;871b   COLOR=(I,A,B,C):
	defb 083h	;8727   NEXT
	defb 000h
l700_fin:

; El codigo que borra la ventana de los dibujos
l710:	defw l710_fin,710		;8729   710
	defb 0cfh,020h,022h,044h,045h,04ch,02eh,042h,049h,04eh,022h	;872d   BLOAD "DEL.BIN"
	defb 000h
l710_fin:

; La partida guardada va por otro lado
l720:	defw l720_fin,720		;8739   720
	defb 08bh,020h,059h,0efh,013h,020h,0dah	;873d   IF Y=2 THEN
	defb 020h,00eh,046h,005h	;8744    1350
	defb 000h
l720_fin:

; Una partida nueva: los numeros de salida de 1310. T1 y T2 son los dos botones del mando
l730:	defw l730_fin,730		;8749   730
	defb 0bdh,020h,016h	;874d   COLOR 5
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;8751   740
	defb 08ch,020h,00eh,014h,005h	;8755   RESTORE 1300
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;875b   750
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,01bh	;875f   FOR I=1 TO 27
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;876a   760
	defb 087h,020h,048h,028h,049h,029h,03ah	;876e   READ H(I):
	defb 083h	;8775   NEXT
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8777   770
	defb 054h,031h,0efh,012h,03ah	;877b   T1=1:
	defb 054h,032h,0efh,014h,03ah	;8780   T2=3:
	defb 04eh,0efh,012h,03ah	;8785   N=1:
	defb 048h,028h,00fh,01eh,029h,0efh,012h	;8789   H(30)=1
	defb 000h
l770_fin:

; El rango, en letras
l780:	defw l780_fin,780		;8791   780
	defb 08ch,020h,00eh,092h,004h	;8795   RESTORE 1170
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;879b   790
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,014h,029h,03ah	;879f   FOR I=1 TO H(3):
	defb 087h,020h,041h,024h,03ah	;87ac   READ A$:
	defb 083h	;87b1   NEXT
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;87b3   800
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,018h,029h,03ah	;87b7   PSET(200,24):
	defb 091h,023h,012h,02ch,041h,024h	;87c0   PRINT#1,A$
	defb 000h
l800_fin:

; Danio, puntos y dinero
l810:	defw l810_fin,810		;87c7   810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;87cb   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;87d4   PRINT#1,USING"##%";H(2)
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;87e4   820
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;87e8   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;87f1   PRINT#1,USING"#####";H(11)
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;8804   830
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8808   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;8811   PRINT#1,USING"#####";H(13)
	defb 000h
l830_fin:

; El nombre, centrado
l831:	defw l831_fin,831		;8824   831
	defb 051h,0efh,012h	;8828   Q=1
	defb 000h
l831_fin:
l832:	defw l832_fin,832		;882c   832
	defb 08bh,020h,0ffh,083h,028h,04eh,041h,024h,02ch,051h,02ch,012h,029h,0efh,022h,022h,020h,0dah	;8830   IF MID$(NA$,Q,1)="" THEN
	defb 020h,00eh,042h,003h	;8842    834
	defb 000h
l832_fin:
l833:	defw l833_fin,833		;8847   833
	defb 051h,0efh,051h,0f1h,012h,03ah	;884b   Q=Q+1:
	defb 089h,020h,00eh,040h,003h	;8851   GOTO 832
	defb 000h
l833_fin:
l834:	defw l834_fin,834		;8857   834
	defb 051h,0efh,051h,0f2h,012h	;885b   Q=Q-1
	defb 000h
l834_fin:
l835:	defw l835_fin,835		;8861   835
	defb 057h,0efh,028h,00fh,030h,0f2h,019h,0f3h,051h,029h,0f4h,013h	;8865   W=(48-8*Q)/2
	defb 000h
l835_fin:
l840:	defw l840_fin,840		;8872   840
	defb 0c2h,028h,00fh,0b0h,0f1h,057h,02ch,019h,029h,03ah	;8876   PSET(176+W,8):
	defb 091h,023h,012h,02ch,04eh,041h,024h	;8880   PRINT#1,NA$
	defb 000h
l840_fin:

; El arma, la espada, la armadura, el escudo y el motor, en letras
l850:	defw l850_fin,850		;8888   850
	defb 08ch,020h,00eh,09ch,004h	;888c   RESTORE 1180
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8892   860
	defb 059h,0efh,011h,03ah	;8896   Y=0:
	defb 041h,0efh,048h,028h,00fh,012h,029h,03ah	;889a   A=H(18):
	defb 08dh,020h,00eh,0c0h,003h	;88a2   GOSUB 960
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;88a8   870
	defb 08ch,020h,00eh,0bah,004h,03ah	;88ac   RESTORE 1210:
	defb 041h,0efh,048h,028h,00fh,013h,029h,03ah	;88b2   A=H(19):
	defb 08dh,020h,00eh,0c0h,003h	;88ba   GOSUB 960
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;88c0   880
	defb 08ch,020h,00eh,0d8h,004h,03ah	;88c4   RESTORE 1240:
	defb 041h,0efh,048h,028h,00fh,010h,029h,03ah	;88ca   A=H(16):
	defb 08dh,020h,00eh,0c0h,003h	;88d2   GOSUB 960
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;88d8   890
	defb 08ch,020h,00eh,0ech,004h,03ah	;88dc   RESTORE 1260:
	defb 041h,0efh,048h,028h,00fh,011h,029h,03ah	;88e2   A=H(17):
	defb 08dh,020h,00eh,0c0h,003h	;88ea   GOSUB 960
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;88f0   900
	defb 08ch,020h,00eh,000h,005h,03ah	;88f4   RESTORE 1280:
	defb 041h,0efh,048h,028h,00fh,00fh,029h,03ah	;88fa   A=H(15):
	defb 08dh,020h,00eh,0c0h,003h	;8902   GOSUB 960
	defb 000h
l900_fin:

; El objeto de curar y cuantos hay
l910:	defw l910_fin,910		;8908   910
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;890c   IF H(9) THEN
	defb 020h,041h,024h,0efh,022h,0c5h,0b5h,0d9h,0beh,0deh,022h,03ah	;8914    A$="ナオルセ゛":
	defb 089h,020h,00eh,0a2h,003h	;8920   GOTO 930
	defb 000h
l910_fin:
;     Naoruze ("Te arreglo!")
l920:	defw l920_fin,920		;8926   920
	defb 041h,024h,0efh,022h,0e5h,09ch,022h	;892a   A$="なし"
	defb 000h
l920_fin:
;     Nada
l930:	defw l930_fin,930		;8932   930
	defb 08dh,020h,00eh,0cah,003h	;8936   GOSUB 970
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;893c   940
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;8940   IF H(9) THEN
	defb 020h,0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;8948    PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;8952   PRINT#1,USING"##";H(9)
	defb 000h
l940_fin:

; A empezar
l950:	defw l950_fin,950		;8961   950
	defb 089h,020h,00eh,0deh,003h	;8965   GOTO 990
	defb 000h
l950_fin:

; Escribe el nombre numero A de la lista
l960:	defw l960_fin,960		;896b   960
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,041h,03ah	;896f   FOR I=0 TO A:
	defb 087h,020h,041h,024h,03ah	;8979   READ A$:
	defb 083h	;897e   NEXT
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8980   970
	defb 0c2h,028h,00fh,0a0h,02ch,059h,0f3h,019h,0f1h,00fh,038h,029h,03ah	;8984   PSET(160,Y*8+56):
	defb 091h,023h,012h,02ch,041h,024h	;8991   PRINT#1,A$
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8998   980
	defb 059h,0efh,059h,0f1h,012h,03ah	;899c   Y=Y+1:
	defb 08eh	;89a2   RETURN
	defb 000h
l980_fin:

; La partida se escribe en el disco de la memoria: asi la lee el programa siguiente
l990:	defw l990_fin,990		;89a4   990
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,047h,041h,04dh,045h,020h,053h,054h,041h,052h,054h	;89a8   '●●●● GAME START
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;89bb   1000
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,026h,042h,030h,031h,030h,030h,030h,030h,030h,030h	;89bf   VDP(1)=VDP(1) OR &B01000000
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;89d6   1010
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;89da   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;89f2
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;89f4   1020
	defb 091h,023h,013h,02ch,04eh,041h,024h	;89f8   PRINT#2,NA$
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8a00   1030
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;8a04   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;8a1c
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;8a35   1040
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;8a39   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;8a51
	defb 00fh,011h,029h	;8a69
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8a6d   1050
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;8a71   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;8a89
	defb 00fh,019h,029h	;8aa1
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8aa5   1060
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;8aa9   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;8ac1
	defb 00fh,021h,029h	;8ad9
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8add   1070
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04eh	;8ae1   PRINT#2,T1;T2;N
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;8aed   1080
	defb 0b4h,023h,013h	;8af1   CLOSE#2
	defb 000h
l1080_fin:

; En un punto de la pantalla que no se ve va el numero del planeta
l1090:	defw l1090_fin,1090		;8af5   1090
	defb 0c6h,020h,01ch,000h,001h,0f3h,00fh,080h,02ch,04dh,034h	;8af9   VPOKE 256*128,M4
	defb 000h
l1090_fin:

; A cargar la musica del viaje
l1100:	defw l1100_fin,1100		;8b05   1100
	defb 08ah,020h,022h,04ch,04fh,041h,044h,031h,02eh,042h,041h,053h,022h	;8b09   RUN "LOAD1.BAS"
	defb 000h
l1100_fin:

; Rotulos que no lee nadie
l1160:	defw l1160_fin,1160		;8b17   1160   (no se llega nunca)
	defb 084h,020h,022h,052h,041h,04eh,04bh,03ah,022h,02ch,022h,020h,044h,04dh,047h,03ah,022h,02ch,022h,020h,048h,049h,054h,03ah	;8b1b   DATA "RANK:"," DMG:"," HIT:","GOLD:"
	defb 022h,02ch,022h,047h,04fh,04ch,044h,03ah,022h	;8b33
	defb 000h
l1160_fin:

; Los cuatro rangos
l1170:	defw l1170_fin,1170		;8b3d   1170
	defb 084h,020h,0c9h,0b0h,0cfh,0d9h,02ch,0d0h,0c4h,0deh,0d9h,02ch,0b1h,0afh,0cah,0dfh,0b0h,02ch,0b4h,0b8h,0beh,0dah,0ddh,0c4h	;8b41   DATA ノーマル,ミト゛ル,アッハ゜ー,エクセレント
	defb 000h
l1170_fin:
;     Normal
;     Middle
;     Upper
;     Excellent

; Las diecisiete armas de fuego, de "ninguna" a Final Scatter
l1180:	defw l1180_fin,1180		;8b5a   1180
	defb 084h,020h,0e5h,09ch,02ch,0cah,0ddh,0c4h,0deh,0b6h,0deh,0ddh,02ch,0cbh,0afh,0c4h,0b6h,0deh,0ddh,02ch,0dah,0b2h,0b6h,0deh	;8b5e   DATA なし,ハント゛カ゛ン,ヒットカ゛ン,レイカ゛ン,レーサ゛ーライフル,メカ゛レーサ゛ーカ゛ン,ミサイルキャノン
	defb 0ddh,02ch,0dah,0b0h,0bbh,0deh,0b0h,0d7h,0b2h,0cch,0d9h,02ch,0d2h,0b6h,0deh,0dah,0b0h,0bbh,0deh,0b0h,0b6h,0deh,0ddh,02ch	;8b76
	defb 0d0h,0bbh,0b2h,0d9h,0b7h,0ach,0c9h,0ddh	;8b8e
	defb 000h
l1180_fin:
;     Nada
;     Hand Gun
;     Hit Gun
;     Ray Gun
;     Laser Rifle
;     Mega Laser Gun
;     Missile Cannon
l1190:	defw l1190_fin,1190		;8b97   1190
	defb 084h,020h,0dah,0b0h,0bbh,0deh,0b0h,0b7h,0ach,0c9h,0ddh,02ch,0c0h,0deh,0cch,0deh,0d9h,0d7h,0b2h,0cch,0d9h,02ch,0bdh,0cfh	;8b9b   DATA レーサ゛ーキャノン,タ゛フ゛ルライフル,スマートホ゛ンハ゛ー,エレクトロライフル,フラッシュフィンカ゛ー
	defb 0b0h,0c4h,0ceh,0deh,0ddh,0cah,0deh,0b0h,02ch,0b4h,0dah,0b8h,0c4h,0dbh,0d7h,0b2h,0cch,0d9h,02ch,0cch,0d7h,0afh,0bch,0adh	;8bb3
	defb 0cch,0a8h,0ddh,0b6h,0deh,0b0h	;8bcb
	defb 000h
l1190_fin:
;     Laser Cannon
;     Double Rifle
;     Smart Bomber
;     Electro Rifle
;     Flash Finger
l1200:	defw l1200_fin,1200		;8bd2   1200
	defb 084h,020h,0cah,0dfh,0b0h,0c3h,0a8h,0b8h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0cbh,0deh,0afh,0b8h,0deh,0cah,0ddh,0c4h,0deh,02ch	;8bd6   DATA ハ゜ーティクルキャノン,ヒ゛ック゛ハント゛,ファイナルキャノン,スキャッターレーサ゛ー,ファイナルスキャッター
	defb 0cch,0a7h,0b2h,0c5h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0bdh,0b7h,0ach,0afh,0c0h,0b0h,0dah,0b0h,0bbh,0deh,0b0h,02ch,0cch,0a7h	;8bee
	defb 0b2h,0c5h,0d9h,0bdh,0b7h,0ach,0afh,0c0h,0b0h	;8c06
	defb 000h
l1200_fin:
;     Particle Cannon
;     Big Hand
;     Final Cannon
;     Scatter Laser
;     Final Scatter

; Las diecisiete espadas
l1210:	defw l1210_fin,1210		;8c10   1210
	defb 084h,020h,0e5h,09ch,02ch,0bch,0ach,0b0h,0cch,0dfh,0bfh,0b0h,0c4h,0deh,02ch,0b8h,0b2h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,02ch	;8c14   DATA なし,シャーフ゜ソート゛,クイックカッター,レーサ゛ーソート゛,レーサ゛ートマホーク,フリース゛カッター
	defb 0dah,0b0h,0bbh,0deh,0b0h,0bfh,0b0h,0c4h,0deh,02ch,0dah,0b0h,0bbh,0deh,0b0h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch,0cch,0d8h,0b0h	;8c2c
	defb 0bdh,0deh,0b6h,0afh,0c0h,0b0h	;8c44
	defb 000h
l1210_fin:
;     Nada
;     Sharp Sword
;     Quick Cutter
;     Laser Sword
;     Laser Tomahawk
;     Freeze Cutter
l1220:	defw l1220_fin,1220		;8c4b   1220
	defb 084h,020h,0cbh,0b0h,0c4h,0b6h,0afh,0c0h,0b0h,02ch,0cch,0deh,0dah,0b0h,0b8h,0bfh,0b0h,0c4h,0deh,02ch,0d2h,0c0h,0d9h,0beh	;8c4f   DATA ヒートカッター,フ゛レークソート゛,メタルセイハ゛ー,ハ゛イオレントソート゛,ヘヒ゛ートマホーク
	defb 0b2h,0cah,0deh,0b0h,02ch,0cah,0deh,0b2h,0b5h,0dah,0ddh,0c4h,0bfh,0b0h,0c4h,0deh,02ch,0cdh,0cbh,0deh,0b0h,0c4h,0cfh,0ceh	;8c67
	defb 0b0h,0b8h	;8c7f
	defb 000h
l1220_fin:
;     Heat Cutter
;     Break Sword
;     Metal Saber
;     Violent Sword
;     Heavy Tomahawk
l1230:	defw l1230_fin,1230		;8c82   1230
	defb 084h,020h,0b4h,0dah,0b8h,0c4h,0d8h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,02ch,0d0h,0bdh,0c3h,0d8h,0b0h,0bch,0afh,0b8h,0d9h,02ch	;8c86   DATA エレクトリックカッター,ミステリーシックル,アトミックソート゛,ウェーフ゛カッター,ハ゜ワフルトマホーク,マシ゛カルセイハ゛ー
	defb 0b1h,0c4h,0d0h,0afh,0b8h,0bfh,0b0h,0c4h,0deh,02ch,0b3h,0aah,0b0h,0cch,0deh,0b6h,0afh,0c0h,0b0h,02ch,0cah,0dfh,0dch,0cch	;8c9e
	defb 0d9h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch,0cfh,0bch,0deh,0b6h,0d9h,0beh,0b2h,0cah,0deh,0b0h	;8cb6
	defb 000h
l1230_fin:
;     Electric Cutter
;     Mystery Sickle
;     Atomic Sword
;     Wave Cutter
;     Powerful Tomahawk
;     Magical Saber

; Las armaduras
l1240:	defw l1240_fin,1240		;8cc8   1240
	defb 084h,020h,0e5h,09ch,02ch,0bch,0deh,0aah,0c8h,0d7h,0d9h,0b1h,0b0h,0cfh,0b0h,02ch,0bch,0afh,0b8h,0b1h,0b0h,0cfh,0b0h,02ch	;8ccc   DATA なし,シ゛ェネラルアーマー,シックアーマー,ファインアーマー,ク゛レートアーマー
	defb 0cch,0a7h,0b2h,0ddh,0b1h,0b0h,0cfh,0b0h,02ch,0b8h,0deh,0dah,0b0h,0c4h,0b1h,0b0h,0cfh,0b0h	;8ce4
	defb 000h
l1240_fin:
;     Nada
;     General Armor
;     Thick Armor
;     Fine Armor
;     Great Armor
l1250:	defw l1250_fin,1250		;8cf7   1250
	defb 084h,020h,0cah,0b2h,0cah,0dfh,0b0h,0b1h,0b0h,0cfh,0b0h,02ch,0cch,0d9h,0b1h,0b0h,0cfh,0b0h,02ch,0bdh,0c4h,0dbh,0ddh,0b8h	;8cfb   DATA ハイハ゜ーアーマー,フルアーマー,ストロンク゛アーマー,アメーシ゛ンク゛アーマ
	defb 0deh,0b1h,0b0h,0cfh,0b0h,02ch,0b1h,0d2h,0b0h,0bch,0deh,0ddh,0b8h,0deh,0b1h,0b0h,0cfh	;8d13
	defb 000h
l1250_fin:
;     Hyper Armor
;     Full Armor
;     Strong Armor
;     Amazing Armor

; Los escudos
l1260:	defw l1260_fin,1260		;8d25   1260
	defb 084h,020h,0e5h,09ch,02ch,0bdh,0d3h,0b0h,0d9h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0d7h,0b2h,0c4h,0bch,0b0h,0d9h,0c4h,0deh,02ch	;8d29   DATA なし,スモールシールト゛,ライトシールト゛,スクウェアシールト゛,ラーシ゛シールト゛
	defb 0bdh,0b8h,0b3h,0aah,0b1h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0d7h,0b0h,0bch,0deh,0bch,0b0h,0d9h,0c4h,0deh	;8d41
	defb 000h
l1260_fin:
;     Nada
;     Small Shield
;     Light Shield
;     Square Shield
;     Large Shield
l1270:	defw l1270_fin,1270		;8d56   1270
	defb 084h,020h,0d3h,0cbh,0deh,0d9h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0cch,0dfh,0dbh,0c3h,0b8h,0c4h,0bch,0b0h,0d9h,0c4h,0deh,02ch	;8d5a   DATA モヒ゛ルシールト゛,フ゜ロテクトシールト゛,スーハ゜ーシールト゛,スヘ゜シャルシールト゛
	defb 0bdh,0b0h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h,0deh	;8d72
	defb 000h
l1270_fin:
;     Mobile Shield
;     Protect Shield
;     Super Shield
;     Special Shield

; Los motores
l1280:	defw l1280_fin,1280		;8d89   1280
	defb 084h,020h,0e5h,09ch,02ch,0ceh,0deh,0dbh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0dbh,0ddh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch	;8d8d   DATA なし,ホ゛ロエンシ゛ン,ロンク゛エンシ゛ン,ヒ゛ック゛エンシ゛ン,クイックエンシ゛ン,ク゛レートエンシ゛ン
	defb 0cbh,0deh,0afh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0b8h,0b2h,0afh,0b8h,0b4h,0ddh,0bch,0deh,0ddh,02ch,0b8h,0deh,0dah	;8da5
	defb 0b0h,0c4h,0b4h,0ddh,0bch,0deh,0ddh	;8dbd
	defb 000h
l1280_fin:
;     Nada
;     Motor cochambroso
;     Long Engine
;     Big Engine
;     Quick Engine
;     Great Engine

; El objeto de curar
l1290:	defw l1290_fin,1290		;8dc5   1290
	defb 084h,020h,0e5h,09ch,02ch,0c5h,0b5h,0d9h,0beh,0deh	;8dc9   DATA なし,ナオルセ゛
	defb 000h
l1290_fin:
;     Nada
;     Naoruze ("Te arreglo!")

; El nombre
l1300:	defw l1300_fin,1300		;8dd4   1300
	defb 03ah,08fh,0e6h	;8dd8   '
	defb 000h
l1300_fin:

; Con lo que se empieza: salto de 1 anio luz, sin danio, rango Normal, pistola, 10 GOLD y el peor motor
l1310:	defw l1310_fin,1310		;8ddc   1310
	defb 084h,020h,031h,02ch,030h,02ch,031h,02ch,031h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h	;8de0   DATA 1,0,1,180,0,0,0,0,0,20,100,10,0,10,1,0,0,1,0
	defb 02ch,031h,030h,030h,02ch,031h,030h,02ch,030h,02ch,031h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,02ch,030h	;8df8
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8e0f   1320
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;8e13   DATA 0,0,0,0,0,0,0,0
	defb 000h
l1320_fin:

; Los colores del juego
l1330:	defw l1330_fin,1330		;8e25   1330
	defb 084h,020h,030h,02ch,030h,02ch,032h,02ch,020h,032h,02ch,031h,02ch,030h,02ch,020h,034h,02ch,031h,02ch,030h,02ch,020h,037h	;8e29   DATA 0,0,2, 2,1,0, 4,1,0, 7,4,0, 7,7,7, 5,0,0, 7,6,0
	defb 02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;8e41
	defb 030h	;8e59
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8e5b   1340
	defb 084h,020h,037h,02ch,035h,02ch,036h,02ch,020h,036h,02ch,033h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h	;8e5f   DATA 7,5,6, 6,3,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,033h,02ch,037h,02ch,020h,030h,02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch	;8e77
	defb 034h,02ch,020h,030h,02ch,030h,02ch,030h	;8e8f
	defb 000h
l1340_fin:

; CONTINUE: lee la unica partida del disco
l1350:	defw l1350_fin,1350		;8e98   1350
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04ch,04fh,041h,044h,020h,053h,054h,041h,052h,054h	;8e9c   '●●●● LOAD START
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8eaf   1360
	defb 0b0h,020h,022h,052h,041h,04eh,031h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;8eb3   OPEN "RAN1.DAT" FOR INPUT AS#2
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8ec9   1370
	defb 085h,023h,013h,02ch,04eh,041h,024h	;8ecd   INPUT#2,NA$
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8ed5   1380
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;8ed9   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;8ef1
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8f0a   1390
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;8f0e   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;8f26
	defb 00fh,011h,029h	;8f3e
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8f42   1400
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;8f46   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;8f5e
	defb 00fh,019h,029h	;8f76
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8f7a   1410
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;8f7e   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;8f96
	defb 00fh,021h,029h	;8fae
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8fb2   1420
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;8fb6   INPUT#2,T1,T2,M4
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8fc3   1430
	defb 0b4h,023h,013h	;8fc7   CLOSE#2
	defb 000h
l1430_fin:

; A que grupo de planetas pertenece
l1440:	defw l1440_fin,1440		;8fcb   1440
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,0aah,005h,02ch,00eh,0b4h,005h,02ch,00eh,0beh,005h,02ch,00eh,0c8h,005h,02ch,00eh	;8fcf   ON M4 GOTO 1450,1460,1470,1480,1490,1500
	defb 0d2h,005h,02ch,00eh,0dch,005h	;8fe7
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8fee   1450
	defb 04eh,0efh,012h,03ah	;8ff2   N=1:
	defb 089h,020h,00eh,0e6h,005h	;8ff6   GOTO 1510
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8ffc   1460
	defb 04eh,0efh,013h,03ah	;9000   N=2:
	defb 089h,020h,00eh,0e6h,005h	;9004   GOTO 1510
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;900a   1470
	defb 04eh,0efh,014h,03ah	;900e   N=3:
	defb 089h,020h,00eh,0e6h,005h	;9012   GOTO 1510
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;9018   1480
	defb 04eh,0efh,014h,03ah	;901c   N=3:
	defb 089h,020h,00eh,0e6h,005h	;9020   GOTO 1510
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;9026   1490
	defb 04eh,0efh,013h,03ah	;902a   N=2:
	defb 089h,020h,00eh,0e6h,005h	;902e   GOTO 1510
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;9034   1500
	defb 04eh,0efh,014h,03ah	;9038   N=3:
	defb 089h,020h,00eh,0e6h,005h	;903c   GOTO 1510
	defb 000h
l1500_fin:

; Los objetos importantes que ya se tienen, dibujados
l1510:	defw l1510_fin,1510		;9042   1510
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,049h,054h,045h,04dh	;9046   '●●●● PUT ITEM
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;9057   1520
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h	;905b   COPY "ITEM.BG" TO (0,0),1
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;9071   1530
	defb 082h,020h,049h,0efh,00fh,014h,020h,0d9h,020h,00fh,017h,03ah	;9075   FOR I=20 TO 23:
	defb 041h,0efh,049h,0f2h,00fh,014h	;9081   A=I-20
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;9088   1540
	defb 08bh,020h,048h,028h,049h,029h,0f0h,0eeh,012h,020h,0dah	;908c   IF H(I)<>1 THEN
	defb 020h,083h,03ah	;9097    NEXT:
	defb 089h,020h,00eh,022h,006h	;909a   GOTO 1570
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;90a0   1550
	defb 0d6h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,012h	;90a4   COPY(A*16,0)-(A*16+15,15),1 TO (168+A*16,112),0
	defb 020h,0d9h,020h,028h,00fh,0a8h,0f1h,041h,0f3h,00fh,010h,02ch,00fh,070h,029h,02ch,011h	;90bc
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;90ce   1560
	defb 083h	;90d2   NEXT
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;90d4   1570
	defb 082h,020h,049h,0efh,00fh,018h,020h,0d9h,020h,00fh,01bh,03ah	;90d8   FOR I=24 TO 27:
	defb 041h,0efh,049h,0f2h,00fh,014h	;90e4   A=I-20
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;90eb   1580
	defb 08bh,020h,048h,028h,049h,029h,0f0h,0eeh,012h,020h,0dah	;90ef   IF H(I)<>1 THEN
	defb 020h,083h,03ah	;90fa    NEXT:
	defb 089h,020h,00eh,04ah,006h	;90fd   GOTO 1610
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;9103   1590
	defb 0d6h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,012h	;9107   COPY(A*16,0)-(A*16+15,15),1 TO (104+A*16,128),0
	defb 020h,0d9h,020h,028h,00fh,068h,0f1h,041h,0f3h,00fh,010h,02ch,00fh,080h,029h,02ch,011h	;911f
	defb 000h
l1590_fin:
l1600:	defw l1600_fin,1600		;9131   1600
	defb 083h	;9135   NEXT
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;9137   1610
	defb 0bdh,020h,016h,03ah	;913b   COLOR 5:
	defb 089h,020h,00eh,00ch,003h	;913f   GOTO 780
	defb 000h
l1610_fin:

; Baja la musica poco a poco y la calla
l1620:	defw l1620_fin,1620		;9145   1620
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;9149   '●●●● SOUND OFF
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;915b   1630
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;915f   _MGSND(4,128,32)
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;916f   1640
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;9173   FOR I=1 TO 600:
	defb 083h	;917f   NEXT
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;9181   1650
	defb 05fh,043h,04ch,052h,053h,044h	;9185   _CLRSD
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;918c   1660
	defb 08eh	;9190   RETURN
	defb 000h
l1660_fin:

; Los colores del titulo
l1670:	defw l1670_fin,1670		;9192   1670
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;9196   '●●●● PALET DATA
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;91a9   1680
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,020h,036h,02ch,033h,02ch,036h,02ch,020h,034h,02ch,036h,02ch,037h,02ch,020h,030h	;91ad   DATA 0,0,0, 6,3,6, 4,6,7, 0,4,7, 0,4,0, 7,3,0, 7,7,0
	defb 02ch,034h,02ch,037h,02ch,020h,030h,02ch,034h,02ch,030h,02ch,020h,037h,02ch,033h,02ch,030h,02ch,020h,037h,02ch,037h,02ch	;91c5
	defb 030h	;91dd
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;91df   1690
	defb 084h,020h,035h,02ch,030h,02ch,030h,02ch,020h,030h,02ch,032h,02ch,033h,02ch,020h,034h,02ch,034h,02ch,034h,02ch,020h,031h	;91e3   DATA 5,0,0, 0,2,3, 4,4,4, 1,1,1, 2,2,2, 3,3,3, 5,5,5, 7,7,7
	defb 02ch,031h,02ch,031h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,033h,02ch,033h,02ch,033h,02ch,020h,035h,02ch,035h,02ch	;91fb
	defb 035h,02ch,020h,037h,02ch,037h,02ch,037h	;9213
	defb 000h
l1690_fin:

; El dibujo del cursor, en ceros y unos: un marciano
l1700:	defw l1700_fin,1700		;921c   1700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,055h,052h,053h,04fh,04ch,020h,044h,041h,054h,041h	;9220   '●●●● CURSOL DATA
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;9234   1710
	defb 084h,020h,030h,030h,030h,031h,031h,030h,030h,030h	;9238   DATA 00011000
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;9243   1720
	defb 084h,020h,030h,031h,031h,031h,031h,031h,031h,030h	;9247   DATA 01111110
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;9252   1730
	defb 084h,020h,031h,031h,030h,031h,031h,030h,031h,031h	;9256   DATA 11011011
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;9261   1740
	defb 084h,020h,031h,031h,031h,031h,031h,031h,031h,031h	;9265   DATA 11111111
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;9270   1750
	defb 084h,020h,031h,031h,030h,030h,030h,030h,031h,031h	;9274   DATA 11000011
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;927f   1760
	defb 084h,020h,030h,031h,031h,030h,030h,031h,031h,030h	;9283   DATA 01100110
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;928e   1770
	defb 084h,020h,030h,031h,030h,031h,031h,030h,031h,030h	;9292   DATA 01011010
	defb 000h
l1770_fin:
l1780:	defw l1780_fin,1780		;929d   1780
	defb 084h,020h,031h,031h,030h,030h,030h,030h,031h,031h	;92a1   DATA 11000011
	defb 000h
l1780_fin:

; No hay mas lineas
	defw 00000h		;92ac
