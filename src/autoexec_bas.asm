; RANDAR II - MSX2 (COMPILE, 1989) - AUTOEXEC.BAS: lo que arranca el disco, 9 lineas
; Es el fichero AUTOEXEC.BAS. El mismo programa, solo en texto: src/autoexec.bas. Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; FBB1 es BASROM: con un 1, CTRL+STOP ya no corta el programa
l10:	defw l10_fin,10		;8001   10
	defb 098h,020h,00ch,0b1h,0fbh,02ch,012h	;8005   POKE &HFBB1,1
	defb 000h
l10_fin:

; Carga el motor de musica del titulo: se instala en una ranura con memoria y aniade nueve ordenes al BASIC
l20:	defw l20_fin,20		;800d   20
	defb 092h,020h,01ch,02ch,001h,02ch,00ch,0ffh,096h	;8011   CLEAR 300,&H96FF
	defb 000h
l20_fin:
l30:	defw l30_fin,30		;801b   30
	defb 0cfh,020h,022h,042h,052h,04eh,032h,02dh,032h,02eh,04fh,042h,04ah,022h,02ch,052h	;801f   BLOAD "BRN2-2.OBJ",R
	defb 000h
l30_fin:

; Mira que chip de sonido hay
l40:	defw l40_fin,40		;8030   40
	defb 05fh,050h,053h,047h,049h,04eh,054h	;8034   _PSGINT
	defb 000h
l40_fin:

; El juego de letras: de una tabla de un bit pasa a la pantalla, y desde ahi escribe el PRINT
l50:	defw l50_fin,50		;803c   50
	defb 0cfh,020h,022h,041h,053h,043h,049h,049h,02eh,042h,049h,04eh,022h	;8040   BLOAD "ASCII.BIN"
	defb 000h
l50_fin:
l60:	defw l60_fin,60		;804e   60
	defb 05fh,046h,04fh,04eh,054h,052h,04eh,028h,00ch,000h,0d0h,02ch,00ch,000h,038h,029h	;8052   _FONTRN(&HD000,&H3800)
	defb 000h
l60_fin:
l70:	defw l70_fin,70		;8063   70
	defb 05fh,046h,04fh,04eh,053h,045h,054h,028h,00ch,000h,038h,029h	;8067   _FONSET(&H3800)
	defb 000h
l70_fin:

; Sitio para el codigo maquina, de CA00 en adelante
l80:	defw l80_fin,80		;8074   80
	defb 092h,020h,00fh,064h,02ch,00ch,000h,0cah	;8078   CLEAR 100,&HCA00
	defb 000h
l80_fin:

; Al titulo
l90:	defw l90_fin,90		;8081   90
	defb 08ah,020h,022h,054h,049h,054h,04ch,045h,02eh,042h,041h,053h,022h	;8085   RUN "TITLE.BAS"
	defb 000h
l90_fin:

; No hay mas lineas
	defw 00000h		;8093
