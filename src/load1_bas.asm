; RANDAR II - MSX2 (COMPILE, 1989) - LOAD1.BAS: la musica del viaje, y al pueblo donde se guardo, 15 lineas
; Es el fichero LOAD1.BAS. El mismo programa, solo en texto: src/load1.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   M     en que planeta se esta, para saber que pueblo cargar

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Cambia la musica del titulo por la del viaje
l10:	defw l10_fin,10		;8001   10
	defb 092h,020h,01ch,02ch,001h,02ch,00ch,0ffh,096h	;8005   CLEAR 300,&H96FF
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;800f   15
	defb 05fh,04dh,047h,053h,04eh,044h,028h,016h,029h	;8013   _MGSND(5)
	defb 000h
l15_fin:
l20:	defw l20_fin,20		;801d   20
	defb 0cfh,020h,022h,042h,052h,04eh,032h,02dh,031h,02eh,04fh,042h,04ah,022h,02ch,052h	;8021   BLOAD "BRN2-1.OBJ",R
	defb 000h
l20_fin:
l25:	defw l25_fin,25		;8032   25
	defb 092h,020h,00fh,064h,02ch,00ch,000h,0cah	;8036   CLEAR 100,&HCA00
	defb 000h
l25_fin:
l30:	defw l30_fin,30		;803f   30
	defb 05fh,050h,053h,047h,049h,04eh,054h	;8043   _PSGINT
	defb 000h
l30_fin:
l40:	defw l40_fin,40		;804b   40
	defb 092h,020h,00fh,064h,02ch,00ch,000h,0cah	;804f   CLEAR 100,&HCA00
	defb 000h
l40_fin:

; El codigo que borra la ventana
l50:	defw l50_fin,50		;8058   50
	defb 0cfh,020h,022h,044h,045h,04ch,02eh,042h,049h,04eh,022h	;805c   BLOAD "DEL.BIN"
	defb 000h
l50_fin:

; Segun el planeta que dejo apuntado el titulo, a su pueblo
l60:	defw l60_fin,60		;8068   60
	defb 04dh,0efh,0ffh,098h,028h,01ch,000h,001h,0f3h,00fh,080h,029h	;806c   M=VPEEK(256*128)
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8079   70
	defb 095h,020h,04dh,020h,089h,020h,00eh,050h,000h,02ch,00eh,05ah,000h,02ch,00eh,064h,000h,02ch,00eh,06eh,000h,02ch,00eh,078h	;807d   ON M GOTO 80,90,100,110,120,130
	defb 000h,02ch,00eh,082h,000h	;8095
	defb 000h
l70_fin:
l80:	defw l80_fin,80		;809b   80
	defb 08ah,020h,022h,041h,04ch,04bh,02dh,054h,02eh,042h,041h,053h,022h	;809f   RUN "ALK-T.BAS"
	defb 000h
l80_fin:
l90:	defw l90_fin,90		;80ad   90
	defb 08ah,020h,022h,04fh,054h,04fh,02dh,054h,02eh,042h,041h,053h,022h	;80b1   RUN "OTO-T.BAS"
	defb 000h
l90_fin:
l100:	defw l100_fin,100		;80bf   100
	defb 08ah,020h,022h,053h,049h,05ah,02dh,054h,02eh,042h,041h,053h,022h	;80c3   RUN "SIZ-T.BAS"
	defb 000h
l100_fin:
l110:	defw l110_fin,110		;80d1   110
	defb 08ah,020h,022h,04ah,049h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;80d5   RUN "JIN-T.BAS"
	defb 000h
l110_fin:
l120:	defw l120_fin,120		;80e3   120
	defb 08ah,020h,022h,04dh,049h,04bh,02dh,054h,02eh,042h,041h,053h,022h	;80e7   RUN "MIK-T.BAS"
	defb 000h
l120_fin:
l130:	defw l130_fin,130		;80f5   130
	defb 08ah,020h,022h,04eh,041h,04eh,02dh,054h,02eh,042h,041h,053h,022h	;80f9   RUN "NAN-T.BAS"
	defb 000h
l130_fin:

; No hay mas lineas
	defw 00000h		;8107
