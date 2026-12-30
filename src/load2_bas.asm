; RANDAR II - MSX2 (COMPILE, 1989) - LOAD2.BAS: la musica del Planeta Oscuro, 9 lineas
; Es el fichero LOAD2.BAS. El mismo programa, solo en texto: src/load2.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; Cambia la musica del viaje por la del Planeta Oscuro
l10:	defw l10_fin,10		;8001   10
	defb 092h,020h,01ch,02ch,001h,02ch,00ch,0ffh,096h	;8005   CLEAR 300,&H96FF
	defb 000h
l10_fin:
l15:	defw l15_fin,15		;800f   15
	defb 05fh,04dh,047h,053h,04eh,044h,028h,016h,029h	;8013   _MGSND(5)
	defb 000h
l15_fin:
l20:	defw l20_fin,20		;801d   20
	defb 0cfh,020h,022h,042h,052h,04eh,032h,02dh,033h,02eh,04fh,042h,04ah,022h,02ch,052h	;8021   BLOAD "BRN2-3.OBJ",R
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

; El codigo que borra la ventana y el que mueve el mapa
l50:	defw l50_fin,50		;8058   50
	defb 0cfh,020h,022h,044h,045h,04ch,02eh,042h,049h,04eh,022h	;805c   BLOAD "DEL.BIN"
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;8068   60
	defb 0cfh,020h,022h,048h,04dh,031h,02eh,042h,049h,04eh,022h	;806c   BLOAD "HM1.BIN"
	defb 000h
l60_fin:

; A la base
l70:	defw l70_fin,70		;8078   70
	defb 08ah,020h,022h,041h,04eh,04bh,02dh,043h,02eh,042h,041h,053h,022h	;807c   RUN "ANK-C.BAS"
	defb 000h
l70_fin:

; No hay mas lineas
	defw 00000h		;808a
