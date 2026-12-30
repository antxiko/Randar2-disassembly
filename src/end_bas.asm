; RANDAR II - MSX2 (COMPILE, 1989) - END.BAS: el final, 309 lineas
; Es el fichero END.BAS. El mismo programa, solo en texto: src/end.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   B$    la frase que se va a escribir letra a letra; el dibujo de un sprite
;   C     cuentas; un color; la fuerza de una pieza
;   I     cuentas
;   J     cuentas
;   K     cuentas; en Nantoka, por donde va la escena
;   P     la hoja de la lista de la tienda; en los mapas, 1 con el mapa ya puesto
;   T     que dibujo toca de los dos de la animacion
;   X     donde se pinta: columna
;   Y     donde se pinta: fila; o la opcion elegida
;   Z     la nave del final: columna

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El final. "6/10 MASTER UP": el programa se dio por acabado un 10 de junio
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,020h,020h,020h,020h,020h,020h,020h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,043h,04fh,04dh,050h	;8005   '         1989    COMPILE
	defb 049h,04ch,045h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8021   20
	defb 03ah,08fh,0e6h,020h,020h,020h,052h,041h,04eh,044h,041h,052h,020h,049h,049h,020h,020h,020h,020h,020h,020h,020h,036h,02fh	;8025   '   RANDAR II       6/10 MASTER UP
	defb 031h,030h,020h,04dh,041h,053h,054h,045h,052h,020h,055h,050h	;803d
	defb 000h
l20_fin:

; Los sprites y sus colores
l30:	defw l30_fin,30		;804a   30
	defb 03ah,08fh,0e6h	;804e   '
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;8052   40
	defb 09fh	;8056   CLS
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;8058   50
	defb 03ah,08fh,0e6h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;805c   '●● SPRITE SET
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;806d   60
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,017h,03ah	;8071   FOR J=0 TO 6:
	defb 042h,024h,0efh,022h,022h	;807b   B$=""
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8081   70
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,020h	;8085   FOR I=1 TO 32
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;8090   80
	defb 087h,020h,041h,024h	;8094   READ A$
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8099   90
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;809d   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;80b3   100
	defb 083h,03ah	;80b7   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h,03ah	;80b9   SPRITE$(J)=B$:
	defb 083h	;80c2   NEXT
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80c4   110
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,012h,03ah	;80c8   FOR J=0 TO 1:
	defb 041h,024h,0efh,022h,022h	;80d2   A$=""
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;80d8   120
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,010h,03ah	;80dc   FOR I=1 TO 16:
	defb 087h,020h,041h	;80e7   READ A
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;80eb   130
	defb 041h,024h,0efh,041h,024h,0f1h,0ffh,096h,028h,041h,029h,03ah	;80ef   A$=A$+CHR$(A):
	defb 083h	;80fb   NEXT
	defb 000h
l130_fin:
l140:	defw l140_fin,140		;80fd   140
	defb 0bdh,0c7h,024h,028h,04ah,029h,0efh,041h,024h,03ah	;8101   COLORSPRITE$(J)=A$:
	defb 083h	;810b   NEXT
	defb 000h
l140_fin:
l150:	defw l150_fin,150		;810d   150
	defb 08ch,020h,00eh,050h,00ah,03ah	;8111   RESTORE 2640:
	defb 08dh,020h,00eh,056h,009h	;8117   GOSUB 2390
	defb 000h
l150_fin:

; Los dibujos
l160:	defw l160_fin,160		;811d   160
	defb 03ah,08fh,0e6h	;8121   '
	defb 000h
l160_fin:

; Los dibujos del final, comprimidos, en las cuatro paginas
l170:	defw l170_fin,170		;8125   170
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8129   SETPAGE,3:
	defb 09fh,03ah	;8131   CLS:
	defb 0cfh,020h,022h,053h,050h,041h,043h,045h,02eh,043h,04fh,04dh,022h,02ch,053h	;8133   BLOAD "SPACE.COM",S
	defb 000h
l170_fin:
l180:	defw l180_fin,180		;8143   180
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,00ch,000h,003h,029h	;8147   _BIRON(3,0,0,&H300)
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;8159   190
	defb 0cfh,020h,022h,045h,04eh,044h,031h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,003h,020h,03ah,08fh,0e6h,036h	;815d   BLOAD "END1.COM",S,&H300 '6
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;8175   200
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,003h,02ch,012h,02ch,011h,029h	;8179   _BIRON(3,&H300,1,0)
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;818b   210
	defb 0cfh,020h,022h,045h,04eh,044h,031h,042h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,080h,023h,020h,03ah,08fh,0e6h,037h	;818f   BLOAD "END1B.COM",S,&H2380 '71
	defb 031h	;81a7
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;81a9   220
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,080h,023h,02ch,013h,02ch,011h,029h	;81ad   _BIRON(3,&H2380,2,0)
	defb 000h
l220_fin:
l230:	defw l230_fin,230		;81bf   230
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;81c3   SETPAGE,2:
	defb 0cfh,020h,022h,045h,04eh,044h,032h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,018h,020h,03ah,08fh,0e6h,050h,032h	;81cb   BLOAD "END2.COM",S,&H1800 'P2,48
	defb 02ch,034h,038h	;81e3
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;81e7   240
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;81eb   SETPAGE,0
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;81f3   250
	defb 0bdh,0efh,08ch	;81f7   COLOR=RESTORE
	defb 000h
l250_fin:

; El acorazado cruza hacia el planeta
l260:	defw l260_fin,260		;81fb   260
	defb 03ah,08fh,0e6h,085h,085h,020h,0c4h,0c2h,0b9h,0deh,0b7h	;81ff   '●● トツケ゛キ
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;820b   270
	defb 058h,0efh,00fh,0dfh,03ah	;820f   X=223:
	defb 05ah,0efh,00fh,0a0h	;8214   Z=160
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;8219   280
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;821d   _SOUT(&H29)
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;8228   290
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,015h	;822c   FOR I=1 TO 21
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;8237   300
	defb 08dh,020h,00eh,07ch,001h	;823b   GOSUB 380
	defb 000h
l300_fin:
l310:	defw l310_fin,310		;8241   310
	defb 0b3h,0c7h,020h,011h,02ch,028h,058h,02ch,00fh,05ch,029h,02ch,02ch,011h	;8245   PUTSPRITE 0,(X,92),,0
	defb 000h
l310_fin:
l320:	defw l320_fin,320		;8254   320
	defb 0b3h,0c7h,020h,013h,02ch,028h,058h,0f1h,00fh,010h,02ch,00fh,05ch,029h,02ch,00fh,00fh,02ch,013h	;8258   PUTSPRITE 2,(X+16,92),15,2
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;826c   330
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8270   FOR J=1 TO 10:
	defb 083h	;827b   NEXT
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;827d   340
	defb 0b3h,0c7h,020h,013h,02ch,028h,058h,0f1h,00fh,010h,02ch,00fh,05ch,029h,02ch,00fh,00fh,02ch,014h	;8281   PUTSPRITE 2,(X+16,92),15,3
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;8295   350
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8299   FOR J=1 TO 10:
	defb 083h	;82a4   NEXT
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;82a6   360
	defb 058h,0efh,058h,0f2h,016h,03ah	;82aa   X=X-5:
	defb 05ah,0efh,05ah,0f2h,014h,03ah	;82b0   Z=Z-3:
	defb 083h	;82b6   NEXT
	defb 000h
l360_fin:
l370:	defw l370_fin,370		;82b8   370
	defb 089h,020h,00eh,09ah,001h	;82bc   GOTO 410
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;82c2   380
	defb 03ah,08fh,0e6h	;82c6   '
	defb 000h
l380_fin:
l390:	defw l390_fin,390		;82ca   390
	defb 0d6h,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,01fh,029h,02ch,012h,020h,0d9h,020h,028h,05ah,02ch,00fh	;82ce   COPY(152,0)-(191,31),1 TO (Z,88),0
	defb 058h,029h,02ch,011h	;82e6
	defb 000h
l390_fin:

; La nave, en otro sitio de la pantalla
l400:	defw l400_fin,400		;82eb   400
	defb 08eh	;82ef   RETURN
	defb 000h
l400_fin:

; El planeta estalla, en seis dibujos
l410:	defw l410_fin,410		;82f1   410
	defb 03ah,08fh,0e6h,085h,085h,020h,0c0h,0deh,0b2h,0cah,0deh,0b8h,0cah,0c2h	;82f5   '●● タ゛イハ゛クハツ
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8304   420
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02ch,000h,029h	;8308   _SOUT(&H2C)
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;8313   430
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh	;8317   COPY(0,0)-(31,31),1 TO (112,88),0,TPSET
	defb 058h,029h,02ch,011h,02ch,054h,0c2h	;832f
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8337   440
	defb 08dh,020h,00eh,0a8h,002h	;833b   GOSUB 680
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;8341   450
	defb 0d6h,028h,00fh,028h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,01fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,02ch	;8345   COPY(40,0)-(71,31),1 TO (112,88),0,TPSET
	defb 00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;835d
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;8366   460
	defb 08dh,020h,00eh,0a8h,002h	;836a   GOSUB 680
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8370   470
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h,03ah	;8374   PUTSPRITE 0,(0,215):
	defb 0b3h,0c7h,020h,013h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8380   PUTSPRITE 2,(0,215)
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;838c   480
	defb 0d6h,028h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,097h,02ch,00fh,01fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,058h,02ch	;8390   COPY(72,0)-(151,31),1 TO (88,88),0
	defb 00fh,058h,029h,02ch,011h	;83a8
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;83ae   490
	defb 08dh,020h,00eh,0a8h,002h	;83b2   GOSUB 680
	defb 000h
l490_fin:
l500:	defw l500_fin,500		;83b8   500
	defb 0d6h,028h,011h,02ch,00fh,020h,029h,0f2h,028h,00fh,07fh,02ch,00fh,02fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch	;83bc   COPY(0,32)-(127,47),1 TO (64,96),0
	defb 00fh,060h,029h,02ch,011h	;83d4
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;83da   510
	defb 08dh,020h,00eh,0a8h,002h	;83de   GOSUB 680
	defb 000h
l510_fin:
l520:	defw l520_fin,520		;83e4   520
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch	;83e8   COPY(0,48)-(143,95),1 TO (56,80),0
	defb 00fh,050h,029h,02ch,011h	;8400
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8406   530
	defb 08dh,020h,00eh,0a8h,002h	;840a   GOSUB 680
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8410   540
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,0afh,02ch,00fh,09fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,028h,02ch	;8414   COPY(0,96)-(175,159),1 TO (40,72),0
	defb 00fh,048h,029h,02ch,011h	;842c
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;8432   550
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,011h,02ch,00fh	;8436   COPY(0,160)-(255,191),1 TO (0,64),0
	defb 040h,029h,02ch,011h	;844e
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;8453   560
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,02fh,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch,00fh,060h	;8457   COPY(0,0)-(255,47),2 TO (0,96),0
	defb 029h,02ch,011h	;846f
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;8473   570
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,090h,001h,03ah	;8477   FOR I=1 TO 400:
	defb 083h	;8483   NEXT
	defb 000h
l570_fin:

; Josephine lo mira por la ventana
l580:	defw l580_fin,580		;8485   580
	defb 03ah,08fh,0e6h,085h,085h,020h,0bch,0deh,0aeh,0beh,0cch,0a8h,0b0h,0c7h,020h,031h	;8489   '●● シ゛ョセフィーヌ 1
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;849a   590
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;849e   VDP(1)=VDP(1) AND &HBF
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;84ae   600
	defb 09fh	;84b2   CLS
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;84b4   610
	defb 08ch,020h,00eh,06eh,00ah,03ah	;84b8   RESTORE 2670:
	defb 08dh,020h,00eh,056h,009h	;84be   GOSUB 2390
	defb 000h
l610_fin:
l620:	defw l620_fin,620		;84c4   620
	defb 05fh,042h,049h,052h,04fh,04eh,028h,013h,02ch,00ch,000h,018h,02ch,011h,02ch,00ch,000h,003h,029h	;84c8   _BIRON(2,&H1800,0,&H300)
	defb 000h
l620_fin:
l630:	defw l630_fin,630		;84dc   630
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;84e0   VDP(1)=VDP(1) OR 64
	defb 000h
l630_fin:
l640:	defw l640_fin,640		;84ef   640
	defb 04bh,0efh,013h,03ah	;84f3   K=2:
	defb 050h,0efh,012h,03ah	;84f7   P=1:
	defb 08dh,020h,00eh,094h,007h	;84fb   GOSUB 1940
	defb 000h
l640_fin:
l650:	defw l650_fin,650		;8501   650
	defb 0bdh,0efh,08ch	;8505   COLOR=RESTORE
	defb 000h
l650_fin:
l660:	defw l660_fin,660		;8509   660
	defb 04bh,0efh,014h,03ah	;850d   K=3:
	defb 08dh,020h,00eh,094h,007h	;8511   GOSUB 1940
	defb 000h
l660_fin:

; Esperas
l670:	defw l670_fin,670		;8517   670
	defb 089h,020h,00eh,034h,003h	;851b   GOTO 820
	defb 000h
l670_fin:
l680:	defw l680_fin,680		;8521   680
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8525   FOR I=1 TO 100:
	defb 083h,03ah	;8530   NEXT:
	defb 08eh	;8532   RETURN
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;8534   690
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0c8h,03ah	;8538   FOR I=1 TO 200:
	defb 083h,03ah	;8543   NEXT:
	defb 08eh	;8545   RETURN
	defb 000h
l690_fin:

; Trozos del planeta por el cielo, al azar
l700:	defw l700_fin,700		;8547   700
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h,03ah	;854b   FOR I=1 TO 8:
	defb 08dh,020h,00eh,0e4h,002h	;8555   GOSUB 740
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;855b   710
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,03ch	;855f   FOR J=1 TO 60
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;856a   720
	defb 083h,020h,04ah,02ch,049h	;856e   NEXT J,I
	defb 000h
l720_fin:
l730:	defw l730_fin,730		;8574   730
	defb 08eh	;8578   RETURN
	defb 000h
l730_fin:
l740:	defw l740_fin,740		;857a   740
	defb 03ah,08fh,0e6h,085h,085h,020h,0bah,0deh,0d0h	;857e   '●● コ゛ミ
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8588   750
	defb 087h,020h,058h,02ch,059h,03ah	;858c   READ X,Y:
	defb 058h,0efh,058h,0f3h,019h,03ah	;8592   X=X*8:
	defb 059h,0efh,059h,0f3h,019h	;8598   Y=Y*8
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;859e   760
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,015h,0f1h,012h,029h	;85a2   A=INT(RND(1)*4+1)
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;85b2   770
	defb 095h,020h,041h,020h,089h,020h,00eh,00ch,003h,02ch,00eh,016h,003h,02ch,00eh,020h,003h,02ch,00eh,02ah,003h	;85b6   ON A GOTO 780,790,800,810
	defb 000h
l770_fin:
l780:	defw l780_fin,780		;85cc   780
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,068h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;85d0   COPY(224,104)-(231,111),1 TO (X,Y),0:
	defb 059h,029h,02ch,011h,03ah	;85e8
	defb 08eh	;85ed   RETURN
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;85ef   790
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,068h,029h,0f2h,028h,00fh,0efh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;85f3   COPY(232,104)-(239,111),1 TO (X,Y),0:
	defb 059h,029h,02ch,011h,03ah	;860b
	defb 08eh	;8610   RETURN
	defb 000h
l790_fin:
l800:	defw l800_fin,800		;8612   800
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,077h,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;8616   COPY(224,112)-(231,119),1 TO (X,Y),0:
	defb 059h,029h,02ch,011h,03ah	;862e
	defb 08eh	;8633   RETURN
	defb 000h
l800_fin:
l810:	defw l810_fin,810		;8635   810
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0efh,02ch,00fh,077h,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;8639   COPY(232,112)-(239,119),1 TO (X,Y),0:
	defb 059h,029h,02ch,011h,03ah	;8651
	defb 08eh	;8656   RETURN
	defb 000h
l810_fin:

; Se apaga el estallido
l820:	defw l820_fin,820		;8658   820
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0b5h,0bbh,0cfh,0d9h	;865c   '●● ハ゛クハツ オサマル
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;866d   830
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;8671   VDP(1)=VDP(1) AND &HBF
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;8681   840
	defb 09fh	;8685   CLS
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8687   850
	defb 08ch,020h,00eh,050h,00ah,03ah	;868b   RESTORE 2640:
	defb 08dh,020h,00eh,056h,009h	;8691   GOSUB 2390
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;8697   860
	defb 0bdh,0efh,08ch	;869b   COLOR=RESTORE
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;869f   870
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,00ch,000h,003h,029h	;86a3   _BIRON(3,0,0,&H300)
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;86b5   880
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;86b9   VDP(1)=VDP(1) OR 64
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;86c8   890
	defb 08ch,020h,00eh,0beh,00ah	;86cc   RESTORE 2750
	defb 000h
l890_fin:
l900:	defw l900_fin,900		;86d2   900
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,08fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,038h,02ch	;86d6   COPY(0,48)-(143,95),1 TO (56,80),0
	defb 00fh,050h,029h,02ch,011h	;86ee
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;86f4   910
	defb 08dh,020h,00eh,0bch,002h,03ah	;86f8   GOSUB 700:
	defb 0afh,028h,00fh,038h,02ch,00fh,050h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h	;86fe   LINE(56,80)-(199,127),0,BF
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8714   920
	defb 0d6h,028h,011h,02ch,00fh,020h,029h,0f2h,028h,00fh,07fh,02ch,00fh,02fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch	;8718   COPY(0,32)-(127,47),1 TO (64,96),0
	defb 00fh,060h,029h,02ch,011h	;8730
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8736   930
	defb 08dh,020h,00eh,0bch,002h,03ah	;873a   GOSUB 700:
	defb 0afh,028h,00fh,038h,02ch,00fh,050h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h	;8740   LINE(56,80)-(199,127),0,BF
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8756   940
	defb 08dh,020h,00eh,0bch,002h	;875a   GOSUB 700
	defb 000h
l940_fin:
l950:	defw l950_fin,950		;8760   950
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch,011h,029h	;8764   COPY(0,0)-(255,211),0 TO (0,0),1
	defb 02ch,012h	;877c
	defb 000h
l950_fin:

; Una luz se acerca
l960:	defw l960_fin,960		;877f   960
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;8783   VDP(1)=VDP(1) AND &HBF
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8793   970
	defb 05fh,042h,049h,052h,04fh,04eh,028h,013h,02ch,00ch,000h,018h,02ch,011h,02ch,00ch,000h,003h,029h	;8797   _BIRON(2,&H1800,0,&H300)
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;87ab   980
	defb 08ch,020h,00eh,050h,00ah,03ah	;87af   RESTORE 2640:
	defb 08dh,020h,00eh,056h,009h	;87b5   GOSUB 2390
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;87bb   990
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,003h,02ch,013h,02ch,011h,029h	;87bf   _BIRON(3,&H300,2,0)
	defb 000h
l990_fin:
l1000:	defw l1000_fin,1000		;87d1   1000
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;87d5   VDP(1)=VDP(1) OR 64
	defb 000h
l1000_fin:
l1010:	defw l1010_fin,1010		;87e4   1010
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,02ch,011h,029h	;87e8   _SOUT(&HE,0)
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;87f5   1020
	defb 04bh,0efh,016h,03ah	;87f9   K=5:
	defb 050h,0efh,013h,03ah	;87fd   P=2:
	defb 08dh,020h,00eh,094h,007h	;8801   GOSUB 1940
	defb 000h
l1020_fin:
l1030:	defw l1030_fin,1030		;8807   1030
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,060h	;880b   COPY(176,64)-(239,103),2 TO (96,110),0
	defb 02ch,00fh,06eh,029h,02ch,011h	;8823
	defb 000h
l1030_fin:
l1040:	defw l1040_fin,1040		;882a   1040
	defb 058h,0efh,011h,03ah	;882e   X=0:
	defb 059h,0efh,00fh,064h	;8832   Y=100
	defb 000h
l1040_fin:
l1050:	defw l1050_fin,1050		;8837   1050
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,019h	;883b   FOR I=1 TO 25
	defb 000h
l1050_fin:
l1060:	defw l1060_fin,1060		;8846   1060
	defb 0b3h,0c7h,020h,014h,02ch,028h,058h,02ch,059h,029h,02ch,018h,02ch,015h	;884a   PUTSPRITE 3,(X,Y),7,4
	defb 000h
l1060_fin:
l1070:	defw l1070_fin,1070		;8859   1070
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;885d   FOR J=1 TO 10:
	defb 083h,03ah	;8868   NEXT:
	defb 058h,0efh,058h,0f1h,016h,03ah	;886a   X=X+5:
	defb 059h,0efh,059h,0f2h,01dh,040h,050h,000h,000h	;8870   Y=Y-.5
	defb 000h
l1070_fin:
l1080:	defw l1080_fin,1080		;887a   1080
	defb 0b3h,0c7h,020h,014h,02ch,028h,058h,02ch,059h,029h,02ch,018h,02ch,016h	;887e   PUTSPRITE 3,(X,Y),7,5
	defb 000h
l1080_fin:
l1090:	defw l1090_fin,1090		;888d   1090
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,016h,03ah	;8891   FOR J=1 TO 5:
	defb 083h,03ah	;889b   NEXT:
	defb 058h,0efh,058h,0f1h,016h,03ah	;889d   X=X+5:
	defb 059h,0efh,059h,0f2h,01dh,040h,050h,000h,000h	;88a3   Y=Y-.5
	defb 000h
l1090_fin:
l1100:	defw l1100_fin,1100		;88ad   1100
	defb 083h	;88b1   NEXT
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;88b3   1110
	defb 0b3h,0c7h,020h,014h,02ch,028h,011h,02ch,00fh,0d7h,029h,02ch,016h	;88b7   PUTSPRITE 3,(0,215),5
	defb 000h
l1110_fin:

; Randar vuelve, cada vez mas grande
l1120:	defw l1120_fin,1120		;88c5   1120
	defb 03ah,08fh,0e6h,085h,085h,020h,0d7h,0ddh,0c0h,0deh,0b0h,031h	;88c9   '●● ランタ゛ー1
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;88d6   1130
	defb 0d2h,050h,041h,047h,045h,020h,031h	;88da   SETPAGE 1
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;88e2   1140
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;88e6   FOR I=1 TO 600:
	defb 083h	;88f2   NEXT
	defb 000h
l1140_fin:
l1150:	defw l1150_fin,1150		;88f4   1150
	defb 058h,0efh,00fh,00fh,03ah	;88f8   X=15:
	defb 059h,0efh,00fh,00bh	;88fd   Y=11
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;8902   1160
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;8906   FOR I=0 TO 2
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;8910   1170
	defb 08dh,020h,00eh,0f6h,004h	;8914   GOSUB 1270
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;891a   1180
	defb 0d6h,028h,00fh,0b0h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,068h,029h,0f2h,028h,00fh,0bfh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;891e   COPY(176+I*16,104)-(191+I*16,119),2 TO (X*8,Y*8),1
	defb 077h,029h,02ch,013h,020h,0d9h,020h,028h,058h,0f3h,019h,02ch,059h,0f3h,019h,029h,02ch,012h	;8936
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;8949   1190
	defb 08dh,020h,00eh,000h,005h	;894d   GOSUB 1280
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;8953   1200
	defb 058h,0efh,058h,0f2h,013h,03ah	;8957   X=X-2:
	defb 059h,0efh,059h,0f1h,013h,03ah	;895d   Y=Y+2:
	defb 083h	;8963   NEXT
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8965   1210
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,012h	;8969   FOR I=0 TO 1
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8973   1220
	defb 08dh,020h,00eh,0f6h,004h	;8977   GOSUB 1270
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;897d   1230
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,078h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,097h,029h,02ch,013h,020h,0d9h,020h,028h,058h,0f3h	;8981   COPY(176,120)-(207,151),2 TO (X*8,Y*8),1
	defb 019h,02ch,059h,0f3h,019h,029h,02ch,012h	;8999
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;89a2   1240
	defb 08dh,020h,00eh,000h,005h	;89a6   GOSUB 1280
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;89ac   1250
	defb 058h,0efh,058h,0f2h,013h,03ah	;89b0   X=X-2:
	defb 059h,0efh,059h,0f1h,013h,03ah	;89b6   Y=Y+2:
	defb 083h	;89bc   NEXT
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;89be   1260
	defb 089h,020h,00eh,014h,005h	;89c2   GOTO 1300
	defb 000h
l1260_fin:
l1270:	defw l1270_fin,1270		;89c8   1270
	defb 0d6h,028h,058h,0f3h,019h,02ch,059h,0f3h,019h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,01fh,02ch,059h,0f3h,019h,0f1h,00fh	;89cc   COPY(X*8,Y*8)-(X*8+31,Y*8+31),1 TO (0,0),2:
	defb 01fh,029h,02ch,012h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,013h,03ah	;89e4
	defb 08eh	;89f3   RETURN
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;89f5   1280
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;89f9   FOR J=1 TO 500:
	defb 083h	;8a05   NEXT
	defb 000h
l1280_fin:
l1290:	defw l1290_fin,1290		;8a07   1290
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,01fh,02ch,00fh,01fh,029h,02ch,013h,020h,0d9h,020h,028h,058h,0f3h,019h,02ch	;8a0b   COPY(0,0)-(31,31),2 TO (X*8,Y*8),1:
	defb 059h,0f3h,019h,029h,02ch,012h,03ah	;8a23
	defb 08eh	;8a2a   RETURN
	defb 000h
l1290_fin:

; Entra en el acorazado por la trampilla
l1300:	defw l1300_fin,1300		;8a2c   1300
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0afh,0c1h	;8a30   '●● ハッチ
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;8a3a   1310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h,03ah	;8a3e   _MGSND(4,128,32):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8a4e   FOR I=1 TO 600:
	defb 083h	;8a5a   NEXT
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8a5c   1320
	defb 05fh,043h,04ch,052h,053h,044h	;8a60   _CLRSD
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;8a67   1330
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8a6b   SETPAGE,3:
	defb 0afh,028h,011h,02ch,017h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;8a73   LINE(0,6)-(255,211),0,BF
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;8a87   1340
	defb 0cfh,020h,022h,045h,04eh,044h,031h,042h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,003h	;8a8b   BLOAD "END1B.COM",S,&H300
	defb 000h
l1340_fin:
l1350:	defw l1350_fin,1350		;8a9f   1350
	defb 0cfh,020h,022h,045h,04eh,044h,033h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,02dh	;8aa3   BLOAD "END3.COM",S,&H2D00
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;8ab6   1360
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;8aba   SETPAGE,1:
	defb 09fh	;8ac2   CLS
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;8ac4   1370
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;8ac8   VDP(1)=VDP(1) AND &HBF
	defb 000h
l1370_fin:
l1380:	defw l1380_fin,1380		;8ad8   1380
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,00ch,000h,003h,029h	;8adc   _BIRON(3,0,0,&H300)
	defb 000h
l1380_fin:
l1390:	defw l1390_fin,1390		;8aee   1390
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,003h,02ch,012h,02ch,011h,029h	;8af2   _BIRON(3,&H300,1,0)
	defb 000h
l1390_fin:
l1400:	defw l1400_fin,1400		;8b04   1400
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;8b08   SETPAGE,2:
	defb 09fh,03ah	;8b10   CLS:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,02dh,02ch,013h,02ch,00ch,000h,003h,029h	;8b12   _BIRON(3,&H2D00,2,&H300)
	defb 000h
l1400_fin:
l1410:	defw l1410_fin,1410		;8b26   1410
	defb 0d6h,028h,00fh,060h,02ch,00fh,078h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,055h	;8b2a   COPY(96,120)-(255,191),1 TO (85,50),0,TPSET
	defb 02ch,00fh,032h,029h,02ch,011h,02ch,054h,0c2h	;8b42
	defb 000h
l1410_fin:
l1420:	defw l1420_fin,1420		;8b4c   1420
	defb 0d2h,050h,041h,047h,045h,020h,030h,02ch,011h	;8b50   SETPAGE 0,0
	defb 000h
l1420_fin:
l1430:	defw l1430_fin,1430		;8b5a   1430
	defb 08dh,020h,00eh,0a8h,002h	;8b5e   GOSUB 680
	defb 000h
l1430_fin:
l1440:	defw l1440_fin,1440		;8b64   1440
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;8b68   VDP(1)=VDP(1) OR 64
	defb 000h
l1440_fin:
l1450:	defw l1450_fin,1450		;8b77   1450
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,02ch,011h,029h	;8b7b   _SOUT(&HE,0)
	defb 000h
l1450_fin:
l1460:	defw l1460_fin,1460		;8b88   1460
	defb 058h,0efh,011h,03ah	;8b8c   X=0:
	defb 059h,0efh,00fh,082h	;8b90   Y=130
	defb 000h
l1460_fin:
l1470:	defw l1470_fin,1470		;8b95   1470
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,0a6h	;8b99   FOR I=1 TO 166
	defb 000h
l1470_fin:
l1480:	defw l1480_fin,1480		;8ba4   1480
	defb 08bh,020h,049h,0efh,00fh,078h,020h,0dah	;8ba8   IF I=120 THEN
	defb 020h,00eh,0fah,005h	;8bb0    1530
	defb 000h
l1480_fin:
l1490:	defw l1490_fin,1490		;8bb5   1490
	defb 08bh,020h,049h,0efh,00fh,082h,020h,0dah	;8bb9   IF I=130 THEN
	defb 020h,00eh,004h,006h	;8bc1    1540
	defb 000h
l1490_fin:
l1500:	defw l1500_fin,1500		;8bc6   1500
	defb 0b3h,0c7h,020h,017h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,017h	;8bca   PUTSPRITE 6,(X,Y),15,6
	defb 000h
l1500_fin:
l1510:	defw l1510_fin,1510		;8bda   1510
	defb 058h,0efh,058h,0f1h,012h,03ah	;8bde   X=X+1:
	defb 059h,0efh,059h,0f2h,01dh,040h,010h,000h,000h	;8be4   Y=Y-.1
	defb 000h
l1510_fin:
l1520:	defw l1520_fin,1520		;8bee   1520
	defb 083h,03ah	;8bf2   NEXT:
	defb 089h,020h,00eh,00eh,006h	;8bf4   GOTO 1550
	defb 000h
l1520_fin:
l1530:	defw l1530_fin,1530		;8bfa   1530
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,027h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,09dh,02ch	;8bfe   COPY(0,112)-(39,127),1 TO (157,114),0:
	defb 00fh,072h,029h,02ch,011h,03ah	;8c16
	defb 089h,020h,00eh,0e6h,005h	;8c1c   GOTO 1510
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8c22   1540
	defb 0d6h,028h,00fh,028h,02ch,00fh,070h,029h,0f2h,028h,00fh,04fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,09dh	;8c26   COPY(40,112)-(79,127),1 TO (157,114),0:
	defb 02ch,00fh,072h,029h,02ch,011h,03ah	;8c3e
	defb 089h,020h,00eh,0e6h,005h	;8c45   GOTO 1510
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;8c4b   1550
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,017h	;8c4f   FOR J=1 TO 6
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;8c59   1560
	defb 0b3h,0c7h,020h,017h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,017h,03ah	;8c5d   PUTSPRITE 6,(X,Y),15,6:
	defb 059h,0efh,059h,0f2h,01dh,040h,050h,000h,000h	;8c6d   Y=Y-.5
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;8c77   1570
	defb 08dh,020h,00eh,0a8h,002h,03ah	;8c7b   GOSUB 680:
	defb 083h,03ah	;8c81   NEXT:
	defb 0b3h,0c7h,020h,017h,02ch,028h,011h,02ch,00fh,0d7h,029h,02ch,02ch,017h	;8c83   PUTSPRITE 6,(0,215),,6
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;8c92   1580
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,027h,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,09dh,02ch	;8c96   COPY(0,112)-(39,127),1 TO (157,114),0:
	defb 00fh,072h,029h,02ch,011h,03ah	;8cae
	defb 08dh,020h,00eh,0a8h,002h	;8cb4   GOSUB 680
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;8cba   1590
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,0c3h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,09dh	;8cbe   COPY(168,184)-(207,195),1 TO (157,114),0
	defb 02ch,00fh,072h,029h,02ch,011h	;8cd6
	defb 000h
l1590_fin:

; La puerta se abre poco a poco
l1600:	defw l1600_fin,1600		;8cdd   1600
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8ce1   FOR I=1 TO 600:
	defb 083h	;8ced   NEXT
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;8cef   1610
	defb 0d2h,050h,041h,047h,045h,02ch,013h	;8cf3   SETPAGE,2
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8cfb   1620
	defb 08ch,020h,00eh,08ch,00ah,03ah	;8cff   RESTORE 2700:
	defb 08dh,020h,00eh,056h,009h	;8d05   GOSUB 2390
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8d0b   1630
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,05eh,029h,0f2h,028h,00fh,0a7h,02ch,00fh,0d3h,029h,02ch,013h,020h,0d9h,020h,028h,011h,02ch	;8d0f   COPY(160,94)-(167,211),2 TO (0,0),0
	defb 011h,029h,02ch,011h	;8d27
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;8d2c   1640
	defb 0d2h,050h,041h,047h,045h,020h,032h	;8d30   SETPAGE 2
	defb 000h
l1640_fin:
l1650:	defw l1650_fin,1650		;8d38   1650
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,015h,03ah	;8d3c   FOR I=0 TO 4:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,014h	;8d46   FOR J=0 TO 3
	defb 000h
l1650_fin:
l1660:	defw l1660_fin,1660		;8d50   1660
	defb 0d6h,028h,00fh,0c0h,0f1h,04ah,0f3h,019h,02ch,00fh,030h,029h,0f2h,028h,00fh,0c7h,0f1h,04ah,0f3h,019h,02ch,00fh,067h,029h	;8d54   COPY(192+J*8,48)-(199+J*8,103),1 TO (160,94),2
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,0a0h,02ch,00fh,05eh,029h,02ch,013h	;8d6c
	defb 000h
l1660_fin:
l1670:	defw l1670_fin,1670		;8d7b   1670
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8d7f   FOR K=1 TO 100:
	defb 083h,020h,04bh,02ch,04ah,02ch,049h	;8d8a   NEXT K,J,I
	defb 000h
l1670_fin:
l1680:	defw l1680_fin,1680		;8d92   1680
	defb 082h,020h,04ah,0efh,015h,020h,0d9h,020h,017h	;8d96   FOR J=4 TO 6
	defb 000h
l1680_fin:
l1690:	defw l1690_fin,1690		;8da0   1690
	defb 0d6h,028h,00fh,0c0h,0f1h,04ah,0f3h,019h,02ch,00fh,030h,029h,0f2h,028h,00fh,0c7h,0f1h,04ah,0f3h,019h,02ch,00fh,067h,029h	;8da4   COPY(192+J*8,48)-(199+J*8,103),1 TO (160,94),2
	defb 02ch,012h,020h,0d9h,020h,028h,00fh,0a0h,02ch,00fh,05eh,029h,02ch,013h	;8dbc
	defb 000h
l1690_fin:
l1700:	defw l1700_fin,1700		;8dcb   1700
	defb 082h,020h,04bh,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8dcf   FOR K=1 TO 100:
	defb 083h,020h,04bh,02ch,04ah	;8dda   NEXT K,J
	defb 000h
l1700_fin:
l1710:	defw l1710_fin,1710		;8de0   1710
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,018h,02ch,00fh,075h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0a0h,02ch,00fh,05eh	;8de4   COPY(0,0)-(7,117),0 TO (160,94),2
	defb 029h,02ch,013h	;8dfc
	defb 000h
l1710_fin:
l1720:	defw l1720_fin,1720		;8e00   1720
	defb 0bdh,0efh,08ch	;8e04   COLOR=RESTORE
	defb 000h
l1720_fin:
l1730:	defw l1730_fin,1730		;8e08   1730
	defb 08ch,020h,00eh,0aah,00ah,03ah	;8e0c   RESTORE 2730:
	defb 08dh,020h,00eh,056h,009h	;8e12   GOSUB 2390
	defb 000h
l1730_fin:
l1740:	defw l1740_fin,1740		;8e18   1740
	defb 0bdh,0efh,08ch	;8e1c   COLOR=RESTORE
	defb 000h
l1740_fin:
l1750:	defw l1750_fin,1750		;8e20   1750
	defb 0d6h,028h,00fh,050h,02ch,00fh,030h,029h,0f2h,028h,00fh,087h,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,060h	;8e24   COPY(80,48)-(135,95),1 TO (96,94),2
	defb 02ch,00fh,05eh,029h,02ch,013h	;8e3c
	defb 000h
l1750_fin:
l1760:	defw l1760_fin,1760		;8e43   1760
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8e47   FOR I=1 TO 600:
	defb 083h	;8e53   NEXT
	defb 000h
l1760_fin:
l1770:	defw l1770_fin,1770		;8e55   1770
	defb 0d6h,028h,00fh,088h,02ch,00fh,030h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,060h	;8e59   COPY(136,48)-(191,95),1 TO (96,94),2
	defb 02ch,00fh,05eh,029h,02ch,013h	;8e71
	defb 000h
l1770_fin:

; Una pausa larga
l1780:	defw l1780_fin,1780		;8e78   1780
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8e7c   FOR I=1 TO 600:
	defb 083h	;8e88   NEXT
	defb 000h
l1780_fin:

; El planeta azul, y la nave de vuelta
l1790:	defw l1790_fin,1790		;8e8a   1790
	defb 03ah,08fh,0e6h,085h,085h,020h,0b5h,0bch,0cfh,0b2h	;8e8e   '●● オシマイ
	defb 000h
l1790_fin:
l1800:	defw l1800_fin,1800		;8e99   1800
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00ch,0bfh,000h	;8e9d   VDP(1)=VDP(1) AND &HBF
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;8ead   1810
	defb 0d2h,050h,041h,047h,045h,020h,030h,02ch,011h,03ah	;8eb1   SETPAGE 0,0:
	defb 09fh	;8ebb   CLS
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;8ebd   1820
	defb 08ch,020h,00eh,050h,00ah,03ah	;8ec1   RESTORE 2640:
	defb 08dh,020h,00eh,056h,009h,03ah	;8ec7   GOSUB 2390:
	defb 0bdh,0efh,08ch	;8ecd   COLOR=RESTORE
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;8ed1   1830
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,00ch,000h,003h,029h	;8ed5   _BIRON(3,0,0,&H300)
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;8ee7   1840
	defb 0d6h,028h,00fh,010h,02ch,00fh,088h,029h,0f2h,028h,00fh,057h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,05ah	;8eeb   COPY(16,136)-(87,191),1 TO (90,50),0
	defb 02ch,00fh,032h,029h,02ch,011h	;8f03
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;8f0a   1850
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;8f0e   VDP(1)=VDP(1) OR 64
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;8f1d   1860
	defb 0d6h,028h,00fh,028h,02ch,00fh,050h,029h,0f2h,028h,00fh,04fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,092h	;8f21   COPY(40,80)-(79,111),1 TO (146,74),0
	defb 02ch,00fh,04ah,029h,02ch,011h	;8f39
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;8f40   1870
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8f44   FOR J=1 TO 100:
	defb 083h	;8f4f   NEXT
	defb 000h
l1870_fin:
l1880:	defw l1880_fin,1880		;8f51   1880
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah	;8f55   FOR I=1 TO 10
	defb 000h
l1880_fin:
l1890:	defw l1890_fin,1890		;8f60   1890
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,092h,02ch	;8f64   COPY(0,48)-(39,79),1 TO (146,74),0
	defb 00fh,04ah,029h,02ch,011h	;8f7c
	defb 000h
l1890_fin:
l1900:	defw l1900_fin,1900		;8f82   1900
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,023h,03ah	;8f86   FOR J=1 TO 35:
	defb 083h	;8f91   NEXT
	defb 000h
l1900_fin:
l1910:	defw l1910_fin,1910		;8f93   1910
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,04fh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,092h	;8f97   COPY(40,48)-(79,79),1 TO (146,74),0
	defb 02ch,00fh,04ah,029h,02ch,011h	;8faf
	defb 000h
l1910_fin:
l1920:	defw l1920_fin,1920		;8fb6   1920
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,023h,03ah	;8fba   FOR J=1 TO 35:
	defb 083h,020h,04ah,02ch,049h	;8fc5   NEXT J,I
	defb 000h
l1920_fin:
l1930:	defw l1930_fin,1930		;8fcb   1930
	defb 089h,020h,00eh,0eeh,007h	;8fcf   GOTO 2030
	defb 000h
l1930_fin:

; Josephine parpadea
l1940:	defw l1940_fin,1940		;8fd5   1940
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,04bh	;8fd9   FOR J=1 TO K
	defb 000h
l1940_fin:
l1950:	defw l1950_fin,1950		;8fe3   1950
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0efh,02ch,00fh,01fh,029h,02ch,050h,020h,0d9h,020h,028h,00fh,068h,02ch	;8fe7   COPY(192,0)-(239,31),P TO (104,126),0
	defb 00fh,07eh,029h,02ch,011h	;8fff
	defb 000h
l1950_fin:
l1960:	defw l1960_fin,1960		;9005   1960
	defb 08dh,020h,00eh,0b2h,002h	;9009   GOSUB 690
	defb 000h
l1960_fin:
l1970:	defw l1970_fin,1970		;900f   1970
	defb 0d6h,028h,00fh,090h,02ch,00fh,020h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,03fh,029h,02ch,050h,020h,0d9h,020h,028h,00fh,068h	;9013   COPY(144,32)-(191,63),P TO (104,126),0
	defb 02ch,00fh,07eh,029h,02ch,011h	;902b
	defb 000h
l1970_fin:
l1980:	defw l1980_fin,1980		;9032   1980
	defb 08dh,020h,00eh,0b2h,002h	;9036   GOSUB 690
	defb 000h
l1980_fin:
l1990:	defw l1990_fin,1990		;903c   1990
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,020h,029h,0f2h,028h,00fh,0efh,02ch,00fh,03fh,029h,02ch,050h,020h,0d9h,020h,028h,00fh,068h	;9040   COPY(192,32)-(239,63),P TO (104,126),0
	defb 02ch,00fh,07eh,029h,02ch,011h	;9058
	defb 000h
l1990_fin:
l2000:	defw l2000_fin,2000		;905f   2000
	defb 08dh,020h,00eh,0b2h,002h	;9063   GOSUB 690
	defb 000h
l2000_fin:
l2010:	defw l2010_fin,2010		;9069   2010
	defb 083h	;906d   NEXT
	defb 000h
l2010_fin:

; Los creditos suben mientras la nave echa fuego
l2020:	defw l2020_fin,2020		;906f   2020
	defb 08eh	;9073   RETURN
	defb 000h
l2020_fin:
l2030:	defw l2030_fin,2030		;9075   2030
	defb 03ah,08fh,0e6h,085h,085h,020h,053h,054h,041h,046h,046h,020h,052h,04fh,04ch,04ch	;9079   '●● STAFF ROLL
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;908a   2040
	defb 0d2h,050h,041h,047h,045h,020h,02ch,013h,03ah	;908e   SETPAGE ,2:
	defb 09fh	;9097   CLS
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;9099   2050
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;909d   OPEN "GRP:" AS#1
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;90ab   2060
	defb 08ch,020h,00eh,0e6h,00ah	;90af   RESTORE 2790
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;90b5   2070
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00eh	;90b9   FOR I=0 TO 14
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;90c4   2080
	defb 087h,020h,041h,024h,02ch,043h	;90c8   READ A$,C
	defb 000h
l2080_fin:
l2090:	defw l2090_fin,2090		;90cf   2090
	defb 0bdh,020h,043h,03ah	;90d3   COLOR C:
	defb 0c2h,028h,011h,02ch,049h,0f3h,00fh,00ah,029h,02ch,011h,03ah	;90d7   PSET(0,I*10),0:
	defb 091h,023h,012h,02ch,041h,024h	;90e3   PRINT#1,A$
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;90ea   2100
	defb 08dh,020h,00eh,02eh,009h,03ah	;90ee   GOSUB 2350:
	defb 083h	;90f4   NEXT
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;90f6   2110
	defb 0d2h,050h,041h,047h,045h,020h,02ch,014h,03ah	;90fa   SETPAGE ,3:
	defb 09fh	;9103   CLS
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;9105   2120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00eh	;9109   FOR I=0 TO 14
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;9114   2130
	defb 087h,020h,041h,024h,02ch,043h	;9118   READ A$,C
	defb 000h
l2130_fin:
l2140:	defw l2140_fin,2140		;911f   2140
	defb 0bdh,020h,043h,03ah	;9123   COLOR C:
	defb 0c2h,028h,011h,02ch,049h,0f3h,00fh,00ah,029h,02ch,011h,03ah	;9127   PSET(0,I*10),0:
	defb 091h,023h,012h,02ch,041h,024h	;9133   PRINT#1,A$
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;913a   2150
	defb 08dh,020h,00eh,02eh,009h,03ah	;913e   GOSUB 2350:
	defb 083h	;9144   NEXT
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;9146   2160
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;914a   _MGSND(4,128,32)
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;915a   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,016h,03ah	;915e   FOR I=1 TO 22:
	defb 08dh,020h,00eh,02eh,009h,03ah	;9169   GOSUB 2350:
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,019h,03ah	;916f   FOR J=1 TO 25:
	defb 083h,020h,04ah,02ch,049h	;917a   NEXT J,I
	defb 000h
l2170_fin:
l2180:	defw l2180_fin,2180		;9180   2180
	defb 0d2h,050h,041h,047h,045h,020h,02ch,011h	;9184   SETPAGE ,0
	defb 000h
l2180_fin:
l2190:	defw l2190_fin,2190		;918d   2190
	defb 05fh,053h,04fh,055h,054h,028h,014h,02ch,011h,029h	;9191   _SOUT(3,0)
	defb 000h
l2190_fin:
l2200:	defw l2200_fin,2200		;919c   2200
	defb 0afh,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;91a0   LINE(0,160)-(255,211),0,BF
	defb 000h
l2200_fin:
l2210:	defw l2210_fin,2210		;91b5   2210
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,095h	;91b9   FOR I=0 TO 149
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;91c4   2220
	defb 0d6h,028h,00fh,02dh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0d4h,02ch,00fh,0d0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,02dh	;91c8   COPY(45,161)-(212,208),0 TO (45,160),0
	defb 02ch,00fh,0a0h,029h,02ch,011h	;91e0
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;91e7   2230
	defb 08dh,020h,00eh,02eh,009h	;91eb   GOSUB 2350
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;91f1   2240
	defb 0d6h,028h,011h,02ch,049h,029h,0f2h,028h,00fh,0a7h,02ch,049h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,02dh,02ch,00fh,0d0h	;91f5   COPY(0,I)-(167,I),2 TO (45,208),0
	defb 029h,02ch,011h	;920d
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;9211   2250
	defb 083h	;9215   NEXT
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;9217   2260
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,0aeh	;921b   FOR I=0 TO 174
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;9226   2270
	defb 0d6h,028h,00fh,02dh,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0d4h,02ch,00fh,0d0h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,02dh	;922a   COPY(45,161)-(212,208),0 TO (45,160),0
	defb 02ch,00fh,0a0h,029h,02ch,011h	;9242
	defb 000h
l2270_fin:
l2280:	defw l2280_fin,2280		;9249   2280
	defb 08dh,020h,00eh,02eh,009h	;924d   GOSUB 2350
	defb 000h
l2280_fin:
l2290:	defw l2290_fin,2290		;9253   2290
	defb 0d6h,028h,011h,02ch,049h,029h,0f2h,028h,00fh,0a7h,02ch,049h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,02dh,02ch,00fh,0d0h	;9257   COPY(0,I)-(167,I),3 TO (45,208),0
	defb 029h,02ch,011h	;926f
	defb 000h
l2290_fin:
l2300:	defw l2300_fin,2300		;9273   2300
	defb 083h	;9277   NEXT
	defb 000h
l2300_fin:
l2310:	defw l2310_fin,2310		;9279   2310
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;927d   _SOUT(&H26)
	defb 000h
l2310_fin:
l2320:	defw l2320_fin,2320		;9288   2320
	defb 08dh,020h,00eh,02eh,009h	;928c   GOSUB 2350
	defb 000h
l2320_fin:
l2330:	defw l2330_fin,2330		;9292   2330
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,01eh,03ah	;9296   FOR I=1 TO 30:
	defb 083h	;92a1   NEXT
	defb 000h
l2330_fin:
l2340:	defw l2340_fin,2340		;92a3   2340
	defb 089h,020h,00eh,010h,009h	;92a7   GOTO 2320
	defb 000h
l2340_fin:

; El fuego del motor
l2350:	defw l2350_fin,2350		;92ad   2350
	defb 03ah,08fh,0e6h,085h,085h,020h,0cch,0ddh,0bch,0ach	;92b1   '●● フンシャ
	defb 000h
l2350_fin:
l2360:	defw l2360_fin,2360		;92bc   2360
	defb 08bh,020h,054h,020h,0dah	;92c0   IF T THEN
	defb 020h,00eh,04ch,009h	;92c5    2380
	defb 000h
l2360_fin:
l2370:	defw l2370_fin,2370		;92ca   2370
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,027h,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,092h,02ch	;92ce   COPY(0,48)-(39,79),1 TO (146,74),0:
	defb 00fh,04ah,029h,02ch,011h,03ah	;92e6
	defb 054h,0efh,012h,03ah	;92ec   T=1:
	defb 08eh	;92f0   RETURN
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;92f2   2380
	defb 0d6h,028h,00fh,028h,02ch,00fh,030h,029h,0f2h,028h,00fh,04fh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,092h	;92f6   COPY(40,48)-(79,79),1 TO (146,74),0:
	defb 02ch,00fh,04ah,029h,02ch,011h,03ah	;930e
	defb 054h,0efh,011h,03ah	;9315   T=0:
	defb 08eh	;9319   RETURN
	defb 000h
l2380_fin:

; Pone dieciseis colores
l2390:	defw l2390_fin,2390		;931b   2390
	defb 03ah,08fh,0e6h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,053h,045h,054h	;931f   '●●● PALET SET
	defb 000h
l2390_fin:
l2400:	defw l2400_fin,2400		;9330   2400
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;9334   FOR I=0 TO 31
	defb 000h
l2400_fin:
l2410:	defw l2410_fin,2410		;933f   2410
	defb 087h,020h,041h,024h	;9343   READ A$
	defb 000h
l2410_fin:
l2420:	defw l2420_fin,2420		;9348   2420
	defb 0c6h,020h,00ch,080h,076h,0f1h,049h,02ch,0ffh,094h,028h,022h,026h,068h,022h,0f1h,041h,024h,029h	;934c   VPOKE &H7680+I,VAL("&h"+A$)
	defb 000h
l2420_fin:
l2430:	defw l2430_fin,2430		;9360   2430
	defb 083h	;9364   NEXT
	defb 000h
l2430_fin:
l2440:	defw l2440_fin,2440		;9366   2440
	defb 08eh	;936a   RETURN
	defb 000h
l2440_fin:

; Los sprites y sus colores
l2450:	defw l2450_fin,2450		;936c   2450   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,045h,054h,045h,020h,044h,041h,054h,041h	;9370   '●●●● SPRIETE DATA
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;9385   2460   (no se llega nunca)
	defb 084h,020h,037h,02ch,031h,038h,02ch,032h,030h,02ch,034h,030h,02ch,038h,030h,02ch,039h,038h,02ch,033h,043h,02ch,033h,043h	;9389   DATA 7,18,20,40,80,98,3C,3C,3C,3C,98,80,40,20,38,67
	defb 02ch,033h,043h,02ch,033h,043h,02ch,039h,038h,02ch,038h,030h,02ch,034h,030h,02ch,032h,030h,02ch,033h,038h,02ch,036h,037h	;93a1
	defb 000h
l2460_fin:
l2470:	defw l2470_fin,2470		;93ba   2470   (no se llega nunca)
	defb 084h,020h,038h,036h,02ch,036h,044h,02ch,031h,042h,02ch,033h,034h,02ch,036h,038h,02ch,033h,034h,02ch,036h,033h,02ch,036h	;93be   DATA 86,6D,1B,34,68,34,63,62,30,31,18,38,6F,67,C1,8E
	defb 032h,02ch,033h,030h,02ch,033h,031h,02ch,031h,038h,02ch,033h,038h,02ch,036h,046h,02ch,036h,037h,02ch,043h,031h,02ch,038h	;93d6
	defb 045h	;93ee
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;93f0   2480   (no se llega nunca)
	defb 084h,020h,030h,02ch,037h,02ch,031h,046h,02ch,033h,046h,02ch,037h,046h,02ch,037h,046h,02ch,046h,046h,02ch,043h,046h,02ch	;93f4   DATA 0,7,1F,3F,7F,7F,FF,CF,CF,FF,7F,7F,3F,1F,7,38
	defb 043h,046h,02ch,046h,046h,02ch,037h,046h,02ch,037h,046h,02ch,033h,046h,02ch,031h,046h,02ch,037h,02ch,033h,038h	;940c
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;9423   2490   (no se llega nunca)
	defb 084h,020h,033h,02ch,038h,036h,02ch,045h,043h,02ch,044h,042h,02ch,042h,037h,02ch,043h,041h,02ch,039h,044h,02ch,042h,043h	;9427   DATA 3,86,EC,DB,B7,CA,9D,BC,DE,DE,EF,CF,B7,B8,7E,F0
	defb 02ch,044h,045h,02ch,044h,045h,02ch,045h,046h,02ch,043h,046h,02ch,042h,037h,02ch,042h,038h,02ch,037h,045h,02ch,046h,030h	;943f
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;9458   2500   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,045h,030h,02ch,030h,02ch,046h,046h,02ch,030h,02ch,046h,043h,02ch,030h	;945c   DATA 0,0,0,0,E0,0,FF,0,FC,0,FF,0,F,0,0,0
	defb 02ch,046h,046h,02ch,030h,02ch,046h,02ch,030h,02ch,030h,02ch,030h	;9474
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;9482   2510   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,046h,038h,02ch,030h,02ch,046h,046h,02ch,030h,02ch	;9486   DATA 0,0,0,0,0,0,F8,0,FF,0,0,0,F0,0,0,0
	defb 030h,02ch,030h,02ch,046h,030h,02ch,030h,02ch,030h,02ch,030h	;949e
	defb 000h
l2510_fin:
l2520:	defw l2520_fin,2520		;94ab   2520   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,043h,030h,02ch,030h,02ch,046h,046h,02ch,030h,02ch,030h,02ch,030h,02ch,046h,046h	;94af   DATA 0,0,0,C0,0,FF,0,0,0,FF,0,FC,0,3E,0,0
	defb 02ch,030h,02ch,046h,043h,02ch,030h,02ch,033h,045h,02ch,030h,02ch,030h	;94c7
	defb 000h
l2520_fin:
l2530:	defw l2530_fin,2530		;94d6   2530   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,045h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,046h,043h,02ch	;94da   DATA 0,0,0,0,0,E0,0,0,0,FC,0,0,0,60,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,036h,030h,02ch,030h,02ch,030h	;94f2
	defb 000h
l2530_fin:
l2540:	defw l2540_fin,2540		;94ff   2540   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,034h,02ch,032h,02ch,031h,02ch,044h,02ch,031h,02ch,032h,02ch	;9503   DATA 0,0,0,0,0,4,2,1,D,1,2,4,8,10,0,0
	defb 034h,02ch,038h,02ch,031h,030h,02ch,030h,02ch,030h	;951b
	defb 000h
l2540_fin:
l2550:	defw l2550_fin,2550		;9526   2550   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,034h,02ch,038h,030h,02ch,039h,030h,02ch,041h,030h,02ch,043h,030h,02ch,046h,038h	;952a   DATA 0,0,0,4,80,90,A0,C0,F8,C0,A0,90,80,0,0,0
	defb 02ch,043h,030h,02ch,041h,030h,02ch,039h,030h,02ch,038h,030h,02ch,030h,02ch,030h,02ch,030h	;9542
	defb 000h
l2550_fin:
l2560:	defw l2560_fin,2560		;9555   2560   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,031h,030h,02ch,038h,02ch,043h,02ch,037h,02ch,033h,02ch,035h,046h,02ch,037h,02ch	;9559   DATA 0,0,0,10,8,C,7,3,5F,7,3,6,C,10,20,40
	defb 033h,02ch,036h,02ch,043h,02ch,031h,030h,02ch,032h,030h,02ch,034h,030h	;9571
	defb 000h
l2560_fin:
l2570:	defw l2570_fin,2570		;9580   2570   (no se llega nunca)
	defb 084h,020h,038h,030h,02ch,038h,031h,02ch,032h,02ch,038h,034h,02ch,038h,038h,02ch,042h,038h,02ch,046h,030h,02ch,045h,030h	;9584   DATA 80,81,2,84,88,B8,F0,E0,FF,E0,E0,B0,98,84,80,80
	defb 02ch,046h,046h,02ch,045h,030h,02ch,045h,030h,02ch,042h,030h,02ch,039h,038h,02ch,038h,034h,02ch,038h,030h,02ch,038h,030h	;959c
	defb 000h
l2570_fin:
l2580:	defw l2580_fin,2580		;95b5   2580   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,037h,02ch,046h,02ch,046h,02ch,046h,02ch,033h,02ch,030h,02ch	;95b9   DATA 0,0,0,0,0,7,F,F,F,3,0,0,0,0,0,0
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;95d1
	defb 000h
l2580_fin:
l2590:	defw l2590_fin,2590		;95db   2590   (no se llega nunca)
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,045h,030h,02ch,046h,030h,02ch,046h,030h,02ch	;95df   DATA 0,0,0,0,0,80,E0,F0,F0,E0,0,0,0,0,0,0
	defb 045h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;95f7
	defb 000h
l2590_fin:
l2600:	defw l2600_fin,2600		;9606   2600   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,045h,054h,020h,043h,04fh,04ch,04fh,052h,020h,044h,041h,054h	;960a   '●●●● SPRIET COLOR DATA
	defb 041h	;9622
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;9624   2610   (no se llega nunca)
	defb 084h,020h,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch	;9628   DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
	defb 031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h,02ch,031h	;9640
	defb 000h
l2610_fin:
l2620:	defw l2620_fin,2620		;964c   2620   (no se llega nunca)
	defb 084h,020h,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h	;9650   DATA 78,78,78,78,78,78,78,78,78,78,78,78,78,78,78,78
	defb 038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h,038h,02ch,037h	;9668
	defb 038h	;9680
	defb 000h
l2620_fin:

; Los colores de cada escena
l2630:	defw l2630_fin,2630		;9682   2630   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,041h,04ch,045h,054h,020h,044h,041h,054h,041h	;9686   '●●●● PALET DATA
	defb 000h
l2630_fin:
l2640:	defw l2640_fin,2640		;9699   2640
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,030h,030h,02ch,030h,02ch,020h,034h,036h,02ch,032h,02ch,020h,034h,037h,02ch,037h	;969d   DATA 00,0, 00,0, 46,2, 47,7, 07,5, 00,5, 70,3, 70,7
	defb 02ch,020h,030h,037h,02ch,035h,02ch,020h,030h,030h,02ch,035h,02ch,020h,037h,030h,02ch,033h,02ch,020h,037h,030h,02ch,037h	;96b5
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;96ce   2650
	defb 084h,020h,035h,030h,02ch,030h,02ch,020h,030h,035h,02ch,032h,02ch,020h,032h,033h,02ch,030h,02ch,020h,032h,030h,02ch,030h	;96d2   DATA 50,0, 05,2, 23,0, 20,0, 22,2, 33,3, 55,5, 77,7
	defb 02ch,020h,032h,032h,02ch,032h,02ch,020h,033h,033h,02ch,033h,02ch,020h,035h,035h,02ch,035h,02ch,020h,037h,037h,02ch,037h	;96ea
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;9703   2660
	defb 03ah,08fh,0e6h	;9707   '
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;970b   2670
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,033h,030h,02ch,030h,02ch,020h,034h,036h,02ch,032h,02ch,020h,037h,037h,02ch,037h	;970f   DATA 00,0, 30,0, 46,2, 77,7, 70,6, 00,5, 70,4, 77,7
	defb 02ch,020h,037h,030h,02ch,036h,02ch,020h,030h,030h,02ch,035h,02ch,020h,037h,030h,02ch,034h,02ch,020h,037h,037h,02ch,037h	;9727
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;9740   2680
	defb 084h,020h,035h,030h,02ch,030h,02ch,020h,037h,031h,02ch,032h,02ch,020h,032h,033h,02ch,030h,02ch,020h,034h,030h,02ch,030h	;9744   DATA 50,0, 71,2, 23,0, 40,0, 50,3, 30,0, 72,7, 77,7
	defb 02ch,020h,035h,030h,02ch,033h,02ch,020h,033h,030h,02ch,030h,02ch,020h,037h,032h,02ch,037h,02ch,020h,037h,037h,02ch,037h	;975c
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;9775   2690
	defb 03ah,08fh,0e6h	;9779   '
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;977d   2700
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,035h,037h,02ch,037h,02ch,020h,037h,037h,02ch,037h,02ch,020h,037h,037h,02ch,037h	;9781   DATA 00,0, 57,7, 77,7, 77,7, 77,7, 00,5, 07,7, 77,7
	defb 02ch,020h,037h,037h,02ch,037h,02ch,020h,030h,030h,02ch,035h,02ch,020h,030h,037h,02ch,037h,02ch,020h,037h,037h,02ch,037h	;9799
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;97b2   2710
	defb 084h,020h,030h,037h,02ch,032h,02ch,020h,030h,037h,02ch,036h,02ch,020h,035h,037h,02ch,037h,02ch,020h,030h,037h,02ch,035h	;97b6   DATA 07,2, 07,6, 57,7, 07,5, 02,0, 37,6, 57,7, 77,7
	defb 02ch,020h,030h,032h,02ch,030h,02ch,020h,033h,037h,02ch,036h,02ch,020h,035h,037h,02ch,037h,02ch,020h,037h,037h,02ch,037h	;97ce
	defb 000h
l2710_fin:
l2720:	defw l2720_fin,2720		;97e7   2720
	defb 03ah,08fh,0e6h	;97eb   '
	defb 000h
l2720_fin:
l2730:	defw l2730_fin,2730		;97ef   2730
	defb 084h,020h,030h,030h,02ch,030h,02ch,020h,030h,035h,02ch,032h,02ch,020h,030h,037h,02ch,035h,02ch,020h,034h,037h,02ch,037h	;97f3   DATA 00,0, 05,2, 07,5, 47,7, 07,5, 00,5, 70,3, 70,7
	defb 02ch,020h,030h,037h,02ch,035h,02ch,020h,030h,030h,02ch,035h,02ch,020h,037h,030h,02ch,033h,02ch,020h,037h,030h,02ch,037h	;980b
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;9824   2740
	defb 084h,020h,035h,030h,02ch,030h,02ch,020h,030h,035h,02ch,032h,02ch,020h,030h,035h,02ch,032h,02ch,020h,032h,030h,02ch,030h	;9828   DATA 50,0, 05,2, 05,2, 20,0, 22,2, 33,3, 55,5, 77,7
	defb 02ch,020h,032h,032h,02ch,032h,02ch,020h,033h,033h,02ch,033h,02ch,020h,035h,035h,02ch,035h,02ch,020h,037h,037h,02ch,037h	;9840
	defb 000h
l2740_fin:

; Donde van los trozos del planeta
l2750:	defw l2750_fin,2750		;9859   2750
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,055h,053h,054h,020h,044h,041h,054h,041h	;985d   '●●●● DUST DATA
	defb 000h
l2750_fin:
l2760:	defw l2760_fin,2760		;986f   2760
	defb 084h,020h,035h,02ch,031h,030h,02ch,020h,038h,02ch,036h,02ch,020h,031h,034h,02ch,031h,037h,02ch,020h,031h,039h,02ch,035h	;9873   DATA 5,10, 8,6, 14,17, 19,5, 28,11, 24,18, 13,6, 6,14
	defb 02ch,020h,032h,038h,02ch,031h,031h,02ch,020h,032h,034h,02ch,031h,038h,02ch,020h,031h,033h,02ch,036h,02ch,020h,036h,02ch	;988b
	defb 031h,034h	;98a3
	defb 000h
l2760_fin:
l2770:	defw l2770_fin,2770		;98a6   2770
	defb 084h,020h,031h,037h,02ch,031h,038h,02ch,020h,032h,033h,02ch,034h,02ch,020h,032h,038h,02ch,031h,036h,02ch,020h,031h,032h	;98aa   DATA 17,18, 23,4, 28,16, 12,4, 6,19, 5,5, 16,20, 27,6
	defb 02ch,034h,02ch,020h,036h,02ch,031h,039h,02ch,020h,035h,02ch,035h,02ch,020h,031h,036h,02ch,032h,030h,02ch,020h,032h,037h	;98c2
	defb 02ch,036h	;98da
	defb 000h
l2770_fin:
l2780:	defw l2780_fin,2780		;98dd   2780
	defb 084h,020h,032h,02ch,039h,02ch,020h,031h,033h,02ch,031h,033h,02ch,020h,032h,02ch,031h,034h,02ch,020h,033h,030h,02ch,038h	;98e1   DATA 2,9, 13,13, 2,14, 30,8, 15,9, 10,11, 16,13, 23,10
	defb 02ch,020h,031h,035h,02ch,039h,02ch,020h,031h,030h,02ch,031h,031h,02ch,020h,031h,036h,02ch,031h,033h,02ch,020h,032h,033h	;98f9
	defb 02ch,031h,030h	;9911
	defb 000h
l2780_fin:

; El equipo
l2790:	defw l2790_fin,2790		;9915   2790
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,041h,046h,046h,020h,04eh,041h,04dh,045h	;9919   '●●●● STAFF NAME
	defb 000h
l2790_fin:
l2800:	defw l2800_fin,2800		;992c   2800
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,053h,054h,041h,046h,046h,020h,020h,020h,020h,020h,020h,020h,020h	;9930   DATA "        STAFF        ",7
	defb 022h,02ch,037h	;9948
	defb 000h
l2800_fin:
l2810:	defw l2810_fin,2810		;994c   2810
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9950   DATA "                     ",0
	defb 022h,02ch,030h	;9968
	defb 000h
l2810_fin:
l2820:	defw l2820_fin,2820		;996c   2820
	defb 084h,020h,022h,050h,052h,04fh,044h,055h,043h,045h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9970   DATA "PRODUCE              ",7
	defb 022h,02ch,037h	;9988
	defb 000h
l2820_fin:
l2830:	defw l2830_fin,2830		;998c   2830
	defb 084h,020h,022h,020h,020h,020h,020h,020h,04dh,04fh,04fh,020h,04eh,049h,049h,054h,041h,04eh,049h,020h,020h,020h,020h,020h	;9990   DATA "     MOO NIITANI     ",15
	defb 022h,02ch,031h,035h	;99a8
	defb 000h
l2830_fin:
l2840:	defw l2840_fin,2840		;99ad   2840
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;99b1   DATA "                     ",0
	defb 022h,02ch,030h	;99c9
	defb 000h
l2840_fin:
l2850:	defw l2850_fin,2850		;99cd   2850
	defb 084h,020h,022h,047h,041h,04dh,045h,020h,044h,045h,053h,049h,047h,04eh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;99d1   DATA "GAME DESIGN          ",7
	defb 022h,02ch,037h	;99e9
	defb 000h
l2850_fin:
l2860:	defw l2860_fin,2860		;99ed   2860
	defb 084h,020h,022h,020h,020h,020h,020h,020h,04dh,049h,04bh,045h,04fh,020h,053h,055h,045h,04eh,041h,047h,041h,020h,020h,020h	;99f1   DATA "     MIKEO SUENAGA   ",6
	defb 022h,02ch,036h	;9a09
	defb 000h
l2860_fin:
l2870:	defw l2870_fin,2870		;9a0d   2870
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9a11   DATA "                     ",0
	defb 022h,02ch,030h	;9a29
	defb 000h
l2870_fin:
l2880:	defw l2880_fin,2880		;9a2d   2880
	defb 084h,020h,022h,050h,052h,04fh,047h,052h,041h,04dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9a31   DATA "PROGRAM              ",7
	defb 022h,02ch,037h	;9a49
	defb 000h
l2880_fin:
l2890:	defw l2890_fin,2890		;9a4d   2890
	defb 084h,020h,022h,020h,020h,020h,020h,020h,04bh,045h,04dh,053h,058h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9a51   DATA "     KEMSX           ",15
	defb 022h,02ch,031h,035h	;9a69
	defb 000h
l2890_fin:
l2900:	defw l2900_fin,2900		;9a6e   2900
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9a72   DATA "                     ",0
	defb 022h,02ch,030h	;9a8a
	defb 000h
l2900_fin:
l2910:	defw l2910_fin,2910		;9a8e   2910
	defb 084h,020h,022h,047h,052h,041h,050h,048h,049h,043h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9a92   DATA "GRAPHIC              ",7
	defb 022h,02ch,037h	;9aaa
	defb 000h
l2910_fin:
l2920:	defw l2920_fin,2920		;9aae   2920
	defb 084h,020h,022h,020h,020h,020h,020h,020h,041h,04eh,045h,047h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9ab2   DATA "     ANEGO           ",3
	defb 022h,02ch,033h	;9aca
	defb 000h
l2920_fin:
l2930:	defw l2930_fin,2930		;9ace   2930
	defb 084h,020h,022h,020h,020h,020h,020h,020h,047h,041h,054h,053h,020h,04eh,041h,04bh,041h,053h,049h,04dh,041h,020h,020h,020h	;9ad2   DATA "     GATS NAKASIMA   ",8
	defb 022h,02ch,038h	;9aea
	defb 000h
l2930_fin:
l2940:	defw l2940_fin,2940		;9aee   2940
	defb 084h,020h,022h,020h,020h,020h,020h,020h,05ah,041h,053h,048h,020h,055h,052h,059h,041h,020h,020h,020h,020h,020h,020h,020h	;9af2   DATA "     ZASH URYA       ",15
	defb 022h,02ch,031h,035h	;9b0a
	defb 000h
l2940_fin:
l2950:	defw l2950_fin,2950		;9b0f   2950
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9b13   DATA "                     ",0
	defb 022h,02ch,030h	;9b2b
	defb 000h
l2950_fin:
l2960:	defw l2960_fin,2960		;9b2f   2960
	defb 084h,020h,022h,053h,04fh,055h,04eh,044h,020h,044h,049h,052h,045h,043h,054h,04fh,052h,020h,020h,020h,020h,020h,020h,020h	;9b33   DATA "SOUND DIRECTOR       ",7
	defb 022h,02ch,037h	;9b4b
	defb 000h
l2960_fin:
l2970:	defw l2970_fin,2970		;9b4f   2970
	defb 084h,020h,022h,020h,020h,020h,020h,020h,04dh,059h,041h,04dh,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9b53   DATA "     MYAMO           ",14
	defb 022h,02ch,031h,034h	;9b6b
	defb 000h
l2970_fin:
l2980:	defw l2980_fin,2980		;9b70   2980
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9b74   DATA "                     ",0
	defb 022h,02ch,030h	;9b8c
	defb 000h
l2980_fin:
l2990:	defw l2990_fin,2990		;9b90   2990
	defb 084h,020h,022h,053h,04fh,055h,04eh,044h,020h,043h,04fh,04dh,050h,04fh,053h,045h,052h,020h,020h,020h,020h,020h,020h,020h	;9b94   DATA "SOUND COMPOSER       ",7
	defb 022h,02ch,037h	;9bac
	defb 000h
l2990_fin:
l3000:	defw l3000_fin,3000		;9bb0   3000
	defb 084h,020h,022h,020h,020h,020h,020h,020h,053h,041h,04bh,04fh,044h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9bb4   DATA "     SAKODA          ",5
	defb 022h,02ch,035h	;9bcc
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;9bd0   3010
	defb 084h,020h,022h,020h,020h,020h,020h,020h,04dh,041h,054h,053h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9bd4   DATA "     MATS            ",4
	defb 022h,02ch,034h	;9bec
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;9bf0   3020
	defb 084h,020h,022h,020h,020h,020h,020h,020h,054h,041h,04bh,045h,055h,043h,048h,049h,020h,020h,020h,020h,020h,020h,020h,020h	;9bf4   DATA "     TAKEUCHI        ",15
	defb 022h,02ch,031h,035h	;9c0c
	defb 000h
l3020_fin:
l3030:	defw l3030_fin,3030		;9c11   3030
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9c15   DATA "                     ",0
	defb 022h,02ch,030h	;9c2d
	defb 000h
l3030_fin:
l3040:	defw l3040_fin,3040		;9c31   3040
	defb 084h,020h,022h,054h,048h,041h,04eh,04bh,053h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9c35   DATA "THANKS               ",7
	defb 022h,02ch,037h	;9c4d
	defb 000h
l3040_fin:
l3050:	defw l3050_fin,3050		;9c51   3050
	defb 084h,020h,022h,020h,020h,020h,020h,020h,054h,041h,04eh,049h,044h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9c55   DATA "     TANIDA          ",15
	defb 022h,02ch,031h,035h	;9c6d
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;9c72   3060
	defb 084h,020h,022h,020h,020h,020h,020h,020h,054h,04fh,059h,041h,04dh,041h,020h,04fh,056h,045h,052h,044h,052h,049h,056h,045h	;9c76   DATA "     TOYAMA OVERDRIVE",2
	defb 022h,02ch,032h	;9c8e
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;9c92   3070
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9c96   DATA "                     ",0
	defb 022h,02ch,030h	;9cae
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;9cb2   3080
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;9cb6   DATA "                     ",0
	defb 022h,02ch,030h	;9cce
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;9cd2   3090
	defb 084h,020h,022h,020h,020h,020h,020h,020h,020h,020h,043h,04fh,04dh,050h,049h,04ch,045h,020h,020h,020h,020h,020h,020h,020h	;9cd6   DATA "       COMPILE       ",8
	defb 022h,02ch,038h	;9cee
	defb 000h
l3090_fin:

; No hay mas lineas
	defw 00000h		;9cf2
