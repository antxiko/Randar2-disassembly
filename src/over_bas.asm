; RANDAR II - MSX2 (COMPILE, 1989) - OVER.BAS: al morir, 106 lineas
; Es el fichero OVER.BAS. El mismo programa, solo en texto: src/over.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   M4    el planeta en el que se esta
;   N     cuentas de los colores
;   NA$   el nombre del jugador
;   Q     por que letra de la frase va, o en que columna
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   W     el renglon de la frase, en los pueblos
;   Y     donde se pinta: fila; o la opcion elegida

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Lo que pasa al morir. Aqui firma KEMSX
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,04bh,045h,04dh,053h,058h	;8005   '●●●●  1989   KEMSX
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;801b   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,05bh,020h,04fh,056h,045h,052h,02eh,042h	;801f   '●●●●         [ OVER.BAS ]
	defb 041h,053h,020h,05dh	;8037
	defb 000h
l20_fin:

; Apaga la pantalla
l30:	defw l30_fin,30		;803c   30
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f6h,020h,00fh,0bfh	;8040   VDP(1)=VDP(1) AND 191
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;804f   40
	defb 0bdh,0efh,028h,011h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;8053   COLOR=(0,0,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,011h,02ch,011h,02ch,011h,029h	;805f   COLOR=(15,0,0,0)
	defb 000h
l40_fin:
l50:	defw l50_fin,50		;806c   50
	defb 0cdh,0b7h,0efh,013h,03ah	;8070   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h	;8075   DIM H(35)
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;807d   60
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8081   OPEN "GRP:" AS#1
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;808f   70
	defb 089h,020h,00eh,0dah,002h	;8093   GOTO 730
	defb 000h
l70_fin:

; Prepara la pantalla del juego
l170:	defw l170_fin,170		;8099   170
	defb 08ch,020h,00eh,026h,002h	;809d   RESTORE 550
	defb 000h
l170_fin:

; Los nombres y los numeros, como en el titulo
l180:	defw l180_fin,180		;80a3   180
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,014h,029h,03ah	;80a7   FOR I=1 TO H(3):
	defb 087h,020h,041h,024h,03ah	;80b4   READ A$:
	defb 083h	;80b9   NEXT
	defb 000h
l180_fin:
l190:	defw l190_fin,190		;80bb   190
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,018h,029h,03ah	;80bf   PSET(200,24):
	defb 091h,023h,012h,02ch,041h,024h	;80c8   PRINT#1,A$
	defb 000h
l190_fin:
l200:	defw l200_fin,200		;80cf   200
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;80d3   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,020h,022h,03bh,048h,028h,013h,029h	;80dc   PRINT#1,USING"##% ";H(2)
	defb 000h
l200_fin:
l210:	defw l210_fin,210		;80ed   210
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;80f1   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;80fa   PRINT#1,USING"#####";H(11)
	defb 000h
l210_fin:
l220:	defw l220_fin,220		;810d   220
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,030h,029h,03ah	;8111   PSET(200,48):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00dh,029h	;811a   PRINT#1,USING"#####";H(13)
	defb 000h
l220_fin:
l221:	defw l221_fin,221		;812d   221
	defb 051h,0efh,012h	;8131   Q=1
	defb 000h
l221_fin:
l222:	defw l222_fin,222		;8135   222
	defb 08bh,020h,0ffh,083h,028h,04eh,041h,024h,02ch,051h,02ch,012h,029h,0efh,022h,022h,020h,0dah	;8139   IF MID$(NA$,Q,1)="" THEN
	defb 020h,00eh,0dfh,000h,020h	;814b    223 
	defb 03ah,0a1h,020h,051h,0efh,051h,0f1h,012h,03ah	;8150   ELSE Q=Q+1:
	defb 089h,020h,00eh,0deh,000h	;8159   GOTO 222
	defb 000h
l222_fin:
l223:	defw l223_fin,223		;815f   223
	defb 051h,0efh,051h,0f2h,012h,03ah	;8163   Q=Q-1:
	defb 057h,0efh,028h,00fh,030h,0f2h,019h,0f3h,051h,029h,0f4h,013h	;8169   W=(48-8*Q)/2
	defb 000h
l223_fin:
l230:	defw l230_fin,230		;8176   230
	defb 0c2h,028h,00fh,0b0h,0f1h,057h,02ch,019h,029h,03ah	;817a   PSET(176+W,8):
	defb 091h,023h,012h,02ch,04eh,041h,024h	;8184   PRINT#1,NA$
	defb 000h
l230_fin:
l240:	defw l240_fin,240		;818c   240
	defb 08ch,020h,00eh,030h,002h	;8190   RESTORE 560
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8196   250
	defb 059h,0efh,011h,03ah	;819a   Y=0:
	defb 041h,0efh,048h,028h,00fh,012h,029h,03ah	;819e   A=H(18):
	defb 08dh,020h,00eh,05eh,001h	;81a6   GOSUB 350
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;81ac   260
	defb 08ch,020h,00eh,04eh,002h,03ah	;81b0   RESTORE 590:
	defb 041h,0efh,048h,028h,00fh,013h,029h,03ah	;81b6   A=H(19):
	defb 08dh,020h,00eh,05eh,001h	;81be   GOSUB 350
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;81c4   270
	defb 08ch,020h,00eh,06ch,002h,03ah	;81c8   RESTORE 620:
	defb 041h,0efh,048h,028h,00fh,010h,029h,03ah	;81ce   A=H(16):
	defb 08dh,020h,00eh,05eh,001h	;81d6   GOSUB 350
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;81dc   280
	defb 08ch,020h,00eh,080h,002h,03ah	;81e0   RESTORE 640:
	defb 041h,0efh,048h,028h,00fh,011h,029h,03ah	;81e6   A=H(17):
	defb 08dh,020h,00eh,05eh,001h	;81ee   GOSUB 350
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;81f4   290
	defb 08ch,020h,00eh,094h,002h,03ah	;81f8   RESTORE 660:
	defb 041h,0efh,048h,028h,00fh,00fh,029h,03ah	;81fe   A=H(15):
	defb 08dh,020h,00eh,05eh,001h	;8206   GOSUB 350
	defb 000h
l290_fin:
l300:	defw l300_fin,300		;820c   300
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;8210   IF H(9) THEN
	defb 020h,041h,024h,0efh,022h,0c5h,0b5h,0d9h,0beh,0deh,022h,03ah	;8218    A$="ナオルセ゛":
	defb 089h,020h,00eh,040h,001h	;8224   GOTO 320
	defb 000h
l300_fin:
;     Naoruze ("Te arreglo!")
l310:	defw l310_fin,310		;822a   310
	defb 041h,024h,0efh,022h,0e5h,09ch,022h	;822e   A$="なし"
	defb 000h
l310_fin:
;     Nada
l320:	defw l320_fin,320		;8236   320
	defb 08dh,020h,00eh,068h,001h	;823a   GOSUB 360
	defb 000h
l320_fin:
l330:	defw l330_fin,330		;8240   330
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;8244   IF H(9) THEN
	defb 020h,0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;824c    PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;8256   PRINT#1,USING"##";H(9)
	defb 000h
l330_fin:
l340:	defw l340_fin,340		;8265   340
	defb 089h,020h,00eh,07ch,001h	;8269   GOTO 380
	defb 000h
l340_fin:
l350:	defw l350_fin,350		;826f   350
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,041h,03ah	;8273   FOR I=0 TO A:
	defb 087h,020h,041h,024h,03ah	;827d   READ A$:
	defb 083h	;8282   NEXT
	defb 000h
l350_fin:
l360:	defw l360_fin,360		;8284   360
	defb 0c2h,028h,00fh,0a0h,02ch,059h,0f3h,019h,0f1h,00fh,038h,029h,03ah	;8288   PSET(160,Y*8+56):
	defb 091h,023h,012h,02ch,041h,024h	;8295   PRINT#1,A$
	defb 000h
l360_fin:

; La partida, al disco de la memoria, y a su pueblo
l370:	defw l370_fin,370		;829c   370
	defb 059h,0efh,059h,0f1h,012h,03ah	;82a0   Y=Y+1:
	defb 08eh	;82a6   RETURN
	defb 000h
l370_fin:
l380:	defw l380_fin,380		;82a8   380
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,047h,041h,04dh,045h,020h,053h,054h,041h,052h,054h	;82ac   '●●●● GAME START
	defb 000h
l380_fin:
l381:	defw l381_fin,381		;82bf   381
	defb 095h,020h,04dh,034h,020h,089h,020h,00eh,07eh,001h,02ch,00eh,07fh,001h,02ch,00eh,080h,001h,02ch,00eh,081h,001h,02ch,00eh	;82c3   ON M4 GOTO 382,383,384,385,386,387
	defb 082h,001h,02ch,00eh,083h,001h	;82db
	defb 000h
l381_fin:
l382:	defw l382_fin,382		;82e2   382
	defb 04eh,0efh,012h,03ah	;82e6   N=1:
	defb 089h,020h,00eh,086h,001h	;82ea   GOTO 390
	defb 000h
l382_fin:
l383:	defw l383_fin,383		;82f0   383
	defb 04eh,0efh,013h,03ah	;82f4   N=2:
	defb 089h,020h,00eh,086h,001h	;82f8   GOTO 390
	defb 000h
l383_fin:
l384:	defw l384_fin,384		;82fe   384
	defb 04eh,0efh,014h,03ah	;8302   N=3:
	defb 089h,020h,00eh,086h,001h	;8306   GOTO 390
	defb 000h
l384_fin:
l385:	defw l385_fin,385		;830c   385
	defb 04eh,0efh,014h,03ah	;8310   N=3:
	defb 089h,020h,00eh,086h,001h	;8314   GOTO 390
	defb 000h
l385_fin:
l386:	defw l386_fin,386		;831a   386
	defb 04eh,0efh,013h,03ah	;831e   N=2:
	defb 089h,020h,00eh,086h,001h	;8322   GOTO 390
	defb 000h
l386_fin:
l387:	defw l387_fin,387		;8328   387
	defb 04eh,0efh,014h,03ah	;832c   N=3:
	defb 089h,020h,00eh,086h,001h	;8330   GOTO 390
	defb 000h
l387_fin:
l390:	defw l390_fin,390		;8336   390
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;833a   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;8352
	defb 000h
l390_fin:
l400:	defw l400_fin,400		;8354   400
	defb 091h,023h,013h,02ch,04eh,041h,024h	;8358   PRINT#2,NA$
	defb 000h
l400_fin:
l410:	defw l410_fin,410		;8360   410
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;8364   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;837c
	defb 000h
l410_fin:
l420:	defw l420_fin,420		;8395   420
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;8399   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;83b1
	defb 00fh,011h,029h	;83c9
	defb 000h
l420_fin:
l430:	defw l430_fin,430		;83cd   430
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;83d1   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;83e9
	defb 00fh,019h,029h	;8401
	defb 000h
l430_fin:
l440:	defw l440_fin,440		;8405   440
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;8409   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;8421
	defb 00fh,021h,029h	;8439
	defb 000h
l440_fin:
l450:	defw l450_fin,450		;843d   450
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04eh	;8441   PRINT#2,T1;T2;N
	defb 000h
l450_fin:
l460:	defw l460_fin,460		;844d   460
	defb 0b4h,023h,013h	;8451   CLOSE#2
	defb 000h
l460_fin:
l470:	defw l470_fin,470		;8455   470
	defb 0c6h,020h,01ch,000h,001h,0f3h,00fh,080h,02ch,04dh,034h	;8459   VPOKE 256*128,M4
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;8465   480
	defb 08ah,020h,022h,04ch,04fh,041h,044h,031h,02eh,042h,041h,053h,022h	;8469   RUN "LOAD1.BAS"
	defb 000h
l480_fin:

; Los nombres de todo
l500:	defw l500_fin,500		;8477   500   (no se llega nunca)
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,041h,054h,041h,020h,050h,04fh,04fh,04ch	;847b   '●●●● DATA POOL
	defb 000h
l500_fin:
l550:	defw l550_fin,550		;848d   550
	defb 084h,020h,0c9h,0b0h,0cfh,0d9h,02ch,0d0h,0c4h,0deh,0d9h,02ch,0b1h,0afh,0cah,0dfh,0b0h,02ch,0b4h,0b8h,0beh,0dah,0ddh,0c4h	;8491   DATA ノーマル,ミト゛ル,アッハ゜ー,エクセレント
	defb 000h
l550_fin:
;     Normal
;     Middle
;     Upper
;     Excellent
l560:	defw l560_fin,560		;84aa   560
	defb 084h,020h,0e5h,09ch,02ch,0cah,0ddh,0c4h,0deh,0b6h,0deh,0ddh,02ch,0cbh,0afh,0c4h,0b6h,0deh,0ddh,02ch,0dah,0b2h,0b6h,0deh	;84ae   DATA なし,ハント゛カ゛ン,ヒットカ゛ン,レイカ゛ン,レーサ゛ーライフル,メカ゛レーサ゛ーカ゛ン,ミサイルキャノン
	defb 0ddh,02ch,0dah,0b0h,0bbh,0deh,0b0h,0d7h,0b2h,0cch,0d9h,02ch,0d2h,0b6h,0deh,0dah,0b0h,0bbh,0deh,0b0h,0b6h,0deh,0ddh,02ch	;84c6
	defb 0d0h,0bbh,0b2h,0d9h,0b7h,0ach,0c9h,0ddh	;84de
	defb 000h
l560_fin:
;     Nada
;     Hand Gun
;     Hit Gun
;     Ray Gun
;     Laser Rifle
;     Mega Laser Gun
;     Missile Cannon
l570:	defw l570_fin,570		;84e7   570
	defb 084h,020h,0dah,0b0h,0bbh,0deh,0b0h,0b7h,0ach,0c9h,0ddh,02ch,0c0h,0deh,0cch,0deh,0d9h,0d7h,0b2h,0cch,0d9h,02ch,0bdh,0cfh	;84eb   DATA レーサ゛ーキャノン,タ゛フ゛ルライフル,スマートホ゛ンハ゛ー,エレクトロライフル,フラッシュフィンカ゛ー
	defb 0b0h,0c4h,0ceh,0deh,0ddh,0cah,0deh,0b0h,02ch,0b4h,0dah,0b8h,0c4h,0dbh,0d7h,0b2h,0cch,0d9h,02ch,0cch,0d7h,0afh,0bch,0adh	;8503
	defb 0cch,0a8h,0ddh,0b6h,0deh,0b0h	;851b
	defb 000h
l570_fin:
;     Laser Cannon
;     Double Rifle
;     Smart Bomber
;     Electro Rifle
;     Flash Finger
l580:	defw l580_fin,580		;8522   580
	defb 084h,020h,0cah,0dfh,0b0h,0c3h,0a8h,0b8h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0cbh,0deh,0afh,0b8h,0deh,0cah,0ddh,0c4h,0deh,02ch	;8526   DATA ハ゜ーティクルキャノン,ヒ゛ック゛ハント゛,ファイナルキャノン,スキャッターレーサ゛ー,ファイナルスキャッター
	defb 0cch,0a7h,0b2h,0c5h,0d9h,0b7h,0ach,0c9h,0ddh,02ch,0bdh,0b7h,0ach,0afh,0c0h,0b0h,0dah,0b0h,0bbh,0deh,0b0h,02ch,0cch,0a7h	;853e
	defb 0b2h,0c5h,0d9h,0bdh,0b7h,0ach,0afh,0c0h,0b0h	;8556
	defb 000h
l580_fin:
;     Particle Cannon
;     Big Hand
;     Final Cannon
;     Scatter Laser
;     Final Scatter
l590:	defw l590_fin,590		;8560   590
	defb 084h,020h,0e5h,09ch,02ch,0bch,0ach,0b0h,0cch,0dfh,0bfh,0b0h,0c4h,0deh,02ch,0b8h,0b2h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,02ch	;8564   DATA なし,シャーフ゜ソート゛,クイックカッター,レーサ゛ーソート゛,レーサ゛ートマホーク,フリース゛カッター
	defb 0dah,0b0h,0bbh,0deh,0b0h,0bfh,0b0h,0c4h,0deh,02ch,0dah,0b0h,0bbh,0deh,0b0h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch,0cch,0d8h,0b0h	;857c
	defb 0bdh,0deh,0b6h,0afh,0c0h,0b0h	;8594
	defb 000h
l590_fin:
;     Nada
;     Sharp Sword
;     Quick Cutter
;     Laser Sword
;     Laser Tomahawk
;     Freeze Cutter
l600:	defw l600_fin,600		;859b   600
	defb 084h,020h,0cbh,0b0h,0c4h,0b6h,0afh,0c0h,0b0h,02ch,0cch,0deh,0dah,0b0h,0b8h,0bfh,0b0h,0c4h,0deh,02ch,0d2h,0c0h,0d9h,0beh	;859f   DATA ヒートカッター,フ゛レークソート゛,メタルセイハ゛ー,ハ゛イオレントソート゛,ヘヒ゛ートマホーク
	defb 0b2h,0cah,0deh,0b0h,02ch,0cah,0deh,0b2h,0b5h,0dah,0ddh,0c4h,0bfh,0b0h,0c4h,0deh,02ch,0cdh,0cbh,0deh,0b0h,0c4h,0cfh,0ceh	;85b7
	defb 0b0h,0b8h	;85cf
	defb 000h
l600_fin:
;     Heat Cutter
;     Break Sword
;     Metal Saber
;     Violent Sword
;     Heavy Tomahawk
l610:	defw l610_fin,610		;85d2   610
	defb 084h,020h,0b4h,0dah,0b8h,0c4h,0d8h,0afh,0b8h,0b6h,0afh,0c0h,0b0h,02ch,0d0h,0bdh,0c3h,0d8h,0b0h,0bch,0afh,0b8h,0d9h,02ch	;85d6   DATA エレクトリックカッター,ミステリーシックル,アトミックソート゛,ウェーフ゛カッター,ハ゜ワフルトマホーク,マシ゛カルセイハ゛ー
	defb 0b1h,0c4h,0d0h,0afh,0b8h,0bfh,0b0h,0c4h,0deh,02ch,0b3h,0aah,0b0h,0cch,0deh,0b6h,0afh,0c0h,0b0h,02ch,0cah,0dfh,0dch,0cch	;85ee
	defb 0d9h,0c4h,0cfh,0ceh,0b0h,0b8h,02ch,0cfh,0bch,0deh,0b6h,0d9h,0beh,0b2h,0cah,0deh,0b0h	;8606
	defb 000h
l610_fin:
;     Electric Cutter
;     Mystery Sickle
;     Atomic Sword
;     Wave Cutter
;     Powerful Tomahawk
;     Magical Saber
l620:	defw l620_fin,620		;8618   620
	defb 084h,020h,0e5h,09ch,02ch,0bch,0deh,0aah,0c8h,0d7h,0d9h,0b1h,0b0h,0cfh,0b0h,02ch,0bch,0afh,0b8h,0b1h,0b0h,0cfh,0b0h,02ch	;861c   DATA なし,シ゛ェネラルアーマー,シックアーマー,ファインアーマー,ク゛レートアーマー
	defb 0cch,0a7h,0b2h,0ddh,0b1h,0b0h,0cfh,0b0h,02ch,0b8h,0deh,0dah,0b0h,0c4h,0b1h,0b0h,0cfh,0b0h	;8634
	defb 000h
l620_fin:
;     Nada
;     General Armor
;     Thick Armor
;     Fine Armor
;     Great Armor
l630:	defw l630_fin,630		;8647   630
	defb 084h,020h,0cah,0b2h,0cah,0dfh,0b0h,0b1h,0b0h,0cfh,0b0h,02ch,0cch,0d9h,0b1h,0b0h,0cfh,0b0h,02ch,0bdh,0c4h,0dbh,0ddh,0b8h	;864b   DATA ハイハ゜ーアーマー,フルアーマー,ストロンク゛アーマー,アメーシ゛ンク゛アーマ
	defb 0deh,0b1h,0b0h,0cfh,0b0h,02ch,0b1h,0d2h,0b0h,0bch,0deh,0ddh,0b8h,0deh,0b1h,0b0h,0cfh	;8663
	defb 000h
l630_fin:
;     Hyper Armor
;     Full Armor
;     Strong Armor
;     Amazing Armor
l640:	defw l640_fin,640		;8675   640
	defb 084h,020h,0e5h,09ch,02ch,0bdh,0d3h,0b0h,0d9h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0d7h,0b2h,0c4h,0bch,0b0h,0d9h,0c4h,0deh,02ch	;8679   DATA なし,スモールシールト゛,ライトシールト゛,スクウェアシールト゛,ラーシ゛シールト゛
	defb 0bdh,0b8h,0b3h,0aah,0b1h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0d7h,0b0h,0bch,0deh,0bch,0b0h,0d9h,0c4h,0deh	;8691
	defb 000h
l640_fin:
;     Nada
;     Small Shield
;     Light Shield
;     Square Shield
;     Large Shield
l650:	defw l650_fin,650		;86a6   650
	defb 084h,020h,0d3h,0cbh,0deh,0d9h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0cch,0dfh,0dbh,0c3h,0b8h,0c4h,0bch,0b0h,0d9h,0c4h,0deh,02ch	;86aa   DATA モヒ゛ルシールト゛,フ゜ロテクトシールト゛,スーハ゜ーシールト゛,スヘ゜シャルシールト゛
	defb 0bdh,0b0h,0cah,0dfh,0b0h,0bch,0b0h,0d9h,0c4h,0deh,02ch,0bdh,0cdh,0dfh,0bch,0ach,0d9h,0bch,0b0h,0d9h,0c4h,0deh	;86c2
	defb 000h
l650_fin:
;     Mobile Shield
;     Protect Shield
;     Super Shield
;     Special Shield
l660:	defw l660_fin,660		;86d9   660
	defb 084h,020h,0e5h,09ch,02ch,0ceh,0deh,0dbh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0dbh,0ddh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch	;86dd   DATA なし,ホ゛ロエンシ゛ン,ロンク゛エンシ゛ン,ヒ゛ック゛エンシ゛ン,クイックエンシ゛ン,ク゛レートエンシ゛ン
	defb 0cbh,0deh,0afh,0b8h,0deh,0b4h,0ddh,0bch,0deh,0ddh,02ch,0b8h,0b2h,0afh,0b8h,0b4h,0ddh,0bch,0deh,0ddh,02ch,0b8h,0deh,0dah	;86f5
	defb 0b0h,0c4h,0b4h,0ddh,0bch,0deh,0ddh	;870d
	defb 000h
l660_fin:
;     Nada
;     Motor cochambroso
;     Long Engine
;     Big Engine
;     Quick Engine
;     Great Engine
l670:	defw l670_fin,670		;8715   670
	defb 084h,020h,0e5h,09ch,02ch,0c5h,0b5h,0d9h,0beh,0deh	;8719   DATA なし,ナオルセ゛
	defb 000h
l670_fin:
;     Nada
;     Naoruze ("Te arreglo!")
l680:	defw l680_fin,680		;8724   680
	defb 03ah,08fh,0e6h	;8728   '
	defb 000h
l680_fin:
l690:	defw l690_fin,690		;872c   690
	defb 084h,020h,031h,02ch,030h,02ch,031h,02ch,031h,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,030h	;8730   DATA 1,0,1,180,0,0,0,0,0,20,100,10,0,10,1,0,0,1,0
	defb 02ch,031h,030h,030h,02ch,031h,030h,02ch,030h,02ch,031h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,031h,02ch,030h	;8748
	defb 000h
l690_fin:
l700:	defw l700_fin,700		;875f   700
	defb 084h,020h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;8763   DATA 0,0,0,0,0,0,0,0
	defb 000h
l700_fin:
l710:	defw l710_fin,710		;8775   710
	defb 084h,020h,030h,02ch,030h,02ch,032h,02ch,020h,032h,02ch,031h,02ch,030h,02ch,020h,034h,02ch,031h,02ch,030h,02ch,020h,037h	;8779   DATA 0,0,2, 2,1,0, 4,1,0, 7,4,0, 7,7,7, 5,0,0, 7,6,0
	defb 02ch,034h,02ch,030h,02ch,020h,037h,02ch,037h,02ch,037h,02ch,020h,035h,02ch,030h,02ch,030h,02ch,020h,037h,02ch,036h,02ch	;8791
	defb 030h	;87a9
	defb 000h
l710_fin:
l720:	defw l720_fin,720		;87ab   720
	defb 084h,020h,037h,02ch,035h,02ch,036h,02ch,020h,036h,02ch,033h,02ch,034h,02ch,020h,032h,02ch,036h,02ch,037h,02ch,020h,030h	;87af   DATA 7,5,6, 6,3,4, 2,6,7, 0,3,7, 0,0,5, 2,2,2, 4,4,4, 0,0,0
	defb 02ch,033h,02ch,037h,02ch,020h,030h,02ch,030h,02ch,035h,02ch,020h,032h,02ch,032h,02ch,032h,02ch,020h,034h,02ch,034h,02ch	;87c7
	defb 034h,02ch,020h,030h,02ch,030h,02ch,030h	;87df
	defb 000h
l720_fin:

; "Has muerto"
l730:	defw l730_fin,730		;87e8   730
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,044h,049h,053h,04bh,020h,04ch,04fh,041h,044h	;87ec   '●●●● DISK LOAD
	defb 000h
l730_fin:
l735:	defw l735_fin,735		;87fe   735
	defb 05fh,053h,04fh,055h,054h,028h,013h,02ch,011h,029h	;8802   _SOUT(2,0)
	defb 000h
l735_fin:
l740:	defw l740_fin,740		;880d   740
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8811   LINE(16,161)-(239,192),0,BF
	defb 000h
l740_fin:
l750:	defw l750_fin,750		;8827   750
	defb 0afh,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,07fh,02ch,00fh,087h,029h,02ch,011h,02ch,042h,046h	;882b   LINE(16,24)-(127,135),0,BF
	defb 000h
l750_fin:
l760:	defw l760_fin,760		;8841   760
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,020h,0f7h,020h,00fh,040h	;8845   VDP(1)=VDP(1) OR 64
	defb 000h
l760_fin:
l770:	defw l770_fin,770		;8854   770
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8858   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,09ch,0e6h,0efh,09ch,0e0h,0a1h,022h	;8861   PRINT#1,"あなたは しにました。"
	defb 000h
l770_fin:
;     Has muerto.
l780:	defw l780_fin,780		;8873   780
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,014h,029h,020h	;8877   IF STRIG(0) OR STRIG(1) OR STRIG(3) THEN
	defb 0dah	;888f
	defb 020h,00eh,020h,003h	;8890    800
	defb 000h
l780_fin:
l790:	defw l790_fin,790		;8895   790
	defb 089h,020h,00eh,00ch,003h	;8899   GOTO 780
	defb 000h
l790_fin:

; Espera un boton y lee la partida del disco: se vuelve a donde se guardo
l800:	defw l800_fin,800		;889f   800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,047h,041h,04dh,045h,020h,053h,054h,041h,052h,054h	;88a3   '●●●● GAME START
	defb 000h
l800_fin:
l805:	defw l805_fin,805		;88b6   805
	defb 08dh,020h,00eh,0b0h,004h	;88ba   GOSUB 1200
	defb 000h
l805_fin:
l810:	defw l810_fin,810		;88c0   810
	defb 0b0h,020h,022h,052h,041h,04eh,031h,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;88c4   OPEN "RAN1.DAT" FOR INPUT AS#2
	defb 000h
l810_fin:
l820:	defw l820_fin,820		;88da   820
	defb 085h,023h,013h,02ch,04eh,041h,024h	;88de   INPUT#2,NA$
	defb 000h
l820_fin:
l830:	defw l830_fin,830		;88e6   830
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;88ea   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;8902
	defb 000h
l830_fin:
l840:	defw l840_fin,840		;891b   840
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;891f   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;8937
	defb 00fh,011h,029h	;894f
	defb 000h
l840_fin:
l850:	defw l850_fin,850		;8953   850
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;8957   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;896f
	defb 00fh,019h,029h	;8987
	defb 000h
l850_fin:
l860:	defw l860_fin,860		;898b   860
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;898f   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;89a7
	defb 00fh,021h,029h	;89bf
	defb 000h
l860_fin:
l870:	defw l870_fin,870		;89c3   870
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;89c7   INPUT#2,T1,T2,M4
	defb 000h
l870_fin:
l880:	defw l880_fin,880		;89d4   880
	defb 0b4h,023h,013h	;89d8   CLOSE#2
	defb 000h
l880_fin:
l890:	defw l890_fin,890		;89dc   890
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;89e0   LINE(16,161)-(239,192),0,BF
	defb 000h
l890_fin:

; Limpia lo que habia y dibuja los objetos
l895:	defw l895_fin,895		;89f6   895
	defb 0afh,028h,00fh,0c8h,02ch,00fh,018h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,037h,029h,02ch,011h,02ch,042h,046h	;89fa   LINE(200,24)-(247,55),0,BF
	defb 000h
l895_fin:
l896:	defw l896_fin,896		;8a10   896
	defb 0afh,028h,00fh,0a0h,02ch,00fh,038h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h	;8a14   LINE(160,56)-(247,103),0,BF
	defb 000h
l896_fin:
l900:	defw l900_fin,900		;8a2a   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,050h,055h,054h,020h,049h,054h,045h,04dh	;8a2e   '●●●● PUT ITEM
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8a3f   910
	defb 0afh,028h,00fh,0a8h,02ch,00fh,070h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,08fh,029h,02ch,011h,02ch,042h,046h	;8a43   LINE(168,112)-(231,143),0,BF
	defb 000h
l910_fin:
l920:	defw l920_fin,920		;8a59   920
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,012h	;8a5d   COPY "ITEM.BG" TO (0,0),1
	defb 000h
l920_fin:
l930:	defw l930_fin,930		;8a73   930
	defb 082h,020h,049h,0efh,00fh,014h,020h,0d9h,020h,00fh,017h,03ah	;8a77   FOR I=20 TO 23:
	defb 041h,0efh,049h,0f2h,00fh,014h	;8a83   A=I-20
	defb 000h
l930_fin:
l940:	defw l940_fin,940		;8a8a   940
	defb 08bh,020h,048h,028h,049h,029h,0f0h,0eeh,012h,020h,0dah	;8a8e   IF H(I)<>1 THEN
	defb 020h,083h,03ah	;8a99    NEXT:
	defb 089h,020h,00eh,0d4h,003h	;8a9c   GOTO 980
	defb 000h
l940_fin:
l960:	defw l960_fin,960		;8aa2   960
	defb 0d6h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,012h	;8aa6   COPY(A*16,0)-(A*16+15,15),1 TO (168+A*16,112),0
	defb 020h,0d9h,020h,028h,00fh,0a8h,0f1h,041h,0f3h,00fh,010h,02ch,00fh,070h,029h,02ch,011h	;8abe
	defb 000h
l960_fin:
l970:	defw l970_fin,970		;8ad0   970
	defb 083h	;8ad4   NEXT
	defb 000h
l970_fin:
l980:	defw l980_fin,980		;8ad6   980
	defb 082h,020h,049h,0efh,00fh,018h,020h,0d9h,020h,00fh,01bh,03ah	;8ada   FOR I=24 TO 27:
	defb 041h,0efh,049h,0f2h,00fh,014h	;8ae6   A=I-20
	defb 000h
l980_fin:
l990:	defw l990_fin,990		;8aed   990
	defb 08bh,020h,048h,028h,049h,029h,0f0h,0eeh,012h,020h,0dah	;8af1   IF H(I)<>1 THEN
	defb 020h,083h,03ah	;8afc    NEXT:
	defb 089h,020h,00eh,0aah,000h	;8aff   GOTO 170
	defb 000h
l990_fin:
l1010:	defw l1010_fin,1010		;8b05   1010
	defb 0d6h,028h,041h,0f3h,00fh,010h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,00fh,029h,02ch,012h	;8b09   COPY(A*16,0)-(A*16+15,15),1 TO (104+A*16,128),0
	defb 020h,0d9h,020h,028h,00fh,068h,0f1h,041h,0f3h,00fh,010h,02ch,00fh,080h,029h,02ch,011h	;8b21
	defb 000h
l1010_fin:
l1020:	defw l1020_fin,1020		;8b33   1020
	defb 083h	;8b37   NEXT
	defb 000h
l1020_fin:
l1100:	defw l1100_fin,1100		;8b39   1100
	defb 089h,020h,00eh,0aah,000h	;8b3d   GOTO 170
	defb 000h
l1100_fin:

; Baja la musica poco a poco y la calla
l1200:	defw l1200_fin,1200		;8b43   1200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;8b47   '●●●● SOUND OFF
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;8b59   1210
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;8b5d   _MGSND(4,128,32)
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;8b6d   1220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8b71   FOR I=1 TO 600:
	defb 083h	;8b7d   NEXT
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;8b7f   1230
	defb 05fh,043h,04ch,052h,053h,044h	;8b83   _CLRSD
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;8b8a   1240
	defb 08eh	;8b8e   RETURN
	defb 000h
l1240_fin:

; No hay mas lineas
	defw 00000h		;8b90
