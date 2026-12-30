; ==========================================================================
; RANDAR II - MSX2 (COMPILE, 1989) - BRN2-1.OBJ: el instalador de la musica
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09700


; ======================================================================
; CODIGO 0x9700..0x97d8  (216 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== INSTALAR LA MUSICA =====
; BLOAD ...,R lo ejecuta. Busca una ranura con memoria en la pagina 1 (0x4000) y copia alli los 15.872 bytes que hay desde 0x9800: el
; fichero solo trae 15.608, asi que el resto es lo que hubiera en la memoria.
; ----------------------------------------------------------------------
instala:		; Mira las cuatro ranuras
	ld de,0fcc1h		;9700   ; EXPTBL: que ranuras estan ampliadas
	ld c,000h		;9703   ; la ranura 0
mira_ranura:		; Una ranura
	ld a,(de)			;9705
	and a			;9706
	jp m,ampliada		;9707   ; bit 7: tiene cuatro dentro
	ld a,c			;970a   ; la ranura tal cual
	call prueba		;970b   ; prueba: Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	jp z,hay_memoria		;970e   ; encontrada
	jr otra_ranura		;9711   ; otra_ranura: La siguiente
ampliada:		; Sus cuatro subranuras, una por una
	ld a,c			;9713
	or 080h		;9714   ; F000SSPP: ampliada, subranura 0
	call prueba		;9716   ; prueba: Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	jp z,hay_memoria		;9719   ; hay_memoria: Guarda la ranura y busca su sitio en SLTATR
	ld a,c			;971c
	or 084h		;971d   ; subranura 1
	call prueba		;971f   ; prueba: Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	jp z,hay_memoria		;9722   ; hay_memoria: Guarda la ranura y busca su sitio en SLTATR
	ld a,c			;9725
	or 088h		;9726   ; subranura 2
	call prueba		;9728   ; prueba: Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	jp z,hay_memoria		;972b   ; hay_memoria: Guarda la ranura y busca su sitio en SLTATR
	ld a,c			;972e
	or 08ch		;972f   ; subranura 3
	call prueba		;9731   ; prueba: Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	jp z,hay_memoria		;9734   ; hay_memoria: Guarda la ranura y busca su sitio en SLTATR
otra_ranura:		; La siguiente
	inc de			;9737
	inc c			;9738
	ld a,c			;9739
	cp 004h		;973a   ; solo hay cuatro
	jr nz,mira_ranura		;973c   ; mira_ranura: Una ranura
	ret			;973e   ; sin memoria en la pagina 1 no se instala, y no lo dice
hay_memoria:		; Guarda la ranura y busca su sitio en SLTATR
	ld (09811h),a		;973f   ; ira en el `rst 30h` del gancho
	and a			;9742
	jp m,sitio_ampliada		;9743   ; ampliada
	add a,a			;9746   ; 16 bytes por ranura
	add a,a			;9747
	add a,a			;9748
	add a,a			;9749
	jr pon_atributo		;974a   ; pon_atributo: La casilla de su pagina 1
sitio_ampliada:		; 16 por ranura, mas 4 por subranura
	and 003h		;974c
	add a,a			;974e
	add a,a			;974f
	add a,a			;9750
	add a,a			;9751
	ld e,a			;9752
	ld a,(09811h)		;9753
	and 00ch		;9756   ; los bits de la subranura
	add a,e			;9758
pon_atributo:		; La casilla de su pagina 1
	ld e,a			;9759
	ld d,000h		;975a
	ld hl,0fccah		;975c   ; SLTATR mas uno
	add hl,de			;975f
	ld (hl),020h		;9760   ; bit 5: atiende ordenes CALL
	call 00138h		;9762   ; BIOS RSLREG - Reads the primary slot register | RSLREG: que hay ahora en cada pagina
	rrca			;9765   ; la pagina 1, al fondo
	rrca			;9766
	and 003h		;9767
	ld e,a			;9769
	ld d,000h		;976a
	ld hl,0fcc1h		;976c   ; la misma cuenta, para la ranura que esta puesta: hay que reponerla luego
	add hl,de			;976f
	ld a,(hl)			;9770
	and 080h		;9771
	or e			;9773
	ld e,a			;9774
	inc hl			;9775   ; de EXPTBL a SLTTBL, cuatro bytes mas alla
	inc hl			;9776
	inc hl			;9777
	inc hl			;9778
	ld a,(hl)			;9779
	and 00ch		;977a
	or e			;977c
	push af			;977d   ; la que habia, a la pila
	ld a,(09811h)		;977e   ; la nueva
	ld h,040h		;9781
	call 00024h		;9783   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT la pone en la pagina 1
	ld hl,04015h		;9786   ; si ya habia un gancho guardado de antes, se respeta
	ld de,09815h		;9789
	ld bc,00005h		;978c
	ldir		;978f
	ld hl,09800h		;9791   ; y se copia todo
	ld de,04000h		;9794
	ld bc,03e00h		;9797
	ldir		;979a
	pop af			;979c   ; la que estaba puesta vuelve
	ld h,040h		;979d
	call 00024h		;979f   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	ei			;97a2   ; ENASLT deja las interrupciones cerradas
	ret			;97a3
prueba:		; Cero si en la ranura A hay memoria: escribe lo contrario y mira si se queda
	push bc			;97a4
	push de			;97a5
	ld hl,04000h		;97a6
	ld c,a			;97a9
prueba_byte:		; Un byte de cada 4 KB
	push bc			;97aa
	call 0000ch		;97ab   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	xor 0ffh		;97ae   ; del reves
	ld e,a			;97b0
	pop bc			;97b1
	ld a,c			;97b2
	push bc			;97b3
	call 00014h		;97b4   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	pop bc			;97b7
	ld a,c			;97b8
	ld b,e			;97b9
	push bc			;97ba
	call 0000ch		;97bb   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT otra vez
	pop bc			;97be
	cp b			;97bf   ; distinto: no es memoria
	jp nz,prueba_fin		;97c0   ; prueba_fin: Cero si es memoria
	xor 0ffh		;97c3   ; es memoria: el byte vuelve a como estaba
	ld e,a			;97c5
	ld a,c			;97c6
	push bc			;97c7
	call 00014h		;97c8   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	pop bc			;97cb
	ld a,h			;97cc
	add a,010h		;97cd   ; y prueba 4 KB mas alla, hasta 0x8000
	ld h,a			;97cf
	cp 080h		;97d0
	jr nz,prueba_byte		;97d2   ; prueba_byte: Un byte de cada 4 KB
	ld a,c			;97d4   ; con las cuatro bien, cero
prueba_fin:		; Cero si es memoria
	pop de			;97d5
	pop bc			;97d6
	ret			;97d7

; ----------------------------------------------------------------------
; DATOS relleno: Relleno del ensamblador, a FF
;   0x97d8..0x9800  (40 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f8  ........
