; RANDAR II - MSX2 (COMPILE, 1989) - KAI-I.BAS: la nave pirata, 405 lineas
; Es el fichero KAI-I.BAS. El mismo programa, solo en texto: src/kai_i.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A     cuentas; el numero al azar; el precio
;   A$    una letra; un dato que se lee; el nombre de lo que se encuentra
;   B$    la frase que se va a escribir letra a letra; el dibujo de un sprite
;   BA    1 dentro de una pelea
;   D     el danio de un golpe, en %
;   D1    la defensa que le queda al enemigo
;   D2    el danio antes del ultimo numero al azar
;   E()   el enemigo: 1 danio, 2 puntos que da, 3 ataque, 4 segundo ataque, 7 no lo lee nadie, 8 defensa, 9 lo que cambia contra un arma, 10 contra una espada, 11 cuanto pesa la correccion del arma, 12 de lo que deja, % de que sea un arma, 13 que arma, 14 % de fallar
;   EG    el ataque del enemigo; o lo que cambia su defensa contra este arma
;   H()   todo lo del heroe; el detalle, en la pagina de las variables
;   I     cuentas
;   J     cuentas
;   LY    lo que tarda en llegar el rayo hasta el enemigo
;   M4    el planeta en el que se esta
;   MS$   el nombre del enemigo
;   NA$   el nombre del jugador
;   Q     por que letra de la frase va, o en que columna
;   R()   por cada rango, % de fallar el tiro. Solo se rellena en el espacio: en tierra vale 0
;   RG    la fuerza del arma
;   S1    no la lee nadie
;   S2    divide el danio, pero siempre vale 1
;   SG    la correccion del arma
;   ST    hacia donde se empuja el mando, en los menus
;   T1    el mando con el que se dispara
;   T2    el otro boton
;   T3    1 si se ha pulsado aceptar, 2 si se ha pulsado cancelar
;   TJ    si la frase se escribe de golpe o letra a letra
;   TS    no la lee nadie
;   V     que dibujo le toca a la espada
;   X     donde se pinta: columna
;   XL    donde esta el enemigo: columna
;   Y     donde se pinta: fila; o la opcion elegida
;   YL    donde esta el enemigo: fila

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; El barco pirata
l10:	defw l10_fin,10		;8001   10
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,031h,039h,038h,039h,020h,020h,020h,020h,020h,020h	;8005   '●●●●●●●●●  1989      RANDAR  2
	defb 052h,041h,04eh,044h,041h,052h,020h,020h,032h	;801d
	defb 000h
l10_fin:
l20:	defw l20_fin,20		;8027   20
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,085h,085h,085h,085h,085h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;802b   '●●●●●●●●●            [ KAI-I.BAS ]
	defb 05bh,020h,04bh,041h,049h,02dh,049h,02eh,042h,041h,053h,020h,05dh	;8043
	defb 000h
l20_fin:

; Arranque: memoria y ventana de graficos
l30:	defw l30_fin,30		;8051   30
	defb 03ah,08fh,0e6h	;8055   '
	defb 000h
l30_fin:

; El Tomaton y companiia, y el planeta
l50:	defw l50_fin,50		;8059   50
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;805d   SETPAGE,3:
	defb 09fh,03ah	;8065   CLS:
	defb 0cfh,020h,022h,045h,02dh,035h,02eh,043h,04fh,04dh,022h,02ch,053h	;8067   BLOAD "E-5.COM",S
	defb 000h
l50_fin:
l55:	defw l55_fin,55		;8075   55
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8079   _BIRON(3,0,2,0)
	defb 000h
l55_fin:
l60:	defw l60_fin,60		;8089   60
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;808d   SETPAGE,3:
	defb 09fh,03ah	;8095   CLS:
	defb 0cfh,020h,022h,053h,054h,041h,052h,02eh,043h,04fh,04dh,022h,02ch,053h,02ch,00ch,000h,042h	;8097   BLOAD "STAR.COM",S,&H4200
	defb 000h
l60_fin:
l65:	defw l65_fin,65		;80aa   65
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,00ch,000h,042h,02ch,014h,02ch,011h,029h	;80ae   _BIRON(3,&H4200,3,0)
	defb 000h
l65_fin:
l70:	defw l70_fin,70		;80c0   70
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;80c4   SETPAGE,2:
	defb 0afh,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h	;80cc   LINE(0,80)-(255,211),0,BF
	defb 000h
l70_fin:

; Lee la partida, y el canal de las letras
l75:	defw l75_fin,75		;80e1   75
	defb 0d2h,050h,041h,047h,045h,02ch,011h	;80e5   SETPAGE,0
	defb 000h
l75_fin:
l80:	defw l80_fin,80		;80ed   80
	defb 0cdh,0b7h,0efh,013h,03ah	;80f1   MAXFILES=2:
	defb 086h,020h,048h,028h,00fh,023h,029h,02ch,045h,028h,00fh,00fh,029h	;80f6   DIM H(35),E(15)
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;8104   90
	defb 08dh,020h,00eh,0e0h,015h	;8108   GOSUB 5600
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;810e   100
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,023h,012h	;8112   OPEN "GRP:" AS#1
	defb 000h
l100_fin:

; La rutina que borra la ventana
l110:	defw l110_fin,110		;8120   110
	defb 097h,0ddh,0efh,00ch,050h,0cdh,03ah	;8124   DEFUSR=&HCD50:
	defb 041h,0efh,0ddh,028h,011h,029h	;812b   A=USR(0)
	defb 000h
l110_fin:

; Borra la ventana de los textos
l120:	defw l120_fin,120		;8132   120
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;8136   LINE(16,161)-(239,192),0,BF
	defb 000h
l120_fin:

; Colores y sprites
l240:	defw l240_fin,240		;814c   240
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,053h,045h,054h	;8150   '●●●● SPRITE SET
	defb 000h
l240_fin:
l250:	defw l250_fin,250		;8163   250
	defb 08ch,020h,00eh,05eh,01fh	;8167   RESTORE 8030
	defb 000h
l250_fin:
l260:	defw l260_fin,260		;816d   260
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,013h,03ah	;8171   FOR J=0 TO 2:
	defb 042h,024h,0efh,022h,022h	;817b   B$=""
	defb 000h
l260_fin:
l270:	defw l270_fin,270		;8181   270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,019h	;8185   FOR I=1 TO 8
	defb 000h
l270_fin:
l280:	defw l280_fin,280		;818f   280
	defb 087h,020h,041h,024h,03ah	;8193   READ A$:
	defb 042h,024h,0efh,042h,024h,0f1h,0ffh,096h,028h,0ffh,094h,028h,022h,026h,048h,022h,0f1h,041h,024h,029h,029h	;8198   B$=B$+CHR$(VAL("&H"+A$))
	defb 000h
l280_fin:
l290:	defw l290_fin,290		;81ae   290
	defb 083h,03ah	;81b2   NEXT:
	defb 0c7h,024h,028h,04ah,029h,0efh,042h,024h	;81b4   SPRITE$(J)=B$
	defb 000h
l290_fin:

; Siguiente sprite
l300:	defw l300_fin,300		;81bd   300
	defb 083h	;81c1   NEXT
	defb 000h
l300_fin:

; La musica del campo
l310:	defw l310_fin,310		;81c3   310
	defb 05fh,053h,04fh,055h,054h,028h,015h,02ch,011h,029h	;81c7   _SOUT(4,0)
	defb 000h
l310_fin:

; Primer enemigo
l320:	defw l320_fin,320		;81d2   320
	defb 054h,04ah,0efh,012h,03ah	;81d6   TJ=1:
	defb 089h,020h,00eh,084h,003h	;81db   GOTO 900
	defb 000h
l320_fin:

; El menu de la nave
l470:	defw l470_fin,470		;81e1   470
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,043h,04ch,04fh,053h,045h	;81e5   '●●●● COM CLOSE
	defb 000h
l470_fin:
l480:	defw l480_fin,480		;81f7   480
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d7h,029h	;81fb   PUTSPRITE 0,(0,215)
	defb 000h
l480_fin:
l490:	defw l490_fin,490		;8207   490
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09bh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;820b   COPY(176,48)-(239,155),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8223
	defb 000h
l490_fin:

; Cierra el menu
l500:	defw l500_fin,500		;822a   500
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;822e   LINE(16,161)-(239,192),0,BF
	defb 000h
l500_fin:
l510:	defw l510_fin,510		;8244   510
	defb 08eh	;8248   RETURN
	defb 000h
l510_fin:

; El recuadro de SI o NO
l520:	defw l520_fin,520		;824a   520
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,043h,04fh,04dh,020h,05bh,059h,02fh,04eh,05dh	;824e   '●●●● COM [Y/N]
	defb 000h
l520_fin:
l530:	defw l530_fin,530		;8260   530
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8264   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;827c
	defb 000h
l530_fin:
l540:	defw l540_fin,540		;8283   540
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,017h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,04ch,02ch	;8287   COPY(176,0)-(215,23),1 TO (76,16),0:
	defb 00fh,010h,029h,02ch,011h,03ah	;829f
	defb 059h,0efh,012h	;82a5   Y=1
	defb 000h
l540_fin:
l550:	defw l550_fin,550		;82a9   550
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04eh,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;82ad   PUTSPRITE 0,(78,(Y-1)*8+18),7
	defb 000h
l550_fin:
l560:	defw l560_fin,560		;82c4   560
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;82c8   ST=STICK(0) OR STICK(1)
	defb 000h
l560_fin:
l570:	defw l570_fin,570		;82d9   570
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0efh,013h,020h,0dah	;82dd   IF ST=1 AND Y=2 THEN
	defb 020h,059h,0efh,012h,03ah	;82eb    Y=1:
	defb 089h,020h,00eh,026h,002h	;82f0   GOTO 550
	defb 000h
l570_fin:
l580:	defw l580_fin,580		;82f6   580
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0efh,012h,020h,0dah	;82fa   IF ST=5 AND Y=1 THEN
	defb 020h,059h,0efh,013h,03ah	;8308    Y=2:
	defb 089h,020h,00eh,026h,002h	;830d   GOTO 550
	defb 000h
l580_fin:
l590:	defw l590_fin,590		;8313   590
	defb 08dh,020h,00eh,0eeh,007h	;8317   GOSUB 2030
	defb 000h
l590_fin:
l600:	defw l600_fin,600		;831d   600
	defb 08bh,020h,054h,033h,020h,0dah	;8321   IF T3 THEN
	defb 020h,08eh	;8327    RETURN
	defb 000h
l600_fin:
l610:	defw l610_fin,610		;832a   610
	defb 089h,020h,00eh,030h,002h	;832e   GOTO 560
	defb 000h
l610_fin:

; Ha llegado al barco
l900:	defw l900_fin,900		;8334   900
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,057h,041h,052h,050h,020h,04fh,055h,054h	;8338   '●●●● WARP OUT
	defb 000h
l900_fin:
l910:	defw l910_fin,910		;8349   910
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;834d   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,096h,092h,09fh,0deh,098h,09eh,0fdh,0e6h,020h,0e4h,093h,0e1h,08ch,098h,09ch,0efh,09ch,0e0h,022h	;8356   PRINT#1,"かいそ゛くせんに とうちゃくしました"
	defb 000h
l910_fin:
;     Has llegado a la nave pirata
l1060:	defw l1060_fin,1060		;836f   1060
	defb 0d6h,028h,00fh,090h,02ch,00fh,020h,029h,0f2h,028h,00fh,0afh,02ch,00fh,03fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8373   COPY(144,32)-(175,63),3 TO (40,40),3
	defb 02ch,00fh,028h,029h,02ch,014h	;838b
	defb 000h
l1060_fin:

; Ha llegado: el planeta
l1070:	defw l1070_fin,1070		;8392   1070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;8396   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;83ae
	defb 000h
l1070_fin:

; Un disparo que cae hacia Randar, en curva
l1100:	defw l1100_fin,1100		;83b3   1100
	defb 058h,0efh,00fh,078h,03ah	;83b7   X=120:
	defb 059h,0efh,00fh,032h,03ah	;83bc   Y=50:
	defb 04ah,0efh,016h	;83c1   J=5
	defb 000h
l1100_fin:
l1110:	defw l1110_fin,1110		;83c5   1110
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,016h	;83c9   FOR I=1 TO 22
	defb 000h
l1110_fin:
l1120:	defw l1120_fin,1120		;83d4   1120
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,012h	;83d8   PUTSPRITE 1,(X,Y),5,1
	defb 000h
l1120_fin:
l1130:	defw l1130_fin,1130		;83e7   1130
	defb 058h,0efh,058h,0f2h,016h,03ah	;83eb   X=X-5:
	defb 059h,0efh,059h,0f1h,04ah,03ah	;83f1   Y=Y+J:
	defb 04ah,0efh,04ah,0f2h,01dh,040h,020h,000h,000h	;83f7   J=J-.2
	defb 000h
l1130_fin:
l1140:	defw l1140_fin,1140		;8401   1140
	defb 083h,03ah	;8405   NEXT:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8407   PUTSPRITE 1,(0,215)
	defb 000h
l1140_fin:

; Y explota
l1141:	defw l1141_fin,1141		;8413   1141
	defb 0d6h,028h,00fh,038h,02ch,00fh,03ah,029h,0f2h,028h,00fh,058h,02ch,00fh,05ah,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;8417   COPY(56,58)-(88,90),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;842f
	defb 000h
l1141_fin:
l1145:	defw l1145_fin,1145		;8436   1145
	defb 058h,0efh,00fh,038h,03ah	;843a   X=56:
	defb 059h,0efh,00fh,03ah,03ah	;843f   Y=58:
	defb 08dh,020h,00eh,05ch,00dh	;8444   GOSUB 3420
	defb 000h
l1145_fin:

; El enemigo salta por encima
l1150:	defw l1150_fin,1150		;844a   1150
	defb 058h,0efh,00fh,010h,03ah	;844e   X=16:
	defb 04ah,0efh,017h,03ah	;8453   J=6:
	defb 059h,0efh,00fh,050h	;8457   Y=80
	defb 000h
l1150_fin:
l1160:	defw l1160_fin,1160		;845c   1160
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,011h	;8460   FOR I=1 TO 17
	defb 000h
l1160_fin:
l1170:	defw l1170_fin,1170		;846b   1170
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,013h	;846f   PUTSPRITE 1,(X,Y),5,2
	defb 000h
l1170_fin:
l1180:	defw l1180_fin,1180		;847e   1180
	defb 058h,0efh,058h,0f1h,016h,03ah	;8482   X=X+5:
	defb 059h,0efh,059h,0f2h,04ah,03ah	;8488   Y=Y-J:
	defb 04ah,0efh,04ah,0f2h,01dh,040h,050h,000h,000h	;848e   J=J-.5
	defb 000h
l1180_fin:
l1190:	defw l1190_fin,1190		;8498   1190
	defb 083h,03ah	;849c   NEXT:
	defb 04ah,0efh,013h	;849e   J=2
	defb 000h
l1190_fin:
l1200:	defw l1200_fin,1200		;84a2   1200
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ch	;84a6   FOR I=1 TO 12
	defb 000h
l1200_fin:
l1210:	defw l1210_fin,1210		;84b1   1210
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,013h	;84b5   PUTSPRITE 1,(X,Y),5,2
	defb 000h
l1210_fin:
l1220:	defw l1220_fin,1220		;84c4   1220
	defb 059h,0efh,059h,0f1h,014h,03ah	;84c8   Y=Y+3:
	defb 058h,0efh,058h,0f1h,04ah,03ah	;84ce   X=X+J:
	defb 04ah,0efh,04ah,0f2h,01dh,040h,030h,000h,000h,03ah	;84d4   J=J-.3:
	defb 083h	;84de   NEXT
	defb 000h
l1220_fin:
l1230:	defw l1230_fin,1230		;84e0   1230
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,016h	;84e4   FOR I=1 TO 5
	defb 000h
l1230_fin:
l1240:	defw l1240_fin,1240		;84ee   1240
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,013h,03ah	;84f2   PUTSPRITE 1,(X,Y),5,2:
	defb 059h,0efh,059h,0f1h,014h,03ah	;8501   Y=Y+3:
	defb 058h,0efh,058h,0f1h,04ah,03ah	;8507   X=X+J:
	defb 083h	;850d   NEXT
	defb 000h
l1240_fin:
l1250:	defw l1250_fin,1250		;850f   1250
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah	;8513   FOR I=1 TO 10
	defb 000h
l1250_fin:
l1260:	defw l1260_fin,1260		;851e   1260
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,02ch,059h,029h,02ch,016h,02ch,012h,03ah	;8522   PUTSPRITE 1,(X,Y),5,1:
	defb 059h,0efh,059h,0f1h,014h,03ah	;8531   Y=Y+3:
	defb 058h,0efh,058h,0f1h,04ah,03ah	;8537   X=X+J:
	defb 083h	;853d   NEXT
	defb 000h
l1260_fin:

; Cual de los tres toca
l1270:	defw l1270_fin,1270		;853f   1270
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d7h,029h	;8543   PUTSPRITE 1,(0,215)
	defb 000h
l1270_fin:
l1280:	defw l1280_fin,1280		;854f   1280
	defb 095h,020h,054h,04ah,020h,089h,020h,00eh,01eh,005h,02ch,00eh,028h,005h,02ch,00eh,032h,005h	;8553   ON TJ GOTO 1310,1320,1330
	defb 000h
l1280_fin:

; Koppu, Tomaton y Hitry
l1300:	defw l1300_fin,1300		;8566   1300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,020h,0beh,0afh,0c4h,020h,0b1h,0afh,0cch,0dfh	;856a   '●●●● テキ セット アッフ゜
	defb 000h
l1300_fin:
l1310:	defw l1310_fin,1310		;857e   1310
	defb 041h,0efh,011h,03ah	;8582   A=0:
	defb 04ah,0efh,015h,03ah	;8586   J=4:
	defb 089h,020h,00eh,03ch,005h	;858a   GOTO 1340
	defb 000h
l1310_fin:
l1320:	defw l1320_fin,1320		;8590   1320
	defb 041h,0efh,012h,03ah	;8594   A=1:
	defb 04ah,0efh,016h,03ah	;8598   J=5:
	defb 089h,020h,00eh,03ch,005h	;859c   GOTO 1340
	defb 000h
l1320_fin:
l1330:	defw l1330_fin,1330		;85a2   1330
	defb 041h,0efh,013h,03ah	;85a6   A=2:
	defb 04ah,0efh,015h	;85aa   J=4
	defb 000h
l1330_fin:
l1340:	defw l1340_fin,1340		;85ae   1340
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ah	;85b2   FOR I=0 TO J
	defb 000h
l1340_fin:

; Sale de abajo arriba, a tiras
l1350:	defw l1350_fin,1350		;85bc   1350
	defb 0d6h,028h,00fh,018h,02ch,00fh,060h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;85c0   COPY(24,96-I*16)-(87,111),3 TO (40,120-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;85d8
	defb 000h
l1350_fin:
l1360:	defw l1360_fin,1360		;85e9   1360
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,00fh,00fh,0f1h,049h,0f3h	;85ed   COPY(A*64,0)-(A*64+63,15+I*16),2 TO (40,120-I*16),0,TPSET
	defb 00fh,010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h	;8605
	defb 0c2h	;861d
	defb 000h
l1360_fin:
l1370:	defw l1370_fin,1370		;861f   1370
	defb 083h	;8623   NEXT
	defb 000h
l1370_fin:
l1371:	defw l1371_fin,1371		;8625   1371
	defb 095h,020h,041h,0f1h,012h,020h,089h,020h,00eh,05fh,005h,02ch,00eh,064h,005h,02ch,00eh,06eh,005h	;8629   ON A+1 GOTO 1375,1380,1390
	defb 000h
l1371_fin:
l1375:	defw l1375_fin,1375		;863d   1375
	defb 0d6h,028h,00fh,018h,02ch,00fh,068h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;8641   COPY(24,104-I*16)-(87,111),3 TO (40,128-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8659
	defb 000h
l1375_fin:
l1376:	defw l1376_fin,1376		;866a   1376
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,018h,0f1h,049h,0f3h,00fh	;866e   COPY(A*64,0)-(A*64+63,7+I*16),2 TO (40,128-I*16),0,TPSET:
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;8686
	defb 03ah	;869e
	defb 089h,020h,00eh,078h,005h	;869f   GOTO 1400
	defb 000h
l1376_fin:
l1380:	defw l1380_fin,1380		;86a5   1380
	defb 0d6h,028h,00fh,018h,02ch,00fh,06ah,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;86a9   COPY(24,106-I*16)-(87,111),3 TO (40,130-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,082h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;86c1
	defb 000h
l1380_fin:
l1385:	defw l1385_fin,1385		;86d2   1385
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,012h,0f1h,049h,0f3h,00fh	;86d6   COPY(A*64,0)-(A*64+63,1+I*16),2 TO (40,130-I*16),0,TPSET:
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,082h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;86ee
	defb 03ah	;8706
	defb 089h,020h,00eh,078h,005h	;8707   GOTO 1400
	defb 000h
l1385_fin:
l1390:	defw l1390_fin,1390		;870d   1390
	defb 0d6h,028h,00fh,018h,02ch,00fh,064h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,057h,02ch,00fh,06fh,029h,02ch,014h,020h	;8711   COPY(24,100-I*16)-(87,111),3 TO (40,124-I*16),0
	defb 0d9h,020h,028h,00fh,028h,02ch,00fh,07ch,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8729
	defb 000h
l1390_fin:
l1395:	defw l1395_fin,1395		;873a   1395
	defb 0d6h,028h,041h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,041h,0f3h,00fh,040h,0f1h,00fh,03fh,02ch,014h,0f1h,049h,0f3h,00fh	;873e   COPY(A*64,0)-(A*64+63,3+I*16),2 TO (40,124-I*16),0,TPSET
	defb 010h,029h,02ch,013h,020h,0d9h,020h,028h,00fh,028h,02ch,00fh,07ch,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;8756
	defb 000h
l1395_fin:
l1400:	defw l1400_fin,1400		;876f   1400
	defb 041h,0efh,041h,0f1h,012h,03ah	;8773   A=A+1:
	defb 054h,04ah,0efh,054h,04ah,0f1h,012h,03ah	;8779   TJ=TJ+1:
	defb 089h,020h,00eh,08eh,008h	;8781   GOTO 2190
	defb 000h
l1400_fin:

; Vencidos los tres, al barco
l1500:	defw l1500_fin,1500		;8787   1500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0b6h,0b2h,0bfh,0deh,0beh,0ddh,0c6h,020h,0d1h,0b6h,0b3h	;878b   '●●●● カイソ゛センニ ムカウ
	defb 000h
l1500_fin:
l1505:	defw l1505_fin,1505		;879f   1505
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,010h,02ch,00fh	;87a3   COPY(0,0)-(111,111),3 TO (16,24),0
	defb 018h,029h,02ch,011h	;87bb
	defb 000h
l1505_fin:
l1506:	defw l1506_fin,1506		;87c0   1506
	defb 042h,024h,0efh,022h,096h,092h,09fh,0deh,098h,09eh,0fdh,0e6h,020h,0f1h,096h,092h,0efh,09dh,0a1h,045h,022h,03ah	;87c4   B$="かいそ゛くせんに むかいます。E":
	defb 08dh,020h,00eh,008h,007h	;87da   GOSUB 1800
	defb 000h
l1506_fin:
;     Vas hacia la nave pirata.
l1510:	defw l1510_fin,1510		;87e0   1510
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;87e4   FOR I=1 TO 100:
	defb 083h	;87ef   NEXT
	defb 000h
l1510_fin:
l1515:	defw l1515_fin,1515		;87f1   1515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h	;87f5   _SOUT(&H29)
	defb 000h
l1515_fin:
l1520:	defw l1520_fin,1520		;8800   1520
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;8804   COPY(112,64)-(167,111),3 TO (40,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;881c
	defb 000h
l1520_fin:
l1525:	defw l1525_fin,1525		;8826   1525
	defb 08dh,020h,00eh,040h,006h	;882a   GOSUB 1600
	defb 000h
l1525_fin:
l1530:	defw l1530_fin,1530		;8830   1530
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h	;8834   COPY(168,64)-(207,111),3 TO (48,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;884c
	defb 000h
l1530_fin:
l1540:	defw l1540_fin,1540		;8856   1540
	defb 08dh,020h,00eh,040h,006h	;885a   GOSUB 1600
	defb 000h
l1540_fin:
l1550:	defw l1550_fin,1550		;8860   1550
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,057h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,038h	;8864   COPY(208,72)-(231,87),3 TO (56,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;887c
	defb 000h
l1550_fin:
l1560:	defw l1560_fin,1560		;8886   1560
	defb 08dh,020h,00eh,040h,006h	;888a   GOSUB 1600
	defb 000h
l1560_fin:
l1570:	defw l1570_fin,1570		;8890   1570
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,048h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,04fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;8894   COPY(232,72)-(247,79),3 TO (64,80),0,TPSET
	defb 02ch,00fh,050h,029h,02ch,011h,02ch,054h,0c2h	;88ac
	defb 000h
l1570_fin:
l1580:	defw l1580_fin,1580		;88b6   1580
	defb 08dh,020h,00eh,040h,006h	;88ba   GOSUB 1600
	defb 000h
l1580_fin:
l1590:	defw l1590_fin,1590		;88c0   1590
	defb 089h,020h,00eh,054h,006h	;88c4   GOTO 1620
	defb 000h
l1590_fin:

; La nave se acerca
l1600:	defw l1600_fin,1600		;88ca   1600
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;88ce   FOR I=1 TO 10:
	defb 083h	;88d9   NEXT
	defb 000h
l1600_fin:
l1610:	defw l1610_fin,1610		;88db   1610
	defb 0d6h,028h,00fh,018h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,06fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,028h	;88df   COPY(24,56)-(79,111),3 TO (40,80),0:
	defb 02ch,00fh,050h,029h,02ch,011h,03ah	;88f7
	defb 08eh	;88fe   RETURN
	defb 000h
l1610_fin:
l1620:	defw l1620_fin,1620		;8900   1620
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;8904   FOR I=1 TO 600:
	defb 083h	;8910   NEXT
	defb 000h
l1620_fin:
l1630:	defw l1630_fin,1630		;8912   1630
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0aah,029h,02ch,011h,02ch,042h,046h	;8916   LINE(16,161)-(239,170),0,BF
	defb 000h
l1630_fin:
l1640:	defw l1640_fin,1640		;892c   1640
	defb 089h,020h,00eh,044h,016h	;8930   GOTO 5700
	defb 000h
l1640_fin:
l1700:	defw l1700_fin,1700		;8936   1700   (no se llega nunca)
	defb 089h,020h,00eh,0a4h,006h	;893a   GOTO 1700
	defb 000h
l1700_fin:

; Dice una frase
l1800:	defw l1800_fin,1800		;8940   1800
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0cch,0dfh,0afh,0c4h	;8944   '●●●● メッセーシ゛ フ゜ット
	defb 000h
l1800_fin:
l1810:	defw l1810_fin,1810		;8958   1810
	defb 051h,0efh,012h,03ah	;895c   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;8960   X=16:
	defb 059h,0efh,00fh,0a1h	;8965   Y=161
	defb 000h
l1810_fin:
l1820:	defw l1820_fin,1820		;896a   1820
	defb 041h,024h,0efh,0ffh,083h,028h,042h,024h,02ch,051h,02ch,012h,029h	;896e   A$=MID$(B$,Q,1)
	defb 000h
l1820_fin:
l1830:	defw l1830_fin,1830		;897c   1830
	defb 08bh,020h,041h,024h,0efh,022h,045h,022h,020h,0dah	;8980   IF A$="E" THEN
	defb 020h,08eh	;898a    RETURN
	defb 000h
l1830_fin:
l1840:	defw l1840_fin,1840		;898d   1840
	defb 08bh,020h,041h,024h,0efh,022h,052h,022h,020h,0dah	;8991   IF A$="R" THEN
	defb 020h,051h,0efh,051h,0f1h,012h,03ah	;899b    Q=Q+1:
	defb 058h,0efh,00fh,010h,03ah	;89a2   X=16:
	defb 059h,0efh,059h,0f1h,019h,03ah	;89a7   Y=Y+8:
	defb 089h,020h,00eh,01ch,007h	;89ad   GOTO 1820
	defb 000h
l1840_fin:
l1850:	defw l1850_fin,1850		;89b3   1850
	defb 08bh,020h,041h,024h,0efh,022h,0a5h,022h,020h,0dah	;89b7   IF A$="・" THEN
	defb 020h,082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;89c1    FOR I=1 TO 100:
	defb 083h	;89cd   NEXT
	defb 000h
l1850_fin:
l1860:	defw l1860_fin,1860		;89cf   1860
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,011h,03ah	;89d3   PSET(X,Y),0:
	defb 091h,023h,012h,02ch,041h,024h	;89dc   PRINT#1,A$
	defb 000h
l1860_fin:
l1870:	defw l1870_fin,1870		;89e3   1870
	defb 051h,0efh,051h,0f1h,012h,03ah	;89e7   Q=Q+1:
	defb 058h,0efh,058h,0f1h,019h,03ah	;89ed   X=X+8:
	defb 089h,020h,00eh,01ch,007h	;89f3   GOTO 1820
	defb 000h
l1870_fin:

; Los botones
l2030:	defw l2030_fin,2030		;89f9   2030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,052h,049h,047h,028h,054h,031h,029h,02ch,028h,054h,032h,029h	;89fd   '●●●● STRIG(T1),(T2)
	defb 000h
l2030_fin:
l2040:	defw l2040_fin,2040		;8a14   2040
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,031h,029h,020h,0dah	;8a18   IF STRIG(0) OR STRIG(T1) THEN
	defb 020h,054h,033h,0efh,012h,03ah	;8a2a    T3=1:
	defb 089h,020h,00eh,016h,008h	;8a30   GOTO 2070
	defb 000h
l2040_fin:
l2050:	defw l2050_fin,2050		;8a36   2050
	defb 08bh,020h,0ech,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0f7h,020h,0ffh,0a3h,028h,054h,032h,029h,020h,0dah	;8a3a   IF INKEY$=CHR$(13) OR STRIG(T2) THEN
	defb 020h,054h,033h,0efh,013h,03ah	;8a4f    T3=2:
	defb 089h,020h,00eh,016h,008h	;8a55   GOTO 2070
	defb 000h
l2050_fin:
l2060:	defw l2060_fin,2060		;8a5b   2060
	defb 054h,033h,0efh,011h,03ah	;8a5f   T3=0:
	defb 08eh	;8a64   RETURN
	defb 000h
l2060_fin:
l2070:	defw l2070_fin,2070		;8a66   2070
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8a6a   IF INKEY$<>"" THEN
	defb 020h,00eh,016h,008h	;8a73    2070
	defb 000h
l2070_fin:
l2080:	defw l2080_fin,2080		;8a78   2080
	defb 08eh	;8a7c   RETURN
	defb 000h
l2080_fin:

; Los cursores en un menu
l2090:	defw l2090_fin,2090		;8a7e   2090
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,054h,049h,043h,04bh,028h,030h,029h,02ch,028h,031h,029h,020h,046h,04fh,052h	;8a82   '●●●● STICK(0),(1) FOR 4COM
	defb 020h,034h,043h,04fh,04dh	;8a9a
	defb 000h
l2090_fin:
l2100:	defw l2100_fin,2100		;8aa0   2100
	defb 053h,054h,0efh,0ffh,0a2h,028h,011h,029h,020h,0f7h,020h,0ffh,0a2h,028h,012h,029h	;8aa4   ST=STICK(0) OR STICK(1)
	defb 000h
l2100_fin:
l2110:	defw l2110_fin,2110		;8ab5   2110
	defb 08bh,020h,053h,054h,0f0h,0eeh,011h,020h,0dah	;8ab9   IF ST<>0 THEN
	defb 020h,00eh,052h,008h	;8ac2    2130
	defb 000h
l2110_fin:
l2120:	defw l2120_fin,2120		;8ac7   2120
	defb 08eh	;8acb   RETURN
	defb 000h
l2120_fin:
l2130:	defw l2130_fin,2130		;8acd   2130
	defb 08bh,020h,053h,054h,0efh,012h,020h,0f6h,020h,059h,0eeh,012h,020h,0dah	;8ad1   IF ST=1 AND Y>1 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,03ah	;8adf    Y=Y-1:
	defb 089h,020h,00eh,070h,008h	;8ae6   GOTO 2160
	defb 000h
l2130_fin:

; Cursores en un menu de cuatro
l2140:	defw l2140_fin,2140		;8aec   2140
	defb 08bh,020h,053h,054h,0efh,016h,020h,0f6h,020h,059h,0f0h,015h,020h,0dah	;8af0   IF ST=5 AND Y<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h,03ah	;8afe    Y=Y+1:
	defb 089h,020h,00eh,070h,008h	;8b05   GOTO 2160
	defb 000h
l2140_fin:
l2150:	defw l2150_fin,2150		;8b0b   2150
	defb 08eh	;8b0f   RETURN
	defb 000h
l2150_fin:
l2160:	defw l2160_fin,2160		;8b11   2160
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8b15   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2160_fin:
l2170:	defw l2170_fin,2170		;8b2c   2170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;8b30   FOR I=1 TO 10:
	defb 083h,03ah	;8b3b   NEXT:
	defb 08eh	;8b3d   RETURN
	defb 000h
l2170_fin:

; Elige el enemigo
l2180:	defw l2180_fin,2180		;8b3f   2180   (no se llega nunca)
	defb 03ah,08fh,0e6h	;8b43   '
	defb 000h
l2180_fin:

; Un enemigo: la pantalla parpadea
l2190:	defw l2190_fin,2190		;8b47   2190
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,042h,041h,054h,054h,04ch,045h	;8b4b   '●●●● BATTLE
	defb 000h
l2190_fin:

; Un enemigo del espacio
l2210:	defw l2210_fin,2210		;8b5a   2210
	defb 08ch,020h,00eh,0c2h,01fh	;8b5e   RESTORE 8130
	defb 000h
l2210_fin:
l2220:	defw l2220_fin,2220		;8b64   2220
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,041h,03ah	;8b68   FOR I=1 TO A:
	defb 087h,020h,04dh,053h,024h,03ah	;8b72   READ MS$:
	defb 083h	;8b78   NEXT
	defb 000h
l2220_fin:
l2230:	defw l2230_fin,2230		;8b7a   2230
	defb 095h,020h,041h,020h,089h,020h,00eh,0c0h,008h,02ch,00eh,0cah,008h,02ch,00eh,0d4h,008h	;8b7e   ON A GOTO 2240,2250,2260
	defb 000h
l2230_fin:
l2240:	defw l2240_fin,2240		;8b90   2240
	defb 08ch,020h,00eh,0a4h,01fh,03ah	;8b94   RESTORE 8100:
	defb 089h,020h,00eh,0deh,008h	;8b9a   GOTO 2270
	defb 000h
l2240_fin:
l2250:	defw l2250_fin,2250		;8ba0   2250
	defb 08ch,020h,00eh,0aeh,01fh,03ah	;8ba4   RESTORE 8110:
	defb 089h,020h,00eh,0deh,008h	;8baa   GOTO 2270
	defb 000h
l2250_fin:
l2260:	defw l2260_fin,2260		;8bb0   2260
	defb 08ch,020h,00eh,0b8h,01fh	;8bb4   RESTORE 8120
	defb 000h
l2260_fin:
l2270:	defw l2270_fin,2270		;8bba   2270
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,00eh,03ah	;8bbe   FOR I=1 TO 14:
	defb 087h,020h,045h,028h,049h,029h,03ah	;8bc9   READ E(I):
	defb 083h,03ah	;8bd0   NEXT:
	defb 087h,020h,058h,04ch,02ch,059h,04ch,02ch,04ch,059h	;8bd2   READ XL,YL,LY
	defb 000h
l2270_fin:

; Lo anuncia y lo dibuja
l2290:	defw l2290_fin,2290		;8bdd   2290
	defb 08dh,020h,00eh,0f4h,001h	;8be1   GOSUB 500
	defb 000h
l2290_fin:

; Lo dibuja
l2300:	defw l2300_fin,2300		;8be7   2300
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8beb   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0eah,08fh,099h,0fdh,021h,022h	;8bf4   PRINT#1,"モヒ゛ルハ゜ーンツを はっけん!"
	defb 000h
l2300_fin:
;     Mobile Pants a la vista!
l2310:	defw l2310_fin,2310		;8c0b   2310
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;8c0f   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0eah,020h,022h,0f1h,04dh,053h,024h,0f1h,022h,0e3h,0deh,09dh,022h	;8c18   PRINT#1,"てきは "+MS$+"て゛す"
	defb 000h
l2310_fin:
;     El enemigo es
;     .
l2360:	defw l2360_fin,2360		;8c2d   2360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8c31   FOR I=1 TO 100:
	defb 083h	;8c3c   NEXT
	defb 000h
l2360_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2370:	defw l2370_fin,2370		;8c3e   2370
	defb 054h,053h,0efh,011h,03ah	;8c42   TS=0:
	defb 053h,031h,0efh,012h,03ah	;8c47   S1=1:
	defb 053h,032h,0efh,012h,03ah	;8c4c   S2=1:
	defb 042h,041h,0efh,012h	;8c51   BA=1
	defb 000h
l2370_fin:
l2380:	defw l2380_fin,2380		;8c56   2380
	defb 03ah,08fh,0e6h	;8c5a   '
	defb 000h
l2380_fin:
l2390:	defw l2390_fin,2390		;8c5e   2390
	defb 03ah,08fh,0e6h	;8c62   '
	defb 000h
l2390_fin:
l2430:	defw l2430_fin,2430		;8c66   2430
	defb 08dh,020h,00eh,0f4h,001h	;8c6a   GOSUB 500
	defb 000h
l2430_fin:

; El menu de la pelea
l2440:	defw l2440_fin,2440		;8c70   2440
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,087h,02ch,00fh,07fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,0b0h	;8c74   COPY(72,16)-(135,127),0 TO (176,48),1
	defb 02ch,00fh,030h,029h,02ch,012h	;8c8c
	defb 000h
l2440_fin:
l2450:	defw l2450_fin,2450		;8c93   2450
	defb 0d6h,028h,00fh,070h,02ch,00fh,028h,029h,0f2h,028h,00fh,0afh,02ch,00fh,04fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,048h	;8c97   COPY(112,40)-(175,79),1 TO (72,16),0
	defb 02ch,00fh,010h,029h,02ch,011h	;8caf
	defb 000h
l2450_fin:
l2460:	defw l2460_fin,2460		;8cb6   2460
	defb 059h,0efh,012h,03ah	;8cba   Y=1:
	defb 0b3h,0c7h,020h,011h,02ch,028h,00fh,04ah,02ch,028h,059h,0f2h,012h,029h,0f3h,019h,0f1h,00fh,012h,029h,02ch,018h	;8cbe   PUTSPRITE 0,(74,(Y-1)*8+18),7
	defb 000h
l2460_fin:

; El menu de la pelea: disparar, espada, objeto o huir
l2470:	defw l2470_fin,2470		;8cd5   2470
	defb 03ah,08fh,0e6h	;8cd9   '
	defb 000h
l2470_fin:
l2480:	defw l2480_fin,2480		;8cdd   2480
	defb 08dh,020h,00eh,02ah,008h	;8ce1   GOSUB 2090
	defb 000h
l2480_fin:
l2490:	defw l2490_fin,2490		;8ce7   2490
	defb 08dh,020h,00eh,0eeh,007h	;8ceb   GOSUB 2030
	defb 000h
l2490_fin:
l2500:	defw l2500_fin,2500		;8cf1   2500
	defb 095h,020h,054h,033h,0f1h,012h,020h,089h,020h,00eh,0b0h,009h,02ch,00eh,0ceh,009h,02ch,00eh,0b0h,009h	;8cf5   ON T3+1 GOTO 2480,2510,2480
	defb 000h
l2500_fin:
l2510:	defw l2510_fin,2510		;8d0a   2510
	defb 08dh,020h,00eh,0d6h,001h	;8d0e   GOSUB 470
	defb 000h
l2510_fin:

; A lo elegido
l2520:	defw l2520_fin,2520		;8d14   2520
	defb 095h,020h,059h,020h,089h,020h,00eh,028h,00ah,02ch,00eh,0b8h,00bh,02ch,00eh,026h,011h,02ch,00eh,0e2h,009h	;8d18   ON Y GOTO 2600,3000,4390,2530
	defb 000h
l2520_fin:

; Huir depende del rango: cuanto mas alto, mas facil
l2530:	defw l2530_fin,2530		;8d2e   2530
	defb 03ah,08fh,0e6h,085h,085h,020h,0c6h,0b9h,0deh,0d9h	;8d32   '●● ニケ゛ル
	defb 000h
l2530_fin:

; Intentar huir: "Y tu te llamas policia del espacio?"
l2560:	defw l2560_fin,2560		;8d3d   2560
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8d41   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,09fh,0fah,0e3h,0deh,0f3h,020h,093h,0e1h,08dh,093h,099h,092h,09ch,0deh	;8d4a   PRINT#1,"あなたは それて゛も うちゅうけいし゛て゛すか!!"
	defb 0e3h,0deh,09dh,096h,021h,021h,022h	;8d62
	defb 000h
l2560_fin:
;     Y tu te llamas policia del espacio!?

; Ha escapado: otra vez al mapa
l2570:	defw l2570_fin,2570		;8d6a   2570
	defb 089h,020h,00eh,008h,011h	;8d6e   GOTO 4360
	defb 000h
l2570_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2600:	defw l2600_fin,2600		;8d74   2600
	defb 03ah,08fh,0e6h,085h,085h,020h,0b6h,0deh,0ddh	;8d78   '●● カ゛ン
	defb 000h
l2600_fin:
l2610:	defw l2610_fin,2610		;8d82   2610
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8d86   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;8d8f   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l2610_fin:
;     ataca!
l2615:	defw l2615_fin,2615		;8da2   2615
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;8da6   _SOUT(&H23)
	defb 000h
l2615_fin:
l2620:	defw l2620_fin,2620		;8db1   2620
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,081h,02ch,00fh,089h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;8db5   COPY(64,72)-(129,137),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;8dcd
	defb 000h
l2620_fin:
l2630:	defw l2630_fin,2630		;8dd4   2630
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,016h	;8dd8   FOR I=0 TO 5
	defb 000h
l2630_fin:

; El disparo, con los dibujos de esta parte
l2640:	defw l2640_fin,2640		;8de2   2640
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,00fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h	;8de6   COPY(0,128)-(15,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;8dfe
	defb 000h
l2640_fin:
l2650:	defw l2650_fin,2650		;8e0f   2650
	defb 083h,03ah	;8e13   NEXT:
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h	;8e15   COPY(16,128)-(31,143),1 TO (112-I*8,120-I*8),0,TPSET
	defb 0f2h,049h,0f3h,019h,02ch,00fh,078h,0f2h,049h,0f3h,019h,029h,02ch,011h,02ch,054h,0c2h	;8e2d
	defb 000h
l2650_fin:
l2660:	defw l2660_fin,2660		;8e3f   2660
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,014h	;8e43   FOR I=0 TO 3
	defb 000h
l2660_fin:
l2670:	defw l2670_fin,2670		;8e4d   2670
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,0f3h,00fh,010h,02ch,00fh,080h,0f2h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0afh,0f2h,049h	;8e51   COPY(160-I*16,128-I*16)-(175-I*16,143-I*16),1 TO (112-I*16,120-I*16),0
	defb 0f3h,00fh,010h,02ch,00fh,08fh,0f2h,049h,0f3h,00fh,010h,029h,02ch,012h,020h,0d9h,020h,028h,00fh,070h,0f2h,049h,0f3h,00fh	;8e69
	defb 010h,02ch,00fh,078h,0f2h,049h,0f3h,00fh,010h,029h,02ch,011h	;8e81
	defb 000h
l2670_fin:
l2680:	defw l2680_fin,2680		;8e8e   2680
	defb 083h	;8e92   NEXT
	defb 000h
l2680_fin:
l2690:	defw l2690_fin,2690		;8e94   2690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;8e98   FOR I=0 TO 2
	defb 000h
l2690_fin:
l2700:	defw l2700_fin,2700		;8ea2   2700
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;8ea6   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;8ebe
	defb 000h
l2700_fin:
l2710:	defw l2710_fin,2710		;8ec5   2710
	defb 0d6h,028h,00fh,020h,0f1h,049h,0f3h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,02fh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;8ec9   COPY(32+I*16,128)-(47+I*16,143),1 TO (64,72),0,TPSET
	defb 08fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;8ee1
	defb 000h
l2710_fin:

; El disparo, dibujado sobre la pantalla y borrado con lo que habia debajo
l2730:	defw l2730_fin,2730		;8ef5   2730
	defb 083h	;8ef9   NEXT
	defb 000h
l2730_fin:
l2740:	defw l2740_fin,2740		;8efb   2740
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;8eff   COPY(112,80)-(127,95),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;8f17
	defb 000h
l2740_fin:

; La fuerza del arma contra este enemigo
l2750:	defw l2750_fin,2750		;8f1e   2750
	defb 045h,047h,0efh,045h,028h,01ah,029h,03ah	;8f22   EG=E(9):
	defb 053h,047h,0efh,048h,028h,016h,029h,03ah	;8f2a   SG=H(5):
	defb 052h,047h,0efh,048h,028h,015h,029h,03ah	;8f32   RG=H(4):
	defb 089h,020h,00eh,08ch,00fh	;8f3a   GOTO 3980
	defb 000h
l2750_fin:

; Sin espada no hay espadazo
l3000:	defw l3000_fin,3000		;8f40   3000
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;8f44   '●● ソート゛
	defb 000h
l3000_fin:
l3010:	defw l3010_fin,3010		;8f4f   3010
	defb 08bh,020h,048h,028h,00fh,013h,029h,020h,0dah	;8f53   IF H(19) THEN
	defb 020h,00eh,0d6h,00bh	;8f5c    3030
	defb 000h
l3010_fin:
l3020:	defw l3020_fin,3020		;8f61   3020
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8f65   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0bfh,0b0h,0c4h,0deh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,022h,03ah	;8f6e   PRINT#1,"ソート゛を もっていません。":
	defb 089h,020h,00eh,008h,011h	;8f83   GOTO 4360
	defb 000h
l3020_fin:
;     No llevas espada.

; El espadazo, con los dibujos de esta parte
l3030:	defw l3030_fin,3030		;8f89   3030
	defb 08ch,020h,00eh,008h,020h	;8f8d   RESTORE 8200
	defb 000h
l3030_fin:
l3035:	defw l3035_fin,3035		;8f93   3035
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,048h,028h,00fh,013h,029h,03ah	;8f97   FOR I=1 TO H(19):
	defb 087h,020h,056h,03ah	;8fa5   READ V:
	defb 083h	;8fa9   NEXT
	defb 000h
l3035_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3040:	defw l3040_fin,3040		;8fab   3040
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;8faf   PSET(16,161):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;8fb8   PRINT#1,NA$+"の こうけ゛き!"
	defb 000h
l3040_fin:
;     ataca!

; El espadazo, con los dibujos de esta parte
l3045:	defw l3045_fin,3045		;8fcb   3045
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h	;8fcf   _SOUT(&H26)
	defb 000h
l3045_fin:
l3050:	defw l3050_fin,3050		;8fda   3050
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h	;8fde   COPY(48,56)-(95,103),0 TO (112,80),1
	defb 02ch,00fh,050h,029h,02ch,012h	;8ff6
	defb 000h
l3050_fin:
l3060:	defw l3060_fin,3060		;8ffd   3060
	defb 0d6h,028h,00fh,0c0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0cfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9001   COPY(192,V*16)-(207,V*16+15),2 TO (80,56),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,050h,02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9019
	defb 000h
l3060_fin:
l3070:	defw l3070_fin,3070		;902a   3070
	defb 0d6h,028h,00fh,090h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,050h	;902e   COPY(144,80)-(159,95),1 TO (80,56),0
	defb 02ch,00fh,038h,029h,02ch,011h	;9046
	defb 000h
l3070_fin:
l3080:	defw l3080_fin,3080		;904d   3080
	defb 0d6h,028h,00fh,0d0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0dfh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;9051   COPY(208,V*16)-(223,V*16+15),2 TO (64,72),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,040h,02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9069
	defb 000h
l3080_fin:
l3090:	defw l3090_fin,3090		;907a   3090
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;907e   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9096
	defb 000h
l3090_fin:
l3100:	defw l3100_fin,3100		;909d   3100
	defb 0d6h,028h,00fh,0e0h,02ch,056h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,056h,0f3h,00fh,010h,0f1h,00fh,00fh,029h,02ch	;90a1   COPY(224,V*16)-(239,V*16+15),2 TO (48,88),0,TPSET
	defb 013h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;90b9
	defb 000h
l3100_fin:
l3110:	defw l3110_fin,3110		;90ca   3110
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;90ce   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;90e6
	defb 000h
l3110_fin:
l3120:	defw l3120_fin,3120		;90f0   3120
	defb 0d6h,028h,00fh,070h,02ch,00fh,070h,029h,0f2h,028h,00fh,07fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,030h	;90f4   COPY(112,112)-(127,127),1 TO (48,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;910c
	defb 000h
l3120_fin:
l3130:	defw l3130_fin,3130		;9113   3130
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9117   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;912f
	defb 000h
l3130_fin:
l3140:	defw l3140_fin,3140		;9136   3140
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;913a   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9152
	defb 000h
l3140_fin:

; El espadazo: segun cual se lleve, un dibujo u otro
l3150:	defw l3150_fin,3150		;915c   3150
	defb 0d6h,028h,00fh,080h,02ch,00fh,060h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,00fh,040h	;9160   COPY(128,96)-(143,111),1 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9178
	defb 000h
l3150_fin:

; La fuerza de la espada contra este enemigo
l3290:	defw l3290_fin,3290		;917f   3290
	defb 045h,047h,0efh,045h,028h,00fh,00ah,029h,03ah	;9183   EG=E(10):
	defb 053h,047h,0efh,048h,028h,018h,029h,03ah	;918c   SG=H(7):
	defb 052h,047h,0efh,048h,028h,017h,029h,03ah	;9194   RG=H(6):
	defb 089h,020h,00eh,08ch,00fh	;919c   GOTO 3980
	defb 000h
l3290_fin:

; Una explosion, en tres dibujos
l3420:	defw l3420_fin,3420		;91a2   3420
	defb 03ah,08fh,0e6h,085h,085h,020h,0cah,0deh,0b8h,0cah,0c2h,020h,0cah,0dfh,0c0h,0b0h,0ddh	;91a6   '●● ハ゛クハツ ハ゜ターン
	defb 000h
l3420_fin:
l3425:	defw l3425_fin,3425		;91b8   3425
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;91bc   _SOUT(&H2E)
	defb 000h
l3425_fin:

; Explosiones y rayos, con los dibujos de esta parte
l3430:	defw l3430_fin,3430		;91c7   3430
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0afh,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h,019h	;91cb   COPY(0,160)-(15,175),1 TO (X+8,Y+8),0,TPSET
	defb 02ch,059h,0f1h,019h,029h,02ch,011h,02ch,054h,0c2h	;91e3
	defb 000h
l3430_fin:
l3450:	defw l3450_fin,3450		;91ee   3450
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;91f2   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;920a
	defb 000h
l3450_fin:
l3460:	defw l3460_fin,3460		;920f   3460
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,027h,02ch,00fh,0b7h,029h,02ch,012h,020h,0d9h,020h,028h,058h,0f1h	;9213   COPY(16,160)-(39,183),1 TO (X+4,Y+4),0,TPSET
	defb 015h,02ch,059h,0f1h,015h,029h,02ch,011h,02ch,054h,0c2h	;922b
	defb 000h
l3460_fin:
l3480:	defw l3480_fin,3480		;9237   3480
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;923b   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9253
	defb 000h
l3480_fin:
l3490:	defw l3490_fin,3490		;9258   3490
	defb 0d6h,028h,00fh,028h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0bfh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;925c   COPY(40,160)-(71,191),1 TO (X,Y),0,TPSET
	defb 059h,029h,02ch,011h,02ch,054h,0c2h	;9274
	defb 000h
l3490_fin:
l3510:	defw l3510_fin,3510		;927c   3510
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,08fh,02ch,00fh,06fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,02ch	;9280   COPY(112,80)-(143,111),1 TO (X,Y),0
	defb 059h,029h,02ch,011h	;9298
	defb 000h
l3510_fin:
l3515:	defw l3515_fin,3515		;929d   3515
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;92a1   _SOUT(&H2E)
	defb 000h
l3515_fin:
l3520:	defw l3520_fin,3520		;92ac   3520
	defb 08eh	;92b0   RETURN
	defb 000h
l3520_fin:
l3530:	defw l3530_fin,3530		;92b2   3530
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0c3h,0b7h,0c9h,0bah,0b3h,0b9h,0deh,0b7h	;92b6   '●●●● テキノコウケ゛キ
	defb 000h
l3530_fin:
l3540:	defw l3540_fin,3540		;92c7   3540
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;92cb   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;92d4   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3540_fin:
;     ataca!

; Los que tienen espada la usan tres veces de cada diez
l3550:	defw l3550_fin,3550		;92e7   3550
	defb 08bh,020h,045h,028h,015h,029h,0efh,011h,020h,0dah	;92eb   IF E(4)=0 THEN
	defb 020h,00eh,010h,00eh	;92f5    3600
	defb 000h
l3550_fin:

; Usa la espada tres veces de cada diez
l3560:	defw l3560_fin,3560		;92fa   3560
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,0f1h,012h,029h	;92fe   A=INT(RND(1)*10+1)
	defb 000h
l3560_fin:
l3570:	defw l3570_fin,3570		;930f   3570
	defb 08bh,020h,041h,0efh,012h,020h,0f7h,020h,041h,0efh,015h,020h,0f7h,020h,041h,0efh,01ah,020h,0dah	;9313   IF A=1 OR A=4 OR A=9 THEN
	defb 020h,00eh,0b0h,00eh	;9326    3760
	defb 000h
l3570_fin:

; Le toca al enemigo: un rayo que baja
l3590:	defw l3590_fin,3590		;932b   3590
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;932f   PSET(16,161):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,021h,022h	;9338   PRINT#1,MS$+"の こうけ゛き!"
	defb 000h
l3590_fin:
;     ataca!

; Explosiones y rayos, con los dibujos de esta parte
l3600:	defw l3600_fin,3600		;934b   3600
	defb 03ah,08fh,0e6h,085h,085h,020h,0dah,0b0h,0bbh,0deh,0b0h	;934f   '●● レーサ゛ー
	defb 000h
l3600_fin:
l3605:	defw l3605_fin,3605		;935b   3605
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h	;935f   _SOUT(&H24)
	defb 000h
l3605_fin:
l3610:	defw l3610_fin,3610		;936a   3610
	defb 0d6h,028h,058h,04ch,02ch,059h,04ch,029h,0f2h,028h,058h,04ch,0f1h,00fh,00fh,02ch,00fh,097h,029h,02ch,011h,020h,0d9h,020h	;936e   COPY(XL,YL)-(XL+15,151),0 TO (112,80),1
	defb 028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9386
	defb 000h
l3610_fin:
l3620:	defw l3620_fin,3620		;9390   3620
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,013h	;9394   FOR I=0 TO 2
	defb 000h
l3620_fin:
l3630:	defw l3630_fin,3630		;939e   3630
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;93a2   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;93ba
	defb 000h
l3630_fin:
l3640:	defw l3640_fin,3640		;93cb   3640
	defb 083h	;93cf   NEXT
	defb 000h
l3640_fin:
l3650:	defw l3650_fin,3650		;93d1   3650
	defb 082h,020h,049h,0efh,014h,020h,0d9h,020h,015h	;93d5   FOR I=3 TO 4
	defb 000h
l3650_fin:
l3660:	defw l3660_fin,3660		;93df   3660
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;93e3   COPY(112,80)-(127,95),1 TO (XL,YL),0
	defb 02ch,059h,04ch,029h,02ch,011h	;93fb
	defb 000h
l3660_fin:
l3670:	defw l3670_fin,3670		;9402   3670
	defb 0d6h,028h,049h,0f3h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,049h,0f3h,00fh,010h,0f1h,00fh,00fh,02ch,00fh,07fh,029h,02ch	;9406   COPY(I*16,112)-(I*16+15,127),1 TO (XL,YL),0,TPSET
	defb 012h,020h,0d9h,020h,028h,058h,04ch,02ch,059h,04ch,029h,02ch,011h,02ch,054h,0c2h	;941e
	defb 000h
l3670_fin:
l3680:	defw l3680_fin,3680		;942f   3680
	defb 083h	;9433   NEXT
	defb 000h
l3680_fin:
l3690:	defw l3690_fin,3690		;9435   3690
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h	;9439   FOR I=0 TO LY
	defb 000h
l3690_fin:
l3700:	defw l3700_fin,3700		;9444   3700
	defb 0d6h,028h,00fh,050h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07fh,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch	;9448   COPY(80,120)-(95,127),1 TO (XL,I*8+YL+16),0,TPSET
	defb 02ch,049h,0f3h,019h,0f1h,059h,04ch,0f1h,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9460
	defb 000h
l3700_fin:

; Le toca al enemigo: un rayo que baja
l3710:	defw l3710_fin,3710		;9471   3710
	defb 083h	;9475   NEXT
	defb 000h
l3710_fin:
l3720:	defw l3720_fin,3720		;9477   3720
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,04ch,059h,0f4h,013h,0f1h,012h	;947b   FOR I=0 TO LY/2+1
	defb 000h
l3720_fin:
l3730:	defw l3730_fin,3730		;948a   3730
	defb 0d6h,028h,00fh,070h,02ch,00fh,050h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,05fh,0f1h,049h,0f3h,00fh	;948e   COPY(112,80+I*16)-(127,95+I*16),1 TO (XL,I*16+YL),0
	defb 010h,029h,02ch,012h,020h,0d9h,020h,028h,058h,04ch,02ch,049h,0f3h,00fh,010h,0f1h,059h,04ch,029h,02ch,011h	;94a6
	defb 000h
l3730_fin:
l3740:	defw l3740_fin,3740		;94bc   3740
	defb 083h	;94c0   NEXT
	defb 000h
l3740_fin:
l3750:	defw l3750_fin,3750		;94c2   3750
	defb 089h,020h,00eh,09ah,010h	;94c6   GOTO 4250
	defb 000h
l3750_fin:

; El espadazo del enemigo
l3760:	defw l3760_fin,3760		;94cc   3760
	defb 03ah,08fh,0e6h,085h,085h,020h,0bfh,0b0h,0c4h,0deh	;94d0   '●● ソート゛
	defb 000h
l3760_fin:
l3765:	defw l3765_fin,3765		;94db   3765
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;94df   _SOUT(&H25)
	defb 000h
l3765_fin:
l3770:	defw l3770_fin,3770		;94ea   3770
	defb 0d6h,028h,00fh,030h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,020h,0d9h,020h,028h,011h,02ch	;94ee   COPY(48,56)-(95,103),0 TO (0,112),3
	defb 00fh,070h,029h,02ch,014h	;9506
	defb 000h
l3770_fin:
l3775:	defw l3775_fin,3775		;950c   3775
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,030h	;9510   COPY(192,64)-(207,79),2 TO (48,56),0,TPSET
	defb 02ch,00fh,038h,029h,02ch,011h,02ch,054h,0c2h	;9528
	defb 000h
l3775_fin:
l3785:	defw l3785_fin,3785		;9532   3785
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,00fh,02ch,00fh,07fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h,02ch	;9536   COPY(0,112)-(15,127),3 TO (48,56),0
	defb 00fh,038h,029h,02ch,011h	;954e
	defb 000h
l3785_fin:
l3790:	defw l3790_fin,3790		;9554   3790
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9558   COPY(208,64)-(223,79),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;9570
	defb 000h
l3790_fin:
l3800:	defw l3800_fin,3800		;957a   3800
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;957e   COPY(16,128)-(31,143),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9596
	defb 000h
l3800_fin:
l3805:	defw l3805_fin,3805		;959d   3805
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,04fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,050h	;95a1   COPY(224,64)-(239,79),2 TO (80,88),0,TPSET
	defb 02ch,00fh,058h,029h,02ch,011h,02ch,054h,0c2h	;95b9
	defb 000h
l3805_fin:
l3810:	defw l3810_fin,3810		;95c3   3810
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;95c7   COPY(192,48)-(207,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;95df
	defb 000h
l3810_fin:
l3820:	defw l3820_fin,3820		;95e9   3820
	defb 0d6h,028h,00fh,020h,02ch,00fh,090h,029h,0f2h,028h,00fh,02fh,02ch,00fh,09fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,050h	;95ed   COPY(32,144)-(47,159),3 TO (80,88),0
	defb 02ch,00fh,058h,029h,02ch,011h	;9605
	defb 000h
l3820_fin:
l3830:	defw l3830_fin,3830		;960c   3830
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9610   COPY(16,128)-(31,143),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9628
	defb 000h
l3830_fin:
l3840:	defw l3840_fin,3840		;962f   3840
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,030h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,03fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,040h	;9633   COPY(208,48)-(223,63),2 TO (64,72),0,TPSET
	defb 02ch,00fh,048h,029h,02ch,011h,02ch,054h,0c2h	;964b
	defb 000h
l3840_fin:
l3850:	defw l3850_fin,3850		;9655   3850
	defb 0d6h,028h,00fh,010h,02ch,00fh,080h,029h,0f2h,028h,00fh,01fh,02ch,00fh,08fh,029h,02ch,014h,020h,0d9h,020h,028h,00fh,040h	;9659   COPY(16,128)-(31,143),3 TO (64,72),0
	defb 02ch,00fh,048h,029h,02ch,011h	;9671
	defb 000h
l3850_fin:
l3860:	defw l3860_fin,3860		;9678   3860
	defb 045h,047h,0efh,045h,028h,015h,029h,03ah	;967c   EG=E(4):
	defb 089h,020h,00eh,09ah,010h	;9684   GOTO 4250
	defb 000h
l3860_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3870:	defw l3870_fin,3870		;968a   3870
	defb 03ah,08fh,0e6h,085h,085h,020h,0c3h,0b7h,0c3h,0deh,0afh,0c4h,0deh	;968e   '●● テキテ゛ット゛
	defb 000h
l3870_fin:
l3880:	defw l3880_fin,3880		;969c   3880
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,00ch	;96a0   FOR J=1 TO 12
	defb 000h
l3880_fin:
l3890:	defw l3890_fin,3890		;96ab   3890
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,017h,0f1h,013h,029h,03ah	;96af   X=INT(RND(1)*6+2):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00ah,029h	;96bf   Y=INT(RND(1)*10)
	defb 000h
l3890_fin:
l3900:	defw l3900_fin,3900		;96ce   3900
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;96d2   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;96ea
	defb 000h
l3900_fin:
l3910:	defw l3910_fin,3910		;9701   3910
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9705   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;970e   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9717   GOSUB 3420
	defb 000h
l3910_fin:
l3920:	defw l3920_fin,3920		;971d   3920
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9721   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,06eh,00fh	;9732    3950
	defb 000h
l3920_fin:
l3930:	defw l3930_fin,3930		;9737   3930
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;973b   IF STRIG(3) THEN
	defb 020h,00eh,06eh,00fh	;9744    3950
	defb 000h
l3930_fin:
l3940:	defw l3940_fin,3940		;9749   3940
	defb 083h	;974d   NEXT
	defb 000h
l3940_fin:
l3950:	defw l3950_fin,3950		;974f   3950
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;9753   _SOUT(&H27):
	defb 041h,0efh,0ddh,028h,011h,029h	;975e   A=USR(0)
	defb 000h
l3950_fin:

; Si el profesor trabaja en el escudo, cuenta la pelea
l3960:	defw l3960_fin,3960		;9765   3960
	defb 08bh,020h,048h,028h,00fh,01dh,029h,0eeh,011h,020h,0f6h,020h,048h,028h,00fh,018h,029h,0efh,012h,020h,0dah	;9769   IF H(29)>0 AND H(24)=1 THEN
	defb 020h,048h,028h,00fh,01dh,029h,0efh,048h,028h,00fh,01dh,029h,0f1h,012h	;977e    H(29)=H(29)+1
	defb 000h
l3960_fin:

; Lo destruye: doce explosiones, que se pueden saltar con el boton
l3970:	defw l3970_fin,3970		;978d   3970
	defb 08eh	;9791   RETURN
	defb 000h
l3970_fin:

; Acierta el heroe? Aqui R esta sin rellenar, y vale cero: en tierra nunca falla
l3980:	defw l3980_fin,3980		;9793   3980
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,045h,04eh,045h,04dh,059h,020h,044h,041h,04dh,045h,052h,047h,045h	;9797   '●●●● ENEMY DAMERGE
	defb 000h
l3980_fin:
l3990:	defw l3990_fin,3990		;97ad   3990
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;97b1   A=INT(RND(1)*100+1)
	defb 000h
l3990_fin:
l4000:	defw l4000_fin,4000		;97c2   4000
	defb 08bh,020h,052h,028h,048h,028h,014h,029h,029h,0f0h,041h,020h,0dah	;97c6   IF R(H(3))<A THEN
	defb 020h,00eh,0beh,00fh	;97d3    4030
	defb 000h
l4000_fin:
l4010:	defw l4010_fin,4010		;97d8   4010
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;97dc   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h	;97e5   PRINT#1,NA$+"の こうけ゛きは はす゛れた!"
	defb 022h	;97fd
	defb 000h
l4010_fin:
;     ha fallado el ataque.
l4020:	defw l4020_fin,4020		;97ff   4020
	defb 044h,0efh,011h,03ah	;9803   D=0:
	defb 089h,020h,00eh,0f0h,00fh	;9807   GOTO 4080
	defb 000h
l4020_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4030:	defw l4030_fin,4030		;980d   4030
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h	;9811   _SOUT(&H2E)
	defb 000h
l4030_fin:
l4035:	defw l4035_fin,4035		;981c   4035
	defb 044h,031h,0efh,028h,045h,028h,019h,029h,0f1h,045h,047h,029h,0f2h,028h,045h,028h,00fh,00bh,029h,0f3h,053h,047h,029h,03ah	;9820   D1=(E(8)+EG)-(E(11)*SG):
	defb 08bh,020h,044h,031h,0f0h,012h,020h,0dah	;9838   IF D1<1 THEN
	defb 020h,044h,031h,0efh,012h	;9840    D1=1
	defb 000h
l4035_fin:
l4040:	defw l4040_fin,4040		;9846   4040
	defb 044h,032h,0efh,0ffh,085h,028h,028h,052h,047h,0f2h,044h,031h,0f3h,0ffh,088h,028h,012h,029h,029h,0f4h,00fh,00ah,029h	;984a   D2=INT((RG-D1*RND(1))/10)
	defb 000h
l4040_fin:
l4050:	defw l4050_fin,4050		;9862   4050
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9866   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;986f    D=1:
	defb 089h,020h,00eh,0e6h,00fh	;9874   GOTO 4070
	defb 000h
l4050_fin:

; Un poco mas al azar, y partido por S2, que siempre vale 1
l4060:	defw l4060_fin,4060		;987a   4060
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,052h,047h,0f4h,044h,031h,029h,0f3h,0ffh,088h,028h,012h,029h,029h,03ah	;987e   D=D2+INT((RG/D1)*RND(1)):
	defb 044h,0efh,0ffh,085h,028h,044h,0f4h,053h,032h,029h	;9895   D=INT(D/S2)
	defb 000h
l4060_fin:

; El danio: la fuerza del arma entre la defensa del enemigo, con algo de azar
l4065:	defw l4065_fin,4065		;98a0   4065
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;98a4   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;98ac    D=100
	defb 000h
l4065_fin:
l4070:	defw l4070_fin,4070		;98b2   4070
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;98b6   PSET(16,169):
	defb 091h,023h,012h,02ch,04dh,053h,024h,0f1h,022h,0e6h,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;98bf   PRINT#1,MS$+"に"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;98d7
	defb 000h
l4070_fin:
;     : a
;     % de danio

; A los 100 % cae
l4080:	defw l4080_fin,4080		;98dd   4080
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;98e1   FOR I=1 TO 100:
	defb 083h	;98ec   NEXT
	defb 000h
l4080_fin:
l4090:	defw l4090_fin,4090		;98ee   4090
	defb 045h,028h,012h,029h,0efh,045h,028h,012h,029h,0f1h,044h	;98f2   E(1)=E(1)+D
	defb 000h
l4090_fin:
l4100:	defw l4100_fin,4100		;98fe   4100
	defb 08bh,020h,045h,028h,012h,029h,0eeh,00fh,063h,020h,0dah	;9902   IF E(1)>99 THEN
	defb 020h,00eh,022h,010h	;990d    4130
	defb 000h
l4100_fin:
l4110:	defw l4110_fin,4110		;9912   4110
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9916   LINE(16,161)-(239,192),0,BF
	defb 000h
l4110_fin:
l4120:	defw l4120_fin,4120		;992c   4120
	defb 089h,020h,00eh,0cah,00dh	;9930   GOTO 3530
	defb 000h
l4120_fin:

; Lo ha destruido: suma sus puntos
l4130:	defw l4130_fin,4130		;9936   4130
	defb 08dh,020h,00eh,01eh,00fh	;993a   GOSUB 3870
	defb 000h
l4130_fin:
l4140:	defw l4140_fin,4140		;9940   4140
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b1h,029h,03ah	;9944   PSET(16,177):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,086h,020h,0eah,096h,092h,09ch,0efh,09ch,0e0h,022h	;994d   PRINT#1,"てきを はかいしました"
	defb 000h
l4140_fin:
;     Has destruido al enemigo
l4150:	defw l4150_fin,4150		;995f   4150
	defb 0c2h,028h,00fh,010h,02ch,00fh,0b9h,029h,03ah	;9963   PSET(16,185):
	defb 091h,023h,012h,02ch,022h,0ceh,0dfh,0b2h,0ddh,0c4h,096h,0deh,022h,0f1h,0ffh,093h,028h,045h,028h,013h,029h,029h,0f1h,022h	;996c   PRINT#1,"ホ゜イントか゛"+STR$(E(2))+"ふえます"
	defb 0ech,094h,0efh,09dh,022h	;9984
	defb 000h
l4150_fin:
;     Ganas
;     puntos
l4160:	defw l4160_fin,4160		;998a   4160
	defb 048h,028h,00fh,00bh,029h,0efh,048h,028h,00fh,00bh,029h,0f1h,045h,028h,013h,029h,03ah	;998e   H(11)=H(11)+E(2):
	defb 08bh,020h,048h,028h,00fh,00bh,029h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;999f   IF H(11)>99999 THEN
	defb 020h,048h,028h,00fh,00bh,029h,0efh,01dh,045h,099h,099h,090h	;99ae    H(11)=99999
	defb 000h
l4160_fin:
l4165:	defw l4165_fin,4165		;99bb   4165
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,028h,029h,03ah	;99bf   PSET(200,40):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,048h,028h,00fh,00bh,029h	;99c8   PRINT#1,USING"#####";H(11)
	defb 000h
l4165_fin:
l4170:	defw l4170_fin,4170		;99db   4170
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;99df   FOR I=1 TO 100:
	defb 083h	;99ea   NEXT
	defb 000h
l4170_fin:
l4180:	defw l4180_fin,4180		;99ec   4180
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;99f0   LINE(16,161)-(239,192),0,BF
	defb 000h
l4180_fin:

; Tras el tercero, al barco
l4185:	defw l4185_fin,4185		;9a06   4185
	defb 08bh,020h,054h,04ah,0efh,015h,020h,0dah	;9a0a   IF TJ=4 THEN
	defb 020h,00eh,0dch,005h	;9a12    1500
	defb 000h
l4185_fin:

; Suelta algo una vez de cada diez
l4190:	defw l4190_fin,4190		;9a17   4190
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h,03ah	;9a1b   A=INT(RND(1)*100+1):
	defb 08bh,020h,041h,0eeh,00fh,00ah,020h,0dah	;9a2c   IF A>10 THEN
	defb 020h,00eh,024h,004h	;9a34    1060
	defb 000h
l4190_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4200:	defw l4200_fin,4200		;9a39   4200
	defb 042h,041h,0efh,011h,03ah	;9a3d   BA=0:
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9a42   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,09bh,0deh,0fdh,096h,0deh,092h,0e9h,0e5h,096h,0e6h,020h,0b1h,0b2h,0c3h,0d1h,0eah,08fh,099h,0fdh	;9a4b   PRINT#1,"さ゛んか゛いのなかに アイテムはっけん!"
	defb 021h,022h	;9a63
	defb 000h
l4200_fin:
;     Hay algo entre los restos!

; Una vez de cada veinte queda un Naoruze
l4210:	defw l4210_fin,4210		;9a66   4210
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9a6a   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0c5h,0b5h,0d9h,0beh,0deh,0e9h,0f6h,093h,0e3h,0deh,09dh,096h,0deh,020h,096h,092h,09ch,08dh,093h	;9a73   PRINT#1,"ナオルセ゛のようて゛すか゛ かいしゅうしますか?"
	defb 09ch,0efh,09dh,096h,03fh,022h	;9a8b
	defb 000h
l4210_fin:
;     Parece un Naoruze. Lo coges?
l4220:	defw l4220_fin,4220		;9a92   4220
	defb 08dh,020h,00eh,008h,002h,03ah	;9a96   GOSUB 520:
	defb 08dh,020h,00eh,0d6h,001h	;9a9c   GOSUB 470
	defb 000h
l4220_fin:
l4230:	defw l4230_fin,4230		;9aa2   4230
	defb 08bh,020h,059h,0efh,013h,020h,0f7h,020h,054h,033h,0efh,013h,020h,0dah	;9aa6   IF Y=2 OR T3=2 THEN
	defb 020h,00eh,024h,004h	;9ab4    1060
	defb 000h
l4230_fin:

; Una vez de cada veinte queda algo entre los restos: un Sugunaoru o un arma
l4240:	defw l4240_fin,4240		;9ab9   4240
	defb 089h,020h,00eh,0a2h,012h	;9abd   GOTO 4770
	defb 000h
l4240_fin:

; Acierta el enemigo?
l4250:	defw l4250_fin,4250		;9ac3   4250
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,041h,04dh,045h,052h,047h,045h	;9ac7   '●●●● RANDAR DAMERGE
	defb 000h
l4250_fin:
l4260:	defw l4260_fin,4260		;9ade   4260
	defb 041h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,064h,0f1h,012h,029h	;9ae2   A=INT(RND(1)*100+1)
	defb 000h
l4260_fin:
l4270:	defw l4270_fin,4270		;9af3   4270
	defb 08bh,020h,045h,028h,00fh,00eh,029h,0f0h,041h,020h,0dah	;9af7   IF E(14)<A THEN
	defb 020h,00eh,0cch,010h	;9b02    4300
	defb 000h
l4270_fin:
l4280:	defw l4280_fin,4280		;9b07   4280
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9b0b   PSET(16,169):
	defb 091h,023h,012h,02ch,022h,0e3h,097h,0e9h,020h,09ah,093h,099h,0deh,097h,0eah,020h,0eah,09dh,0deh,0fah,0e0h,021h,022h	;9b14   PRINT#1,"てきの こうけ゛きは はす゛れた!"
	defb 000h
l4280_fin:
;     El enemigo ha fallado!
l4290:	defw l4290_fin,4290		;9b2c   4290
	defb 089h,020h,00eh,008h,011h	;9b30   GOTO 4360
	defb 000h
l4290_fin:

; Ruido del golpe
l4300:	defw l4300_fin,4300		;9b36   4300
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;9b3a   _SOUT(&H2D)
	defb 000h
l4300_fin:

; El danio que recibe Randar, segun su defensa. Con 100 % muere
l4305:	defw l4305_fin,4305		;9b45   4305
	defb 044h,032h,0efh,0ffh,085h,028h,028h,045h,028h,014h,029h,0f2h,048h,028h,00fh,00ah,029h,0f3h,0ffh,088h,028h,012h,029h,029h	;9b49   D2=INT((E(3)-H(10)*RND(1))/10)
	defb 0f4h,00fh,00ah,029h	;9b61
	defb 000h
l4305_fin:
l4310:	defw l4310_fin,4310		;9b66   4310
	defb 08bh,020h,044h,032h,0f0h,0efh,012h,020h,0dah	;9b6a   IF D2<=1 THEN
	defb 020h,044h,0efh,012h,03ah	;9b73    D=1:
	defb 089h,020h,00eh,0eah,010h	;9b78   GOTO 4330
	defb 000h
l4310_fin:
l4320:	defw l4320_fin,4320		;9b7e   4320
	defb 044h,0efh,044h,032h,0f1h,0ffh,085h,028h,028h,045h,028h,014h,029h,0f4h,048h,028h,00fh,00ah,029h,029h,0f3h,0ffh,088h,028h	;9b82   D=D2+INT((E(3)/H(10))*RND(1)):
	defb 012h,029h,029h,03ah	;9b9a
	defb 08bh,020h,044h,0eeh,00fh,063h,020h,0dah	;9b9e   IF D>99 THEN
	defb 020h,044h,0efh,00fh,064h	;9ba6    D=100
	defb 000h
l4320_fin:
l4330:	defw l4330_fin,4330		;9bac   4330
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9bb0   PSET(16,169):
	defb 091h,023h,012h,02ch,04eh,041h,024h,0f1h,022h,0eah,022h,0f1h,0ffh,093h,028h,044h,029h,0f1h,022h,025h,0e9h,0c0h,0deh,0d2h	;9bb9   PRINT#1,NA$+"は"+STR$(D)+"%のタ゛メーシ゛!"
	defb 0b0h,0bch,0deh,021h,022h	;9bd1
	defb 000h
l4330_fin:
;     :
;     % de danio
l4340:	defw l4340_fin,4340		;9bd7   4340
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f1h,044h,03ah	;9bdb   H(2)=H(2)+D:
	defb 08bh,020h,048h,028h,013h,029h,0eeh,00fh,063h,020h,0dah	;9be7   IF H(2)>99 THEN
	defb 020h,00eh,0ech,013h	;9bf2    5100
	defb 000h
l4340_fin:
l4350:	defw l4350_fin,4350		;9bf7   4350
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9bfb   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;9c04   PRINT#1,USING"##%";H(2)
	defb 000h
l4350_fin:

; Otra ronda
l4360:	defw l4360_fin,4360		;9c14   4360
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9c18   FOR I=1 TO 100:
	defb 083h	;9c23   NEXT
	defb 000h
l4360_fin:
l4370:	defw l4370_fin,4370		;9c25   4370
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;9c29   LINE(16,161)-(239,192),0,BF
	defb 000h
l4370_fin:
l4380:	defw l4380_fin,4380		;9c3f   4380
	defb 089h,020h,00eh,056h,009h	;9c43   GOTO 2390
	defb 000h
l4380_fin:

; Usar el objeto de curar
l4390:	defw l4390_fin,4390		;9c49   4390
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,055h,053h,045h,020h,04fh,050h,054h,049h,04fh	;9c4d   '●●●● RANDAR USE OPTION
	defb 04eh	;9c65
	defb 000h
l4390_fin:
l4400:	defw l4400_fin,4400		;9c67   4400
	defb 08dh,020h,00eh,0d6h,001h	;9c6b   GOSUB 470
	defb 000h
l4400_fin:
l4410:	defw l4410_fin,4410		;9c71   4410
	defb 08bh,020h,048h,028h,01ah,029h,020h,0dah	;9c75   IF H(9) THEN
	defb 020h,00eh,076h,011h	;9c7d    4470
	defb 000h
l4410_fin:
l4420:	defw l4420_fin,4420		;9c82   4420
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9c86   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,0f3h,08fh,0e3h,092h,0efh,09eh,0fdh,022h	;9c8f   PRINT#1,"オフ゜ションを もっていません"
	defb 000h
l4420_fin:
;     No llevas nada en "opcion"
l4430:	defw l4430_fin,4430		;9ca5   4430
	defb 08bh,020h,042h,041h,020h,0dah	;9ca9   IF BA THEN
	defb 020h,00eh,008h,011h,020h	;9caf    4360 
	defb 03ah,0a1h,020h,00eh,0bch,011h	;9cb4   ELSE 4540
	defb 000h
l4430_fin:

; Gasta uno
l4470:	defw l4470_fin,4470		;9cbb   4470
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a1h,029h,03ah	;9cbf   PSET(16,161):
	defb 091h,023h,012h,02ch,022h,0b5h,0cch,0dfh,0bch,0aeh,0ddh,086h,020h,09ch,0f6h,093h,09ch,0efh,09dh,022h	;9cc8   PRINT#1,"オフ゜ションを しようします"
	defb 000h
l4470_fin:
;     Gastas la opcion
l4480:	defw l4480_fin,4480		;9cdd   4480
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9ce1   FOR I=1 TO 100:
	defb 083h	;9cec   NEXT
	defb 000h
l4480_fin:
l4490:	defw l4490_fin,4490		;9cee   4490
	defb 048h,028h,01ah,029h,0efh,048h,028h,01ah,029h,0f2h,012h,03ah	;9cf2   H(9)=H(9)-1:
	defb 08bh,020h,048h,028h,01ah,029h,0efh,011h,020h,0dah	;9cfe   IF H(9)=0 THEN
	defb 020h,00eh,0a8h,011h	;9d08    4520
	defb 000h
l4490_fin:
l4500:	defw l4500_fin,4500		;9d0d   4500
	defb 0c2h,028h,00fh,0e0h,02ch,00fh,060h,029h,03ah	;9d11   PSET(224,96):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,022h,03bh,048h,028h,01ah,029h	;9d1a   PRINT#1,USING"##";H(9)
	defb 000h
l4500_fin:
l4510:	defw l4510_fin,4510		;9d29   4510
	defb 089h,020h,00eh,0a2h,012h	;9d2d   GOTO 4770
	defb 000h
l4510_fin:
l4520:	defw l4520_fin,4520		;9d33   4520
	defb 0afh,028h,00fh,0a0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,067h,029h,02ch,011h,02ch,042h,046h,03ah	;9d37   LINE(160,96)-(247,103),0,BF:
	defb 0c2h,028h,00fh,0a0h,02ch,00fh,060h,029h,03ah	;9d4d   PSET(160,96):
	defb 091h,023h,012h,02ch,022h,0e5h,09ch,022h	;9d56   PRINT#1,"なし"
	defb 000h
l4520_fin:
;     Nada
l4530:	defw l4530_fin,4530		;9d5f   4530
	defb 089h,020h,00eh,09eh,011h	;9d63   GOTO 4510
	defb 000h
l4530_fin:

; A la nave
l4540:	defw l4540_fin,4540		;9d69   4540
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;9d6d   FOR I=1 TO 100:
	defb 083h,03ah	;9d78   NEXT:
	defb 089h,020h,00eh,05eh,001h	;9d7a   GOTO 350
	defb 000h
l4540_fin:
l4770:	defw l4770_fin,4770		;9d80   4770
	defb 03ah,08fh,0e6h,085h,085h,020h,0c5h,0b5h,0d9h,0beh,0deh,021h,021h	;9d84   '●● ナオルセ゛!!
	defb 000h
l4770_fin:
l4780:	defw l4780_fin,4780		;9d92   4780
	defb 041h,0efh,048h,028h,013h,029h	;9d96   A=H(2)
	defb 000h
l4780_fin:
l4790:	defw l4790_fin,4790		;9d9d   4790
	defb 08bh,020h,048h,028h,013h,029h,0efh,011h,020h,0dah	;9da1   IF H(2)=0 THEN
	defb 020h,00eh,0d4h,012h	;9dab    4820
	defb 000h
l4790_fin:
l4800:	defw l4800_fin,4800		;9db0   4800
	defb 048h,028h,013h,029h,0efh,048h,028h,013h,029h,0f2h,016h,03ah	;9db4   H(2)=H(2)-5:
	defb 08bh,020h,048h,028h,013h,029h,0f0h,012h,020h,0dah	;9dc0   IF H(2)<1 THEN
	defb 020h,048h,028h,013h,029h,0efh,011h	;9dca    H(2)=0
	defb 000h
l4800_fin:
l4810:	defw l4810_fin,4810		;9dd2   4810
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,02ch,011h,03ah	;9dd6   PSET(200,32),0:
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h,03ah	;9de1   PRINT#1,USING"##%";H(2):
	defb 089h,020h,00eh,0b6h,012h	;9df1   GOTO 4790
	defb 000h
l4810_fin:
l4820:	defw l4820_fin,4820		;9df7   4820
	defb 0c2h,028h,00fh,010h,02ch,00fh,0a9h,029h,03ah	;9dfb   PSET(16,169):
	defb 091h,023h,012h,02ch,0ffh,083h,028h,0ffh,093h,028h,041h,029h,02ch,013h,02ch,013h,029h,0f1h,022h,025h,0eeh,0e4h,0deh,020h	;9e04   PRINT#1,MID$(STR$(A),2,2)+"%ほと゛ しゅうりて゛きました"
	defb 09ch,08dh,093h,0f8h,0e3h,0deh,097h,0efh,09ch,0e0h,022h	;9e1c
	defb 000h
l4820_fin:
;     % reparado

; Al enemigo, si se estaba en combate; si no, al menu
l4830:	defw l4830_fin,4830		;9e28   4830
	defb 08bh,020h,042h,041h,0efh,012h,020h,0dah	;9e2c   IF BA=1 THEN
	defb 020h,044h,0efh,011h,03ah	;9e34    D=0:
	defb 089h,020h,00eh,0f0h,00fh,020h	;9e39   GOTO 4080 
	defb 03ah,0a1h,020h,00eh,024h,004h	;9e3f   ELSE 1060
	defb 000h
l4830_fin:

; Randar muere: treinta explosiones, y al programa OVER
l5100:	defw l5100_fin,5100		;9e46   5100
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04eh,044h,041h,052h,020h,044h,045h,041h,044h,021h,021h	;9e4a   '●●●● RANDAR DEAD!!
	defb 000h
l5100_fin:
l5110:	defw l5110_fin,5110		;9e60   5110
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;9e64   PSET(200,32):
	defb 091h,023h,012h,02ch,022h,031h,030h,030h,025h,022h	;9e6d   PRINT#1,"100%"
	defb 000h
l5110_fin:
l5120:	defw l5120_fin,5120		;9e78   5120
	defb 0bdh,0efh,028h,011h,02ch,016h,02ch,011h,02ch,011h,029h,03ah	;9e7c   COLOR=(0,5,0,0):
	defb 0bdh,0efh,028h,00fh,00fh,02ch,016h,02ch,011h,02ch,011h,029h	;9e88   COLOR=(15,5,0,0)
	defb 000h
l5120_fin:
l5130:	defw l5130_fin,5130		;9e95   5130
	defb 082h,020h,04ah,0efh,012h,020h,0d9h,020h,00fh,01eh	;9e99   FOR J=1 TO 30
	defb 000h
l5130_fin:
l5140:	defw l5140_fin,5140		;9ea4   5140
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,01eh,029h,03ah	;9ea8   X=INT(RND(1)*30):
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,014h,029h	;9eb7   Y=INT(RND(1)*20)
	defb 000h
l5140_fin:
l5150:	defw l5150_fin,5150		;9ec6   5150
	defb 0d6h,028h,058h,0f3h,019h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f3h,019h,0f1h,00fh,037h	;9eca   COPY(X*8+24,Y*8+32)-(X*8+55,Y*8+63),0 TO (112,80),1
	defb 02ch,059h,0f3h,019h,0f1h,00fh,03fh,029h,02ch,011h,020h,0d9h,020h,028h,00fh,070h,02ch,00fh,050h,029h,02ch,012h	;9ee2
	defb 000h
l5150_fin:
l5160:	defw l5160_fin,5160		;9ef9   5160
	defb 058h,0efh,058h,0f3h,019h,0f1h,00fh,018h,03ah	;9efd   X=X*8+24:
	defb 059h,0efh,059h,0f3h,019h,0f1h,00fh,020h,03ah	;9f06   Y=Y*8+32:
	defb 08dh,020h,00eh,05ch,00dh	;9f0f   GOSUB 3420
	defb 000h
l5160_fin:
l5170:	defw l5170_fin,5170		;9f15   5170
	defb 083h	;9f19   NEXT
	defb 000h
l5170_fin:
l5175:	defw l5175_fin,5175		;9f1b   5175
	defb 05fh,053h,04fh,055h,054h,028h,00ch,028h,000h,029h,03ah	;9f1f   _SOUT(&H28):
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,0d0h,007h,03ah	;9f2a   FOR I=1 TO 2000:
	defb 083h	;9f36   NEXT
	defb 000h
l5175_fin:
l5176:	defw l5176_fin,5176		;9f38   5176
	defb 05fh,043h,04ch,052h,053h,044h	;9f3c   _CLRSD
	defb 000h
l5176_fin:
l5180:	defw l5180_fin,5180		;9f43   5180
	defb 08ah,020h,022h,04fh,056h,045h,052h,02eh,042h,041h,053h,022h	;9f47   RUN "OVER.BAS"
	defb 000h
l5180_fin:

; La partida, al disco de la memoria
l5500:	defw l5500_fin,5500		;9f54   5500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,053h,041h,056h,045h	;9f58   '●●●● RAM DISK SAVE
	defb 000h
l5500_fin:
l5510:	defw l5510_fin,5510		;9f6e   5510
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,09ch,0b3h,020h,041h,053h,023h	;9f72   OPEN "MEM:RAN.DAT" FOR OUTPUT AS#2
	defb 013h	;9f8a
	defb 000h
l5510_fin:
l5520:	defw l5520_fin,5520		;9f8c   5520
	defb 091h,023h,013h,02ch,04eh,041h,024h	;9f90   PRINT#2,NA$
	defb 000h
l5520_fin:
l5530:	defw l5530_fin,5530		;9f98   5530
	defb 091h,023h,013h,02ch,048h,028h,012h,029h,03bh,048h,028h,013h,029h,03bh,048h,028h,014h,029h,03bh,048h,028h,015h,029h,03bh	;9f9c   PRINT#2,H(1);H(2);H(3);H(4);H(5);H(6);H(7);H(8);H(9)
	defb 048h,028h,016h,029h,03bh,048h,028h,017h,029h,03bh,048h,028h,018h,029h,03bh,048h,028h,019h,029h,03bh,048h,028h,01ah,029h	;9fb4
	defb 000h
l5530_fin:
l5540:	defw l5540_fin,5540		;9fcd   5540
	defb 091h,023h,013h,02ch,048h,028h,00fh,00ah,029h,03bh,048h,028h,00fh,00bh,029h,03bh,048h,028h,00fh,00ch,029h,03bh,048h,028h	;9fd1   PRINT#2,H(10);H(11);H(12);H(13);H(14);H(15);H(16);H(17)
	defb 00fh,00dh,029h,03bh,048h,028h,00fh,00eh,029h,03bh,048h,028h,00fh,00fh,029h,03bh,048h,028h,00fh,010h,029h,03bh,048h,028h	;9fe9
	defb 00fh,011h,029h	;a001
	defb 000h
l5540_fin:
l5550:	defw l5550_fin,5550		;a005   5550
	defb 091h,023h,013h,02ch,048h,028h,00fh,012h,029h,03bh,048h,028h,00fh,013h,029h,03bh,048h,028h,00fh,014h,029h,03bh,048h,028h	;a009   PRINT#2,H(18);H(19);H(20);H(21);H(22);H(23);H(24);H(25)
	defb 00fh,015h,029h,03bh,048h,028h,00fh,016h,029h,03bh,048h,028h,00fh,017h,029h,03bh,048h,028h,00fh,018h,029h,03bh,048h,028h	;a021
	defb 00fh,019h,029h	;a039
	defb 000h
l5550_fin:
l5560:	defw l5560_fin,5560		;a03d   5560
	defb 091h,023h,013h,02ch,048h,028h,00fh,01ah,029h,03bh,048h,028h,00fh,01bh,029h,03bh,048h,028h,00fh,01ch,029h,03bh,048h,028h	;a041   PRINT#2,H(26);H(27);H(28);H(29);H(30);H(31);H(32);H(33)
	defb 00fh,01dh,029h,03bh,048h,028h,00fh,01eh,029h,03bh,048h,028h,00fh,01fh,029h,03bh,048h,028h,00fh,020h,029h,03bh,048h,028h	;a059
	defb 00fh,021h,029h	;a071
	defb 000h
l5560_fin:
l5570:	defw l5570_fin,5570		;a075   5570
	defb 091h,023h,013h,02ch,054h,031h,03bh,054h,032h,03bh,04dh,034h	;a079   PRINT#2,T1;T2;M4
	defb 000h
l5570_fin:
l5580:	defw l5580_fin,5580		;a086   5580
	defb 0b4h,020h,023h,013h	;a08a   CLOSE #2
	defb 000h
l5580_fin:

; De vuelta al espacio
l5590:	defw l5590_fin,5590		;a08f   5590
	defb 08ah,020h,022h,053h,050h,041h,043h,045h,031h,02eh,042h,041h,053h,022h	;a093   RUN "SPACE1.BAS"
	defb 000h
l5590_fin:

; Lee la partida del disco de la memoria
l5600:	defw l5600_fin,5600		;a0a2   5600
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,052h,041h,04dh,020h,044h,049h,053h,04bh,020h,052h,045h,041h,044h	;a0a6   '●●●● RAM DISK READ
	defb 000h
l5600_fin:
l5610:	defw l5610_fin,5610		;a0bc   5610
	defb 0b0h,020h,022h,04dh,045h,04dh,03ah,052h,041h,04eh,02eh,044h,041h,054h,022h,020h,082h,020h,085h,020h,041h,053h,023h,013h	;a0c0   OPEN "MEM:RAN.DAT" FOR INPUT AS#2
	defb 000h
l5610_fin:
l5620:	defw l5620_fin,5620		;a0d9   5620
	defb 085h,023h,013h,02ch,04eh,041h,024h	;a0dd   INPUT#2,NA$
	defb 000h
l5620_fin:
l5630:	defw l5630_fin,5630		;a0e5   5630
	defb 085h,023h,013h,02ch,048h,028h,012h,029h,02ch,048h,028h,013h,029h,02ch,048h,028h,014h,029h,02ch,048h,028h,015h,029h,02ch	;a0e9   INPUT#2,H(1),H(2),H(3),H(4),H(5),H(6),H(7),H(8),H(9)
	defb 048h,028h,016h,029h,02ch,048h,028h,017h,029h,02ch,048h,028h,018h,029h,02ch,048h,028h,019h,029h,02ch,048h,028h,01ah,029h	;a101
	defb 000h
l5630_fin:
l5640:	defw l5640_fin,5640		;a11a   5640
	defb 085h,023h,013h,02ch,048h,028h,00fh,00ah,029h,02ch,048h,028h,00fh,00bh,029h,02ch,048h,028h,00fh,00ch,029h,02ch,048h,028h	;a11e   INPUT#2,H(10),H(11),H(12),H(13),H(14),H(15),H(16),H(17)
	defb 00fh,00dh,029h,02ch,048h,028h,00fh,00eh,029h,02ch,048h,028h,00fh,00fh,029h,02ch,048h,028h,00fh,010h,029h,02ch,048h,028h	;a136
	defb 00fh,011h,029h	;a14e
	defb 000h
l5640_fin:
l5650:	defw l5650_fin,5650		;a152   5650
	defb 085h,023h,013h,02ch,048h,028h,00fh,012h,029h,02ch,048h,028h,00fh,013h,029h,02ch,048h,028h,00fh,014h,029h,02ch,048h,028h	;a156   INPUT#2,H(18),H(19),H(20),H(21),H(22),H(23),H(24),H(25)
	defb 00fh,015h,029h,02ch,048h,028h,00fh,016h,029h,02ch,048h,028h,00fh,017h,029h,02ch,048h,028h,00fh,018h,029h,02ch,048h,028h	;a16e
	defb 00fh,019h,029h	;a186
	defb 000h
l5650_fin:
l5660:	defw l5660_fin,5660		;a18a   5660
	defb 085h,023h,013h,02ch,048h,028h,00fh,01ah,029h,02ch,048h,028h,00fh,01bh,029h,02ch,048h,028h,00fh,01ch,029h,02ch,048h,028h	;a18e   INPUT#2,H(26),H(27),H(28),H(29),H(30),H(31),H(32),H(33)
	defb 00fh,01dh,029h,02ch,048h,028h,00fh,01eh,029h,02ch,048h,028h,00fh,01fh,029h,02ch,048h,028h,00fh,020h,029h,02ch,048h,028h	;a1a6
	defb 00fh,021h,029h	;a1be
	defb 000h
l5660_fin:

; Los mandos y el planeta
l5670:	defw l5670_fin,5670		;a1c2   5670
	defb 085h,023h,013h,02ch,054h,031h,02ch,054h,032h,02ch,04dh,034h	;a1c6   INPUT#2,T1,T2,M4
	defb 000h
l5670_fin:

; Lee la partida del disco de la memoria
l5680:	defw l5680_fin,5680		;a1d3   5680
	defb 0b4h,020h,023h,013h	;a1d7   CLOSE #2
	defb 000h
l5680_fin:
l5690:	defw l5690_fin,5690		;a1dc   5690
	defb 08eh	;a1e0   RETURN
	defb 000h
l5690_fin:

; Valkyrie, capitan de los piratas, da las gracias
l5700:	defw l5700_fin,5700		;a1e2   5700
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0cah,0deh,0d9h,0b7h,0d8h,0b0h	;a1e6   '●●●● ハ゛ルキリー
	defb 000h
l5700_fin:
l5705:	defw l5705_fin,5705		;a1f5   5705
	defb 08dh,020h,00eh,06ch,020h,03ah	;a1f9   GOSUB 8300:
	defb 05fh,053h,04fh,055h,054h,028h,018h,02ch,011h,029h	;a1ff   _SOUT(7,0)
	defb 000h
l5705_fin:
l5710:	defw l5710_fin,5710		;a20a   5710
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01fh	;a20e   FOR I=0 TO 31
	defb 000h
l5710_fin:
l5720:	defw l5720_fin,5720		;a219   5720
	defb 0d6h,028h,00fh,0d0h,02ch,049h,0f3h,013h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f3h,013h,0f1h,012h,029h,02ch,014h,020h,0d9h	;a21d   COPY(208,I*2)-(255,I*2+1),3 TO (48,48+I*2),0
	defb 020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;a235
	defb 000h
l5720_fin:
l5730:	defw l5730_fin,5730		;a244   5730
	defb 083h	;a248   NEXT
	defb 000h
l5730_fin:
l5740:	defw l5740_fin,5740		;a24a   5740
	defb 042h,024h,0efh,022h,0fch,0e0h,09ch,0eah,020h,093h,0e1h,08dh,093h,096h,092h,09fh,0deh,098h,0e0h,092h,0e1h,08eh,093h,0e9h	;a24e   B$="わたしは うちゅうかいそ゛くたいちょうの ハ゛ルキリー。E":
	defb 020h,0cah,0deh,0d9h,0b7h,0d8h,0b0h,0a1h,045h,022h,03ah	;a266
	defb 08dh,020h,00eh,008h,007h	;a271   GOSUB 1800
	defb 000h
l5740_fin:
;     Soy Valkyrie, capitan de los piratas del espacio.
l5750:	defw l5750_fin,5750		;a277   5750
	defb 042h,024h,0efh,022h,0d3h,0cbh,0deh,0d9h,0cah,0dfh,0b0h,0ddh,0c2h,086h,020h,0e0h,095h,09ch,0e3h,098h,0fah,0e3h,020h,091h	;a27b   B$="モヒ゛ルハ゜ーンツを たおしてくれて ありか゛とう。Rほんとうに たすかったよ。E"
	defb 0f8h,096h,0deh,0e4h,093h,0a1h,052h,0eeh,0fdh,0e4h,093h,0e6h,020h,0e0h,09dh,096h,08fh,0e0h,0f6h,0a1h,045h,022h	;a293
	defb 000h
l5750_fin:
;     Gracias por acabar con los Mobile Pants. / Nos has salvado de verdad.
l5755:	defw l5755_fin,5755		;a2aa   5755
	defb 051h,0efh,012h,03ah	;a2ae   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;a2b2   X=16:
	defb 059h,0efh,00fh,0a9h,03ah	;a2b7   Y=169:
	defb 08dh,020h,00eh,01ch,007h	;a2bc   GOSUB 1820
	defb 000h
l5755_fin:
l5760:	defw l5760_fin,5760		;a2c2   5760
	defb 08dh,020h,00eh,064h,019h	;a2c6   GOSUB 6500
	defb 000h
l5760_fin:

; Arregla todo el danio
l5770:	defw l5770_fin,5770		;a2cc   5770
	defb 042h,024h,0efh,022h,091h,0fdh,0e0h,0eah,020h,095h,0fah,0e0h,0e1h,0e9h,020h,092h,0e9h,0e1h,0e9h,095h,0fdh,09ch,0deh,0fdh	;a2d0   B$="あんたは おれたちの いのちのおんし゛んた゛。Rモヒ゛ルシャーツをしゅうりするから、Rそれまて゛ やすんて゛いてくれ。E"
	defb 0e0h,0deh,0a1h,052h,0d3h,0cbh,0deh,0d9h,0bch,0ach,0b0h,0c2h,086h,09ch,08dh,093h,0f8h,09dh,0f9h,096h,0f7h,0a4h,052h,09fh	;a2e8
	defb 0fah,0efh,0e3h,0deh,020h,0f4h,09dh,0fdh,0e3h,0deh,092h,0e3h,098h,0fah,0a1h,045h,022h	;a300
	defb 000h
l5770_fin:
;     Te debemos la vida. / Te vamos a reparar el Mobile Shirts: / mientras tanto, descansa.
l5780:	defw l5780_fin,5780		;a312   5780
	defb 08dh,020h,00eh,008h,007h,03ah	;a316   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a31c   GOSUB 6500
	defb 000h
l5780_fin:
l5790:	defw l5790_fin,5790		;a322   5790
	defb 048h,028h,013h,029h,0efh,011h,03ah	;a326   H(2)=0:
	defb 0c2h,028h,00fh,0c8h,02ch,00fh,020h,029h,03ah	;a32d   PSET(200,32):
	defb 091h,023h,012h,02ch,0e4h,022h,023h,023h,025h,022h,03bh,048h,028h,013h,029h	;a336   PRINT#1,USING"##%";H(2)
	defb 000h
l5790_fin:

; Le preguntas por una medicina para los ojos caidos: la tiene la reina de Shizukani
l5800:	defw l5800_fin,5800		;a346   5800
	defb 042h,024h,0efh,022h,0e0h,092h,0e1h,08eh,093h,0a1h,020h,031h,0e2h,097h,097h,0e0h,092h,09ah,0e4h,096h,0deh,020h,091h,0f9h	;a34a   B$="たいちょう。 1つききたいことか゛ あるんた゛か゛、Rめか゛たれさか゛るひ゛ょうきによくきくRクスリをしらないか?E"
	defb 0fdh,0e0h,0deh,096h,0deh,0a4h,052h,0f2h,096h,0deh,0e0h,0fah,09bh,096h,0deh,0f9h,0ebh,0deh,08eh,093h,097h,0e6h,0f6h,098h	;a362
	defb 097h,098h,052h,0b8h,0bdh,0d8h,086h,09ch,0f7h,0e5h,092h,096h,03fh,045h,022h	;a37a
	defb 000h
l5800_fin:
;     Capitan, queria preguntarle una cosa. / Sabe de alguna medicina para la / enfermedad de los ojos caidos?
l5810:	defw l5810_fin,5810		;a38a   5810
	defb 08dh,020h,00eh,008h,007h	;a38e   GOSUB 1800
	defb 000h
l5810_fin:
l5815:	defw l5815_fin,5815		;a394   5815
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,02ch,011h,029h	;a398   _SOUT(&HE,0)
	defb 000h
l5815_fin:
l5820:	defw l5820_fin,5820		;a3a5   5820
	defb 042h,024h,0efh,022h,0bch,0bdh,0deh,0b6h,032h,09eh,092h,096h,0deh,020h,09ah,0fah,0e6h,096h,096h,08fh,0e3h,092h,0f9h,0f7h	;a3a9   B$="シス゛カ2せいか゛ これにかかっているらしいんた゛。E"
	defb 09ch,092h,0fdh,0e0h,0deh,0a1h,045h,022h	;a3c1
	defb 000h
l5820_fin:
;     Dicen que la tiene Shizuka II.
l5825:	defw l5825_fin,5825		;a3ca   5825
	defb 051h,0efh,012h,03ah	;a3ce   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;a3d2   X=16:
	defb 059h,0efh,00fh,0b9h,03ah	;a3d7   Y=185:
	defb 08dh,020h,00eh,01ch,007h,03ah	;a3dc   GOSUB 1820:
	defb 08dh,020h,00eh,064h,019h	;a3e2   GOSUB 6500
	defb 000h
l5825_fin:

; No hay medicina que valga, pero da su colgante. Shizuka es su hermana
l5830:	defw l5830_fin,5830		;a3e8   5830
	defb 042h,024h,0efh,022h,09fh,093h,096h,0a4h,09fh,093h,092h,093h,0b8h,0bdh,0d8h,086h,020h,09bh,096h,0deh,09ch,0e3h,092h,0f9h	;a3ec   B$="そうか、そういうクスリを さか゛しているのか。Rた゛か゛、と゛んなクスリて゛もなおすことは て゛きない。E"
	defb 0e9h,096h,0a1h,052h,0e0h,0deh,096h,0deh,0a4h,0e4h,0deh,0fdh,0e5h,0b8h,0bdh,0d8h,0e3h,0deh,0f3h,0e5h,095h,09dh,09ah,0e4h	;a404
	defb 0eah,020h,0e3h,0deh,097h,0e5h,092h,0a1h,045h,022h	;a41c
	defb 000h
l5830_fin:
;     Ya, buscas una medicina. / Pero no hay ninguna que la cure.
l5835:	defw l5835_fin,5835		;a427   5835
	defb 08dh,020h,00eh,008h,007h,03ah	;a42b   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a431   GOSUB 6500
	defb 000h
l5835_fin:
l5840:	defw l5840_fin,5840		;a437   5840
	defb 042h,024h,0efh,022h,09ah,0e9h,0cdh,0dfh,0ddh,0c0h,0deh,0ddh,0c4h,086h,020h,0fch,0e0h,09dh,096h,0f7h,0a4h,0bch,0bdh,0deh	;a43b   B$="このヘ゜ンタ゛ントを わたすから、シス゛カを・・・Rシス゛カを たすけてやってくれ。E"
	defb 0b6h,086h,0a5h,0a5h,0a5h,052h,0bch,0bdh,0deh,0b6h,086h,020h,0e0h,09dh,099h,0e3h,0f4h,08fh,0e3h,098h,0fah,0a1h,045h,022h	;a453
	defb 000h
l5840_fin:
;     Te doy este colgante: / salva a Shizuka...
l5845:	defw l5845_fin,5845		;a46c   5845
	defb 08dh,020h,00eh,008h,007h,03ah	;a470   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a476   GOSUB 6500
	defb 000h
l5845_fin:
l5850:	defw l5850_fin,5850		;a47c   5850
	defb 042h,024h,0efh,022h,0e5h,0a4h,0e5h,09eh,0deh,020h,0e0h,092h,0e1h,08eh,093h,0eah,020h,09fh,0fdh,0e5h,09ah,0e4h,086h,09ch	;a480   B$="な、なせ゛ たいちょうは そんなことをしっているんた゛?E"
	defb 08fh,0e3h,092h,0f9h,0fdh,0e0h,0deh,03fh,045h,022h	;a498
	defb 000h
l5850_fin:
;     C-como sabe usted todo eso?
l5855:	defw l5855_fin,5855		;a4a3   5855
	defb 08dh,020h,00eh,008h,007h,03ah	;a4a7   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a4ad   GOSUB 6500
	defb 000h
l5855_fin:
l5856:	defw l5856_fin,5856		;a4b3   5856
	defb 042h,024h,0efh,022h,0bch,0bdh,0deh,0b6h,0eah,0a4h,0bch,0bdh,0deh,0b6h,032h,09eh,092h,0eah,020h,095h,0fah,0e9h,092h,0f3h	;a4b7   B$="シス゛カは、シス゛カ2せいは おれのいもうとた゛。E"
	defb 093h,0e4h,0e0h,0deh,0a1h,045h,022h	;a4cf
	defb 000h
l5856_fin:
;     Shizuka, Shizuka II, es mi hermana pequenia.
l5857:	defw l5857_fin,5857		;a4d7   5857
	defb 08dh,020h,00eh,008h,007h	;a4db   GOSUB 1800
	defb 000h
l5857_fin:

; Un pirata no puede presentarse en un castillo: que vayas tu
l5860:	defw l5860_fin,5860		;a4e1   5860
	defb 042h,024h,0efh,022h,096h,092h,09fh,0deh,098h,096h,097h,0deh,08eh,093h,0e9h,095h,0fah,096h,0deh,0a4h,0e9h,09ah,0e9h,09ah	;a4e5   B$="かいそ゛くかき゛ょうのおれか゛、のこのことRしろへ いくわけにはいかねえ。E"
	defb 0e4h,052h,09ch,0fbh,0edh,020h,092h,098h,0fch,099h,0e6h,0eah,092h,096h,0e8h,094h,0a1h,045h,022h	;a4fd
	defb 000h
l5860_fin:
;     Siendo pirata no me puedo presentar / en el castillo como si nada.
l5865:	defw l5865_fin,5865		;a511   5865
	defb 051h,0efh,012h,03ah	;a515   Q=1:
	defb 058h,0efh,00fh,010h,03ah	;a519   X=16:
	defb 059h,0efh,00fh,0a9h,03ah	;a51e   Y=169:
	defb 08dh,020h,00eh,01ch,007h,03ah	;a523   GOSUB 1820:
	defb 08dh,020h,00eh,064h,019h	;a529   GOSUB 6500
	defb 000h
l5865_fin:
l5870:	defw l5870_fin,5870		;a52f   5870
	defb 042h,024h,0efh,022h,0e0h,0e9h,0f1h,0a4h,0bch,0bdh,0deh,0b6h,086h,020h,0e0h,09dh,099h,0e3h,098h,0fah,0a1h,052h,0cdh,0dfh	;a533   B$="たのむ、シス゛カを たすけてくれ。Rヘ゜ンタ゛ントをあけ゛れは゛、すく゛になおるた゛ろう。E"
	defb 0ddh,0c0h,0deh,0ddh,0c4h,086h,091h,099h,0deh,0fah,0eah,0deh,0a4h,09dh,098h,0deh,0e6h,0e5h,095h,0f9h,0e0h,0deh,0fbh,093h	;a54b
	defb 0a1h,045h,022h	;a563
	defb 000h
l5870_fin:
;     Por favor, salva a Shizuka. / Si le das el colgante se curara enseguida.
l5880:	defw l5880_fin,5880		;a567   5880
	defb 08dh,020h,00eh,008h,007h,03ah	;a56b   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a571   GOSUB 6500
	defb 000h
l5880_fin:
l5890:	defw l5890_fin,5890		;a577   5890
	defb 042h,024h,0efh,022h,0fch,096h,08fh,0e0h,0a1h,020h,09fh,0e9h,09ch,09ah,0deh,0e4h,0a4h,0ebh,097h,093h,099h,0e0h,09eh,0deh	;a57b   B$="わかった。 そのしこ゛と、ひきうけたせ゛!E"
	defb 021h,045h,022h	;a593
	defb 000h
l5890_fin:
;     De acuerdo. Yo me encargo!

; Escribe la frase
l5895:	defw l5895_fin,5895		;a597   5895
	defb 08dh,020h,00eh,008h,007h	;a59b   GOSUB 1800
	defb 000h
l5895_fin:

; El colgante real
l5900:	defw l5900_fin,5900		;a5a1   5900
	defb 0d6h,020h,022h,049h,054h,045h,04dh,02eh,042h,047h,022h,020h,0d9h,020h,028h,011h,02ch,011h,029h,02ch,013h	;a5a5   COPY "ITEM.BG" TO (0,0),2
	defb 000h
l5900_fin:
l5901:	defw l5901_fin,5901		;a5bb   5901
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,00fh,02ch,00fh,00fh,029h,02ch,013h,020h,0d9h,020h,028h,00fh,0a8h,02ch,00fh	;a5bf   COPY(0,0)-(15,15),2 TO (168,112),0
	defb 070h,029h,02ch,011h	;a5d7
	defb 000h
l5901_fin:
l5902:	defw l5902_fin,5902		;a5dc   5902
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ch,000h,029h	;a5e0   _SOUT(&HC)
	defb 000h
l5902_fin:
l5905:	defw l5905_fin,5905		;a5eb   5905
	defb 048h,028h,00fh,014h,029h,0efh,012h,03ah	;a5ef   H(20)=1:
	defb 08dh,020h,00eh,064h,019h	;a5f7   GOSUB 6500
	defb 000h
l5905_fin:

; Y al espacio
l5910:	defw l5910_fin,5910		;a5fd   5910
	defb 042h,024h,0efh,022h,095h,0fah,0e6h,0e3h,0deh,097h,0f9h,0e9h,0eah,020h,09ah,0fah,098h,0f7h,092h,0e0h,0deh,0a1h,052h,0bch	;a601   B$="おれにて゛きるのは これくらいた゛。Rシス゛カを たのんた゛そ゛。E"
	defb 0bdh,0deh,0b6h,086h,020h,0e0h,0e9h,0fdh,0e0h,0deh,09fh,0deh,0a1h,045h,022h	;a619
	defb 000h
l5910_fin:
;     No puedo hacer mas. / Cuida de Shizuka.
l5920:	defw l5920_fin,5920		;a629   5920
	defb 08dh,020h,00eh,008h,007h,03ah	;a62d   GOSUB 1800:
	defb 08dh,020h,00eh,064h,019h	;a633   GOSUB 6500
	defb 000h
l5920_fin:
l5930:	defw l5930_fin,5930		;a639   5930
	defb 082h,020h,049h,0efh,00fh,01fh,020h,0d9h,020h,011h,020h,0dch,020h,0f2h,012h	;a63d   FOR I=31 TO 0 STEP -1
	defb 000h
l5930_fin:
l5940:	defw l5940_fin,5940		;a64d   5940
	defb 0d6h,028h,00fh,020h,02ch,00fh,018h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,04fh,02ch,00fh,018h,0f1h,049h,0f3h,013h,0f1h	;a651   COPY(32,24+I*2)-(79,24+I*2+1),3 TO (48,48+I*2),0
	defb 012h,029h,02ch,014h,020h,0d9h,020h,028h,00fh,030h,02ch,00fh,030h,0f1h,049h,0f3h,013h,029h,02ch,011h	;a669
	defb 000h
l5940_fin:
l5950:	defw l5950_fin,5950		;a67e   5950
	defb 083h	;a682   NEXT
	defb 000h
l5950_fin:

; Baja la musica poco a poco
l5960:	defw l5960_fin,5960		;a684   5960
	defb 08dh,020h,00eh,06ch,020h	;a688   GOSUB 8300
	defb 000h
l5960_fin:

; En el barco pirata Valkyrie arregla todo el danio gratis
l6000:	defw l6000_fin,6000		;a68e   6000
	defb 089h,020h,00eh,07ch,015h	;a692   GOTO 5500
	defb 000h
l6000_fin:

; Espera un boton
l6500:	defw l6500_fin,6500		;a698   6500
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh,020h,0b3h,0aah,0b2h,0c4h	;a69c   '●●●● メッセーシ゛ ウェイト
	defb 000h
l6500_fin:
l6510:	defw l6510_fin,6510		;a6b0   6510
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;a6b4   FOR I=1 TO 100:
	defb 083h	;a6bf   NEXT
	defb 000h
l6510_fin:
l6515:	defw l6515_fin,6515		;a6c1   6515
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;a6c5   IF STRIG(0) OR STRIG(1) THEN
	defb 020h,00eh,082h,019h	;a6d6    6530
	defb 000h
l6515_fin:
l6520:	defw l6520_fin,6520		;a6db   6520
	defb 08bh,020h,0ffh,0a3h,028h,014h,029h,020h,0dah	;a6df   IF STRIG(3) THEN
	defb 020h,00eh,082h,019h,020h	;a6e8    6530 
	defb 03ah,0a1h,020h,00eh,073h,019h	;a6ed   ELSE 6515
	defb 000h
l6520_fin:
l6530:	defw l6530_fin,6530		;a6f4   6530
	defb 0afh,028h,00fh,010h,02ch,00fh,0a1h,029h,0f2h,028h,00fh,0efh,02ch,00fh,0c0h,029h,02ch,011h,02ch,042h,046h	;a6f8   LINE(16,161)-(239,192),0,BF
	defb 000h
l6530_fin:
l6540:	defw l6540_fin,6540		;a70e   6540
	defb 08eh	;a712   RETURN
	defb 000h
l6540_fin:

; Colores y sprites
l8030:	defw l8030_fin,8030		;a714   8030
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,050h,052h,049h,054h,045h,020h,044h,041h,054h,041h	;a718   '●●●● SPRITE DATA
	defb 000h
l8030_fin:
l8040:	defw l8040_fin,8040		;a72c   8040
	defb 084h,020h,030h,02ch,031h,030h,02ch,031h,038h,02ch,031h,043h,02ch,031h,045h,02ch,031h,043h,02ch,031h,038h,02ch,031h,030h	;a730   DATA 0,10,18,1C,1E,1C,18,10
	defb 000h
l8040_fin:
l8050:	defw l8050_fin,8050		;a749   8050
	defb 084h,020h,030h,02ch,033h,043h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,037h,045h,02ch,033h,043h,02ch,030h	;a74d   DATA 0,3C,7E,7E,7E,7E,3C,0
	defb 000h
l8050_fin:

; El sprite de la bala
l8060:	defw l8060_fin,8060		;a765   8060
	defb 084h,020h,030h,02ch,030h,02ch,031h,038h,02ch,033h,043h,02ch,033h,043h,02ch,031h,038h,02ch,030h,02ch,030h	;a769   DATA 0,0,18,3C,3C,18,0,0
	defb 000h
l8060_fin:

; Los tres enemigos: danio, puntos, ataque, defensa, correccion de cada arma, lo que suelta, lo que falla y por donde dispara
l8080:	defw l8080_fin,8080		;a77f   8080
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,04dh,02eh,053h,020h,044h,041h,054h,041h	;a783   '●●●● M.S DATA
	defb 000h
l8080_fin:

; コッフー: 50 puntos, ataque 200, defensa 180, falla el 30 %
l8100:	defw l8100_fin,8100		;a794   8100
	defb 084h,020h,030h,02ch,035h,030h,02ch,032h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,031h,038h,030h,02ch	;a798   DATA 0,50,200,0,0,0,90,180,20,-30,0,0,0,30,        64,71,5
	defb 032h,030h,02ch,02dh,033h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,033h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;a7b0
	defb 036h,034h,02ch,037h,031h,02ch,035h	;a7c8
	defb 000h
l8100_fin:

; トマトーン: 180 puntos, ataque 222 y 250, defensa 260, falla el 20 %
l8110:	defw l8110_fin,8110		;a7d0   8110
	defb 084h,020h,030h,02ch,031h,038h,030h,02ch,032h,032h,032h,02ch,032h,035h,030h,02ch,030h,02ch,030h,02ch,035h,030h,02ch,032h	;a7d4   DATA 0,180,222,250,0,0,50,260,0,0,1,0,0,20,        69,71,5
	defb 036h,030h,02ch,030h,02ch,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;a7ec
	defb 036h,039h,02ch,037h,031h,02ch,035h	;a804
	defb 000h
l8110_fin:

; ヒットリー: 240 puntos, ataque 300, defensa 720, falla el 20 %
l8120:	defw l8120_fin,8120		;a80c   8120
	defb 084h,020h,030h,02ch,032h,034h,030h,02ch,033h,030h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,034h,030h,02ch,037h,032h,030h	;a810   DATA 0,240,300,0,0,0,40,720,20,40,1,0,0,20,        34,88,3
	defb 02ch,032h,030h,02ch,034h,030h,02ch,031h,02ch,030h,02ch,030h,02ch,032h,030h,02ch,020h,020h,020h,020h,020h,020h,020h,020h	;a828
	defb 033h,034h,02ch,038h,038h,02ch,033h	;a840
	defb 000h
l8120_fin:

; Los tres enemigos y sus nombres
l8130:	defw l8130_fin,8130		;a848   8130
	defb 084h,020h,0bah,0afh,0cch,0dfh,0b0h,02ch,0c4h,0cfh,0c4h,0b0h,0ddh,02ch,0cbh,0afh,0c4h,0d8h,0b0h	;a84c   DATA コッフ゜ー,トマトーン,ヒットリー
	defb 000h
l8130_fin:
;     Koppuu ("Vaso")
;     Tomaton
;     Hitrii

; Que dibujo tiene cada espada
l8200:	defw l8200_fin,8200		;a860   8200
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,0bfh,0b0h,0c4h,0deh,020h,0c9h,020h,0b6h,0c0h,0c1h	;a864   '●●●● ソート゛ ノ カタチ
	defb 000h
l8200_fin:
l8210:	defw l8210_fin,8210		;a877   8210
	defb 084h,020h,030h,02ch,031h,02ch,030h,02ch,032h,02ch,031h,02ch,031h,02ch,030h,02ch,030h,02ch,030h,02ch,032h,02ch,031h,02ch	;a87b   DATA 0,1,0,2,1,1,0,0,0,2,1,1,0,1,2,1
	defb 031h,02ch,030h,02ch,031h,02ch,032h,02ch,031h	;a893
	defb 000h
l8210_fin:

; Baja la musica poco a poco y la calla
l8300:	defw l8300_fin,8300		;a89d   8300
	defb 03ah,08fh,0e6h,085h,085h,085h,085h,020h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h	;a8a1   '●●●● SOUND OFF
	defb 000h
l8300_fin:
l8310:	defw l8310_fin,8310		;a8b3   8310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00fh,080h,02ch,00fh,020h,029h	;a8b7   _MGSND(4,128,32)
	defb 000h
l8310_fin:
l8320:	defw l8320_fin,8320		;a8c7   8320
	defb 082h,020h,049h,0efh,012h,020h,0d9h,020h,01ch,058h,002h,03ah	;a8cb   FOR I=1 TO 600:
	defb 083h	;a8d7   NEXT
	defb 000h
l8320_fin:
l8330:	defw l8330_fin,8330		;a8d9   8330
	defb 05fh,043h,04ch,052h,053h,044h	;a8dd   _CLRSD
	defb 000h
l8330_fin:
l8340:	defw l8340_fin,8340		;a8e4   8340
	defb 08eh	;a8e8   RETURN
	defb 000h
l8340_fin:

; No hay mas lineas
	defw 00000h		;a8ea
