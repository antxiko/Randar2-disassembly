; ==========================================================================
; RANDAR II - MSX2 (COMPILE, 1989) - DN1.BIN: mueve el mapa a oscuras
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ca20


; ======================================================================
; CODIGO 0xca20..0xcc09  (489 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ANDAR POR EL MAPA A OSCURAS =====
; La misma rutina de HM1.BIN con otros numeros: solo pinta y mueve las tres casillas por tres del centro. Es la que se carga en la cueva de Mikan
; si no se lleva la Dark Light.
; ----------------------------------------------------------------------
anda:		; Mueve el mapa una casilla hacia donde diga 0xCA0F, que es lo que da STICK
	ld hl,(0ca06h)		;ca20   ; la casilla del heroe en el mapa
	ld (0ca08h),hl		;ca23   ; 0xCA08 la casilla que se pinta
	ld b,001h		;ca26   ; 1: arriba
	ld a,(0ca0fh)		;ca28   ; 0xCA0F hacia donde se anda
	cp b			;ca2b
	jp z,arriba		;ca2c   ; arriba: La fila que asoma por arriba
	inc b			;ca2f   ; 3: derecha
	inc b			;ca30
	cp b			;ca31
	jp z,derecha		;ca32   ; derecha: La columna que asoma por la derecha
	inc b			;ca35   ; 5: abajo
	inc b			;ca36
	cp b			;ca37
	jp z,abajo		;ca38   ; abajo: La fila que asoma por abajo
	inc b			;ca3b   ; 7: izquierda
	inc b			;ca3c
	cp b			;ca3d
	jp z,izquierda		;ca3e   ; izquierda: La columna que asoma por la izquierda
	ret			;ca41   ; en diagonal no se anda
arriba:		; La fila que asoma por arriba
	or a			;ca42   ; quita el acarreo para restar
	ld hl,(0ca06h)		;ca43   ; 0xCA06 la casilla del heroe
	ld bc,00032h		;ca46   ; el mapa tiene 50 casillas de ancho
	sbc hl,bc		;ca49   ; el heroe, una fila mas arriba
	or a			;ca4b
	ld (0ca06h),hl		;ca4c   ; 0xCA06 la casilla del heroe
	ld hl,(0ca08h)		;ca4f   ; 0xCA08 la casilla que se pinta
	ld bc,00065h		;ca52   ; la esquina de arriba a la izquierda: 2 x 50 + 1
	sbc hl,bc		;ca55
	ld (0ca08h),hl		;ca57   ; 0xCA08 la casilla que se pinta
	ld de,00200h		;ca5a   ; la hoja de los dibujos esta en la pagina 2
	ld (0ca02h),de		;ca5d   ; 0xCA02 de donde se copia: fila
	ld de,00250h		;ca61   ; justo encima de la copia de la ventana
	ld (0ca0ah),de		;ca64   ; 0xCA0A a donde se copia: fila
	ld a,030h		;ca68   ; desde la columna 48
	ld (0ca0ch),a		;ca6a   ; 0xCA0C a donde se copia: columna
	ld a,010h		;ca6d   ; casillas de 16 x 16
	ld (0ca0dh),a		;ca6f   ; 0xCA0D el lado de la casilla
	ld a,003h		;ca72   ; tres casillas: es lo que se ve a oscuras
	ld (0ca05h),a		;ca74   ; 0xCA05 cuantas quedan
	jp casilla_de_fila		;ca77   ; casilla_de_fila: Pinta una casilla de la fila nueva
abajo:		; La fila que asoma por abajo
	or a			;ca7a
	ld hl,(0ca06h)		;ca7b   ; 0xCA06 la casilla del heroe
	ld bc,00032h		;ca7e   ; una fila entera
	add hl,bc			;ca81   ; el heroe, una fila mas abajo
	or a			;ca82
	ld (0ca06h),hl		;ca83   ; 0xCA06 la casilla del heroe
	ld hl,(0ca08h)		;ca86   ; 0xCA08 la casilla que se pinta
	ld bc,00063h		;ca89   ; la esquina de abajo a la izquierda: 2 x 50 - 1
	add hl,bc			;ca8c
	ld (0ca08h),hl		;ca8d   ; 0xCA08 la casilla que se pinta
	ld de,00200h		;ca90
	ld (0ca02h),de		;ca93   ; 0xCA02 de donde se copia: fila
	ld de,00290h		;ca97   ; justo debajo de la copia de la ventana
	ld (0ca0ah),de		;ca9a   ; 0xCA0A a donde se copia: fila
	ld a,030h		;ca9e   ; desde la columna 48
	ld (0ca0ch),a		;caa0   ; 0xCA0C a donde se copia: columna
	ld a,010h		;caa3   ; casillas de 16 x 16
	ld (0ca0dh),a		;caa5   ; 0xCA0D el lado de la casilla
	ld a,003h		;caa8   ; tres casillas: es lo que se ve a oscuras
	ld (0ca05h),a		;caaa   ; 0xCA05 cuantas quedan
	jp casilla_de_fila		;caad   ; casilla_de_fila: Pinta una casilla de la fila nueva
derecha:		; La columna que asoma por la derecha
	or a			;cab0
	ld hl,(0ca06h)		;cab1   ; 0xCA06 la casilla del heroe
	inc hl			;cab4   ; el heroe, a la derecha
	or a			;cab5
	ld (0ca06h),hl		;cab6   ; 0xCA06 la casilla del heroe
	ld hl,(0ca08h)		;cab9   ; 0xCA08 la casilla que se pinta
	ld bc,00030h		;cabc   ; la de arriba a la derecha: 50 - 2
	sbc hl,bc		;cabf
	ld (0ca08h),hl		;cac1   ; 0xCA08 la casilla que se pinta
	ld de,00200h		;cac4
	ld (0ca02h),de		;cac7   ; 0xCA02 de donde se copia: fila
	ld de,00260h		;cacb   ; la columna nueva empieza a la altura de la copia
	ld (0ca0ah),de		;cace   ; 0xCA0A a donde se copia: fila
	ld a,060h		;cad2   ; pegada a la derecha de la copia
	ld (0ca0ch),a		;cad4   ; 0xCA0C a donde se copia: columna
	ld a,010h		;cad7   ; casillas de 16 x 16
	ld (0ca0dh),a		;cad9   ; 0xCA0D el lado de la casilla
	ld a,003h		;cadc   ; tres casillas: es lo que se ve a oscuras
	ld (0ca05h),a		;cade   ; 0xCA05 cuantas quedan
	jp casilla_de_columna		;cae1   ; casilla_de_columna: Pinta una casilla de la columna nueva
izquierda:		; La columna que asoma por la izquierda
	or a			;cae4
	ld hl,(0ca06h)		;cae5   ; 0xCA06 la casilla del heroe
	dec hl			;cae8   ; el heroe, a la izquierda
	or a			;cae9
	ld (0ca06h),hl		;caea   ; 0xCA06 la casilla del heroe
	ld hl,(0ca08h)		;caed   ; 0xCA08 la casilla que se pinta
	ld bc,00034h		;caf0   ; la de arriba a la izquierda: 50 + 2
	sbc hl,bc		;caf3
	ld (0ca08h),hl		;caf5   ; 0xCA08 la casilla que se pinta
	ld de,00200h		;caf8
	ld (0ca02h),de		;cafb   ; 0xCA02 de donde se copia: fila
	ld de,00260h		;caff   ; la columna nueva empieza a la altura de la copia
	ld (0ca0ah),de		;cb02   ; 0xCA0A a donde se copia: fila
	ld a,020h		;cb06   ; pegada a la izquierda de la copia
	ld (0ca0ch),a		;cb08   ; 0xCA0C a donde se copia: columna
	ld a,010h		;cb0b   ; casillas de 16 x 16
	ld (0ca0dh),a		;cb0d   ; 0xCA0D el lado de la casilla
	ld a,003h		;cb10   ; tres casillas: es lo que se ve a oscuras
	ld (0ca05h),a		;cb12   ; 0xCA05 cuantas quedan
	jp casilla_de_columna		;cb15   ; casilla_de_columna: Pinta una casilla de la columna nueva
casilla_de_fila:		; Pinta una casilla de la fila nueva
	ld a,001h		;cb18   ; 1: se esta pintando una fila
	ld (0ca10h),a		;cb1a   ; 0xCA10 1 fila, 2 columna
	ld hl,(0ca08h)		;cb1d   ; 0xCA08 la casilla que se pinta
	ld a,(hl)			;cb20   ; que dibujo hay en esa casilla
	call renglon_de_dibujos		;cb21   ; renglon_de_dibujos: En que renglon de la hoja esta el dibujo: hay 16 por renglon
	ld b,001h		;cb24
	cp b			;cb26
	jr c,pon_dibujo_fila		;cb27   ; el dibujo 0 no hay que multiplicarlo
	ld b,a			;cb29
	ld a,000h		;cb2a
	ld c,010h		;cb2c
por_16:		; El numero de dibujo, por 16: su columna
	add a,c			;cb2e
	djnz por_16		;cb2f   ; por_16: El numero de dibujo, por 16: su columna
pon_dibujo_fila:		; Ya se sabe de donde copiar
	ld l,a			;cb31
	ld h,000h		;cb32
	ld (0ca00h),hl		;cb34   ; 0xCA00 de donde se copia: columna
	jp copia_casilla		;cb37   ; copia_casilla: Copia una casilla de 16 x 16 de la hoja de dibujos al borde de la pagina 2
sigue_fila:		; La casilla de al lado
	ld b,010h		;cb3a   ; 16 puntos a la derecha
	ld a,(0ca0ch)		;cb3c   ; 0xCA0C a donde se copia: columna
	add a,b			;cb3f
	ld (0ca0ch),a		;cb40   ; 0xCA0C a donde se copia: columna
	ld hl,(0ca08h)		;cb43   ; 0xCA08 la casilla que se pinta
	inc hl			;cb46   ; la casilla siguiente del mapa
	ld (0ca08h),hl		;cb47   ; 0xCA08 la casilla que se pinta
	jp casilla_de_fila		;cb4a   ; casilla_de_fila: Pinta una casilla de la fila nueva
casilla_de_columna:		; Pinta una casilla de la columna nueva
	ld a,002h		;cb4d   ; 2: se esta pintando una columna
	ld (0ca10h),a		;cb4f   ; 0xCA10 1 fila, 2 columna
	ld hl,(0ca08h)		;cb52   ; 0xCA08 la casilla que se pinta
	ld a,(hl)			;cb55   ; que dibujo hay en esa casilla
	call renglon_de_dibujos		;cb56   ; renglon_de_dibujos: En que renglon de la hoja esta el dibujo: hay 16 por renglon
	ld b,001h		;cb59
	cp b			;cb5b
	jr c,pon_dibujo_columna		;cb5c   ; el dibujo 0 no hay que multiplicarlo
	ld b,a			;cb5e
	ld a,000h		;cb5f
	ld c,010h		;cb61
por_16_columna:		; El numero de dibujo, por 16: su columna
	add a,c			;cb63
	djnz por_16_columna		;cb64   ; por_16_columna: El numero de dibujo, por 16: su columna
pon_dibujo_columna:		; Ya se sabe de donde copiar
	ld l,a			;cb66
	ld h,000h		;cb67
	ld (0ca00h),hl		;cb69   ; 0xCA00 de donde se copia: columna
	jp copia_casilla		;cb6c   ; copia_casilla: Copia una casilla de 16 x 16 de la hoja de dibujos al borde de la pagina 2
sigue_columna:		; La casilla de debajo
	ld bc,00010h		;cb6f   ; 16 puntos mas abajo
	ld hl,(0ca0ah)		;cb72   ; 0xCA0A a donde se copia: fila
	add hl,bc			;cb75
	ld (0ca0ah),hl		;cb76   ; 0xCA0A a donde se copia: fila
	ld hl,(0ca08h)		;cb79   ; 0xCA08 la casilla que se pinta
	ld bc,00032h		;cb7c   ; la misma columna, una fila mas abajo
	add hl,bc			;cb7f
	ld (0ca08h),hl		;cb80   ; 0xCA08 la casilla que se pinta
	jp casilla_de_columna		;cb83   ; casilla_de_columna: Pinta una casilla de la columna nueva
renglon_de_dibujos:		; En que renglon de la hoja esta el dibujo: hay 16 por renglon
	ld hl,00200h		;cb86   ; el primer renglon: 0 a 15
	ld (0ca02h),hl		;cb89   ; 0xCA02 de donde se copia: fila
	ld b,010h		;cb8c
	cp b			;cb8e
	ret c			;cb8f
	ld b,020h		;cb90   ; del 32 en adelante
	cp b			;cb92
	jr c,segundo_renglon		;cb93   ; segundo_renglon: Los dibujos 16 a 31
	ld b,020h		;cb95
	sub b			;cb97
	ld hl,00220h		;cb98   ; el tercero
	ld (0ca02h),hl		;cb9b   ; 0xCA02 de donde se copia: fila
	ret			;cb9e
segundo_renglon:		; Los dibujos 16 a 31
	ld b,010h		;cb9f
	sub b			;cba1
	ld hl,00210h		;cba2   ; el segundo
	ld (0ca02h),hl		;cba5   ; 0xCA02 de donde se copia: fila
	ret			;cba8
copia_casilla:		; Copia una casilla de 16 x 16 de la hoja de dibujos al borde de la pagina 2
	call espera_vdp		;cba9   ; espera_vdp: que acabe la copia anterior
	ld a,(00007h)		;cbac   ; el puerto en el que se escribe al VDP
	ld c,a			;cbaf
	inc c			;cbb0
	ld a,020h		;cbb1   ; registro 32, y los que siguen solos (R#17)
	di			;cbb3
	out (c),a		;cbb4
	ld a,091h		;cbb6
	out (c),a		;cbb8
	inc c			;cbba   ; a R#44 no: el puerto de los registros seguidos
	inc c			;cbbb
	xor a			;cbbc
	ld hl,(0ca00h)		;cbbd   ; de donde: columna
	out (c),l		;cbc0
	out (c),h		;cbc2
	ld hl,(0ca02h)		;cbc4   ; de donde: fila
	out (c),l		;cbc7
	out (c),h		;cbc9
	ld de,(0ca0ch)		;cbcb   ; a donde: columna
	out (c),e		;cbcf
	out (c),a		;cbd1
	ld de,(0ca0ah)		;cbd3   ; a donde: fila
	out (c),e		;cbd7
	out (c),d		;cbd9
	ld de,(0ca0dh)		;cbdb   ; cuanto: ancho
	out (c),e		;cbdf
	out (c),a		;cbe1
	out (c),e		;cbe3   ; y alto
	out (c),a		;cbe5
	out (c),a		;cbe7   ; sin color, y hacia abajo a la derecha
	out (c),a		;cbe9
	nop			;cbeb
	ld a,0d0h		;cbec   ; HMMM: copiar de VRAM a VRAM byte a byte
	out (c),a		;cbee
	ei			;cbf0
	ld a,(0ca05h)		;cbf1   ; una casilla menos
	dec a			;cbf4
	ld (0ca05h),a		;cbf5   ; 0xCA05 cuantas quedan
	jp nz,que_sigue		;cbf8   ; que_sigue: Segun si se pinta una fila o una columna
	jp copia_ventana		;cbfb   ; ya esta todo el borde
que_sigue:		; Segun si se pinta una fila o una columna
	ld a,(0ca10h)		;cbfe   ; 0xCA10 1 fila, 2 columna
	dec a			;cc01   ; 1: fila; 2: columna
	jp z,sigue_fila		;cc02   ; sigue_fila: La casilla de al lado
	dec a			;cc05
	jp sigue_columna		;cc06   ; sigue_columna: La casilla de debajo

; ----------------------------------------------------------------------
; DATOS ret_suelto: Un RET al que no se llega nunca
;   0xcc09..0xcc0a  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; cc09

; ======================================================================
; CODIGO 0xcc0a..0xcd42  (312 bytes)
; ======================================================================


copia_ventana:		; Lo que hay en la ventana, a la pagina 2, pegado a lo que se acaba de pintar
	ld hl,00030h		;cc0a   ; solo el centro de la ventana, en (48, 56)
	ld de,00038h		;cc0d
	ld (0ca00h),hl		;cc10   ; 0xCA00 de donde se copia: columna
	ld (0ca02h),de		;cc13   ; 0xCA02 de donde se copia: fila
	ld de,00030h		;cc17   ; a la misma columna
	ld (0ca0ch),de		;cc1a   ; 0xCA0C a donde se copia: columna
	ld de,00260h		;cc1e   ; de la pagina 2
	ld (0ca08h),de		;cc21   ; 0xCA08 la casilla que se pinta
	ld a,030h		;cc25   ; 48 x 48: tres casillas por tres
	ld (0ca0ah),a		;cc27   ; 0xCA0A a donde se copia: fila
	ld a,001h		;cc2a   ; 1: a la ida
	ld (0ca0bh),a		;cc2c   ; 0xCA0B 1 a la ida, 2 a la vuelta
	jp copia_cuadro		;cc2f   ; copia_cuadro: Copia el cuadro de la ventana entero
a_la_pantalla:		; Y de ahi a la pantalla, corrido unos puntos
	ld hl,00030h		;cc32
	ld de,00260h		;cc35   ; ahora, de la pagina 2
	ld (0ca00h),hl		;cc38   ; 0xCA00 de donde se copia: columna
	ld (0ca02h),de		;cc3b   ; 0xCA02 de donde se copia: fila
	ld de,00030h		;cc3f
	ld (0ca0ch),de		;cc42   ; 0xCA0C a donde se copia: columna
	ld de,00038h		;cc46   ; al centro de la ventana, en (48, 56)
	ld (0ca08h),de		;cc49   ; 0xCA08 la casilla que se pinta
	ld a,030h		;cc4d   ; 48 x 48: tres casillas por tres
	ld (0ca0ah),a		;cc4f   ; 0xCA0A a donde se copia: fila
	ld a,(0ca14h)		;cc52   ; en cuantos pasos se corre
	ld (0ca05h),a		;cc55   ; 0xCA05 cuantas quedan
	ld a,002h		;cc58   ; 2: a la vuelta
	ld (0ca0bh),a		;cc5a   ; 0xCA0B 1 a la ida, 2 a la vuelta
un_paso:		; Corre la copia lo que diga 0xCA12
	ld b,001h		;cc5d   ; el mismo mando de antes
	ld a,(0ca0fh)		;cc5f   ; 0xCA0F hacia donde se anda
	cp b			;cc62
	jp z,paso_arriba		;cc63   ; paso_arriba: Hacia arriba
	inc b			;cc66
	inc b			;cc67
	cp b			;cc68
	jp z,paso_derecha		;cc69   ; paso_derecha: Hacia la derecha
	inc b			;cc6c
	inc b			;cc6d
	cp b			;cc6e
	jp z,paso_abajo		;cc6f   ; paso_abajo: Hacia abajo
	inc b			;cc72
	inc b			;cc73
	cp b			;cc74
	jp z,paso_izquierda		;cc75   ; paso_izquierda: Hacia la izquierda
	ret			;cc78   ; si no es ninguno de los cuatro, nada
paso_arriba:		; Hacia arriba
	ld hl,(0ca02h)		;cc79   ; 0xCA02 de donde se copia: fila
	ld bc,(0ca12h)		;cc7c   ; cuantos puntos por paso
	or a			;cc80
	sbc hl,bc		;cc81
	ld (0ca02h),hl		;cc83   ; 0xCA02 de donde se copia: fila
	jp copia_cuadro		;cc86   ; copia_cuadro: Copia el cuadro de la ventana entero
paso_abajo:		; Hacia abajo
	ld hl,(0ca02h)		;cc89   ; 0xCA02 de donde se copia: fila
	ld bc,(0ca12h)		;cc8c   ; cuantos puntos por paso
	add hl,bc			;cc90
	ld (0ca02h),hl		;cc91   ; 0xCA02 de donde se copia: fila
	jp copia_cuadro		;cc94   ; copia_cuadro: Copia el cuadro de la ventana entero
paso_derecha:		; Hacia la derecha
	ld hl,(0ca00h)		;cc97   ; 0xCA00 de donde se copia: columna
	ld bc,(0ca12h)		;cc9a   ; cuantos puntos por paso
	add hl,bc			;cc9e
	ld (0ca00h),hl		;cc9f   ; 0xCA00 de donde se copia: columna
	jp copia_cuadro		;cca2   ; copia_cuadro: Copia el cuadro de la ventana entero
paso_izquierda:		; Hacia la izquierda
	ld hl,(0ca00h)		;cca5   ; 0xCA00 de donde se copia: columna
	ld bc,(0ca12h)		;cca8   ; cuantos puntos por paso
	or a			;ccac
	sbc hl,bc		;ccad
	ld (0ca00h),hl		;ccaf   ; 0xCA00 de donde se copia: columna
	jp copia_cuadro		;ccb2   ; copia_cuadro: Copia el cuadro de la ventana entero
copia_cuadro:		; Copia el cuadro de la ventana entero
	call espera_vdp		;ccb5   ; espera_vdp: que acabe la copia anterior
	ld a,(00007h)		;ccb8
	ld c,a			;ccbb
	inc c			;ccbc
	ld a,020h		;ccbd   ; registro 32, y los que siguen solos
	di			;ccbf
	out (c),a		;ccc0
	ld a,091h		;ccc2
	out (c),a		;ccc4
	inc c			;ccc6
	inc c			;ccc7
	xor a			;ccc8
	ld hl,(0ca00h)		;ccc9   ; de donde: columna
	out (c),l		;cccc
	out (c),h		;ccce
	ld hl,(0ca02h)		;ccd0   ; de donde: fila
	out (c),l		;ccd3
	out (c),h		;ccd5
	ld de,(0ca0ch)		;ccd7   ; a donde: columna
	out (c),e		;ccdb
	out (c),a		;ccdd
	ld de,(0ca08h)		;ccdf   ; a donde: fila
	out (c),e		;cce3
	out (c),d		;cce5
	ld de,(0ca0ah)		;cce7   ; lado del cuadro
	out (c),e		;cceb
	out (c),a		;cced
	out (c),e		;ccef   ; el alto es igual que el ancho
	out (c),a		;ccf1
	out (c),a		;ccf3
	out (c),a		;ccf5
	nop			;ccf7
	ld a,0d0h		;ccf8   ; HMMM: copiar de VRAM a VRAM byte a byte
	out (c),a		;ccfa
	ei			;ccfc
	ld a,(0ca0bh)		;ccfd   ; la primera vez guarda; las demas ensenia
	dec a			;cd00
	jp z,a_la_pantalla		;cd01   ; a_la_pantalla: Y de ahi a la pantalla, corrido unos puntos
	ld a,(0ca05h)		;cd04   ; 0xCA05 cuantas quedan
	dec a			;cd07   ; un paso menos
	ld (0ca05h),a		;cd08   ; 0xCA05 cuantas quedan
	jp nz,un_paso		;cd0b   ; un_paso: Corre la copia lo que diga 0xCA12
	ret			;cd0e
espera_vdp:		; Espera a que el VDP acabe la copia anterior
	ld a,002h		;cd0f   ; S#2
	call lee_estado		;cd11   ; lee_estado: Lee el registro de estado A del VDP y lo deja en 0xCA1F
	ld a,(0ca1fh)		;cd14   ; 0xCA1F lo leido del VDP
	rrca			;cd17   ; el bit 0 dice que el VDP sigue copiando
	jp c,espera_vdp		;cd18   ; espera_vdp: Espera a que el VDP acabe la copia anterior
	ret			;cd1b
lee_estado:		; Lee el registro de estado A del VDP y lo deja en 0xCA1F
	push af			;cd1c
	ld a,(00006h)		;cd1d   ; el puerto de estado
	ld c,a			;cd20
	inc c			;cd21
	pop af			;cd22
	di			;cd23
	out (c),a		;cd24   ; R#15: que registro de estado se quiere
	ld a,08fh		;cd26
	out (c),a		;cd28
	in a,(c)		;cd2a   ; y se lee
	ld (0ca1fh),a		;cd2c   ; 0xCA1F lo leido del VDP
	ld a,000h		;cd2f   ; deja puesto el S#0, que es el que espera la BIOS
	out (c),a		;cd31
	ld a,08fh		;cd33
	out (c),a		;cd35
	ei			;cd37
espera:		; Una espera
	ld a,028h		;cd38
espera_fuera:		; Cuarenta vueltas
	ld b,064h		;cd3a
espera_dentro:		; De cien
	djnz espera_dentro		;cd3c   ; espera_dentro: De cien
	dec a			;cd3e
	jr nz,espera_fuera		;cd3f   ; espera_fuera: Cuarenta vueltas
	ret			;cd41
