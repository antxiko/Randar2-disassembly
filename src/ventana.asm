; ==========================================================================
; RANDAR II - MSX2 (COMPILE, 1989) - DEL.BIN: borra la ventana de los dibujos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cd50


; ======================================================================
; CODIGO 0xcd50..0xcdc3  (115 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BORRAR LA VENTANA DE LOS DIBUJOS =====
; A=USR(0) desde el BASIC. No borra el cuadro de golpe: traza una raya negra de cada ocho, luego las de debajo, y en ocho vueltas lo tapa
; entero, como una persiana. La ventana es de 112 x 112 puntos, desde la columna 16 y la fila 24.
; ----------------------------------------------------------------------
borra_ventana:		; Tapa la ventana de los dibujos con rayas
	ld de,00018h		;cd50   ; la primera fila de la ventana
	ld (0ca15h),de		;cd53   ; 0xCA15 la fila de la raya
	ld (0fcb5h),de		;cd57   ; GYPOS: la raya acaba en la misma fila en que empieza
	ld de,0007fh		;cd5b   ; la columna 127, el borde derecho
	ld (0fcb3h),de		;cd5e   ; GXPOS
	ld a,00fh		;cd62   ; catorce rayas por vuelta, y una de mas porque resta antes de mirar
	ld (0ca17h),a		;cd64   ; 0xCA17 rayas que quedan
	ld a,008h		;cd67   ; ocho vueltas
	ld (0ca18h),a		;cd69   ; 0xCA18 vueltas que quedan
	xor a			;cd6c
	ld (0f3f2h),a		;cd6d   ; ATRBYT: el color 0
	ld (0fb02h),a		;cd70   ; LOGOPR: pintar encima sin mezclar
	ld a,(0ca15h)		;cd73   ; en que fila empezo esta vuelta
	ld (0ca19h),a		;cd76   ; 0xCA19 en que fila empezo la vuelta
raya:		; Una raya de lado a lado de la ventana
	ld a,(0ca17h)		;cd79   ; 0xCA17 rayas que quedan
	dec a			;cd7c
	ld (0ca17h),a		;cd7d   ; 0xCA17 rayas que quedan
	jp z,otra_vuelta		;cd80   ; catorce rayas hechas
	ld bc,00010h		;cd83   ; desde la columna 16
	ld de,(0ca15h)		;cd86   ; 0xCA15 la fila de la raya
	ld ix,000c9h		;cd8a   ; NVBXFL, en la SUB-ROM: rellenar un rectangulo
	call 0015fh		;cd8e   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	ld hl,(0ca15h)		;cd91   ; 0xCA15 la fila de la raya
	ld bc,00008h		;cd94   ; la siguiente, ocho filas mas abajo
	add hl,bc			;cd97
	ld (0ca15h),hl		;cd98   ; 0xCA15 la fila de la raya
	ld (0fcb5h),hl		;cd9b   ; 0xFCB5 GYPOS
	jp raya		;cd9e   ; raya: Una raya de lado a lado de la ventana
otra_vuelta:		; Vuelve arriba, una fila mas abajo que antes
	ld a,(0ca18h)		;cda1   ; 0xCA18 vueltas que quedan
	dec a			;cda4
	ld (0ca18h),a		;cda5   ; 0xCA18 vueltas que quedan
	ret z			;cda8   ; ocho vueltas de catorce: las 112 filas
	ld a,00fh		;cda9
	ld (0ca17h),a		;cdab   ; 0xCA17 rayas que quedan
	ld a,(0ca19h)		;cdae   ; 0xCA19 en que fila empezo la vuelta
	inc a			;cdb1   ; empieza una fila mas abajo
	ld e,a			;cdb2
	ld d,000h		;cdb3
	ld (0ca15h),de		;cdb5   ; 0xCA15 la fila de la raya
	ld (0fcb5h),de		;cdb9   ; 0xFCB5 GYPOS
	ld (0ca19h),a		;cdbd   ; 0xCA19 en que fila empezo la vuelta
	jp raya		;cdc0   ; raya: Una raya de lado a lado de la ventana

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas al guardar el fichero
;   0xcdc3..0xcdc4  (1 bytes)
DATA_sobra:
	defb 000h	; cdc3
