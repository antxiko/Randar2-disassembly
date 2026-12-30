; ==========================================================================
; RANDAR II - MSX2 (COMPILE, 1989) - BRN2-1.OBJ: las ordenes nuevas, el motor de sonido y las musicas, las del viaje
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Sin "AB": no es un cartucho
;   0x4000..0x4004  (4 bytes)

; ----------------------------------------------------------------------
; ===== EL MOTOR DE SONIDO Y LAS SIETE ORDENES NUEVAS DEL BASIC =====
; Va en el fichero desde 0x9800; el instalador lo copia a 0x4000 de una ranura con memoria y apunta en SLTATR (0xFCC9) que esa pagina sabe
; atender ordenes CALL. Desde ahi, el BASIC le pasa cada _NOMBRE que no conoce.
;
; _SOUT(n)          toca el sonido n: hasta 0x0F son musicas, desde 0x20 ruidos
; _SOUT(n),(canal)  (con el segundo numero) lo toca en una voz
; _MGSND(n)         0 pausa, 1 sigue, 2 borra el aviso, 3 lo lee en una variable, 4 lo va apagando, 5 lo quita, 6 en adelante lo vuelve a poner
; _PSGINT           busca un chip de FM; _PSGINT(0) se queda con el PSG
; _CLRSD            calla todo
; _FONTRN, _FONSET  copian un juego de letras y dicen cual se usa
; _BIRON            descomprime un dibujo de la VRAM a otro sitio de la VRAM
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 000h,000h,000h,000h	; 4000

; ----------------------------------------------------------------------
; DATOS cabecera_call: Quien atiende las ordenes CALL
;   0x4004..0x4006  (2 bytes)
DATA_cabecera_call:
	defw 0401ah	; 4004  -> orden_call

; ----------------------------------------------------------------------
; DATOS cabecera_resto: Ni aparatos ni programa en BASIC
;   0x4006..0x4010  (10 bytes)
DATA_cabecera_resto:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4006  ..........

; ----------------------------------------------------------------------
; DATOS gancho: Lo que se pone en H.TIMI: `rst 30h` a cuadro_vivo de esta
;   ranura (el instalador escribe aqui la ranura) y `ret`
;   0x4010..0x4015  (5 bytes)
DATA_gancho:
	defb 0f7h,000h,013h,042h,0c9h	; 4010

; ----------------------------------------------------------------------
; DATOS gancho_viejo: Los cinco bytes que habia en H.TIMI, para seguir la
;   cadena
;   0x4015..0x401a  (5 bytes)
DATA_gancho_viejo:
	defb 000h,000h,000h,000h,000h	; 4015

; ======================================================================
; CODIGO 0x401a..0x404d  (51 bytes)
; ======================================================================


orden_call:		; Busca en la tabla el nombre que el BASIC deja en PROCNM
	push hl			;401a   ; donde va el BASIC en la linea
	ld de,0404dh		;401b   ; la tabla de nombres
orden_call_401E:
	ld a,(de)			;401e   ; cuantas letras tiene el que toca
	inc de			;401f
	and a			;4020
	jr nz,call_nombre		;4021   ; call_nombre: Un nombre
	pop hl			;4023
	scf			;4024   ; con acarreo, el BASIC da "Syntax error"
	ret			;4025
call_nombre:		; Un nombre
	ld b,a			;4026
	add a,002h		;4027   ; para saltarselo: sus letras y dos bytes de direccion
	ld c,a			;4029
	push de			;402a
	ld hl,0fd89h		;402b   ; PROCNM
call_letra:		; Una letra
	ld a,(de)			;402e
	cp (hl)			;402f
	jp z,call_igual		;4030   ; call_igual: Hasta que se acaben sus letras
call_letra_4033:
	ld b,000h		;4033
	pop hl			;4035
	add hl,bc			;4036
	ex de,hl			;4037
	jp orden_call_401E		;4038   ; la ficha siguiente
call_igual:		; Hasta que se acaben sus letras
	inc de			;403b
	inc hl			;403c
	djnz call_letra		;403d   ; call_letra: Una letra
	ld a,(hl)			;403f
	and a			;4040
	jp nz,call_letra_4033		;4041
	pop hl			;4044
	pop hl			;4045
	ld a,(de)			;4046   ; su rutina va a la pila, y el `ret` salta a ella
	ld c,a			;4047
	inc de			;4048
	ld a,(de)			;4049
	ld b,a			;404a
	push bc			;404b
	ret			;404c

; ----------------------------------------------------------------------
; DATOS ordenes_call: Las siete ordenes: largo, letras y rutina
;   0x404d..0x4088  (59 bytes)
DATA_ordenes_call:
	defb 004h,053h,04fh,055h,054h,088h,040h,005h,04dh,047h,053h,04eh,044h,036h,041h,006h	; 404d  .SOUT.@.MGSND6A.
	defb 050h,053h,047h,049h,04eh,054h,0cch,040h,005h,043h,04ch,052h,053h,044h,0c5h,040h	; 405d  PSGINT.@.CLRSD.@
	defb 006h,046h,04fh,04eh,054h,052h,04eh,0d0h,041h,006h,046h,04fh,04eh,053h,045h,054h	; 406d  .FONTRN.A.FONSET
	defb 019h,042h,005h,042h,049h,052h,04fh,04eh,060h,043h,000h	; 407d  .B.BIRON`C.

; ======================================================================
; CODIGO 0x4088..0x42e3  (603 bytes)
; ======================================================================


orden_sout:		; _SOUT(n) o _SOUT(n,voz)
	ld a,(hl)			;4088
	cp 028h		;4089   ; hace falta el parentesis
	jr nz,error_sintaxis		;408b   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;408d
	ld ix,0521ch		;408e
	ld iy,(0fcc0h)		;4092   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4096   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push af			;4099   ; el numero del sonido
	ld a,(hl)			;409a
	inc hl			;409b
	cp 02ch		;409c   ; hay segundo numero
	jr nz,orden_sout_40B1		;409e
	ld ix,0521ch		;40a0
	ld iy,(0fcc0h)		;40a4   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40a8   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push hl			;40ab
	call calla_todo		;40ac   ; calla la musica
	pop hl			;40af
	inc hl			;40b0   ; pasa el parentesis
orden_sout_40B1:
	pop af			;40b1
	push hl			;40b2
	call pide		;40b3   ; y toca la nueva
	pop hl			;40b6
	and a			;40b7
	ret			;40b8
error_sintaxis:		; "Syntax error" del BASIC
	ld ix,04601h		;40b9
	ld iy,(0fcc0h)		;40bd   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40c1   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ret			;40c4
orden_clrsd:		; _CLRSD
	push hl			;40c5
	call calla_todo		;40c6   ; calla_todo: Las trece voces paradas y los chips callados
	pop hl			;40c9
	and a			;40ca
	ret			;40cb
orden_psgint:		; _PSGINT o _PSGINT(n)
	ld a,(hl)			;40cc
	cp 028h		;40cd
	jr nz,psgint_busca		;40cf   ; psgint_busca: Sin numero, busca los chips
	inc hl			;40d1   ; GETBYT
	ld ix,0521ch		;40d2
	ld iy,(0fcc0h)		;40d6   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40da   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;40dd
	push hl			;40de
	and a			;40df
	jr z,psgint_prepara		;40e0   ; psgint_prepara: Lo deja a punto
	dec a			;40e2
	jr z,psgint_mira		;40e3   ; psgint_mira: Que chip hay
	ld a,040h		;40e5   ; otro numero: sin tambores de FM
	jr psgint_mira		;40e7   ; psgint_mira: Que chip hay
psgint_busca:		; Sin numero, busca los chips
	push hl			;40e9
	ld a,040h		;40ea
psgint_mira:		; Que chip hay
	call busca_chips		;40ec   ; busca_chips: MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
psgint_prepara:		; Lo deja a punto
	call prepara		;40ef   ; prepara: Apunta que chip hay y lo deja en su sitio
	call gancho_puesto		;40f2   ; si ya esta el gancho, no se pone otra vez
	jr z,psgint_prepara_40FA		;40f5
	call pon_gancho		;40f7   ; pon_gancho: Guarda el que hubiera y pone el nuestro
psgint_prepara_40FA:
	pop hl			;40fa
	and a			;40fb
	ret			;40fc
gancho_puesto:		; Cero si H.TIMI ya es el nuestro
	ld de,04010h		;40fd
	ld hl,0fd9fh		;4100   ; 0xFD9F H.TIMI
	ld b,005h		;4103   ; cinco bytes
gancho_mira:		; Uno
	ld a,(de)			;4105
	cp (hl)			;4106
	ret nz			;4107
	inc de			;4108
	inc hl			;4109
	djnz gancho_mira		;410a   ; gancho_mira: Uno
	ret			;410c
pon_gancho:		; Guarda el que hubiera y pone el nuestro
	ld bc,00005h		;410d
	ld hl,0fd9fh		;4110   ; 0xFD9F H.TIMI
	ld de,04015h		;4113
	ldir		;4116
	ld bc,00005h		;4118
	ld hl,04010h		;411b
	ld de,0fd9fh		;411e   ; 0xFD9F H.TIMI
	di			;4121   ; sin interrupciones mientras se escribe
	ldir		;4122
	ei			;4124
	ret			;4125
quita_gancho:		; Repone el que hubiera
	ld bc,00005h		;4126
	ld hl,04015h		;4129
	ld de,0fd9fh		;412c   ; 0xFD9F H.TIMI
	di			;412f
	ldir		;4130
	ei			;4132
	jp calla_voz_536A		;4133   ; y calla todo
orden_mgsnd:		; _MGSND(n)
	ld a,(hl)			;4136
	cp 028h		;4137
	jp nz,error_sintaxis		;4139   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;413c
	ld ix,0521ch		;413d   ; GETBYT
	ld iy,(0fcc0h)		;4141   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4145   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	cp 004h		;4148   ; de 0 a 3 van juntos
	jr nc,mgsnd_apaga		;414a   ; mgsnd_apaga: 4: se va apagando
	push af			;414c
	push hl			;414d
	call sonido_elige		;414e   ; sonido_elige: 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	pop hl			;4151
	ld c,a			;4152
	pop af			;4153
	cp 003h		;4154   ; el 3 pide una variable
	jr nz,mgsnd_fin		;4156   ; mgsnd_fin: Pasa el parentesis
	ld a,(hl)			;4158
	cp 02ch		;4159
	jr nz,mgsnd_fin		;415b   ; mgsnd_fin: Pasa el parentesis
	inc hl			;415d
	push bc			;415e
	sub a			;415f
	ld (0f6a5h),a		;4160   ; SUBFLG a cero: se admiten matrices
	ld ix,05ea4h		;4163
	ld iy,(0fcc0h)		;4167   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;416b   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	pop bc			;416e
	ld a,c			;416f   ; le deja el aviso del sonido
	ld (de),a			;4170
	sub a			;4171
	inc de			;4172
	ld (de),a			;4173
mgsnd_fin:		; Pasa el parentesis
	inc hl			;4174
	and a			;4175
	ret			;4176
mgsnd_apaga:		; 4: se va apagando
	cp 004h		;4177
	jr nz,mgsnd_quita		;4179   ; mgsnd_quita: 5: fuera el gancho y a callar
	call lee_ritmo		;417b   ; lee a que ritmo
	jr c,mgsnd_apaga_4185		;417e
	push hl			;4180
	call funde		;4181   ; funde: Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	pop hl			;4184
mgsnd_apaga_4185:
	and a			;4185
	ret			;4186
mgsnd_quita:		; 5: fuera el gancho y a callar
	inc hl			;4187
	cp 005h		;4188
	jr nz,mgsnd_quita_4198		;418a
	push hl			;418c
	call gancho_puesto		;418d   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr nz,mgsnd_quita_4195		;4190
	call quita_gancho		;4192   ; quita_gancho: Repone el que hubiera
mgsnd_quita_4195:
	pop hl			;4195
	and a			;4196
	ret			;4197
mgsnd_quita_4198:
	push hl			;4198
	call gancho_puesto		;4199   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr z,mgsnd_quita_41A1		;419c
	call pon_gancho		;419e   ; pon_gancho: Guarda el que hubiera y pone el nuestro
mgsnd_quita_41A1:
	pop hl			;41a1
	and a			;41a2
	ret			;41a3
lee_ritmo:		; Dos numeros mas: el volumen al que se va y cada cuantos cuadros baja
	ld a,(hl)			;41a4
	cp 02ch		;41a5
	jr nz,lee_ritmo_no		;41a7   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;41a9
	ld ix,0521ch		;41aa   ; GETBYT
	ld iy,(0fcc0h)		;41ae   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;41b2   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ld a,(hl)			;41b5
	cp 02ch		;41b6   ; falta el segundo
	jr nz,lee_ritmo_no		;41b8   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;41ba
	push de			;41bb
	ld ix,0521ch		;41bc   ; GETBYT
	ld iy,(0fcc0h)		;41c0   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;41c4   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;41c7
	pop de			;41c8
	ld c,e			;41c9
	ld b,00dh		;41ca
	and a			;41cc
	ret			;41cd
lee_ritmo_no:		; Con acarreo si falta algo
	scf			;41ce
	ret			;41cf
orden_fontrn:		; _FONTRN(origen,destino): copia un juego de letras a la memoria del motor
	ld a,(hl)			;41d0
	cp 028h		;41d1   ; hace falta el parentesis
	jp nz,error_sintaxis		;41d3   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;41d6
	ld ix,0542fh		;41d7   ; GETWRD: de donde
	ld iy,(0fcc0h)		;41db   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;41df   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ld a,(hl)			;41e2
	inc hl			;41e3
	cp 02ch		;41e4   ; y una coma
	jp nz,error_sintaxis		;41e6   ; error_sintaxis: "Syntax error" del BASIC
	push de			;41e9
	ld ix,0542fh		;41ea   ; GETWRD: a donde
	ld iy,(0fcc0h)		;41ee   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;41f2   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;41f5
	ex (sp),hl			;41f6
	ex de,hl			;41f7
	ld bc,00800h		;41f8   ; 2.048 bytes: 256 letras de ocho
fontrn_byte:		; Un byte, a la ranura del motor
	ld a,(de)			;41fb
	push bc			;41fc
	push de			;41fd
	ld e,a			;41fe
	ld a,(04011h)		;41ff   ; la ranura donde esta el motor
	call 00014h		;4202   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
	ei			;4205
	pop de			;4206
	pop bc			;4207
	inc hl			;4208
	inc de			;4209
	dec c			;420a
	jr nz,fontrn_byte		;420b   ; fontrn_byte: Un byte, a la ranura del motor
	dec b			;420d
	jr nz,fontrn_byte		;420e   ; fontrn_byte: Un byte, a la ranura del motor
	pop hl			;4210
	and a			;4211
	ret			;4212   ; sin acarreo: orden hecha
L_4213:
	call cuadro		;4213   ; cuadro: Las trece voces y, al final, lo que haya cambiado a los chips
	jp 04015h		;4216
orden_fonset:		; _FONSET(donde): esas son las letras a partir de ahora
	ld a,(hl)			;4219
	cp 028h		;421a
	jp nz,error_sintaxis		;421c   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;421f
	ld ix,0542fh		;4220   ; GETWRD
	ld iy,(0fcc0h)		;4224   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4228   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;422b
	ld a,d			;422c   ; &HFFFF: otra vez las de la BIOS
	cp e			;422d
	jr nz,fonset_propias		;422e   ; fonset_propias: Las que copio _FONTRN
	cp 0ffh		;4230
	jr nz,fonset_propias		;4232   ; fonset_propias: Las que copio _FONTRN
	ld a,(0fcc1h)		;4234   ; la ranura de la BIOS
	ld (0f91fh),a		;4237   ; 0xF91F CGPNT: las letras de la BIOS
	ld de,(00004h)		;423a   ; CGTABL: donde tiene sus letras
	ld (0f920h),de		;423e   ; 0xF920 CGPNT, la direccion
	and a			;4242
	ret			;4243
fonset_propias:		; Las que copio _FONTRN
	ld a,(04011h)		;4244   ; la ranura del motor
	ld (0f91fh),a		;4247   ; CGPNT
	ld (0f920h),de		;424a   ; 0xF920 CGPNT, la direccion
	and a			;424e
	ret			;424f

; ----------------------------------------------------------------------
; ===== QUE CHIP HAY =====
; ----------------------------------------------------------------------
busca_chips:		; MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
	push af			;4250
	call mira_audio		;4251   ; mira_audio: ¿Hay BIOS ampliada con MSX-AUDIO?
	jr c,busca_music		;4254   ; busca_music: Un MSX-MUSIC
	pop af			;4256
	or 0a0h		;4257   ; con MSX-AUDIO
	ret			;4259
busca_music:		; Un MSX-MUSIC
	call mira_opll		;425a   ; mira_opll: Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	jr c,busca_psg		;425d   ; busca_psg: Solo el PSG
	pop af			;425f
	or 080h		;4260   ; con MSX-MUSIC
	ret			;4262
busca_psg:		; Solo el PSG
	pop af			;4263
	sub a			;4264
	ret			;4265
mira_opll:		; Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	ld ix,042e3h		;4266   ; las ocho letras, para el de dentro del ordenador
	ld hl,04018h		;426a
	ld b,008h		;426d
	call mira_ranuras		;426f   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4272
	ccf			;4273
	ei			;4274
	ret z			;4275
	ld ix,042e7h		;4276   ; solo las cuatro ultimas, para un cartucho
	ld hl,0401ch		;427a
	ld b,004h		;427d
	call mira_ranuras		;427f   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4282
	ei			;4283
	ret nz			;4284
	ld hl,07ff6h		;4285   ; en un cartucho hay que abrirle los puertos
	ld e,001h		;4288
	call 00014h		;428a   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	or 0ffh		;428d
mira_fin:		; Con acarreo si no esta
	ei			;428f
	ret			;4290
mira_ranuras:		; Las cuatro ranuras y sus subranuras
	ld de,0fcc1h		;4291   ; 0xFCC1 EXPTBL
	ld c,000h		;4294
mira_ranura:		; Una
	ld a,(de)			;4296
	and a			;4297
	jp m,mira_subranuras		;4298   ; esta ampliada
	ld a,c			;429b
	call mira_otra_42C7		;429c
	ret z			;429f
	jr mira_otra		;42a0   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;42a2
	or 080h		;42a3
	call mira_otra_42C7		;42a5
	ret z			;42a8
	ld a,c			;42a9
	or 084h		;42aa   ; subranura 1
	call mira_otra_42C7		;42ac
	ret z			;42af
	ld a,c			;42b0
	or 088h		;42b1   ; subranura 2
	call mira_otra_42C7		;42b3
	ret z			;42b6
	ld a,c			;42b7
	or 08ch		;42b8   ; subranura 3
	call mira_otra_42C7		;42ba
	ret z			;42bd
mira_otra:		; La siguiente
	inc de			;42be
	inc c			;42bf
	ld a,c			;42c0
	cp 004h		;42c1
	jr nz,mira_ranura		;42c3   ; mira_ranura: Una
	and a			;42c5
	ret			;42c6
mira_otra_42C7:
	push bc			;42c7
	push de			;42c8
	push hl			;42c9
	push ix		;42ca
compara_letra:		; Una
	ld c,a			;42cc
	push bc			;42cd
	call 0000ch		;42ce   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;42d1
	cp (ix+000h)		;42d2   ; +0x00 que suena
	jr nz,compara_fin		;42d5   ; compara_fin: Cero si son iguales
	inc hl			;42d7
	inc ix		;42d8
	ld a,c			;42da
	djnz compara_letra		;42db   ; compara_letra: Una
compara_fin:		; Cero si son iguales
	pop ix		;42dd
	pop hl			;42df
	pop de			;42e0
	pop bc			;42e1
	ret			;42e2

; ----------------------------------------------------------------------
; DATOS letras_fm: "APRL" y "OPLL": asi se reconoce un MSX-MUSIC
;   0x42e3..0x42eb  (8 bytes)
DATA_letras_fm:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 42e3  APRLOPLL

; ======================================================================
; CODIGO 0x42eb..0x4357  (108 bytes)
; ======================================================================


mira_audio:		; ¿Hay BIOS ampliada con MSX-AUDIO?
	ld a,(0fb20h)		;42eb   ; 0xFB20 HOKVLD: si hay BIOS ampliada
	and 001h		;42ee
	scf			;42f0
	ret z			;42f1   ; sin BIOS ampliada, no
	ld hl,(0fd9ah)		;42f2   ; 0xFD9A H.KEYI
	ld a,(0fd9fh)		;42f5   ; los ganchos, a `ret` mientras tanto
	ld h,a			;42f8
	ld a,0c9h		;42f9
	ld (0fd9ah),a		;42fb   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;42fe   ; 0xFD9F H.TIMI
	push hl			;4301
	push hl			;4302
	push hl			;4303
	ld hl,00000h		;4304
	add hl,sp			;4307   ; la direccion de la pila
	push hl			;4308
	ld a,h			;4309   ; en que ventana cae
	rlca			;430a
	rlca			;430b
	and 003h		;430c
	ld d,a			;430e
	ld e,a			;430f
	call 00138h		;4310   ; BIOS RSLREG - Reads the primary slot register | RSLREG
audio_ranura:		; Que ranura hay en ella
	dec d			;4313
	jp m,audio_ranura2		;4314   ; audio_ranura2: La primaria
	rrca			;4317
	rrca			;4318
	jr audio_ranura		;4319   ; audio_ranura: Que ranura hay en ella
audio_ranura2:		; La primaria
	and 003h		;431b   ; la ranura de la ventana
	ld c,a			;431d
	ld b,000h		;431e
	ld hl,0fcc1h		;4320   ; 0xFCC1 EXPTBL
	add hl,bc			;4323
	ld a,(hl)			;4324
	and 080h		;4325
	or c			;4327   ; bit 7: ampliada
	ld c,a			;4328
	inc hl			;4329
	inc hl			;432a
	inc hl			;432b
	inc hl			;432c
	ld a,(hl)			;432d   ; la copia del registro de subranuras
audio_sub:		; Y la secundaria
	dec e			;432e
	jp m,audio_llama		;432f   ; audio_llama: Aparato 0x0A, funcion 0: deja una lista en la pila
	rrca			;4332
	rrca			;4333
	jr audio_sub		;4334   ; audio_sub: Y la secundaria
audio_llama:		; Aparato 0x0A, funcion 0: deja una lista en la pila
	rlca			;4336
	rlca			;4337
	and 00ch		;4338
	or c			;433a
	ld b,a			;433b
	pop hl			;433c
	push hl			;433d
	ld d,00ah		;433e
	ld e,000h		;4340   ; dispositivo MSX-AUDIO
	call 0ffcah		;4342
	pop de			;4345
	ex de,hl			;4346
	and a			;4347
	sbc hl,de		;4348   ; ¿ha escrito algo?
	pop hl			;434a
	pop hl			;434b
	pop hl			;434c
	ld a,l			;434d   ; los ganchos, como estaban
	ld (0fd9ah),a		;434e   ; 0xFD9A H.KEYI
	ld a,h			;4351
	ld (0fd9fh),a		;4352   ; 0xFD9F H.TIMI
	ccf			;4355   ; con acarreo si no ha escrito nada
	ret			;4356

; ----------------------------------------------------------------------
; DATOS biron_puertos: El puerto de leer la VRAM y el de escribirla
;   0x4357..0x4359  (2 bytes)
DATA_biron_puertos:
	defb 000h,000h	; 4357

; ----------------------------------------------------------------------
; DATOS biron_bits_altos: Los bits altos de la direccion, para R#14
;   0x4359..0x435a  (1 bytes)
DATA_biron_bits_altos:
	defb 000h	; 4359

; ----------------------------------------------------------------------
; DATOS biron_desde_hasta: De donde (pagina y direccion) y a donde
;   0x435a..0x4360  (6 bytes)
DATA_biron_desde_hasta:
	defb 000h,000h,000h,000h,000h,000h	; 435a

; ======================================================================
; CODIGO 0x4360..0x4953  (1523 bytes)
; ======================================================================


orden_biron:		; _BIRON(pagina,donde,pagina,a donde): descomprime un dibujo de la VRAM en otro sitio de la VRAM
	ld a,(hl)			;4360
	cp 028h		;4361   ; hace falta el parentesis
	jp nz,error_sintaxis		;4363   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;4366
	call lee_numero		;4367   ; en que pagina esta el dibujo comprimido
	ld (0435ah),a		;436a   ; 0x435A pagina del dibujo comprimido
	ld a,(hl)			;436d
	inc hl			;436e
	cp 02ch		;436f
	jp nz,error_sintaxis		;4371   ; error_sintaxis: "Syntax error" del BASIC
	call lee_direccion		;4374   ; y desde donde
	ld (0435bh),de		;4377   ; 0x435B y su direccion
	ld a,(hl)			;437b
	inc hl			;437c
	cp 02ch		;437d
	jp nz,error_sintaxis		;437f   ; error_sintaxis: "Syntax error" del BASIC
	call lee_numero		;4382   ; a que pagina va
	ld (0435dh),a		;4385   ; 0x435D pagina de destino
	ld a,(hl)			;4388
	inc hl			;4389
	cp 02ch		;438a
	jp nz,error_sintaxis		;438c   ; error_sintaxis: "Syntax error" del BASIC
	call lee_direccion		;438f   ; y a que punto de ella
	inc hl			;4392
	push hl			;4393
	ld (0435eh),de		;4394   ; 0x435E y su direccion
	ld ix,0435ah		;4398   ; 0x435A pagina del dibujo comprimido
	call biron_sitio		;439c   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld ix,0435dh		;439f   ; 0x435D pagina de destino
	call biron_sitio		;43a3   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	call pagina0_memoria		;43a6   ; pagina0_memoria: Pone memoria en la pagina 0, donde esta la BIOS
	ld hl,01000h		;43a9   ; el bufer: 0x1000 de la memoria, 8 KB
	call biron_todo		;43ac   ; biron_todo: Trae los primeros 8 KB comprimidos y empieza
	call pagina0_bios		;43af   ; deja la pagina 0 como estaba
	ei			;43b2
	pop hl			;43b3
	and a			;43b4
	ret			;43b5
biron_sitio:		; Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld a,(ix+000h)		;43b6   ; +0x00 que suena
	ld l,(ix+001h)		;43b9   ; +0x01 volumen
	ld h,(ix+002h)		;43bc   ; +0x02 envolvente
	or a			;43bf
	ret z			;43c0
	cp 001h		;43c1
	jr z,biron_pagina1		;43c3   ; biron_pagina1: La pagina 1 empieza en 0x8000
	ld (ix+000h),004h		;43c5   ; las paginas 2 y 3 empiezan en 0x10000
	cp 002h		;43c9
	ret z			;43cb
	jr biron_suma		;43cc   ; biron_suma: La mitad de arriba
biron_pagina1:		; La pagina 1 empieza en 0x8000
	ld (ix+000h),000h		;43ce   ; +0x00 que suena
biron_suma:		; La mitad de arriba
	ld de,08000h		;43d2
	add hl,de			;43d5
	ld (ix+001h),l		;43d6   ; +0x01 volumen
	ld (ix+002h),h		;43d9   ; +0x02 envolvente
	ret			;43dc
biron_todo:		; Trae los primeros 8 KB comprimidos y empieza
	push hl			;43dd
	push de			;43de
	ld hl,(0435bh)		;43df   ; 0x435B y su direccion
	ld a,(0435ah)		;43e2   ; 0x435A pagina del dibujo comprimido
	ld (04359h),a		;43e5   ; 0x4359 los bits altos de la direccion
	ld de,01000h		;43e8
	ld bc,02100h		;43eb   ; 8 KB y 256 bytes de propina: asi una pareja no se parte
	call vram_a_memoria		;43ee   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop de			;43f1
	pop hl			;43f2
	ex de,hl			;43f3
	ld a,(0435dh)		;43f4   ; 0x435D pagina de destino
	ld (04359h),a		;43f7   ; 0x4359 los bits altos de la direccion
	ld hl,(0435eh)		;43fa   ; 0x435E y su direccion
	call vram_escribe		;43fd   ; a escribir en el destino
	ex de,hl			;4400
	ld a,(04358h)		;4401   ; 0x4358 el puerto de escribir la VRAM
	ld c,a			;4404
biron_orden:		; Un byte que dice cuantos
	ld b,(hl)			;4405
	inc hl			;4406
	ld a,h			;4407
	cp 030h		;4408   ; se ha pasado de los 8 KB: a por mas
	call z,biron_mas		;440a   ; biron_mas: Los 8 KB siguientes
	ld a,b			;440d
	or a			;440e
	jp m,biron_repite		;440f   ; con el bit 7, repetido
	ret z			;4412   ; un cero: se acabo
	ld b,a			;4413
biron_tal_cual:		; Esos bytes, tal cual
	outi		;4414
	inc de			;4416
	jr nz,biron_tal_cual		;4417   ; biron_tal_cual: Esos bytes, tal cual
	jp biron_orden		;4419   ; biron_orden: Un byte que dice cuantos
biron_repite:		; El byte siguiente, tantas veces
	and 07fh		;441c   ; sin el bit 7
	ld b,a			;441e
	ld a,(hl)			;441f
	inc hl			;4420
biron_repite_byte:		; Uno
	out (c),a		;4421
	inc de			;4423
	djnz biron_repite_byte		;4424   ; biron_repite_byte: Uno
	jp biron_orden		;4426   ; biron_orden: Un byte que dice cuantos
biron_mas:		; Los 8 KB siguientes
	push hl			;4429
	push bc			;442a
	push de			;442b
	ld a,(0435ah)		;442c   ; 0x435A pagina del dibujo comprimido
	ld (04359h),a		;442f   ; 0x4359 los bits altos de la direccion
	ld hl,(0435bh)		;4432   ; 0x435B y su direccion
	ld bc,02000h		;4435   ; 8 KB mas alla
	add hl,bc			;4438
	ld (0435bh),hl		;4439   ; 0x435B y su direccion
	ld bc,02100h		;443c
	ld de,01000h		;443f
	call vram_a_memoria		;4442   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop hl			;4445
	ld a,(0435dh)		;4446   ; 0x435D pagina de destino
	ld (04359h),a		;4449   ; 0x4359 los bits altos de la direccion
	call vram_escribe		;444c   ; vram_escribe: Prepara el VDP para escribir en HL
	pop bc			;444f
	pop de			;4450
	ex de,hl			;4451
	ld h,010h		;4452   ; y el puntero, 8 KB mas atras
	ret			;4454
lee_numero:		; GETBYT: un numero de 0 a 255
	ld ix,0521ch		;4455
	ld iy,(0fcc0h)		;4459   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	jp 0001ch		;445d   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
lee_direccion:		; GETWRD: un numero de 16 bits
	ld ix,0542fh		;4460
	ld iy,(0fcc0h)		;4464   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	jp 0001ch		;4468   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
pagina0_memoria:		; Pone memoria en la pagina 0, donde esta la BIOS
	ld a,(00006h)		;446b   ; el puerto de leer la VRAM, que esta escrito en la BIOS
	ld (04357h),a		;446e   ; 0x4357 el puerto de leer la VRAM
	ld a,(00007h)		;4471   ; y el de escribir
	ld (04358h),a		;4474   ; 0x4358 el puerto de escribir la VRAM
	ld a,(0f341h)		;4477   ; RAMAD0: que ranura tiene la memoria de la pagina 0
	jr pagina0_pon		;447a   ; pagina0_pon: La ranura A, en la pagina 0
pagina0_bios:		; Repone la BIOS
	ld a,(0fcc1h)		;447c   ; 0xFCC1 EXPTBL
pagina0_pon:		; La ranura A, en la pagina 0
	di			;447f
	bit 7,a		;4480   ; bit 7: ampliada
	jr z,pagina0_primaria		;4482   ; pagina0_primaria: Y la primaria
	push af			;4484
	and 00ch		;4485
	srl a		;4487
	srl a		;4489
	ld b,a			;448b
	ld a,(0ffffh)		;448c   ; se lee al reves de como se escribe
	cpl			;448f
	and 0fch		;4490
	or b			;4492
	ld (0ffffh),a		;4493
	pop af			;4496
pagina0_primaria:		; Y la primaria
	and 003h		;4497
	ld b,a			;4499
	in a,(0a8h)		;449a   ; el puerto 0xA8 dice que ranura hay en cada pagina
	and 0fch		;449c
	or b			;449e
	out (0a8h),a		;449f
	ret			;44a1
vram_a_memoria:		; Lee BC bytes de la VRAM
	push bc			;44a2
	call vram_para_leer		;44a3   ; vram_para_leer: Prepara el VDP para leer desde HL
	ex de,hl			;44a6
	pop de			;44a7
	ld b,e			;44a8
	inc b			;44a9
	dec b			;44aa
	jr z,vram_cuenta		;44ab   ; vram_cuenta: Una vuelta mas si no es multiplo de 256
	dec b			;44ad
vram_cuenta:		; Una vuelta mas si no es multiplo de 256
	jr z,vram_lee		;44ae   ; vram_lee: De 256 en 256
	inc d			;44b0
vram_lee:		; De 256 en 256
	inir		;44b1
	dec d			;44b3
	jp nz,vram_lee		;44b4   ; vram_lee: De 256 en 256
	ret			;44b7
vram_escribe:		; Prepara el VDP para escribir en HL
	di			;44b8
	ld a,(04358h)		;44b9   ; 0x4358 el puerto de escribir la VRAM
	ld c,a			;44bc
	inc c			;44bd
	ld a,h			;44be
	rlca			;44bf
	rlca			;44c0
	and 003h		;44c1
	ld b,a			;44c3
	ld a,(04359h)		;44c4   ; 0x4359 los bits altos de la direccion
	or b			;44c7
	out (c),a		;44c8
	ld a,08eh		;44ca   ; R#14: los bits altos de la direccion
	out (c),a		;44cc
	out (c),l		;44ce
	ld a,h			;44d0
	and 03fh		;44d1
	or 040h		;44d3   ; el bit 6 dice que es para escribir
	out (c),a		;44d5
	dec c			;44d7
	ret			;44d8
vram_para_leer:		; Prepara el VDP para leer desde HL
	di			;44d9
	ld a,(04358h)		;44da   ; 0x4358 el puerto de escribir la VRAM
	ld c,a			;44dd
	inc c			;44de
	ld a,h			;44df
	rlca			;44e0
	rlca			;44e1
	and 003h		;44e2
	push hl			;44e4
	ld hl,04359h		;44e5   ; 0x4359 los bits altos de la direccion
	or (hl)			;44e8
	pop hl			;44e9
	out (c),a		;44ea
	ld a,08eh		;44ec   ; R#14: los bits altos de la direccion
	out (c),a		;44ee
	out (c),l		;44f0
	ld a,h			;44f2
	and 03fh		;44f3
	out (c),a		;44f5
	dec c			;44f7
	ret			;44f8
cuadro:		; Las trece voces y, al final, lo que haya cambiado a los chips
	ld hl,07d02h		;44f9   ; avisos del motor
	bit 2,(hl)		;44fc
	ret nz			;44fe
	call calla_chips		;44ff   ; a los chips lo del cuadro anterior
	set 2,(hl)		;4502   ; ya dentro
	bit 0,(hl)		;4504   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;4506   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
	res 0,(hl)		;4509   ; ya no: piden pausa
	push hl			;450b
	sub a			;450c
	call pon_sonido		;450d   ; pon_sonido: Reparte las voces del sonido A
	ld hl,07d6ch		;4510   ; 0x7D6C mas avisos de la primera voz
	ld de,00028h		;4513   ; 0x28 bytes por ficha
	ld b,00dh		;4516
cuadro_4518:
	set 1,(hl)		;4518
	add hl,de			;451a   ; a la ficha siguiente
	djnz cuadro_4518		;451b
	pop hl			;451d
	jr cuadro_voces		;451e   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
cuadro_sola:		; Solo la voz 12
	ld b,001h		;4520
	ld ix,07f40h		;4522   ; 0x7F40 la voz 12, la que calla a las demas
	jr voz		;4526   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 12, solo ella
	bit 1,(hl)		;4528
	jr nz,cuadro_sola		;452a   ; cuadro_sola: Solo la voz 12
	ld a,(07f40h)		;452c   ; 0x7F40 la voz 12, la que calla a las demas
	and a			;452f
	jr nz,cuadro_sola		;4530   ; cuadro_sola: Solo la voz 12
	ld b,00ch		;4532   ; las doce voces normales
	ld ix,07d60h		;4534   ; 0x7D60 la primera voz
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;4538   ; +0x00 que suena
	and a			;453b
	jp z,voz_siguiente		;453c   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
	ld d,a			;453f
	ld e,(ix+00bh)		;4540   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;4543   ; +0x0C mas avisos
	exx			;4546   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;4547   ; +0x05 lo deprisa que va
	and a			;454a   ; velocidad 0: una cuenta por cuadro
	jr z,voz_avanza		;454b   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;454d   ; +0x0F cuenta del tiempo
	ld (ix+00fh),a		;4550   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;4553   ; voz_volumen: Con envolvente o el volumen tal cual
voz_avanza:		; Un tiempo mas de la nota
	ld b,(ix+00dh)		;4555   ; +0x0D cuadros que lleva la nota
	exx			;4558   ; al otro juego de registros: los avisos
	bit 2,e		;4559   ; ya cortada
	exx			;455b
	jr z,voz_tiempo		;455c   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;455e   ; el corte: positivo, tiempos antes del final
	and a			;4561
	jr z,voz_tiempo		;4562   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp m,voz_corte		;4564   ; voz_corte: Negativo: tiempos desde el principio
	add a,b			;4567
	jr c,voz_suelta		;4568   ; voz_suelta: Suelta la nota
	cp (ix+00eh)		;456a   ; +0x0E cuadros de la nota
	jr c,voz_tiempo		;456d   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp voz_suelta		;456f   ; voz_suelta: Suelta la nota
voz_corte:		; Negativo: tiempos desde el principio
	and 07fh		;4572
	cp b			;4574
	jr z,voz_suelta		;4575   ; voz_suelta: Suelta la nota
	jr nc,voz_tiempo		;4577   ; voz_tiempo: Al acabar la nota, la orden siguiente
voz_suelta:		; Suelta la nota
	exx			;4579   ; cambia de registros
	res 2,e		;457a   ; ya no: nota soltada
	ld (ix+00bh),e		;457c   ; +0x0B avisos de la voz
	exx			;457f   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;4580
	ld (ix+00dh),b		;4581   ; +0x0D cuadros que lleva la nota
	ld a,b			;4584
	cp (ix+00eh)		;4585   ; +0x0E cuadros de la nota
	call z,lee		;4588   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;458b   ; +0x02 envolvente
	add a,a			;458e   ; x2
	jr z,voz_volumen_4598		;458f
	bit 4,(ix+001h)		;4591   ; +0x01 volumen
	jp z,voz_envolvente		;4595   ; voz_envolvente: Con envolvente
voz_volumen_4598:
	ld a,(ix+001h)		;4598   ; +0x01 volumen
	ld (07d5fh),a		;459b   ; 0x7D5F volumen de esta voz
	jp voz_envolvente_45A4		;459e
voz_envolvente:		; Con envolvente
	call envolvente		;45a1   ; envolvente: El volumen de este cuadro
voz_envolvente_45A4:
	exx			;45a4   ; al otro juego de registros: los avisos
	bit 0,c		;45a5
	exx			;45a7
	call nz,portamento		;45a8   ; portamento: Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
voz_vibrato:		; Vibrato, ruido y deslizado
	ld a,(ix+003h)		;45ab   ; +0x03 temblor
	and 03fh		;45ae   ; el numero de temblor, sin los dos bits altos
	add a,a			;45b0   ; x2
	call nz,vibrato		;45b1   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;45b4   ; al otro juego de registros: los avisos
	bit 1,d		;45b5   ; ¿suena ruido?
	exx			;45b7
	call nz,ruido_cambia		;45b8   ; ruido_cambia: El ruido cambia por cuadro
	exx			;45bb   ; al otro juego de registros: los avisos
	bit 7,e		;45bc   ; ¿desliza?
	exx			;45be
	call nz,desliza		;45bf   ; desliza: Pasa de una nota a otra: de semitono en semitono, o por fracciones
	call voz_chip		;45c2   ; voz_chip: El tono y el volumen de la voz, al canal que le toca
	exx			;45c5   ; cambia de registros
	bit 5,e		;45c6   ; ¿va bajando el volumen?
	jp z,voz_guarda		;45c8   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;45cb   ; +0x18 lo deprisa que cambia el volumen
	add a,(ix+019h)		;45ce   ; +0x19 cuenta del volumen
	ld (ix+019h),a		;45d1   ; cuando se pasa de 255, un punto menos
	jr nc,voz_guarda		;45d4   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;45d6   ; +0x01 volumen
	cp (ix+01ah)		;45d9   ; +0x1A hasta que volumen
	jp nz,voz_baja		;45dc   ; voz_baja: Un punto menos
	set 1,e		;45df   ; ha llegado al volumen
	jp voz_guarda		;45e1   ; voz_guarda: Guarda sus marcas
voz_baja:		; Un punto menos
	res 1,e		;45e4   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;45e6   ; +0x01 volumen
	dec a			;45e9
	bit 4,e		;45ea
	jr nz,voz_baja_45F0		;45ec
	add a,002h		;45ee
voz_baja_45F0:
	ld (ix+001h),a		;45f0   ; +0x01 volumen
voz_guarda:		; Guarda sus marcas
	ld (ix+00bh),e		;45f3   ; +0x0B avisos de la voz
voz_siguiente:		; La ficha siguiente, 0x28 bytes mas alla
	ld a,(07d02h)		;45f6   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	and 03fh		;45f9   ; ya no hay notas nuevas
	ld (07d02h),a		;45fb   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld de,00028h		;45fe   ; 0x28 bytes por ficha
	add ix,de		;4601
	dec b			;4603
	jp nz,voz		;4604   ; voz: Una voz, si esta en marcha
	ld hl,07d02h		;4607   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 5,a		;460a   ; ¿hay un fundido de todas las voces?
	jr z,voz_siguiente_4635		;460c
	ld de,(07d14h)		;460e   ; 7D14 cuenta y 7D15 volumen al que va; 7D13, la rapidez
	ld a,(07d13h)		;4612   ; 0x7D13 cada cuantos cuadros baja el volumen general
	add a,e			;4615
	ld (07d14h),a		;4616   ; 0x7D14 cuenta del volumen general
	jr nc,voz_siguiente_4635		;4619
	ld a,(07d16h)		;461b   ; 0x7D16 volumen general
	cp d			;461e
	jr z,voz_siguiente_4635		;461f
	bit 4,(hl)		;4621   ; bit 4: hacia arriba
	jr nz,voz_siguiente_4631		;4623
	inc a			;4625
	ld (07d16h),a		;4626   ; 0x7D16 volumen general
	cp d			;4629
	jr nz,voz_siguiente_4635		;462a
	call funde_quita		;462c   ; ha llegado: deja de fundir
	jr voz_siguiente_4635		;462f
voz_siguiente_4631:
	dec a			;4631   ; hacia abajo
	ld (07d16h),a		;4632   ; 0x7D16 volumen general
voz_siguiente_4635:
	ld hl,07d02h		;4635   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 2,(hl)		;4638   ; ya se puede volver a entrar

; ----------------------------------------------------------------------
; ===== A LOS CHIPS =====
; ----------------------------------------------------------------------
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(07d5dh)		;463a   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;463d   ; sin FM, solo el PSG
	jp p,psg		;463e   ; psg: Los once primeros registros del PSG, siempre
	ld bc,056eeh		;4641
	bit 5,a		;4644   ; ¿MSX-AUDIO o MSX-MUSIC?
	jp z,music		;4646   ; music: El instrumento propio, si ha cambiado
	push bc			;4649   ; MSX-AUDIO, por los puertos 0xC0 y 0xC1
	ld d,000h		;464a
	ld e,000h		;464c
	ld ix,07d17h		;464e   ; 0x7D17 tonos de FM, byte bajo
	exx			;4652   ; cambia de registros
	ld de,07d46h		;4653
	ld hl,07d4fh		;4656
	ld b,006h		;4659   ; seis canales y tambores, o nueve
	bit 6,a		;465b   ; sin tambores
	jr z,a_los_chips_4661		;465d
	ld b,009h		;465f
a_los_chips_4661:
	exx			;4661   ; cambia de registros
audio_canal:		; Un canal del MSX-AUDIO
	ld a,(ix+01bh)		;4662   ; +0x1B cuanto se acerca el tono
	ld l,a			;4665
	ld h,000h		;4666
	add hl,hl			;4668   ; x2
	add hl,hl			;4669   ; x4
	add hl,hl			;466a   ; 8 bytes por instrumento
	pop bc			;466b
	push bc			;466c
	add hl,bc			;466d
	push hl			;466e
	pop iy		;466f
	cp (ix+024h)		;4671   ; ¿es el que ya tiene?
	jp z,audio_volumen		;4674   ; audio_volumen: El volumen, en el nivel de la portadora
	ld (ix+024h),a		;4677   ; +0x24 periodo de la envolvente propia, byte bajo
	ld a,e			;467a
	or 020h		;467b   ; registros 0x20: multiplicador
	out (0c0h),a		;467d   ; registro del MSX-AUDIO
	ld a,(iy+000h)		;467f   ; +0x00 que suena
	out (0c1h),a		;4682   ; su valor
	call espera_chip		;4684   ; una espera
	ld a,e			;4687
	or 020h		;4688
	add a,003h		;468a
	out (0c0h),a		;468c   ; registro del MSX-AUDIO
	ld a,(iy+001h)		;468e   ; +0x01 volumen
	out (0c1h),a		;4691   ; su valor
	call espera_corta		;4693   ; espera_corta: Solo la llamada y el `ret`
	bit 5,(iy+003h)		;4696   ; +0x03 temblor
	jp nz,audio_canal_46AC		;469a
	ld a,e			;469d   ; registros 0x40: nivel
	or 040h		;469e
	out (0c0h),a		;46a0   ; registro del MSX-AUDIO
	ld a,(iy+002h)		;46a2   ; +0x02 envolvente
	out (0c1h),a		;46a5   ; su valor
	call espera_chip		;46a7   ; espera_chip: Una espera entre escrituras al chip
	add a,000h		;46aa
audio_canal_46AC:
	ld a,e			;46ac
	or 060h		;46ad   ; registros 0x60: ataque y caida
	out (0c0h),a		;46af   ; registro del MSX-AUDIO
	ld a,(iy+004h)		;46b1   ; +0x04 cuanto se transporta
	out (0c1h),a		;46b4   ; su valor
	call espera_chip		;46b6   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;46b9
	or 060h		;46ba
	add a,003h		;46bc
	out (0c0h),a		;46be   ; registro del MSX-AUDIO
	ld a,(iy+005h)		;46c0   ; +0x05 lo deprisa que va
	out (0c1h),a		;46c3   ; su valor
	call espera_chip		;46c5   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;46c8
	or 080h		;46c9   ; registros 0x80: sostenido
	add a,000h		;46cb
	out (0c0h),a		;46cd   ; registro del MSX-AUDIO
	ld a,(iy+006h)		;46cf   ; +0x06 su voz
	out (0c1h),a		;46d2   ; su valor
	bit 5,(ix+009h)		;46d4   ; si la nota se sostiene, caida lenta
	ld a,(iy+007h)		;46d8   ; +0x07 la partitura, byte bajo
	jp z,audio_rel		;46db   ; audio_rel: La caida de la portadora
	and 0f0h		;46de
	or 005h		;46e0
audio_rel:		; La caida de la portadora
	ld b,a			;46e2
	ld a,e			;46e3
	or 080h		;46e4
	add a,003h		;46e6
	out (0c0h),a		;46e8   ; registro del MSX-AUDIO
	ld a,b			;46ea
	out (0c1h),a		;46eb   ; su valor
	ld a,(iy+003h)		;46ed   ; +0x03 temblor
	add a,a			;46f0   ; x2
	bit 6,a		;46f1
	jr z,audio_rel_46F7		;46f3
	or 001h		;46f5
audio_rel_46F7:
	and 00fh		;46f7
	ld b,a			;46f9
	ld a,d			;46fa
	or 0c0h		;46fb   ; registro 0xC0: realimentacion
	out (0c0h),a		;46fd   ; registro del MSX-AUDIO
	ld a,b			;46ff
	out (0c1h),a		;4700   ; su valor
	nop			;4702   ; tiempo
	and 000h		;4703
audio_volumen:		; El volumen, en el nivel de la portadora
	ld a,(ix+009h)		;4705   ; +0x09 instrumento de FM
	and a			;4708
	jr nz,audio_nivel		;4709   ; audio_nivel: De 4 bits a los 6 del chip
	exx			;470b   ; cambia de registros
	cp (hl)			;470c
	jp z,audio_otro		;470d   ; audio_otro: El canal siguiente
	exx			;4710   ; cambia de registros
	ld (ix+012h),00fh		;4711   ; +0x12 la duracion de antes
audio_nivel:		; De 4 bits a los 6 del chip
	ld a,e			;4715
	or 040h		;4716
	add a,003h		;4718
	out (0c0h),a		;471a   ; registro del MSX-AUDIO
	ld a,(ix+012h)		;471c   ; +0x12 la duracion de antes
	add a,a			;471f   ; x2
	add a,a			;4720   ; x4
	cp 03ch		;4721
	jr nz,audio_suma		;4723   ; audio_suma: Con la escala del instrumento
	add a,003h		;4725
audio_suma:		; Con la escala del instrumento
	ld c,a			;4727
	ld a,(iy+003h)		;4728   ; +0x03 temblor
	and 0c0h		;472b
	or c			;472d
	out (0c1h),a		;472e   ; su valor
	bit 5,(iy+003h)		;4730   ; en paralelo, tambien el otro operador
	jp z,audio_tono		;4734   ; audio_tono: El tono
	ld a,(iy+002h)		;4737   ; +0x02 envolvente
	and 0c0h		;473a
	or c			;473c
	ld c,a			;473d
	ld a,e			;473e
	or 040h		;473f
	out (0c0h),a		;4741   ; registro del MSX-AUDIO
	ld a,c			;4743
	out (0c1h),a		;4744   ; su valor
	push hl			;4746
	pop hl			;4747
	bit 0,a		;4748   ; tiempo
audio_tono:		; El tono
	ld a,(ix+000h)		;474a   ; +0x00 que suena
	ld b,(ix+009h)		;474d   ; +0x09 instrumento de FM
	add a,a			;4750   ; x2
	rl b		;4751
	jp nc,audio_tecla		;4753   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld c,a			;4756
	exx			;4757   ; cambia de registros
	ex de,hl			;4758
	cp (hl)			;4759
	ld (hl),a			;475a
	ex de,hl			;475b
	exx			;475c   ; cambia de registros
	jp z,audio_tecla		;475d   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld a,d			;4760
	or 0a0h		;4761   ; registros 0xA0: tono, bajo
	out (0c0h),a		;4763   ; registro del MSX-AUDIO
	ld a,c			;4765
	out (0c1h),a		;4766   ; su valor
	bit 0,a		;4768   ; tiempo
	bit 0,a		;476a   ; tiempo
	and 000h		;476c
audio_tecla:		; Registros 0xB0: tono alto y tecla
	ld a,b			;476e
	exx			;476f   ; cambia de registros
	cp (hl)			;4770
	jp z,audio_otro		;4771   ; audio_otro: El canal siguiente
	exx			;4774   ; cambia de registros
	ld a,d			;4775
	or 0b0h		;4776
	out (0c0h),a		;4778   ; registro del MSX-AUDIO
	ld a,b			;477a
	bit 7,a		;477b
	jp z,audio_sigue		;477d   ; audio_sigue: Sin volver a pulsar
	and 0dfh		;4780   ; primero suelta la tecla
	out (0c1h),a		;4782   ; su valor
	and 040h		;4784
	ld a,(iy+007h)		;4786   ; +0x07 la partitura, byte bajo
	jr z,audio_pulsa		;4789   ; audio_pulsa: Y la vuelve a pulsar
	and 0f0h		;478b
	or 005h		;478d
audio_pulsa:		; Y la vuelve a pulsar
	ld c,a			;478f
	ld a,b			;4790
	and 03fh		;4791
	exx			;4793   ; cambia de registros
	ld (hl),a			;4794
	out (0c1h),a		;4795   ; su valor
	exx			;4797   ; cambia de registros
	ld a,e			;4798
	or 080h		;4799
	add a,003h		;479b
	call espera_corta		;479d   ; espera_corta: Solo la llamada y el `ret`
	bit 0,a		;47a0   ; tiempo
	and 0ffh		;47a2   ; no hace nada: pierde tiempo
	out (0c0h),a		;47a4   ; registro del MSX-AUDIO
	ld a,c			;47a6
	out (0c1h),a		;47a7   ; su valor
	nop			;47a9   ; tiempo
	exx			;47aa   ; cambia de registros
	jp audio_otro		;47ab   ; audio_otro: El canal siguiente
audio_sigue:		; Sin volver a pulsar
	out (0c1h),a		;47ae   ; su valor
	and 03fh		;47b0
	exx			;47b2   ; cambia de registros
	ld (hl),a			;47b3
audio_otro:		; El canal siguiente
	inc de			;47b4
	inc hl			;47b5
	inc ix		;47b6
	dec b			;47b8
	jp z,audio_tambores		;47b9   ; audio_tambores: Suelta los tambores que vuelven a sonar y los pulsa
	exx			;47bc   ; cambia de registros
	inc d			;47bd
	inc e			;47be
	ld a,e			;47bf
	cp 003h		;47c0   ; los operadores van de tres en tres, con huecos
	jp nz,audio_hueco		;47c2   ; audio_hueco: El hueco
	ld e,008h		;47c5
	jp audio_canal		;47c7   ; audio_canal: Un canal del MSX-AUDIO
audio_hueco:		; El hueco
	jp c,audio_canal		;47ca   ; audio_canal: Un canal del MSX-AUDIO
	cp 00bh		;47cd
	jp nz,audio_canal		;47cf   ; audio_canal: Un canal del MSX-AUDIO
	ld e,010h		;47d2
	jp audio_canal		;47d4   ; audio_canal: Un canal del MSX-AUDIO
audio_tambores:		; Suelta los tambores que vuelven a sonar y los pulsa
	pop bc			;47d7   ; registro 0xBD: los tambores
	ld a,0bdh		;47d8
	out (0c0h),a		;47da   ; registro del MSX-AUDIO
	ld a,(07d45h)		;47dc
	ld c,a			;47df
	or 0c0h		;47e0
	out (0c1h),a		;47e2   ; su valor
	ld a,(07d44h)		;47e4
	cp c			;47e7
	jp z,audio_vol_tambores		;47e8   ; audio_vol_tambores: Sus volumenes
	or 0c0h		;47eb
	call espera_corta		;47ed   ; espera_corta: Solo la llamada y el `ret`
	nop			;47f0   ; tiempo
	out (0c1h),a		;47f1   ; su valor
	and 03fh		;47f3
audio_vol_tambores:		; Sus volumenes
	and a			;47f5
	jp z,psg		;47f6   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00350h		;47f9
	ld de,07d2fh		;47fc
	ld hl,07d58h		;47ff
audio_tambor:		; Un nivel
	ld a,(de)			;4802
	cp (hl)			;4803
	jr z,audio_tambor2		;4804   ; audio_tambor2: El siguiente
	ld a,c			;4806
	add a,003h		;4807
	out (0c0h),a		;4809   ; registro del MSX-AUDIO
	ld a,(de)			;480b
	add a,a			;480c   ; x2
	add a,a			;480d   ; x4
	and 03ch		;480e
	cp 03ch		;4810
	jr nz,audio_nivel1		;4812   ; audio_nivel1: El del bajo
	add a,003h		;4814
audio_nivel1:		; El del bajo
	out (0c1h),a		;4816   ; su valor
	ld a,c			;4818
	cp 050h		;4819
	ld a,(de)			;481b
	jp nz,audio_nivel2		;481c   ; audio_nivel2: Los otros, en la mitad alta
	add a,a			;481f   ; x2
	add a,a			;4820   ; x4
	jp audio_nivel3		;4821   ; audio_nivel3: A 6 bits
audio_nivel2:		; Los otros, en la mitad alta
	rrca			;4824
	rrca			;4825
audio_nivel3:		; A 6 bits
	and 03ch		;4826
	cp 03ch		;4828
	jr nz,audio_manda		;482a   ; audio_manda: Al chip
	add a,003h		;482c
audio_manda:		; Al chip
	ex af,af'			;482e
	ld a,c			;482f
	out (0c0h),a		;4830   ; registro del MSX-AUDIO
	ex af,af'			;4832   ; su valor
	out (0c1h),a		;4833   ; su valor
	ld a,(de)			;4835   ; se apunta
	ld (hl),a			;4836
audio_tambor2:		; El siguiente
	inc c			;4837
	inc de			;4838
	inc hl			;4839
	djnz audio_tambor		;483a   ; audio_tambor: Un nivel
	jp psg		;483c   ; psg: Los once primeros registros del PSG, siempre

; ----------------------------------------------------------------------
; ===== MSX-MUSIC (puertos 0x7C y 0x7D) =====
; ----------------------------------------------------------------------
music:		; El instrumento propio, si ha cambiado
	ld hl,07d5bh		;483f   ; 0x7D5B instrumento propio
	bit 7,(hl)		;4842
	jr z,music_canales		;4844   ; music_canales: Seis canales o nueve
	res 7,(hl)		;4846
	ld a,(hl)			;4848
	ld l,a			;4849
	ld h,000h		;484a
	add hl,hl			;484c   ; x2
	add hl,hl			;484d   ; x4
	add hl,hl			;484e   ; x8
	add hl,bc			;484f
	ld bc,00800h		;4850   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;4853
	out (07ch),a		;4854   ; registro del MSX-MUSIC
	ld a,(hl)			;4856   ; el valor
	out (07dh),a		;4857   ; su valor
	inc c			;4859
	inc hl			;485a   ; el siguiente
	push hl			;485b
	pop hl			;485c
	bit 0,a		;485d   ; tiempo
	bit 0,a		;485f   ; tiempo
	djnz music_byte		;4861   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,07d17h		;4863   ; 0x7D17 tonos de FM, byte bajo
	ld de,07d20h		;4866   ; 0x7D20 tonos de FM, byte alto
	ld bc,07d29h		;4869   ; 0x7D29 volumen e instrumento de FM
	exx			;486c   ; cambia de registros
	ld de,07d46h		;486d
	ld hl,07d4fh		;4870
	ld c,000h		;4873
	ld b,006h		;4875
	bit 6,a		;4877
	jr z,music_canal		;4879   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	ld b,009h		;487b
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;487d
	or 030h		;487e
	exx			;4880   ; cambia de registros
	out (07ch),a		;4881   ; registro del MSX-MUSIC
	ld a,(de)			;4883
	and a			;4884
	jr nz,music_nota		;4885   ; music_nota: Con nota: instrumento, volumen y tono
	ld a,01fh		;4887   ; sin nota: volumen a cero
	out (07dh),a		;4889   ; su valor
	ld a,(de)			;488b
	inc bc			;488c
	inc de			;488d
	inc hl			;488e
	exx			;488f   ; cambia de registros
	cp (hl)			;4890
	jr z,music_otro		;4891   ; music_otro: El canal siguiente
	ld (hl),a			;4893
	ld a,c			;4894
	or 020h		;4895   ; registros 0x20: suelta la tecla
	out (07ch),a		;4897   ; registro del MSX-MUSIC
	ld a,(hl)			;4899
	out (07dh),a		;489a   ; su valor
	nop			;489c   ; tiempo
	nop			;489d   ; tiempo
	jp music_otro		;489e   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;48a1
	inc hl			;48a2
	exx			;48a3   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;48a4
	inc hl			;48a5
	inc c			;48a6
	djnz music_canal		;48a7   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	jp music_tambores		;48a9   ; music_tambores: Registro 0x0E: los tambores
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;48ac
	out (07dh),a		;48ad   ; su valor
	inc bc			;48af
	ld a,(de)			;48b0
	exx			;48b1   ; cambia de registros
	cp (hl)			;48b2
	jp z,music_tono		;48b3   ; music_tono: Registro 0x10: tono, bajo
	bit 6,a		;48b6   ; bit 6: hay que volver a pulsar
	ex af,af'			;48b8
	ld a,c			;48b9
	set 5,a		;48ba
	exx			;48bc   ; cambia de registros
	out (07ch),a		;48bd   ; registro del MSX-MUSIC
	ex af,af'			;48bf
	jr z,music_pulsa		;48c0   ; music_pulsa: Registro 0x20
	and 0efh		;48c2
	out (07dh),a		;48c4   ; su valor
	or 010h		;48c6
	call espera_chip		;48c8   ; espera_chip: Una espera entre escrituras al chip
	and 0ffh		;48cb   ; no hace nada: pierde tiempo
	nop			;48cd   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;48ce   ; su valor
	and 09fh		;48d0
	exx			;48d2   ; cambia de registros
	ld (hl),a			;48d3
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;48d4
	exx			;48d5   ; cambia de registros
	cp (hl)			;48d6
	jp z,music_salta		;48d7   ; music_salta: No ha cambiado el tono alto
	exx			;48da   ; cambia de registros
	ld a,c			;48db
	or 010h		;48dc
	exx			;48de   ; cambia de registros
	out (07ch),a		;48df   ; registro del MSX-MUSIC
	ld a,(hl)			;48e1
	out (07dh),a		;48e2   ; su valor
	inc de			;48e4
	inc hl			;48e5
	exx			;48e6   ; cambia de registros
	ld (de),a			;48e7
	inc de			;48e8
	inc hl			;48e9
	inc c			;48ea
	dec b			;48eb
	jp nz,music_canal		;48ec   ; music_canal: Un canal: registro 0x30, instrumento y volumen
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;48ef
	out (07ch),a		;48f1   ; registro del MSX-MUSIC
	ld a,(07d45h)		;48f3
	out (07dh),a		;48f6   ; su valor
	ld c,a			;48f8
	ld a,(07d44h)		;48f9
	cp c			;48fc
	jp z,music_vol_tambores		;48fd   ; music_vol_tambores: Sus volumenes
	push hl			;4900
	pop hl			;4901
	and 0ffh		;4902   ; no hace nada: pierde tiempo
	and 0ffh		;4904   ; no hace nada: pierde tiempo
	out (07dh),a		;4906   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;4908
	jr z,psg		;4909   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00336h		;490b
	ld de,07d2fh		;490e
	ld hl,07d58h		;4911
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;4914
	cp (hl)			;4915
	jr z,music_tambor2		;4916   ; music_tambor2: El siguiente
	ex af,af'			;4918
	ld a,c			;4919
	out (07ch),a		;491a   ; registro del MSX-MUSIC
	ex af,af'			;491c
	out (07dh),a		;491d   ; su valor
	ld (hl),a			;491f
music_tambor2:		; El siguiente
	inc c			;4920
	inc de			;4921
	inc hl			;4922
	djnz music_tambor		;4923   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once primeros registros del PSG, siempre
	ld hl,07d03h		;4925   ; 0x7D03 registros del PSG
	sub a			;4928
psg_registro:		; Uno, con la BIOS
	ld e,(hl)			;4929
	call 00093h		;492a   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;492d
	inc a			;492e
	cp 00bh		;492f
	jp nz,psg_registro		;4931   ; psg_registro: Uno, con la BIOS
	ld a,(hl)			;4934   ; la forma de la envolvente propia del PSG
	and a			;4935
	ret z			;4936   ; no se usa
	res 7,a		;4937   ; el bit 7 dice si ya estaba puesta
	ld (07d11h),a		;4939   ; 0x7D11 la forma puesta en el PSG
	jp m,psg_ritmo		;493c   ; escribir R#13 la hace empezar de nuevo: solo si toca
	ld e,a			;493f
	ld a,00dh		;4940
	call 00093h		;4942   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
psg_ritmo:		; Lo deprisa que va: registros 11 y 12
	inc hl			;4945
	ld a,00bh		;4946
	ld e,(hl)			;4948
	call 00093h		;4949   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;494c
	ld a,00ch		;494d
	ld e,(hl)			;494f
	jp 00093h		;4950   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG

; ----------------------------------------------------------------------
; DATOS espera_larga: `push hl` y `pop hl`: una espera algo mas larga, a la
;   que nadie salta
;   0x4953..0x4955  (2 bytes)
DATA_espera_larga:
	defb 0e5h,0e1h	; 4953

; ======================================================================
; CODIGO 0x4955..0x49f1  (156 bytes)
; ======================================================================


espera_chip:		; Una espera entre escrituras al chip
	push hl			;4955
	pop hl			;4956
espera_corta:		; Solo la llamada y el `ret`
	ret			;4957

; ----------------------------------------------------------------------
; ===== DESLIZAR EL TONO =====
; ----------------------------------------------------------------------
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;4958   ; +0x20 paso del deslizamiento
	cp 040h		;495b
	jp c,desliza_fraccion		;495d   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;4960   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;4962
	ld a,(07d02h)		;4963   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;4966   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;4968   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;496a   ; +0x13 la nota
	and a			;496d
	jr z,desliza_parte		;496e   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;4970   ; +0x04 cuanto se transporta
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;4973   ; +0x1B cuanto se acerca el tono
	ret			;4976
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;4977   ; +0x1B cuanto se acerca el tono
	and a			;497a
	ret z			;497b
	exx			;497c   ; al otro juego de registros: los avisos
	bit 6,e		;497d   ; ¿desliza hacia arriba?
	exx			;497f
	jr nz,desliza_arriba		;4980   ; hacia arriba o hacia abajo
	sub c			;4982
	jr desliza_mira		;4983   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;4985
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;4986   ; desliza_calla: Callada
	ld b,(ix+009h)		;4988   ; +0x09 instrumento de FM
	rlc b		;498b
	jr z,desliza_psg		;498d   ; desliza_psg: PSG: 120
	ld hl,05502h		;498f
	cp 061h		;4992
	jr desliza_tono		;4994   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,055c2h		;4996
	cp 079h		;4999
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;499b   ; desliza_fin: Fuera de la tabla
	ld (ix+01bh),a		;499d   ; +0x1B cuanto se acerca el tono
	add a,a			;49a0   ; x2
	ld e,a			;49a1
	ld d,000h		;49a2
	add hl,de			;49a4
	ld e,(hl)			;49a5
	inc hl			;49a6
	ld d,(hl)			;49a7
	ld (ix+016h),e		;49a8   ; +0x16 periodo, byte bajo
	ld (ix+017h),d		;49ab   ; +0x17 periodo, byte alto
	ret			;49ae
desliza_fin:		; Fuera de la tabla
	sub a			;49af
desliza_calla:		; Callada
	ld (ix+01bh),a		;49b0   ; +0x1B cuanto se acerca el tono
	ld (ix+016h),a		;49b3   ; +0x16 periodo, byte bajo
	ld (ix+017h),a		;49b6   ; +0x17 periodo, byte alto
	ret			;49b9
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;49ba   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;49bd   ; +0x17 periodo, byte alto
	ld b,h			;49c0
	ld c,l			;49c1
desliza_divide:		; Dividido por dos tantas veces
	srl b		;49c2
	rr c		;49c4
	dec a			;49c6
	jp nz,desliza_divide		;49c7   ; desliza_divide: Dividido por dos tantas veces
	exx			;49ca   ; al otro juego de registros: los avisos
	bit 6,e		;49cb   ; ¿desliza hacia arriba?
	exx			;49cd
	jr nz,desliza_resta		;49ce   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;49d0
	ld a,h			;49d1
	cp 010h		;49d2
	jr c,desliza_guarda		;49d4   ; desliza_guarda: Lo apunta
	jp desliza_tope		;49d6   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;49d9
	sbc hl,bc		;49da
	jr nc,desliza_guarda		;49dc   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;49de
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;49e1   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;49e4   ; +0x17 periodo, byte alto
	ret			;49e7

; ----------------------------------------------------------------------
; ===== LEER LA PARTITURA =====
; ----------------------------------------------------------------------
lee:		; La orden siguiente
	ld e,(ix+007h)		;49e8   ; +0x07 la partitura, byte bajo
	ld d,(ix+008h)		;49eb   ; +0x08 la partitura, byte alto
	jp lee_byte		;49ee   ; lee_byte: Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0x49f1..0x49f2  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; 49f1

; ======================================================================
; CODIGO 0x49f2..0x4a0f  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;49f2
	and a			;49f3
	jp p,nota		;49f4   ; nota: Una nota: su periodo y lo que dura
	cp 0c0h		;49f7
	jp nc,nota_tambor		;49f9   ; nota_tambor: 0xC0 a 0xDF: un tambor
	inc de			;49fc
	ld hl,049f1h		;49fd   ; la orden vuelve a 49F1
	push hl			;4a00
	ld hl,04a0fh		;4a01
	ld b,000h		;4a04
	add a,a			;4a06   ; x2
	ld c,a			;4a07
	add hl,bc			;4a08
	ld a,(hl)			;4a09
	inc hl			;4a0a
	ld h,(hl)			;4a0b
	ld l,a			;4a0c
	ld a,(de)			;4a0d   ; el parametro
	jp (hl)			;4a0e

; ----------------------------------------------------------------------
; DATOS ordenes: Las 43 ordenes de las partituras, de la 0x80 a la 0xAA
;   0x4a0f..0x4a65  (86 bytes)
DATA_ordenes:
	defw 04a67h,04a6eh,04a8bh,04a95h,04a9dh,04b88h,04a85h,04af4h	; 4a0f
	defw 04a99h,04ab1h,04adeh,04af8h,04a6ch,04ac1h,04acah,04aceh	; 4a1f
	defw 04adah,04b08h,04c40h,04b21h,04b46h,04b62h,04b92h,04c23h	; 4a2f
	defw 04bb4h,04b96h,04ba0h,04badh,04b0eh,04bb8h,04b6bh,04bbch	; 4a3f
	defw 04c2ah,04b74h,04b7eh,04c84h,04c8fh,04c93h,04c9eh,04ca7h	; 4a4f
	defw 04cafh,04cb9h,05886h	; 4a5f  -> L_4CAF o_forma o_recuerda

; ----------------------------------------------------------------------
; DATOS ordenes_resto: Una mas, la 0xAB, que no es una orden: apunta a
;   guarda_musica y ninguna partitura la usa
;   0x4a65..0x4a67  (2 bytes)
DATA_ordenes_resto:
	defw 0589fh	; 4a65  -> guarda_musica

; ======================================================================
; CODIGO 0x4a67..0x51a4  (1853 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;4a67
	inc de			;4a68   ; al parametro
	ld a,(de)			;4a69
	ld h,a			;4a6a
	ex de,hl			;4a6b
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;4a6c
	ret			;4a6d
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;4a6e
	cp 011h		;4a6f
	jr z,o_repite2		;4a71   ; o_repite2: La cuenta de fuera
	dec (ix+010h)		;4a73   ; +0x10 repeticion de dentro
	ld a,(de)			;4a76
	jp nz,o_salta		;4a77   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4a7a
	ret			;4a7b
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;4a7c   ; +0x11 repeticion de fuera
	ld a,(de)			;4a7f
	jp nz,o_salta		;4a80   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4a83
	ret			;4a84
o_acaba_y:		; 0x86: acaba y deja su numero en 7D00
	ld a,(ix+014h)		;4a85   ; +0x14 que sonido es
	ld (07d00h),a		;4a88   ; 0x7D00 aviso del sonido, para el BASIC
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;4a8b   ; +0x00 que suena
o_deja:		; Sale sin tocar mas esta voz
	pop hl			;4a8f
	pop hl			;4a90
	exx			;4a91   ; cambia de registros
	jp voz_siguiente		;4a92   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;4a95   ; +0x03 temblor
	ret			;4a98
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;4a99   ; +0x02 envolvente
	ret			;4a9c
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;4a9d
	jr z,o_portamento_no		;4a9e   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;4aa0   ; el paso
	set 0,(ix+00ch)		;4aa3   ; +0x0C mas avisos
	ld (ix+013h),000h		;4aa7   ; +0x13 la nota
	ret			;4aab
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;4aac   ; +0x0C mas avisos
	ret			;4ab0
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;4ab1
	jr z,o_sin_transporte		;4ab3   ; o_sin_transporte: 0x80: ninguno
	add a,(ix+004h)		;4ab5   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4ab8   ; +0x04 cuanto se transporta
	ret			;4abb
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;4abc   ; +0x04 cuanto se transporta
	ret			;4ac0
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;4ac1
	push ix		;4ac2
	pop hl			;4ac4
	add hl,bc			;4ac5
	inc de			;4ac6   ; al parametro
	ld a,(de)			;4ac7
	ld (hl),a			;4ac8
	ret			;4ac9
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;4aca   ; +0x1C tono de llegada, byte bajo
	ret			;4acd
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;4ace
	jr z,o_ruido_pon		;4acf   ; o_ruido_pon: De 0 a 31
	add a,(ix+01dh)		;4ad1   ; +0x1D tono de llegada, byte alto, o el ruido
	and 01fh		;4ad4
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;4ad6   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4ad9
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;4ada   ; +0x00 que suena
	ret			;4add
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;4ade   ; +0x01 volumen
	and a			;4ae1
	jp p,o_volumen_mas		;4ae2   ; o_volumen_mas: Hasta 15
	add a,c			;4ae5
	jr c,o_volumen_pon		;4ae6   ; o_volumen_pon: 0x87: el volumen tal cual
	ld (ix+001h),000h		;4ae8   ; +0x01 volumen
	ret			;4aec
o_volumen_mas:		; Hasta 15
	add a,c			;4aed
	cp 010h		;4aee
	jr c,o_volumen_pon		;4af0   ; o_volumen_pon: 0x87: el volumen tal cual
	ld a,00fh		;4af2
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;4af4   ; +0x01 volumen
	ret			;4af7
o_toca:		; 0x8B: toca otro sonido; si le quita esta voz, lo deja
	ld b,(ix+014h)		;4af8   ; +0x14 que sonido es
	push bc			;4afb
	call pide		;4afc   ; pide: Toca el sonido A sin tocar los registros de quien llama
	pop bc			;4aff
	ld a,b			;4b00
	cp (ix+014h)		;4b01   ; +0x14 que sonido es
	ret z			;4b04
	jp o_deja		;4b05   ; o_deja: Sale sin tocar mas esta voz
o_avisa:		; 0x91: pone bits en 7D00
	ld hl,07d00h		;4b08   ; 0x7D00 aviso del sonido, para el BASIC
	or (hl)			;4b0b
	ld (hl),a			;4b0c
	ret			;4b0d
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;4b0e   ; +0x10 repeticion de dentro
	ld c,a			;4b11
	inc de			;4b12   ; al parametro
	ld a,(de)			;4b13
	ld l,a			;4b14
	inc de			;4b15   ; al parametro
	ld a,(de)			;4b16
	ld h,a			;4b17
	add hl,bc			;4b18
	ld a,(hl)			;4b19
	add a,(ix+004h)		;4b1a   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4b1d   ; +0x04 cuanto se transporta
	ret			;4b20
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;4b21   ; +0x0B avisos de la voz
	res 1,c		;4b24   ; ya no: repetida, no suena
	res 4,c		;4b26   ; bit 7 del dato: en vez de bajar, sube
	and a			;4b28
	jp p,o_baja_volumen_4B2E		;4b29
	set 4,c		;4b2c
o_baja_volumen_4B2E:
	and 00fh		;4b2e
	ld (ix+01ah),a		;4b30   ; +0x1A hasta que volumen
	inc de			;4b33   ; al parametro
	ld a,(de)			;4b34
	ld (ix+018h),a		;4b35   ; +0x18 lo deprisa que cambia el volumen
	ld (ix+019h),b		;4b38   ; +0x19 cuenta del volumen
	set 5,c		;4b3b
	and a			;4b3d
	jr nz,o_baja_marca		;4b3e   ; o_baja_marca: Con paso 0, ya no
	res 5,c		;4b40
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;4b42   ; +0x0B avisos de la voz
	ret			;4b45
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;4b46   ; +0x0B avisos de la voz
	res 6,b		;4b49
	and a			;4b4b
	jp p,o_desliza_paso		;4b4c   ; o_desliza_paso: El paso; con 0, no desliza
	set 6,b		;4b4f
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;4b51
	and 07fh		;4b53
	jr z,o_desliza_no		;4b55   ; o_desliza_no: Ya no
	ld (ix+020h),a		;4b57   ; +0x20 paso del deslizamiento
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;4b5a   ; +0x0B avisos de la voz
	ret			;4b5d
o_desliza_no:		; Ya no
	res 7,b		;4b5e
	jr o_desliza_guarda		;4b60   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;4b62   ; +0x0B avisos de la voz
	jp z,o_salta		;4b66   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4b69
	ret			;4b6a
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;4b6b   ; +0x0C mas avisos
	jp nz,o_salta		;4b6f   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4b72
	ret			;4b73
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(07d5dh)		;4b74   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4b77
	ld a,(de)			;4b78
	jp m,o_salta		;4b79   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4b7c
	ret			;4b7d
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(07d5dh)		;4b7e   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4b81
	ld a,(de)			;4b82
	jp p,o_salta		;4b83   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4b86
	ret			;4b87
o_si_audio:		; 0x85: salta si no es MSX-AUDIO
	ld a,(07d5dh)		;4b88   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;4b8b   ; MSX-AUDIO
	jp nz,o_salta		;4b8d   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4b90
	ret			;4b91
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;4b92   ; +0x05 lo deprisa que va
	ret			;4b95
o_ligada:		; 0x99: une o separa las notas
	ld a,(ix+000h)		;4b96   ; +0x00 que suena
	xor 010h		;4b99
	ld (ix+000h),a		;4b9b   ; +0x00 que suena
	dec de			;4b9e
	ret			;4b9f
o_llama:		; 0x9A: va a otra direccion y apunta por donde seguir
	ld c,a			;4ba0
	inc de			;4ba1
	ld a,(de)			;4ba2
	ld (ix+026h),e		;4ba3   ; +0x26: por donde seguir
	ld (ix+027h),d		;4ba6   ; +0x27 por donde seguir, byte alto
	ld e,c			;4ba9
	ld d,a			;4baa
	dec de			;4bab
	ret			;4bac
o_vuelve:		; 0x9B: vuelve
	ld e,(ix+026h)		;4bad   ; +0x26 por donde seguir, byte bajo
	ld d,(ix+027h)		;4bb0   ; +0x27 por donde seguir, byte alto
	ret			;4bb3
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;4bb4   ; +0x06 su voz
	ret			;4bb7
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;4bb8   ; +0x15 cuando se corta
	ret			;4bbb
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,07d02h		;4bbc   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	cp 0ffh		;4bbf   ; 0xFF lo quita
	jr nz,o_funde_pon		;4bc1   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;4bc3   ; ya no: hay fundido
	ld a,00fh		;4bc5
	ld (07d16h),a		;4bc7   ; 0x7D16 volumen general
	ld bc,00028h		;4bca
	ld hl,07d6bh		;4bcd   ; 0x7D6B los avisos de la primera voz
	ld a,00ch		;4bd0
funde_quita_4BD2:
	res 3,(hl)		;4bd2
	add hl,bc			;4bd4
	dec a			;4bd5
	jr nz,funde_quita_4BD2		;4bd6
	ret			;4bd8
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;4bd9
	inc de			;4bda   ; al parametro
	ld a,(de)			;4bdb
	ld b,a			;4bdc
	and 00fh		;4bdd
	ld (07d15h),a		;4bdf   ; 0x7D15 volumen general al que va
	res 4,(hl)		;4be2
	set 5,(hl)		;4be4
	bit 7,b		;4be6
	jr z,o_funde_pon_4BEC		;4be8
	set 4,(hl)		;4bea
o_funde_pon_4BEC:
	sub a			;4bec
	ld (07d14h),a		;4bed   ; 0x7D14 cuenta del volumen general
	inc de			;4bf0   ; al parametro
	ld a,(de)			;4bf1
	ld (07d13h),a		;4bf2   ; 0x7D13 cada cuantos cuadros baja el volumen general
	inc de			;4bf5   ; al parametro
	ld a,(de)			;4bf6
	and a			;4bf7
	jp m,o_funde_pon_4BFE		;4bf8
	ld (07d16h),a		;4bfb   ; y desde que volumen, si no es negativo
o_funde_pon_4BFE:
	push de			;4bfe
	ld a,c			;4bff
	and 00fh		;4c00   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;4c02
	ld a,c			;4c03
	rrca			;4c04
	rrca			;4c05
	rrca			;4c06
	and 01eh		;4c07
	ld e,a			;4c09
	ld d,000h		;4c0a
	ld hl,054e8h		;4c0c
	add hl,de			;4c0f
	ld e,(hl)			;4c10
	inc hl			;4c11
	ld d,(hl)			;4c12
	ld hl,0000bh		;4c13
	add hl,de			;4c16
	ld de,00028h		;4c17   ; 0x28 bytes por ficha
o_funde_pon_4C1A:
	set 3,(hl)		;4c1a   ; cada una, marcada
	add hl,de			;4c1c
	dec b			;4c1d
	jp p,o_funde_pon_4C1A		;4c1e
	pop de			;4c21
	ret			;4c22
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;4c23   ; +0x21 desafina
	ld (ix+021h),a		;4c26   ; +0x21 desafina
	ret			;4c29
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;4c2a
	jr nz,o_doble_pon		;4c2b   ; o_doble_pon: Donde estan sus cuatro bytes
	res 0,(ix+00bh)		;4c2d   ; +0x0B avisos de la voz
	ret			;4c31
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;4c32   ; la otra voz, la que dobla a esta
	ld (ix+022h),e		;4c36
	ld (ix+023h),d		;4c39
	inc de			;4c3c
	inc de			;4c3d
	inc de			;4c3e
	ret			;4c3f
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,07d5dh		;4c40   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;4c43   ; hay FM
	ret p			;4c45   ; sin FM no hay nada que hacer
	cp 006h		;4c46
	jr z,o_modo_seis		;4c48   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;4c4a   ; sin tambores
	ret nz			;4c4c
	set 6,(hl)		;4c4d   ; sin tambores
	ld c,016h		;4c4f
	ld a,0ffh		;4c51
	ld (07d38h),a		;4c53   ; los tres instrumentos de esos canales, por mandar
	ld (07d39h),a		;4c56   ; 0x7D39 tambores de antes
	ld (07d3ah),a		;4c59   ; 0x7D3A lo ultimo mandado a los chips
	bit 5,(hl)		;4c5c   ; MSX-AUDIO
	jr z,o_modo_tambores_4C62		;4c5e
	ld c,0a6h		;4c60
o_modo_tambores_4C62:
	push de			;4c62
	ld de,07d4ch		;4c63
	ld hl,07d55h		;4c66
	ld b,003h		;4c69
	call prepara_vol_5300		;4c6b   ; sus tres teclas sueltas
	pop de			;4c6e
	sub a			;4c6f
	ld (07d44h),a		;4c70
	ret			;4c73
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;4c74
	ret z			;4c76
	res 6,(hl)		;4c77
	push de			;4c79
	call prepara_5288		;4c7a   ; otra vez los tonos de los tambores
	pop de			;4c7d
	ld a,020h		;4c7e
	ld (07d44h),a		;4c80
	ret			;4c83
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,07d5dh		;4c84   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;4c87   ; hay FM
	jr z,o_instrumento_fin		;4c89   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;4c8b   ; +0x09 instrumento de FM
o_instrumento_fin:		; Sin FM no se toca
	ret			;4c8e
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;4c8f   ; +0x0A octava o tambor
	ret			;4c92
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(07d5dh)		;4c93   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4c96
	jp p,o_no_salta		;4c97   ; o_no_salta: Ninguno
o_salta_una:		; Un byte mas
	inc de			;4c9a
	ret			;4c9b
o_no_salta:		; Ninguno
	dec de			;4c9c
	ret			;4c9d
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(07d5dh)		;4c9e   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4ca1
	jp p,o_salta_una		;4ca2   ; o_salta_una: Un byte mas
	jr o_no_salta		;4ca5   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;4ca7   ; +0x06 su voz
	jr z,o_si_canal_4CAE		;4caa   ; si es su voz
	inc de			;4cac
	inc de			;4cad
o_si_canal_4CAE:
	ret			;4cae
L_4CAF:
	inc de			;4caf   ; si no, mira otra
	cp (ix+006h)		;4cb0   ; +0x06 su voz
	ld a,(de)			;4cb3
	jp z,o_salta		;4cb4   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4cb7
	ret			;4cb8
o_forma:		; 0xA9: usa la envolvente propia del PSG: forma y rapidez
	and a			;4cb9
	jp z,o_forma_no		;4cba   ; con 0, la quita
	ld (ix+002h),a		;4cbd   ; +0x02 envolvente
	set 4,(ix+001h)		;4cc0   ; volumen 16: el que manda es el PSG
	inc de			;4cc4
	ld a,(de)			;4cc5
	ld (ix+024h),a		;4cc6   ; +0x24 periodo de la envolvente propia, byte bajo
	inc de			;4cc9
	ld a,(de)			;4cca
	ld (ix+025h),a		;4ccb   ; +0x25 periodo de la envolvente propia, byte alto
	ret			;4cce
o_forma_no:		; Vuelve a la envolvente del programa
	res 4,(ix+001h)		;4ccf   ; +0x01 volumen
	inc de			;4cd3
	ld a,(de)			;4cd4
	ld (ix+002h),a		;4cd5   ; +0x02 envolvente
	inc de			;4cd8
	ret			;4cd9

; ----------------------------------------------------------------------
; ===== NOTAS =====
; ----------------------------------------------------------------------
nota_misma:		; 0xE0 en adelante: la misma nota, otra vez
	ld a,(ix+013h)		;4cda   ; +0x13 la nota
	jp nota_pon		;4cdd   ; nota_pon: La apunta
nota_tambor:		; 0xC0 a 0xDF: un tambor
	cp 0e0h		;4ce0
	jp nc,nota_misma		;4ce2   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	sub 0c0h		;4ce5   ; cuatro bytes cada uno
	jr c,nota_misma		;4ce7   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	add a,a			;4ce9   ; x8: ocho bytes por tambor
	add a,a			;4cea   ; x2
	add a,a			;4ceb   ; x4
	ld c,a			;4cec
	ld b,000h		;4ced
	ld a,(ix+009h)		;4cef   ; +0x09 instrumento de FM
	and a			;4cf2
	jr z,tambor_psg		;4cf3   ; tambor_psg: En el PSG: envolvente, deslizado y ruido
	ld hl,05826h		;4cf5   ; con FM
	jp tambor_psg_4CFE		;4cf8
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,057c6h		;4cfb
tambor_psg_4CFE:
	add hl,bc			;4cfe
	ld a,(hl)			;4cff   ; el instrumento de FM
	ld (ix+009h),a		;4d00   ; +0x09 instrumento de FM
	inc hl			;4d03
	ld a,(hl)			;4d04
	ld (ix+002h),a		;4d05   ; +0x02 envolvente
tambor_ruido:		; Su periodo de ruido y que suena
	inc hl			;4d08
	ld a,(hl)			;4d09
	ld c,a			;4d0a
	inc hl			;4d0b
	ld a,(hl)			;4d0c
	ld b,a			;4d0d
	and 01fh		;4d0e
	ld (ix+01dh),a		;4d10   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+00ah),a		;4d13   ; +0x0A octava o tambor
	ld a,b			;4d16
	and 060h		;4d17
	rlca			;4d19
	rlca			;4d1a
	rlca			;4d1b
	ld b,a			;4d1c
	ld a,(ix+000h)		;4d1d   ; +0x00 que suena
	and 0fch		;4d20
	or b			;4d22
	ld (ix+000h),a		;4d23   ; +0x00 que suena
	bit 7,(hl)		;4d26   ; ¿desliza?
	jr nz,tambor_ruido_4D31		;4d28
	res 7,(ix+00bh)		;4d2a   ; +0x0B avisos de la voz
	jp tambor_vibra		;4d2e   ; tambor_vibra: Su vibrato
tambor_ruido_4D31:
	ld a,c			;4d31
tambor_desliza:		; Con deslizado
	call o_desliza		;4d32   ; o_desliza: 0x94: desliza el tono
	ld c,000h		;4d35
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;4d37   ; +0x03 temblor
	inc hl			;4d3a
	ld a,(hl)			;4d3b
nota:		; Una nota: su periodo y lo que dura
	inc de			;4d3c
nota_pon:		; La apunta
	ex af,af'			;4d3d
	ld a,(ix+013h)		;4d3e   ; +0x13 la nota
	and a			;4d41
	ex af,af'			;4d42
	ld (ix+013h),a		;4d43   ; +0x13 la nota
	call periodo		;4d46   ; periodo: El periodo de la nota A, con su transporte y su desafinado
	ld a,(ix+013h)		;4d49   ; +0x13 la nota
	and a			;4d4c
	jr z,nota_pon_4D64		;4d4d
	bit 0,(ix+00ch)		;4d4f   ; +0x0C mas avisos
	jr z,nota_pon_4D64		;4d53
	ld (ix+01dh),b		;4d55   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01ch),c		;4d58   ; +0x1C tono de llegada, byte bajo
	ex af,af'			;4d5b
	jp z,nota_pon_4D63		;4d5c
	ex af,af'			;4d5f
	jp nota_pon_4D6A		;4d60
nota_pon_4D63:
	ex af,af'			;4d63
nota_pon_4D64:
	ld (ix+017h),b		;4d64   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;4d67   ; +0x16 periodo, byte bajo
nota_pon_4D6A:
	ld a,(de)			;4d6a
	cp 0e0h		;4d6b
	jp nc,nota_larga		;4d6d   ; nota_larga: Otra duracion
	ld a,(ix+012h)		;4d70   ; si no la trae, la de costumbre
	jp nota_empieza		;4d73   ; nota_empieza: La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
nota_larga:		; Otra duracion
	sub 0e0h		;4d76
	jp nz,nota_tabla		;4d78   ; nota_tabla: 0xE1 en adelante: una de las de la tabla
	inc de			;4d7b   ; al parametro
	ld a,(de)			;4d7c
	jp nota_dura		;4d7d   ; nota_dura: La lee
nota_tabla:		; 0xE1 en adelante: una de las de la tabla
	ld hl,058cfh		;4d80
	ld c,a			;4d83
	ld b,000h		;4d84
	add hl,bc			;4d86
	ld a,(hl)			;4d87
nota_dura:		; La lee
	inc de			;4d88
nota_empieza:		; La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
	ld (ix+00eh),a		;4d89   ; +0x0E cuadros de la nota
	ld (ix+012h),a		;4d8c   ; +0x12 la duracion de antes
	ld hl,07d02h		;4d8f   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	sub a			;4d92
	ld (ix+00dh),a		;4d93   ; +0x0D cuadros que lleva la nota
	ld (ix+01fh),a		;4d96   ; +0x1F por donde va el temblor
	ex af,af'			;4d99
	jr z,nota_nueva		;4d9a   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;4d9c   ; +0x00 que suena
	jr nz,nota_guarda		;4da0   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;4da2   ; +0x1E por donde va la envolvente
	set 2,(ix+00bh)		;4da6   ; +0x0B avisos de la voz
	set 6,(hl)		;4daa
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;4dac   ; +0x0C mas avisos
	set 7,(hl)		;4db0
	ld (ix+008h),d		;4db2   ; +0x08 la partitura, byte alto
	ld (ix+007h),e		;4db5   ; +0x07 la partitura, byte bajo
	exx			;4db8   ; cambia de registros
	ld d,(ix+000h)		;4db9   ; +0x00 que suena
	ld e,(ix+00bh)		;4dbc   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;4dbf   ; +0x0C mas avisos
	exx			;4dc2   ; cambia de registros
	ret			;4dc3
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;4dc4
	and a			;4dc7
	ret z			;4dc8
	bit 3,(ix+000h)		;4dc9   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;4dcd   ; periodo_ruido: La nota, al ruido
	add a,(ix+004h)		;4dcf   ; +0x04 cuanto se transporta
	add a,a			;4dd2   ; x2
	ld c,a			;4dd3
	ld a,(ix+009h)		;4dd4   ; +0x09 instrumento de FM
	and a			;4dd7
	jr z,periodo_psg		;4dd8   ; periodo_psg: PSG
	ld hl,05502h		;4dda
	jp periodo_lee		;4ddd   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,055c2h		;4de0
periodo_lee:		; De la tabla
	add hl,bc			;4de3
	ld c,(hl)			;4de4
	inc hl			;4de5
	ld b,(hl)			;4de6
	ld a,(ix+021h)		;4de7   ; +0x21 desafina
	and a			;4dea
	ret z			;4deb
	ld h,000h		;4dec
	jp p,periodo_desafina		;4dee   ; periodo_desafina: El desafinado, con signo
	dec h			;4df1
periodo_desafina:		; El desafinado, con signo
	ld l,a			;4df2
	add hl,bc			;4df3
	ld c,l			;4df4
	ld b,h			;4df5
	ret			;4df6
periodo_ruido:		; La nota, al ruido
	ld c,a			;4df7
	add a,(ix+004h)		;4df8   ; +0x04 cuanto se transporta
	dec a			;4dfb
	ld (ix+01dh),a		;4dfc   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4dff

; ----------------------------------------------------------------------
; ===== ENVOLVENTE Y VIBRATO =====
; ----------------------------------------------------------------------
envolvente:		; El volumen de este cuadro
	ld hl,05983h		;4e00
	ld c,a			;4e03
	ld b,000h		;4e04
	add hl,bc			;4e06
	ld e,(hl)			;4e07
	inc hl			;4e08
	ld d,(hl)			;4e09
	ex de,hl			;4e0a
	ld c,(ix+01eh)		;4e0b   ; +0x1E por donde va la envolvente
	add hl,bc			;4e0e
	ld a,(hl)			;4e0f
	and a			;4e10
	jp p,env_paso		;4e11   ; env_paso: Un paso mas
	cp 080h		;4e14
	jr nz,env_orden		;4e16   ; env_orden: 0x81 a 0x84: ordenes
	dec hl			;4e18
	ld a,(hl)			;4e19
	jp env_suma		;4e1a   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;4e1d   ; orden_curva: Ordenes de las envolventes y los vibratos
env_paso:		; Un paso mas
	inc c			;4e20
	ld (ix+01eh),c		;4e21   ; +0x1E por donde va la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;4e24   ; +0x01 volumen
	sub 00fh		;4e27
	jp nc,env_guarda		;4e29   ; env_guarda: El volumen de la voz
	sub a			;4e2c
env_guarda:		; El volumen de la voz
	ld (07d5fh),a		;4e2d   ; 0x7D5F volumen de esta voz
	ret			;4e30
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;4e31
	jp nz,curva_vuelve		;4e33   ; curva_vuelve: 0x82: al principio
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;4e36   ; a donde
	ld a,c			;4e37
	ld c,(hl)			;4e38
	sbc hl,bc		;4e39
	sub c			;4e3b   ; el paso nuevo
	ld c,a			;4e3c
	dec hl			;4e3d
	ld a,(hl)			;4e3e
	ret			;4e3f
curva_vuelve:		; 0x82: al principio
	cp 082h		;4e40
	jp nz,curva_espera		;4e42   ; curva_espera: 0x83: se queda hasta que se suelte la nota
	sbc hl,bc		;4e45
	ld a,(hl)			;4e47
	ld c,000h		;4e48
	ret			;4e4a
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;4e4b
	jp nz,curva_repite		;4e4d   ; curva_repite: 0x84: salta mientras no se suelte
	exx			;4e50   ; al otro juego de registros: los avisos
	bit 2,e		;4e51   ; ¿nota soltada?
	exx			;4e53
	jr z,curva_suelta		;4e54   ; curva_suelta: Ya soltada: sigue
	dec hl			;4e56
	ld a,(hl)			;4e57
	dec c			;4e58
	ret			;4e59
curva_suelta:		; Ya soltada: sigue
	inc c			;4e5a
	inc hl			;4e5b
	ld a,(hl)			;4e5c
	ret			;4e5d
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;4e5e   ; al otro juego de registros: los avisos
	bit 2,e		;4e5f   ; ¿nota soltada?
	exx			;4e61
	jr nz,curva_salta		;4e62   ; curva_salta: 0x81: al punto que diga el byte siguiente
	inc c			;4e64
	inc c			;4e65
	inc hl			;4e66
	inc hl			;4e67
	ld a,(hl)			;4e68
	ret			;4e69
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,0593ch		;4e6a
	ld c,a			;4e6d
	ld b,000h		;4e6e
	add hl,bc			;4e70
	ld e,(hl)			;4e71
	inc hl			;4e72
	ld d,(hl)			;4e73
	ex de,hl			;4e74
	ld c,(ix+01fh)		;4e75   ; +0x1F por donde va el temblor
	add hl,bc			;4e78
	ld a,(hl)			;4e79
	and a			;4e7a
	jp p,vib_paso		;4e7b   ; vib_paso: Un paso mas
	cp 085h		;4e7e
	jp nc,vib_paso		;4e80   ; vib_paso: Un paso mas
	call orden_curva		;4e83   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;4e86
	ld (ix+01fh),c		;4e87   ; +0x1F por donde va el temblor
	ld e,(ix+003h)		;4e8a   ; +0x03 temblor
	bit 7,e		;4e8d   ; ¿desliza?
	jp z,vib_suma		;4e8f   ; bit 7: al reves
	cpl			;4e92
	inc a			;4e93
vib_suma:		; Se resta del periodo
	and a			;4e94
	ret z			;4e95
	ld b,000h		;4e96
	ld c,a			;4e98
	jp p,vib_pon		;4e99   ; vib_pon: Lo apunta
	dec b			;4e9c
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;4e9d   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;4ea0   ; +0x17 periodo, byte alto
	ld a,h			;4ea3
	or l			;4ea4
	ret z			;4ea5
	ld a,h			;4ea6
	sbc hl,bc		;4ea7
	bit 6,e		;4ea9
	jp z,vib_pon_4EBF		;4eab
	cp h			;4eae
	jr z,vib_pon_4EBF		;4eaf
	bit 7,b		;4eb1
	jr z,vib_pon_4EBA		;4eb3
	ld (ix+016h),0ffh		;4eb5   ; el que sale, al tope
	ret			;4eb9
vib_pon_4EBA:
	ld (ix+016h),000h		;4eba   ; +0x16 periodo, byte bajo
	ret			;4ebe
vib_pon_4EBF:
	ld (ix+016h),l		;4ebf   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;4ec2   ; +0x17 periodo, byte alto
	ret			;4ec5
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;4ec6   ; +0x17 periodo, byte alto
	ld l,(ix+016h)		;4ec9   ; +0x16 periodo, byte bajo
	ld a,l			;4ecc   ; ¿HL = 0?
	or h			;4ecd
	ret z			;4ece
	ld b,(ix+01dh)		;4ecf   ; +0x1D tono de llegada, byte alto, o el ruido
	ld c,(ix+01ch)		;4ed2   ; +0x1C tono de llegada, byte bajo
	ld a,(ix+009h)		;4ed5   ; +0x09 instrumento de FM
	and a			;4ed8
	jp nz,portamento_fm		;4ed9   ; en FM se compara la octava aparte
	push hl			;4edc
	sbc hl,bc		;4edd
	pop hl			;4edf
	ret z			;4ee0   ; ya esta
	jr c,portamento_mas		;4ee1   ; portamento_mas: PSG, hacia arriba
	ld a,l			;4ee3
	sub (ix+020h)		;4ee4   ; +0x20 paso del deslizamiento
	ld l,a			;4ee7
	jr nc,portamento_menos		;4ee8   ; portamento_menos: Sin pasarse
	dec h			;4eea
	jp portamento_menos		;4eeb   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;4eee
	add a,(ix+020h)		;4eef   ; +0x20 paso del deslizamiento
	ld l,a			;4ef2
	jr nc,portamento_mas_4EF6		;4ef3
	inc h			;4ef5
portamento_mas_4EF6:
	push hl			;4ef6
	and a			;4ef7
	sbc hl,bc		;4ef8
	pop hl			;4efa
	jr z,portamento_guarda		;4efb   ; portamento_guarda: Lo apunta
	jr c,portamento_guarda		;4efd   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;4eff   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;4f02   ; +0x16 periodo, byte bajo
	ret			;4f05
portamento_menos:		; Sin pasarse
	push hl			;4f06
	and a			;4f07
	sbc hl,bc		;4f08
	pop hl			;4f0a
	jr c,portamento_llega		;4f0b   ; portamento_llega: Ya: justo en la nota
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;4f0d   ; +0x17 periodo, byte alto
	ld (ix+016h),l		;4f10   ; +0x16 periodo, byte bajo
portamento_guarda_4F13:
	ret			;4f13
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;4f14
	cp b			;4f15
	jr nz,portamento_octava		;4f16   ; portamento_octava: De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;4f18
	cp c			;4f19
	jr z,portamento_guarda_4F13		;4f1a
	jr c,portamento_fm_4F2A		;4f1c
	sub (ix+020h)		;4f1e   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_4F26		;4f21
portamento_fm_4F23:
	cp c			;4f23
	jr nc,portamento_fm_4F32		;4f24
portamento_fm_4F26:
	ld (ix+016h),c		;4f26   ; +0x16 periodo, byte bajo
	ret			;4f29
portamento_fm_4F2A:
	add a,(ix+020h)		;4f2a   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_4F26		;4f2d
portamento_fm_4F2F:
	cp c			;4f2f
	jr nc,portamento_fm_4F26		;4f30
portamento_fm_4F32:
	ld (ix+016h),a		;4f32   ; +0x16 periodo, byte bajo
	ret			;4f35
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;4f36
	jr c,portamento_octava_4F50		;4f37
	sub (ix+020h)		;4f39   ; +0x20 paso del deslizamiento
	jr z,portamento_octava_4F40		;4f3c
	jr nc,portamento_fm_4F32		;4f3e
portamento_octava_4F40:
	sub 001h		;4f40
	ld l,a			;4f42
	dec h			;4f43
	dec h			;4f44
	ld (ix+017h),h		;4f45   ; +0x17 periodo, byte alto
	ld a,h			;4f48
	cp b			;4f49
	jr nz,portamento_octava_4F61		;4f4a
	ld a,l			;4f4c
	jp portamento_fm_4F23		;4f4d
portamento_octava_4F50:
	add a,(ix+020h)		;4f50   ; +0x20 paso del deslizamiento
	jr nc,portamento_fm_4F32		;4f53
	inc a			;4f55
	ld l,a			;4f56
	inc h			;4f57
	inc h			;4f58
	ld (ix+017h),h		;4f59   ; +0x17 periodo, byte alto
	ld a,h			;4f5c
	cp b			;4f5d
	ld a,l			;4f5e
	jr z,portamento_fm_4F2F		;4f5f
portamento_octava_4F61:
	ld (ix+016h),l		;4f61   ; +0x16 periodo, byte bajo
	ret			;4f64
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;4f65   ; +0x1C tono de llegada, byte bajo
	and a			;4f68
	ret z			;4f69
	jp m,ruido_tono		;4f6a   ; ruido_tono: Negativo: sale del propio tono
	add a,(ix+01dh)		;4f6d   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01dh),a		;4f70   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4f73
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;4f74   ; +0x16 periodo, byte bajo
	rrca			;4f77
	rrca			;4f78
	and 01fh		;4f79
	ld (ix+01dh),a		;4f7b   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4f7e

; ----------------------------------------------------------------------
; ===== PREPARAR LO QUE VA A LOS CHIPS =====
; ----------------------------------------------------------------------
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;4f7f
	ld (07d0ah),a		;4f81   ; 0x7D0A PSG, R7: mezclador
	sub a			;4f84
	ld (07d0bh),a		;4f85   ; 0x7D0B PSG, volumen de A
	ld (07d0ch),a		;4f88
	ld (07d0dh),a		;4f8b
	ld (07d0eh),a		;4f8e   ; 0x7D0E PSG, R13: la forma
	ld a,(07d5dh)		;4f91   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4f94
	ret p			;4f95   ; sin FM, ya esta
	and 040h		;4f96
	xor 040h		;4f98
	srl a		;4f9a
	ld (07d44h),a		;4f9c
	ld (07d45h),a		;4f9f
	sub a			;4fa2   ; los nueve canales de FM
	ld (07d20h),a		;4fa3   ; 0x7D20 tonos de FM, byte alto
	ld (07d21h),a		;4fa6
	ld (07d22h),a		;4fa9
	ld (07d23h),a		;4fac
	ld (07d24h),a		;4faf
	ld (07d25h),a		;4fb2
	ld (07d26h),a		;4fb5
	ld (07d27h),a		;4fb8
	ld (07d28h),a		;4fbb
	dec a			;4fbe
	ld (07d2fh),a		;4fbf
	ld (07d30h),a		;4fc2
	ld (07d31h),a		;4fc5
	ret			;4fc8
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;4fc9   ; al otro juego de registros: los avisos
	ld a,d			;4fca
	exx			;4fcb
	ld b,a			;4fcc
	bit 5,a		;4fcd   ; bit 5: calla los demas
	call nz,calla_chips		;4fcf   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;4fd2   ; cambia de registros
	ld a,e			;4fd3
	bit 1,c		;4fd4   ; ¿repetida, no suena?
	exx			;4fd6   ; cambia de registros
	ret nz			;4fd7
	bit 3,a		;4fd8   ; ¿esta en el fundido?
	jr z,voz_chip_4FFB		;4fda
	ld de,(07d16h)		;4fdc   ; 0x7D16 volumen general
	ld a,(07d5fh)		;4fe0   ; 0x7D5F volumen de esta voz
	cp 010h		;4fe3   ; volumen 16: el que manda es el PSG
	jr c,voz_chip_4FF2		;4fe5
	ld a,(07d16h)		;4fe7   ; 0x7D16 volumen general
	cp 00fh		;4fea   ; apagandose: suena como si fuera 15
	jp c,voz_chip_4FFB		;4fec
	jp voz_chip_4FF7		;4fef
voz_chip_4FF2:
	add a,e			;4ff2   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;4ff3
	jr nc,voz_chip_4FF8		;4ff5
voz_chip_4FF7:
	sub a			;4ff7
voz_chip_4FF8:
	ld (07d5fh),a		;4ff8   ; 0x7D5F volumen de esta voz
voz_chip_4FFB:
	ld e,(ix+016h)		;4ffb   ; +0x16 periodo, byte bajo
	ld d,(ix+017h)		;4ffe   ; +0x17 periodo, byte alto
	ld c,(ix+006h)		;5001   ; +0x06 su voz
	exx			;5004   ; al otro juego de registros: los avisos
	bit 0,e		;5005   ; ¿suena tambien en otro canal?
	exx			;5007
	jp z,canal		;5008   ; canal: Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+013h)		;500b   ; +0x13 la nota
	and a			;500e
	ret z			;500f   ; callada
	push bc			;5010
	ld h,(ix+009h)		;5011   ; +0x09 instrumento de FM
	ld a,(07d5fh)		;5014   ; 0x7D5F volumen de esta voz
	ld l,a			;5017
	push hl			;5018
	ld l,(ix+022h)		;5019
	ld h,(ix+023h)		;501c
	push hl			;501f
	ld a,(hl)			;5020
	and a			;5021   ; volumen propio o el de la voz
	jp p,doble_primera		;5022   ; doble_primera: La primera
	exx			;5025   ; al otro juego de registros: los avisos
	bit 3,e		;5026   ; y la segunda voz, igual
	exx			;5028
	ld a,(ix+001h)		;5029   ; +0x01 volumen
	jp z,voz_chip_5039		;502c
	ld hl,(07d16h)		;502f   ; 0x7D16 volumen general
	add a,l			;5032
	sub 00fh		;5033
	jp nc,voz_chip_5039		;5035
	sub a			;5038
voz_chip_5039:
	ld (07d5fh),a		;5039   ; 0x7D5F volumen de esta voz
doble_primera:		; La primera
	push de			;503c
	call canal		;503d   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop de			;5040
	pop hl			;5041
	pop bc			;5042
	ld a,(hl)			;5043
	add a,c			;5044
	and 07fh		;5045
	sub 00fh		;5047
	jr nc,doble_segunda		;5049   ; su volumen
	sub a			;504b
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (07d5fh),a		;504c   ; 0x7D5F volumen de esta voz
	inc hl			;504f
	ld a,(hl)			;5050
	ld (ix+009h),a		;5051   ; +0x09 instrumento de FM
	inc hl			;5054
	ld c,(hl)			;5055
	inc hl			;5056
	and a			;5057
	ld a,(hl)			;5058
	jp nz,doble_fm		;5059   ; en el PSG, la octava divide
	and 0f0h		;505c
	jr z,doble_desafina		;505e   ; doble_desafina: El desafinado, con signo
	jp m,doble_aguda		;5060   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;5063
	rr e		;5065
	sub 010h		;5067
	jr nz,doble_grave		;5069   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;506b   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;506e
	rl d		;5070
	add a,010h		;5072
	jr nz,doble_aguda		;5074   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;5076   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;5079
	rrca			;507b   ; de 16 en 16
	rrca			;507c
	rrca			;507d
	add a,d			;507e
	and 00fh		;507f   ; la octava
	ld d,a			;5081
doble_desafina:		; El desafinado, con signo
	ld a,b			;5082
	ld b,000h		;5083
	bit 7,c		;5085
	jr z,doble_toca		;5087   ; doble_toca: La segunda
	dec b			;5089
doble_toca:		; La segunda
	ex de,hl			;508a
	add hl,bc			;508b
	ex de,hl			;508c
	pop bc			;508d
	push af			;508e
	ld a,(hl)			;508f
	and 00fh		;5090
	ld c,a			;5092
	call canal		;5093   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop af			;5096
	ld (ix+009h),a		;5097   ; +0x09 instrumento de FM
	ret			;509a
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;509b   ; +0x09 instrumento de FM
	and a			;509e
	jp z,canal_psg		;509f   ; canal_psg: Un canal del PSG
	bit 0,b		;50a2
	jp z,tambores		;50a4   ; tambores: El tambor de la voz, si suena ruido
	ld hl,07d17h		;50a7   ; 0x7D17 tonos de FM, byte bajo
	ld b,000h		;50aa
	add hl,bc			;50ac
	ld c,009h		;50ad
	ld a,d			;50af   ; sin periodo: apagado
	or e			;50b0
	jr nz,canal_fm		;50b1   ; canal_fm: Tono, tecla, instrumento y volumen
	add hl,bc			;50b3
	ld (hl),000h		;50b4
	add hl,bc			;50b6
	ld (hl),01fh		;50b7
	jp tambores		;50b9   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;50bc
	add hl,bc			;50bd
	ld a,(ix+00ah)		;50be   ; +0x0A octava o tambor
	and 020h		;50c1   ; sostenida
	or d			;50c3
	or 080h		;50c4
	exx			;50c6   ; al otro juego de registros: los avisos
	bit 2,e		;50c7   ; ¿nota soltada?
	exx			;50c9
	jr z,canal_tecla		;50ca   ; canal_tecla: La tecla
	set 4,a		;50cc
canal_tecla:		; La tecla
	ld (hl),a			;50ce
	ld a,(07d02h)		;50cf   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;50d2   ; nota nueva
	jr z,canal_instrumento		;50d4   ; canal_instrumento: El instrumento
	bit 6,a		;50d6   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;50d8   ; canal_instrumento: El instrumento
	set 6,(hl)		;50da
canal_instrumento:		; El instrumento
	add hl,bc			;50dc
	ld a,(07d5dh)		;50dd   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;50e0   ; MSX-AUDIO
	jp z,canal_music		;50e2   ; en MSX-AUDIO, su numero
	push hl			;50e5
	add hl,bc			;50e6
	ld a,(ix+009h)		;50e7   ; +0x09 instrumento de FM
	ld (hl),a			;50ea
	pop hl			;50eb
	ld c,b			;50ec
	jp canal_volumen		;50ed   ; canal_volumen: El volumen va al reves
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;50f0   ; +0x09 instrumento de FM
	ld b,a			;50f3
	cp 010h		;50f4
	jr c,canal_propio		;50f6   ; canal_propio: De 16 en adelante, el propio
	sub a			;50f8
canal_propio:		; De 16 en adelante, el propio
	rlca			;50f9
	rlca			;50fa
	rlca			;50fb
	rlca			;50fc
	ld c,a			;50fd
	jr nz,canal_volumen		;50fe   ; canal_volumen: El volumen va al reves
	ld a,(07d5bh)		;5100   ; 0x7D5B instrumento propio
	cp b			;5103   ; ¿es otro?
	jr z,canal_volumen		;5104   ; canal_volumen: El volumen va al reves
	ld a,b			;5106
	set 7,a		;5107
	ld (07d5bh),a		;5109   ; 0x7D5B instrumento propio
canal_volumen:		; El volumen va al reves
	ld a,(07d5fh)		;510c   ; 0x7D5F volumen de esta voz
	xor 00fh		;510f
	or c			;5111
	ld (hl),a			;5112

; ----------------------------------------------------------------------
; ===== TAMBORES DE FM =====
; ----------------------------------------------------------------------
tambores:		; El tambor de la voz, si suena ruido
	exx			;5113   ; al otro juego de registros: los avisos
	bit 1,d		;5114   ; ¿suena ruido?
	exx			;5116
	ret z			;5117
	ld a,(ix+00ah)		;5118   ; +0x0A octava o tambor
	and 007h		;511b
	cp 005h		;511d   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;511f
	jr c,tambor_fm		;5121   ; tambor_fm: Uno de los cinco
	sub 005h		;5123
	ld c,a			;5125
	ld a,e			;5126   ; ¿DE = 0?
	or d			;5127
	jr nz,tambor_ruido_psg		;5128   ; tambor_ruido_psg: Al ruido del PSG
	ld (07d5fh),a		;512a   ; 0x7D5F volumen de esta voz
	jp psg_sin_ruido		;512d   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;5130
	jp psg_con_ruido		;5133   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;5136
	ld hl,051a4h		;5137
	add hl,bc			;513a
	ld a,e			;513b   ; ¿DE = 0?
	or d			;513c
	jr nz,tambor_pulsa		;513d   ; tambor_pulsa: Suena
	call tambor_quita		;513f   ; tambor_quita: Lo suelta
	ld e,00fh		;5142
	jp tambor_donde		;5144   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;5147   ; el bit de ese tambor, a cero
	xor 0ffh		;5148
	ld b,a			;514a
	ld a,(07d44h)		;514b
	and b			;514e
	ld (07d44h),a		;514f
	ld (07d45h),a		;5152
	ret			;5155
tambor_pulsa:		; Suena
	exx			;5156   ; al otro juego de registros: los avisos
	bit 2,e		;5157   ; ¿nota soltada?
	exx			;5159
	jr nz,tambor_nuevo		;515a   ; tambor_nuevo: Y si es nota nueva, se vuelve a pulsar
	call tambor_quita		;515c   ; tambor_quita: Lo suelta
	jp tambor_volumen		;515f   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(07d44h)		;5162
	or (hl)			;5165
	ld (07d44h),a		;5166
	ld a,(07d02h)		;5169   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;516c   ; nota nueva
	jr nz,tambor_volumen		;516e   ; tambor_volumen: Su volumen, al reves
	ld a,(07d45h)		;5170
	or (hl)			;5173
	ld (07d45h),a		;5174
tambor_volumen:		; Su volumen, al reves
	ld a,(07d5fh)		;5177   ; 0x7D5F volumen de esta voz
	xor 00fh		;517a
	ld e,a			;517c
tambor_donde:		; El registro y la mitad que le toca
	ld hl,07d2fh		;517d
	ld a,c			;5180
	cp 003h		;5181
	jr c,tambor_donde2		;5183   ; tambor_donde2: Los otros
	inc hl			;5185
tambor_donde2:		; Los otros
	cp 001h		;5186
	jr c,tambor_mitad		;5188   ; tambor_mitad: Mitad alta o baja
	inc hl			;518a
	inc a			;518b
tambor_mitad:		; Mitad alta o baja
	and 001h		;518c
	jr nz,tambor_alta		;518e   ; tambor_alta: La mitad alta
	ld a,(hl)			;5190
	and 0f0h		;5191
	or e			;5193
	ld (hl),a			;5194
	ret			;5195
tambor_alta:		; La mitad alta
	ld a,(hl)			;5196
	and 00fh		;5197   ; la mitad baja se queda
	rlc e		;5199   ; a la mitad alta
	rlc e		;519b
	rlc e		;519d
	rlc e		;519f
	or e			;51a1
	ld (hl),a			;51a2   ; las dos mitades
	ret			;51a3

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0x51a4..0x51a9  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; 51a4

; ======================================================================
; CODIGO 0x51a9..0x5272  (201 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PSG =====
; ----------------------------------------------------------------------
canal_psg:		; Un canal del PSG
	ld a,e			;51a9   ; ¿DE = 0?
	or d			;51aa
	jr nz,canal_psg_51B8		;51ab
	exx			;51ad   ; al otro juego de registros: los avisos
	bit 2,d		;51ae   ; ¿sin tocar el volumen?
	exx			;51b0
	ret nz			;51b1
	ld (07d5fh),a		;51b2   ; 0x7D5F volumen de esta voz
	jp forma_mira		;51b5   ; forma_mira: ¿Suena con la envolvente propia del PSG?
canal_psg_51B8:
	ld a,(07d5fh)		;51b8   ; 0x7D5F volumen de esta voz
	and a			;51bb
	jr nz,forma_mira		;51bc   ; forma_mira: ¿Suena con la envolvente propia del PSG?
	exx			;51be   ; al otro juego de registros: los avisos
	bit 2,d		;51bf   ; ¿sin tocar el volumen?
	exx			;51c1
	ret nz			;51c2
forma_mira:		; ¿Suena con la envolvente propia del PSG?
	bit 4,a		;51c3
	jp z,psg_tono		;51c5   ; psg_tono: Con tono
	bit 2,(ix+00bh)		;51c8   ; +0x0B avisos de la voz
	jr z,forma_espera		;51cc   ; forma_espera: No le toca todavia
	ld a,(07d11h)		;51ce   ; la forma que hay puesta
	xor (ix+002h)		;51d1   ; +0x02 envolvente
	and 07fh		;51d4
	jr nz,forma_otra		;51d6   ; forma_otra: Es otra forma
	ld a,(07d12h)		;51d8   ; 0x7D12 de que sonido es la forma
	cp (ix+014h)		;51db   ; de quien es
	ld a,(ix+002h)		;51de   ; +0x02 envolvente
	jr nz,forma_nueva		;51e1   ; forma_nueva: Es otro sonido
	bit 7,a		;51e3   ; si es la misma y ya la puso, no se repite
	jp nz,forma_pon		;51e5   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;51e8   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;51eb
	jp nz,forma_pon		;51ed   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	jp psg_tono		;51f0   ; psg_tono: Con tono
forma_otra:		; Es otra forma
	ld a,(ix+002h)		;51f3   ; +0x02 envolvente
forma_nueva:		; Es otro sonido
	bit 7,a		;51f6
	res 7,a		;51f8
	jp nz,forma_pon		;51fa   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;51fd   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;5200
	jp nz,forma_pon		;5202   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
forma_espera:		; No le toca todavia
	set 1,(ix+00ch)		;5205   ; +0x0C mas avisos
	ret			;5209
forma_pon:		; La forma y su rapidez, a la espera de ir al PSG
	ld (07d0eh),a		;520a   ; 0x7D0E PSG, R13: la forma
	ld a,(ix+024h)		;520d   ; +0x24 periodo de la envolvente propia, byte bajo
	ld (07d0fh),a		;5210   ; 0x7D0F PSG, R11: rapidez de la envolvente, byte bajo
	ld a,(ix+025h)		;5213   ; +0x25 periodo de la envolvente propia, byte alto
	ld (07d10h),a		;5216   ; 0x7D10 PSG, R12: byte alto
	ld a,(ix+014h)		;5219   ; +0x14 que sonido es
	ld (07d12h),a		;521c   ; 0x7D12 de que sonido es la forma
psg_tono:		; Con tono
	bit 0,b		;521f
	jr nz,psg_ruido		;5221   ; psg_ruido: Con ruido
	ld de,00000h		;5223
psg_ruido:		; Con ruido
	bit 1,b		;5226
	ld b,000h		;5228
	jr nz,psg_con_ruido		;522a   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,05275h		;522c
	add hl,bc			;522f
	ld a,(07d0ah)		;5230   ; 0x7D0A PSG, R7: mezclador
	or (hl)			;5233
	jp psg_pon		;5234   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;5237   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (07d09h),a		;523a   ; 0x7D09 PSG, R6: ruido
	ld hl,05272h		;523d
	add hl,bc			;5240
	ld a,(07d0ah)		;5241   ; 0x7D0A PSG, R7: mezclador
	and (hl)			;5244
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;5245
	ld hl,07d0bh		;5246   ; 0x7D0B PSG, volumen de A
	add hl,bc			;5249
	ld a,(hl)			;524a
	and a			;524b
	ld a,(07d5fh)		;524c   ; 0x7D5F volumen de esta voz
	jr z,psg_periodo		;524f   ; psg_periodo: El periodo
	exx			;5251   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;5252   ; ¿la nota es el ruido?
	exx			;5254
	jr z,psg_periodo		;5255   ; psg_periodo: El periodo
	exx			;5257   ; al otro juego de registros: los avisos
	bit 2,d		;5258   ; ¿sin tocar el volumen?
	exx			;525a
	jr z,psg_periodo		;525b   ; psg_periodo: El periodo
	ld (hl),a			;525d
	pop af			;525e
	ld (07d0ah),a		;525f   ; 0x7D0A PSG, R7: mezclador
	ret			;5262
psg_periodo:		; El periodo
	ld (hl),a			;5263
	ld hl,07d03h		;5264   ; 0x7D03 registros del PSG
	sla c		;5267   ; x2
	add hl,bc			;5269
	ld (hl),e			;526a
	inc hl			;526b
	ld (hl),d			;526c
	pop af			;526d
	ld (07d0ah),a		;526e   ; 0x7D0A PSG, R7: mezclador
	ret			;5271

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0x5272..0x5278  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 5272

; ======================================================================
; CODIGO 0x5278..0x541d  (421 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LOS CHIPS =====
; ----------------------------------------------------------------------
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (07d5dh),a		;5278   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;527b
	jp z,prepara_fin		;527c   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld b,009h		;527f
	bit 6,a		;5281   ; sin tambores no hace falta su tono
	call z,prepara_5288		;5283
	jr prepara_vol_52EA		;5286
prepara_5288:
	ld hl,056c6h		;5288   ; los tonos de los tambores
	ld bc,0067ch		;528b
	bit 5,a		;528e
	jr z,prepara_tono		;5290   ; prepara_tono: Registro y valor
	ld de,0000ch		;5292   ; los del MSX-AUDIO, 12 bytes mas alla
	add hl,de			;5295
	ld c,0c0h		;5296
prepara_tono:		; Registro y valor
	ld a,(hl)			;5298
	inc hl			;5299
	out (c),a		;529a
	inc c			;529c
	ld a,(hl)			;529d
	out (c),a		;529e
	inc hl			;52a0
	dec c			;52a1
	call espera_chip		;52a2   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_tono		;52a5   ; prepara_tono: Registro y valor
	ld a,c			;52a7
	cp 07ch		;52a8
	jr z,prepara_music		;52aa   ; prepara_music: Los volumenes de los tambores del MSX-MUSIC, a cero
prepara_op:		; Los operadores de los tambores del MSX-AUDIO
	ld c,030h		;52ac
prepara_reg:		; Un registro
	ld a,b			;52ae
	or c			;52af
	out (0c0h),a		;52b0   ; registro del MSX-AUDIO
	ld a,(hl)			;52b2
	out (0c1h),a		;52b3   ; su valor
	inc hl			;52b5
	and 000h		;52b6
	and 000h		;52b8
	ld a,c			;52ba
	add a,020h		;52bb
	ld c,a			;52bd
	cp 0b0h		;52be
	jr nz,prepara_reg		;52c0   ; prepara_reg: Un registro
	inc b			;52c2
	ld a,b			;52c3
	cp 006h		;52c4
	jr nz,prepara_op		;52c6   ; prepara_op: Los operadores de los tambores del MSX-AUDIO
	ld hl,0ffffh		;52c8
	ld (07d58h),hl		;52cb
	ld (07d59h),hl		;52ce
	ret			;52d1
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;52d2
	ld hl,07d58h		;52d5
prepara_vol:		; Uno
	ld a,c			;52d8
	out (07ch),a		;52d9   ; registro del MSX-MUSIC
	ld a,0ffh		;52db
	out (07dh),a		;52dd   ; su valor
	ld (hl),a			;52df
	inc c			;52e0
	inc hl			;52e1
	call espera_chip		;52e2   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_vol		;52e5   ; prepara_vol: Uno
	ld b,006h		;52e7
	ret			;52e9
prepara_vol_52EA:
	call prepara_vol_52EF		;52ea
	jr prepara_copia_531E		;52ed
prepara_vol_52EF:
	ld a,(07d5dh)		;52ef   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;52f2   ; MSX-AUDIO
	ld c,0a0h		;52f4
	jr nz,prepara_vol_52FA		;52f6
	ld c,010h		;52f8
prepara_vol_52FA:
	ld de,07d46h		;52fa
	ld hl,07d4fh		;52fd
prepara_vol_5300:
	ld a,c			;5300
	cp 019h		;5301
	jp c,prepara_vol_530D		;5303
	out (0c0h),a		;5306   ; registro del MSX-AUDIO
	sub a			;5308
	out (0c1h),a		;5309   ; su valor
	jr prepara_copia		;530b   ; prepara_copia: Y su copia
prepara_vol_530D:
	out (07ch),a		;530d   ; registro del MSX-MUSIC
	sub a			;530f
	out (07dh),a		;5310   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;5312
	ld (hl),0ffh		;5313
	inc de			;5315
	inc hl			;5316
	inc c			;5317
	call espera_corta		;5318   ; espera_corta: Solo la llamada y el `ret`
	djnz prepara_vol_5300		;531b
	ret			;531d
prepara_copia_531E:
	ld a,(07d5dh)		;531e   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;5321   ; MSX-AUDIO
	jr z,prepara_fin		;5323   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld hl,07d32h		;5325
	ld de,07d33h		;5328
	ld bc,00011h		;532b
	ld (hl),0ffh		;532e
	ldir		;5330
	ld a,001h		;5332   ; registro 1 del MSX-AUDIO
	out (0c0h),a		;5334   ; registro del MSX-AUDIO
	sub a			;5336
	out (0c1h),a		;5337   ; su valor
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;5339
	ld (07d5bh),a		;533a   ; 0x7D5B instrumento propio
	sub a			;533d
	ld (07d02h),a		;533e   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld (07d11h),a		;5341   ; 0x7D11 la forma puesta en el PSG
	dec a			;5344
	ld (07d0ch),a		;5345

; ----------------------------------------------------------------------
; ===== PARAR, PAUSAR Y TOCAR =====
; ----------------------------------------------------------------------
calla_todo:		; Las trece voces paradas y los chips callados
	push ix		;5348
	ld ix,07d60h		;534a   ; la primera voz
	ld de,00028h		;534e
	ld b,00dh		;5351   ; las trece voces
	sub a			;5353
calla_voz:		; Una voz
	ld (ix+000h),a		;5354   ; +0x00 que suena
	add ix,de		;5357
	djnz calla_voz		;5359   ; calla_voz: Una voz
	pop ix		;535b
	ld a,(07d02h)		;535d   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 5,a		;5360   ; ya no: hay fundido
	ld (07d02h),a		;5362   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld a,00fh		;5365
	ld (07d16h),a		;5367   ; 0x7D16 volumen general
calla_voz_536A:
	di			;536a
	call calla_chips		;536b   ; calla_chips: Mezclador cerrado y volumenes a cero
	push ix		;536e
	push iy		;5370
	call a_los_chips		;5372   ; a_los_chips: Manda solo lo que ha cambiado
	pop iy		;5375
	pop ix		;5377
	ld a,(07d5dh)		;5379   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	ret			;537c
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;537d
	push de			;537e
	push hl			;537f   ; lo guarda todo
	push ix		;5380
	di			;5382   ; sin interrupciones mientras reparte
	call pon_sonido		;5383   ; pon_sonido: Reparte las voces del sonido A
	ei			;5386
	pop ix		;5387
	pop hl			;5389
	pop de			;538a
	pop bc			;538b
	ret			;538c

; ----------------------------------------------------------------------
; ===== FUNDIDO =====
; ----------------------------------------------------------------------
funde:		; Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	di			;538d
	push de			;538e
	push hl			;538f
	push ix		;5390
	ld (07d13h),a		;5392   ; 0x7D13 cada cuantos cuadros baja el volumen general
	sub a			;5395
	ld (07d14h),a		;5396   ; 0x7D14 cuenta del volumen general
	ld ix,07d60h		;5399   ; la primera voz
funde_539D:
	ld e,a			;539d
	ld a,(ix+000h)		;539e   ; +0x00 que suena
	and a			;53a1
	ld a,e			;53a2
	jr z,funde_53AC		;53a3
	or (ix+00bh)		;53a5   ; las que suenan
	set 3,(ix+00bh)		;53a8   ; +0x0B avisos de la voz
funde_53AC:
	ld de,00028h		;53ac   ; 0x28 bytes por ficha
	add ix,de		;53af
	djnz funde_539D		;53b1
	pop ix		;53b3
	push af			;53b5
	ld hl,07d02h		;53b6   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,c		;53b9
	res 7,c		;53bb
	jr nz,funde_arriba		;53bd   ; funde_arriba: Hacia arriba
	res 4,(hl)		;53bf   ; ya no: fundido hacia arriba
	ld a,c			;53c1
	ld (07d15h),a		;53c2   ; 0x7D15 volumen general al que va
	ld c,000h		;53c5
	jr funde_pon		;53c7   ; funde_pon: En marcha; si ya habia otro, desde donde iba
funde_arriba:		; Hacia arriba
	set 4,(hl)		;53c9   ; fundido hacia arriba
	ld a,c			;53cb
	ld (07d15h),a		;53cc   ; 0x7D15 volumen general al que va
	ld c,00fh		;53cf
funde_pon:		; En marcha; si ya habia otro, desde donde iba
	pop af			;53d1
	bit 5,(hl)		;53d2   ; hay fundido
	set 5,(hl)		;53d4   ; hay fundido
	jr z,funde_pon_53DC		;53d6
	bit 3,a		;53d8
	jr nz,funde_pon_53E0		;53da
funde_pon_53DC:
	ld a,c			;53dc
	ld (07d16h),a		;53dd   ; 0x7D16 volumen general
funde_pon_53E0:
	pop hl			;53e0
	pop de			;53e1
	ei			;53e2
	ret			;53e3
sonido_elige:		; 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	and a			;53e4
	jr nz,sigue_sonido3_53F1		;53e5
pausa_sonido:		; Pide pausa
	ld a,003h		;53e7
pausa_pon:		; La apunta
	ld (07d02h),a		;53e9   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ret			;53ec
sigue_sonido3:		; Quita la pausa
	ld a,001h		;53ed
	jr pausa_pon		;53ef   ; pausa_pon: La apunta
sigue_sonido3_53F1:
	cp 001h		;53f1
	jr z,sigue_sonido3		;53f3   ; sigue_sonido3: Quita la pausa
	cp 002h		;53f5
	jr nz,lee_aviso		;53f7   ; lee_aviso: El aviso del sonido, y lo borra
	sub a			;53f9
	ld (07d00h),a		;53fa   ; 0x7D00 aviso del sonido, para el BASIC
	ret			;53fd
lee_aviso:		; El aviso del sonido, y lo borra
	di			;53fe
	ld a,(07d00h)		;53ff   ; 0x7D00 aviso del sonido, para el BASIC
	push af			;5402
	sub a			;5403
	ld (07d00h),a		;5404   ; 0x7D00 aviso del sonido, para el BASIC
	pop af			;5407
	ei			;5408
	ret			;5409

; ----------------------------------------------------------------------
; ===== PONER EN MARCHA UN SONIDO =====
; ----------------------------------------------------------------------
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;540a
	add a,a			;540b   ; x2
	ld e,a			;540c
	ld d,000h		;540d
	ld hl,058e0h		;540f   ; la tabla de los sonidos
	add hl,de			;5412
	ld e,(hl)			;5413
	inc hl			;5414
	ld d,(hl)			;5415
	ex de,hl			;5416
	ld a,(hl)			;5417
	inc hl			;5418
	and a			;5419
	jr nz,$+48		;541a   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;541c

; ----------------------------------------------------------------------
; DATOS para_sonido3: Codigo al que nadie salta: para la voz de un sonido si
;   aun es suya. En el primer Randar esta igual, tambien sin usar
;   0x541d..0x544a  (45 bytes)
DATA_para_sonido3:
	defb 0e1h,07eh,087h,05fh,016h,000h,023h,0e5h,021h,0e8h,054h,019h,05eh,023h,056h,0d5h	; 541d  .~._..#.!.T.^#V.
	defb 0ddh,0e1h,0ddh,07eh,011h,0feh,0ffh,020h,010h,0ddh,07eh,014h,0b9h,020h,00ah,0ddh	; 542d  ...~... ..~.. ..
	defb 07eh,000h,0a7h,028h,004h,0ddh,036h,000h,001h,0e1h,07eh,023h,0a7h	; 543d  ~..(..6...~#.

; ======================================================================
; CODIGO 0x544a..0x54e8  (158 bytes)
; ======================================================================


pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;544a
	jp p,pon_voz		;544b   ; pon_voz: En que ficha va
	ld a,(07d5dh)		;544e   ; sin FM...
	and a			;5451
	jp p,pon_psg		;5452   ; pon_psg: La direccion de la version del PSG
	inc hl			;5455
	jp pon_cuantas		;5456   ; pon_cuantas: Con el bit 7 sigue siendo FM: 11 bytes por voz
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;5459   ; ...se va a la del PSG
	inc hl			;545a
	ld h,(hl)			;545b
	ld l,a			;545c
	ld b,(hl)			;545d
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;545e
	ld a,b			;545f
	and 07fh		;5460
	jp nz,pon_voz		;5462   ; pon_voz: En que ficha va
	jp (hl)			;5465   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;5466
	inc hl			;5467
	push hl			;5468
	add a,a			;5469   ; x2
	ld e,a			;546a
	ld d,000h		;546b
	ld hl,054e8h		;546d
	add hl,de			;5470
	ld e,(hl)			;5471
	inc hl			;5472
	ld d,(hl)			;5473
	pop hl			;5474
	ld a,(hl)			;5475
	and a			;5476
	jr z,pon_para		;5477   ; un 0: esa voz se para
	ld a,(de)			;5479
	bit 6,a		;547a   ; bit 6: esta voz no se deja quitar
	ret nz			;547c
	push de			;547d
	pop ix		;547e
	ld (ix+00ch),000h		;5480   ; +0x0C mas avisos
	and a			;5484
	jr z,pon_nueva		;5485   ; pon_nueva: De quien es
	ld a,c			;5487   ; ¿ya era de este sonido?
	cp (ix+014h)		;5488   ; +0x14 que sonido es
	jr nz,pon_nueva		;548b   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;548d   ; se apunta que se repite
	jp pon_formato		;5491   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;5494   ; +0x14 que sonido es
pon_formato:		; 9 u 11 bytes
	ld a,(07d5dh)		;5497   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;549a
	jp m,pon_larga		;549b   ; pon_larga: Con instrumento y tambor
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;549e   ; +0x09 instrumento de FM
	ld (ix+00ah),000h		;54a2   ; +0x0A octava o tambor
	ld c,009h		;54a6
	jp pon_copia		;54a8   ; pon_copia: Copia su cabecera
pon_larga:		; Con instrumento y tambor
	bit 7,b		;54ab
	jr z,pon_corta		;54ad   ; pon_corta: Sin instrumento: para el PSG
	ld c,00bh		;54af
pon_copia:		; Copia su cabecera
	ld a,b			;54b1
	ld b,000h		;54b2
	ldir		;54b4
	ld b,a			;54b6
	ld c,(ix+014h)		;54b7   ; +0x14 que sonido es
	ld a,(ix+005h)		;54ba   ; para que la primera nota salga en el primer cuadro
	cpl			;54bd
	inc a			;54be
	ld (ix+00fh),a		;54bf   ; +0x0F cuenta del tiempo
	sub a			;54c2
	ld (ix+00bh),a		;54c3   ; +0x0B avisos de la voz
	ld (ix+00dh),a		;54c6   ; +0x0D cuadros que lleva la nota
	ld (ix+015h),a		;54c9   ; +0x15 cuando se corta
	ld (ix+021h),a		;54cc   ; +0x21 desafina
	ld (ix+013h),a		;54cf   ; +0x13 la nota
	ld (ix+01ch),a		;54d2   ; +0x1C tono de llegada, byte bajo
	ld (ix+01dh),a		;54d5   ; +0x1D tono de llegada, byte alto, o el ruido
	inc a			;54d8
	ld (ix+00eh),a		;54d9   ; +0x0E cuadros de la nota
	jr pon_otra		;54dc   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;54de
	inc hl			;54df
pon_otra:		; La voz siguiente
	dec b			;54e0
	ld a,b			;54e1
	and 07fh		;54e2
	jp nz,pon_voz		;54e4   ; pon_voz: En que ficha va
	ret			;54e7

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz
;   0x54e8..0x5502  (26 bytes)
DATA_fichas_voz:
	defw 07d60h,07d88h,07db0h,07dd8h,07e00h,07e28h,07e50h	; 54e8
	defw 07e78h,07ea0h,07ec8h,07ef0h,07f18h,07f40h	; 54f6

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0x5502..0x55c2  (192 bytes)
DATA_notas_fm:
	defw 07f68h,00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h,00198h,001b0h,001cah	; 5502
	defw 001e5h,00301h,00310h,00320h,00331h,00343h,00357h,0036bh,00381h,00398h,003b0h,003cah	; 551a
	defw 003e5h,00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h,00598h,005b0h,005cah	; 5532
	defw 005e5h,00701h,00710h,00720h,00731h,00743h,00757h,0076bh,00781h,00798h,007b0h,007cah	; 554a
	defw 007e5h,00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h,00998h,009b0h,009cah	; 5562
	defw 009e5h,00b01h,00b10h,00b20h,00b31h,00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah	; 557a
	defw 00be5h,00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h,00d98h,00db0h,00dcah	; 5592
	defw 00de5h,00f01h,00f10h,00f20h,00f31h,00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah	; 55aa

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 121 notas del PSG
;   0x55c2..0x56b4  (242 bytes)
DATA_notas_psg:
	defw 00fe5h,00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch	; 55c2
	defw 00878h,007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh	; 55da
	defw 0043ch,003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh	; 55f2
	defw 0021eh,001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh	; 560a
	defw 0010fh,000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh	; 5622
	defw 00087h,0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h	; 563a
	defw 00043h,0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h	; 5652
	defw 00021h,0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h	; 566a
	defw 00010h,0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h	; 5682
	defw 00008h,00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h	; 569a
	defw 00004h	; 56b2

; ----------------------------------------------------------------------
; DATOS apaga_todo: Dos trozos de codigo a los que nadie salta: apagar el
;   sonido a ritmo fijo, hasta cero o hasta el volumen 15
;   0x56b4..0x56c6  (18 bytes)
DATA_apaga_todo:
	defb 006h,00ch,03eh,020h,00eh,080h,0c3h,08dh,053h,006h,00ch,03eh,020h,00eh,00fh,0c3h	; 56b4  ..> ....S..> ...
	defb 08dh,053h	; 56c4

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0x56c6..0x56d2  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h	; 56c6
	defb 017h,050h	; 56c8
	defb 018h,0c0h	; 56ca
	defb 026h,005h	; 56cc
	defb 027h,000h	; 56ce
	defb 028h,001h	; 56d0

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0x56d2..0x56de  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h	; 56d2
	defb 0a7h,060h	; 56d4
	defb 0a8h,013h	; 56d6
	defb 0b6h,000h	; 56d8
	defb 0b7h,000h	; 56da
	defb 0b8h,010h	; 56dc

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0x56de..0x56f6  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h	; 56de
	defb 00eh,03fh,0f8h,046h	; 56e2
	defb 00fh,03fh,0f8h,047h	; 56e6
	defb 008h,03fh,0f8h,046h	; 56ea
	defb 000h,03fh,0f8h,046h	; 56ee
	defb 000h,03fh,0f8h,045h	; 56f2

; ----------------------------------------------------------------------
; DATOS instrumentos: 26 instrumentos de FM de 8 bytes, del 1 en adelante
;   0x56f6..0x57c6  (208 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 56f6  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 56fe  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 5706  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 570e  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 5716  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 571e  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 5726  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 572e  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 5736  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 573e  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 5746  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 574e  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 5756  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 575e  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 5766  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 576e  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 5776  ........
	defb 027h,020h,000h,003h,0fah,0f8h,0f0h,0ffh	; 577e  ' ......
	defb 000h,040h,000h,000h,0fah,0f6h,080h,0f0h	; 5786  .@......
	defb 004h,001h,0c0h,005h,0f9h,0f8h,0f0h,0f0h	; 578e  ........
	defb 021h,021h,009h,004h,0f9h,0f0h,080h,0f6h	; 5796  !!......
	defb 021h,020h,000h,006h,0f2h,0f0h,050h,00fh	; 579e  ! ....P.
	defb 0a0h,020h,000h,004h,0ffh,0f0h,000h,00fh	; 57a6  . ......
	defb 0a0h,020h,000h,003h,0ffh,0f0h,000h,00fh	; 57ae  . ......
	defb 0a0h,020h,000h,002h,0ffh,0f0h,000h,00fh	; 57b6  . ......
	defb 0a0h,020h,000h,001h,0ffh,0f0h,000h,00fh	; 57be  . ......

; ----------------------------------------------------------------------
; DATOS tambores_psg: Los doce tambores del PSG: instrumento, envolvente,
;   deslizado, ruido y nota
;   0x57c6..0x5826  (96 bytes)
DATA_tambores_psg:
	defb 000h,002h,042h,0e1h,025h,000h,000h,000h	; 57c6  ..B.%...
	defb 000h,003h,042h,0a0h,019h,000h,000h,000h	; 57ce  ..B.....
	defb 000h,00fh,000h,044h,019h,000h,000h,000h	; 57d6  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 57de  ...O....
	defb 000h,002h,041h,0a0h,025h,000h,000h,000h	; 57e6  ..A.%...
	defb 000h,002h,041h,0a0h,020h,000h,000h,000h	; 57ee  ..A. ...
	defb 000h,002h,042h,0e1h,025h,000h,000h,000h	; 57f6  ..B.%...
	defb 000h,003h,042h,0a0h,019h,000h,000h,000h	; 57fe  ..B.....
	defb 000h,00fh,000h,044h,019h,000h,000h,000h	; 5806  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 580e  ...O....
	defb 000h,002h,041h,0a0h,025h,000h,000h,000h	; 5816  ..A.%...
	defb 000h,002h,041h,0a0h,020h,000h,000h,000h	; 581e  ..A. ...

; ----------------------------------------------------------------------
; DATOS tambores_fm: Los doce del FM
;   0x5826..0x5886  (96 bytes)
DATA_tambores_fm:
	defb 000h,000h,000h,041h,019h,000h,000h,000h	; 5826  ...A....
	defb 000h,000h,000h,040h,019h,000h,000h,000h	; 582e  ...@....
	defb 000h,00fh,000h,041h,019h,000h,000h,000h	; 5836  ...A....
	defb 000h,000h,000h,043h,019h,000h,000h,000h	; 583e  ...C....
	defb 000h,000h,000h,044h,019h,000h,000h,000h	; 5846  ...D....
	defb 000h,000h,000h,020h,019h,000h,000h,000h	; 584e  ... ....
	defb 014h,004h,000h,020h,020h,000h,000h,000h	; 5856  ...  ...
	defb 013h,004h,000h,020h,014h,000h,000h,000h	; 585e  ... ....
	defb 000h,002h,000h,041h,025h,000h,000h,000h	; 5866  ...A%...
	defb 000h,004h,000h,041h,019h,000h,000h,000h	; 586e  ...A....
	defb 000h,000h,000h,044h,019h,000h,000h,000h	; 5876  ...D....
	defb 000h,000h,000h,020h,019h,000h,000h,000h	; 587e  ... ....

; ======================================================================
; CODIGO 0x5886..0x58d0  (74 bytes)
; ======================================================================


o_recuerda:		; 0xAA: acaba y vuelve a tocar la musica que habia antes
	ld a,(07d01h)		;5886   ; 0x7D01 la musica que hay que recordar
	and a			;5889   ; no habia ninguna
	jp z,o_acaba		;588a   ; o_acaba: 0x82: la voz se para
	ld b,(ix+014h)		;588d   ; el sonido que acaba
	push bc			;5890
	call pide		;5891   ; toca el de antes
	pop bc			;5894
	ld a,b			;5895
	cp (ix+014h)		;5896   ; si le ha quitado la voz, esta no se para
	jp z,o_acaba		;5899   ; o_acaba: 0x82: la voz se para
	jp o_deja		;589c   ; o_deja: Sale sin tocar mas esta voz
guarda_musica:		; La llama el propio sonido 0x0C al empezar: apunta que musica sonaba
	ld ix,07d60h		;589f   ; la primera voz
	ld b,00ch		;58a3   ; las doce
	ld de,00028h		;58a5
guarda_voz:		; Una voz
	ld a,(ix+000h)		;58a8   ; +0x00 que suena
	and a			;58ab
	jr z,guarda_otra		;58ac   ; guarda_otra: La voz siguiente
	ld a,(ix+014h)		;58ae   ; +0x14 que sonido es
	cp 020h		;58b1   ; un ruido: no se guarda
	jr nc,guarda_sigue		;58b3   ; guarda_sigue: Y sigue leyendo el sonido por donde iba
	cp c			;58b5
	jr z,guarda_sigue		;58b6   ; el mismo sonido: tampoco
	push af			;58b8
	push bc			;58b9
	call calla_todo		;58ba   ; calla la musica
	pop bc			;58bd
	pop af			;58be
	jr guarda_apunta		;58bf   ; guarda_apunta: 0 si no sonaba nada
guarda_otra:		; La voz siguiente
	add ix,de		;58c1
	djnz guarda_voz		;58c3   ; guarda_voz: Una voz
	sub a			;58c5
guarda_apunta:		; 0 si no sonaba nada
	ld (07d01h),a		;58c6   ; 0x7D01 la musica que hay que recordar
guarda_sigue:		; Y sigue leyendo el sonido por donde iba
	pop hl			;58c9
	ld a,(hl)			;58ca
	inc hl			;58cb
	and a			;58cc
	jp pon_reparto		;58cd   ; pon_reparto: Cuantas voces; con el bit 7, hay dos versiones

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xE1 a 0xF0
;   0x58d0..0x58e0  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 58d0  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los 47 sonidos. Los que no existen apuntan al siguiente que
;   si
;   0x58e0..0x593e  (94 bytes)
DATA_sonidos:
	defw 05b29h,05b29h,05b29h,05bc3h,05bc3h,0609dh,0609dh,06816h	; 58e0
	defw 06ccfh,06f19h,06f19h,073c4h,0752eh,075e3h,075e3h,078a4h	; 58f0
	defw 078a4h,078a4h,078a4h,078a4h,078a4h,078a4h,078a4h,078a4h	; 5900
	defw 078a4h,078a4h,078a4h,078a4h,078a4h,078a4h,078a4h,078a4h	; 5910
	defw 078a4h,078dbh,07928h,0793eh,07973h,079a8h,079d9h,07a0ah	; 5920
	defw 07a5dh,07aadh,07b04h,07b5bh,07b8fh,07caeh,07cd3h	; 5930

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empieza cada vibrato
;   0x593e..0x5946  (8 bytes)
DATA_vibratos:
	defw 05946h,0594fh,0595ch,05965h	; 593e  -> DATA_vibratos_datos 0x594f 0x595c 0x5965

; ----------------------------------------------------------------------
; DATOS vibratos_datos: Sus pasos
;   0x5946..0x5985  (63 bytes)
DATA_vibratos_datos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,001h,000h,000h,000h	; 5946  ................
	defb 000h,000h,0ffh,000h,000h,082h,004h,002h,000h,0feh,0fch,0feh,000h,002h,082h,000h	; 5956  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5966  ................
	defb 000h,000h,000h,000h,000h,001h,001h,000h,0ffh,0ffh,0ffh,000h,001h,081h,008h	; 5976  ...............

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada una de las 18 envolventes
;   0x5985..0x59a9  (36 bytes)
DATA_envolventes:
	defw 059a9h,059d7h,059e2h,059ebh,05a13h,05a22h,05a46h,05a71h,05a71h	; 5985
	defw 05aach,05aach,05aach,05aach,05aach,05ac3h,05acah,05b1ch,05b1ch	; 5997

; ----------------------------------------------------------------------
; DATOS envolventes_datos: Sus volumenes, cuadro a cuadro
;   0x59a9..0x5b29  (384 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 59a9  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 59b9  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 59c9  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 59d9  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 59e9  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 59f9  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 5a09  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh	; 5a19  ................
	defb 00dh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h	; 5a29  ................
	defb 008h,008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh	; 5a39  ................
	defb 00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 5a49  ................
	defb 009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h	; 5a59  ................
	defb 005h,004h,004h,003h,002h,001h,000h,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh	; 5a69  ................
	defb 00dh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh	; 5a79  ................
	defb 00bh,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h	; 5a89  ................
	defb 007h,007h,007h,007h,007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h	; 5a99  ................
	defb 002h,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00ah	; 5aa9  ................
	defb 00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h,006h,004h,000h	; 5ab9  ................
	defb 080h,008h,00ch,00eh,00fh,083h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00dh,00dh	; 5ac9  ................
	defb 00dh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh	; 5ad9  ................
	defb 00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,009h,009h,009h,008h	; 5ae9  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,007h,007h,007h,007h,007h	; 5af9  ................
	defb 007h,007h,006h,006h,006h,006h,005h,005h,005h,005h,004h,004h,004h,004h,003h,002h	; 5b09  ................
	defb 001h,000h,080h,008h,00bh,00dh,00eh,00fh,008h,00dh,009h,00eh,00ch,00bh,00ah,080h	; 5b19  ................

; ----------------------------------------------------------------------
; DATOS son_02: Musica 0x02: al morir
;   0x5b29..0x5bc3  (154 bytes)
DATA_son_02:
	defb 086h,074h,05bh,004h,061h,00eh,010h,000h,00ch,055h,000h,095h,05bh,009h,000h,005h	; 5b29  .t[.a....U..[...
	defb 001h,00ch,010h,001h,00ch,055h,001h,093h,05bh,009h,000h,006h,001h,00eh,004h,000h	; 5b39  .....U..[.......
	defb 000h,055h,002h,0abh,05bh,002h,000h,007h,001h,00ah,004h,001h,000h,055h,003h,0a9h	; 5b49  .U..[........U..
	defb 05bh,002h,000h,008h,001h,00bh,004h,000h,00ch,055h,004h,095h,05bh,00bh,000h,009h	; 5b59  [........U..[...
	defb 001h,00bh,004h,000h,00ch,055h,005h,0abh,05bh,00bh,000h,003h,000h,061h,00ch,010h	; 5b69  .....U..[....a..
	defb 000h,000h,055h,000h,095h,05bh,001h,001h,00bh,010h,001h,000h,055h,001h,093h,05bh	; 5b79  ..U..[......U..[
	defb 002h,001h,00ch,004h,000h,000h,055h,002h,0abh,05bh,000h,0ech,000h,0e5h,035h,033h	; 5b89  ......U..[....53
	defb 031h,033h,0e7h,030h,031h,0edh,030h,0e3h,02eh,030h,0e7h,02ch,02eh,0e9h,000h,082h	; 5b99  13.01.0..0.,....
	defb 000h,0ech,01eh,0e5h,022h,029h,025h,020h,024h,02ch,027h,01eh,022h,029h,025h,020h	; 5ba9  ....")% $,'.")% 
	defb 024h,02ch,027h,022h,025h,029h,025h,02eh,0e7h,082h	; 5bb9  $,'"%)%...

; ----------------------------------------------------------------------
; DATOS son_04: Musica 0x04: las peleas
;   0x5bc3..0x609d  (1242 bytes)
DATA_son_04:
	defb 089h,032h,05ch,000h,001h,00eh,002h,000h,002h,088h,000h,082h,05eh,00bh,000h,001h	; 5bc3  .2\.........^...
	defb 001h,00eh,002h,000h,002h,088h,001h,080h,05eh,009h,000h,002h,001h,00eh,003h,000h	; 5bd3  ........^.......
	defb 002h,088h,002h,09dh,05eh,00bh,000h,003h,001h,00fh,004h,000h,000h,088h,003h,025h	; 5be3  ....^..........%
	defb 05fh,002h,000h,004h,001h,00fh,004h,000h,000h,088h,004h,023h,05fh,002h,000h,005h	; 5bf3  _..........#_...
	defb 002h,00ch,004h,000h,000h,088h,000h,024h,060h,000h,000h,006h,001h,00dh,000h,000h	; 5c03  .......$`.......
	defb 002h,088h,006h,053h,05ch,007h,000h,007h,001h,00bh,000h,001h,002h,088h,007h,051h	; 5c13  ...S\..........Q
	defb 05ch,007h,000h,008h,001h,00dh,000h,000h,0f6h,088h,008h,053h,05ch,007h,000h,003h	; 5c23  \..........S\...
	defb 000h,001h,00ch,002h,000h,000h,088h,000h,053h,05ch,001h,001h,00eh,002h,000h,000h	; 5c33  ........S\......
	defb 088h,001h,071h,05eh,002h,001h,00fh,004h,000h,000h,088h,002h,0ach,05eh,000h,0e6h	; 5c43  ..q^.........^..
	defb 03ah,0e3h,037h,034h,031h,02eh,02bh,028h,025h,022h,025h,022h,025h,022h,025h,022h	; 5c53  :.741.+(%"%"%"%"
	defb 025h,0a5h,088h,009h,083h,001h,02eh,0edh,031h,0e3h,02eh,030h,031h,033h,035h,0e0h	; 5c63  %.......1..0135.
	defb 03fh,02fh,0edh,032h,0e3h,02fh,031h,032h,034h,036h,0e0h,03fh,0a3h,00ah,0a6h,08ah	; 5c73  ?/.2./1246.?....
	defb 0feh,0a5h,088h,004h,083h,001h,035h,0e3h,037h,039h,0e5h,020h,035h,0e3h,037h,039h	; 5c83  ......5.79. 5.79
	defb 0e5h,020h,035h,0e3h,037h,039h,03ah,035h,037h,039h,0e5h,020h,035h,0e3h,037h,039h	; 5c93  . 5.79:579. 5.79
	defb 0e5h,020h,0a6h,08ah,002h,0a6h,088h,000h,0a3h,007h,035h,0e1h,033h,031h,0a5h,08ah	; 5ca3  . ........5.31..
	defb 001h,030h,02eh,02ch,02ah,029h,0a5h,08ah,001h,027h,025h,024h,022h,0a5h,088h,002h	; 5cb3  .0.,*)...'%$"...
	defb 030h,0e3h,031h,033h,035h,033h,031h,030h,02eh,030h,02eh,02dh,029h,027h,025h,024h	; 5cc3  0.135310.0.-)'%$
	defb 025h,027h,029h,025h,027h,029h,025h,027h,029h,02ah,02dh,029h,02ah,02dh,02eh,030h	; 5cd3  %')%')%')*-)*-.0
	defb 031h,033h,031h,035h,033h,031h,030h,033h,031h,02eh,030h,02ch,02eh,029h,02ah,029h	; 5ce3  131531031.0,.)*)
	defb 02ah,029h,02ah,029h,02ah,029h,02ah,029h,02ah,029h,02ah,029h,02ah,029h,02ah,029h	; 5cf3  *)*)*)*)*)*)*)*)
	defb 02ah,029h,02ah,02ch,02eh,030h,031h,02eh,030h,031h,02eh,030h,031h,02eh,030h,031h	; 5d03  *)*,.01.01.01.01
	defb 02eh,030h,031h,033h,035h,030h,031h,033h,035h,030h,033h,031h,02eh,033h,031h,030h	; 5d13  .01350135031.310
	defb 02ch,02eh,083h,003h,029h,0e7h,083h,001h,02ch,0e3h,02ch,02eh,030h,031h,033h,035h	; 5d23  ,...)...,.,.0135
	defb 036h,02eh,036h,035h,02eh,035h,034h,02eh,034h,033h,02dh,033h,032h,02ch,032h,031h	; 5d33  6.65.54.43-32,21
	defb 02bh,031h,030h,02ah,030h,02fh,029h,02eh,02dh,028h,02dh,02ch,027h,02ch,02bh,026h	; 5d43  +10*0/).-(-,',+&
	defb 02bh,02ah,025h,02ah,029h,024h,029h,028h,023h,028h,027h,022h,027h,026h,021h,026h	; 5d53  +*%*)$)(#('"'&!&
	defb 025h,020h,025h,024h,027h,029h,02ch,027h,029h,02ch,027h,029h,02ch,027h,029h,02ch	; 5d63  % %$'),'),'),'),
	defb 027h,029h,02ch,027h,029h,02ch,027h,029h,02ch,027h,029h,02ch,027h,029h,02ch,027h	; 5d73  '),'),'),'),'),'
	defb 029h,02ch,027h,029h,0a5h,08ah,0feh,080h,064h,05ch,08ah,0feh,037h,0e3h,034h,031h	; 5d83  ),')....d\..7.41
	defb 02eh,02bh,028h,025h,022h,01fh,022h,01fh,022h,01fh,022h,01fh,022h,08ah,002h,09bh	; 5d93  .+(%"."."."."...
	defb 016h,0e5h,022h,0e3h,016h,0e5h,022h,0e3h,016h,022h,016h,0e5h,022h,0e3h,016h,0e5h	; 5da3  .."..."..".."...
	defb 022h,0e3h,016h,022h,016h,0e5h,022h,0e3h,016h,0e5h,022h,0e3h,016h,022h,016h,0e5h	; 5db3  "..".."...".."..
	defb 022h,0e3h,016h,0e5h,022h,0e3h,016h,022h,017h,0e5h,023h,0e3h,017h,0e5h,023h,0e3h	; 5dc3  "...".."..#...#.
	defb 017h,023h,017h,0e5h,023h,0e3h,017h,0e5h,023h,0e3h,017h,023h,017h,0e5h,023h,0e3h	; 5dd3  .#..#...#..#..#.
	defb 017h,0e5h,023h,0e3h,017h,023h,017h,0e5h,023h,0e3h,017h,0e5h,023h,0e3h,017h,023h	; 5de3  ..#..#..#...#..#
	defb 09bh,018h,01fh,025h,028h,02ch,028h,018h,01fh,025h,028h,02ch,028h,018h,01fh,025h	; 5df3  ...%(,(..%(,(..%
	defb 028h,018h,01fh,025h,028h,02ch,028h,018h,01fh,025h,028h,02ch,028h,018h,01fh,025h	; 5e03  (..%(,(..%(,(..%
	defb 028h,09bh,08dh,010h,00fh,014h,0e3h,014h,020h,014h,081h,010h,018h,05eh,015h,015h	; 5e13  (....... ....^..
	defb 021h,015h,08dh,010h,010h,016h,016h,022h,016h,081h,010h,028h,05eh,016h,016h,022h	; 5e23  !......"...(^.."
	defb 017h,017h,017h,023h,018h,018h,024h,019h,019h,025h,01ah,01ah,026h,01bh,01bh,027h	; 5e33  ...#..$..%..&..'
	defb 01ch,01ch,028h,01dh,01dh,029h,01eh,01eh,01eh,02ah,01fh,01fh,02bh,020h,020h,014h	; 5e43  ..(..)...*..+  .
	defb 020h,020h,014h,020h,014h,020h,020h,014h,020h,020h,014h,020h,014h,020h,020h,014h	; 5e53    . .  .  . .  .
	defb 020h,020h,014h,020h,014h,020h,020h,014h,020h,020h,014h,020h,014h,09bh,09ah,08dh	; 5e63    . .  .  . ....
	defb 05dh,09ah,0a3h,05dh,09ah,0f4h,05dh,09ah,015h,05eh,080h,074h,05eh,097h,004h,0a3h	; 5e73  ]..]..]..^.t^...
	defb 007h,09ah,08dh,05dh,0a3h,00eh,09ah,0a3h,05dh,08ah,0fdh,0a3h,00ah,09ah,0f4h,05dh	; 5e83  ...]....]......]
	defb 08ah,003h,0a3h,00eh,09ah,015h,05eh,080h,087h,05eh,09ah,08dh,05dh,09ah,0a3h,05dh	; 5e93  ......^..^..]..]
	defb 09ah,0f4h,05dh,09ah,015h,05eh,080h,0a0h,05eh,000h,0efh,0c0h,0e3h,0c0h,0c0h,0c0h	; 5ea3  ..]..^..^.......
	defb 08dh,010h,004h,0c1h,0e5h,0c0h,0e3h,0c1h,000h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 5eb3  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,081h,010h,0b6h,05eh,0c1h,0e3h,0c1h,0c1h,0c1h,0c0h	; 5ec3  .........^......
	defb 0c0h,0c1h,0e5h,0c1h,0e3h,0c0h,000h,0c0h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 5ed3  ................
	defb 0c0h,0c0h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c0h,08dh,010h,00fh	; 5ee3  ................
	defb 0c1h,0e3h,0c1h,0c0h,0c1h,081h,010h,0f3h,05eh,0c1h,0c0h,0c0h,0c0h,08dh,010h,01ch	; 5ef3  ........^.......
	defb 0c1h,0e3h,0c1h,0c0h,0c1h,081h,010h,003h,05fh,0c0h,0e3h,0c1h,0c1h,0c0h,0c1h,0c1h	; 5f03  ........_.......
	defb 0c0h,0c0h,0c0h,0e2h,0c0h,0c0h,0c0h,0e3h,0c0h,0c4h,0c4h,0cah,0cah,080h,0b3h,05eh	; 5f13  ...............^
	defb 097h,004h,000h,0efh,08ah,0feh,0a3h,014h,020h,0e3h,020h,020h,020h,08dh,010h,004h	; 5f23  ........ .   ...
	defb 0a3h,013h,08ah,002h,014h,0e5h,0a3h,014h,08ah,0feh,020h,0e3h,0a3h,013h,08ah,002h	; 5f33  .......... .....
	defb 014h,000h,014h,08ah,0feh,0a3h,014h,020h,0e5h,0a3h,013h,08ah,002h,014h,0e3h,014h	; 5f43  ....... ........
	defb 08ah,0feh,0a3h,014h,020h,0e5h,08ah,002h,0a3h,013h,014h,0e3h,014h,08ah,0feh,0a3h	; 5f53  .... ...........
	defb 014h,020h,0e5h,081h,010h,033h,05fh,0a3h,013h,08ah,002h,014h,0e3h,014h,014h,014h	; 5f63  . ...3_.........
	defb 08ah,0feh,0a3h,014h,020h,020h,08ah,002h,0a3h,013h,014h,0e5h,014h,0e3h,0a3h,014h	; 5f73  ....  ..........
	defb 08ah,0feh,020h,000h,020h,08ah,002h,0a3h,013h,014h,014h,014h,014h,014h,014h,014h	; 5f83  .. . ...........
	defb 014h,0a3h,014h,08ah,0feh,020h,020h,08ah,002h,0a3h,013h,014h,0e5h,014h,0e3h,014h	; 5f93  .....  .........
	defb 014h,0a3h,014h,08ah,0feh,020h,0a3h,015h,094h,041h,08ah,001h,022h,022h,022h,022h	; 5fa3  ..... ...A..""""
	defb 08ah,001h,094h,000h,08dh,010h,00fh,0a3h,013h,014h,0e3h,014h,0a3h,014h,08ah,0feh	; 5fb3  ................
	defb 020h,0a3h,013h,08ah,002h,014h,081h,010h,0bah,05fh,0a3h,013h,014h,0a3h,014h,08ah	; 5fc3   ........_......
	defb 0feh,020h,020h,020h,08ah,002h,08dh,010h,01ch,0a3h,013h,014h,0e3h,014h,0a3h,014h	; 5fd3  .   ............
	defb 08ah,0feh,020h,08ah,002h,0a3h,013h,014h,081h,010h,0dch,05fh,0a3h,014h,08ah,0feh	; 5fe3  .. ........_....
	defb 020h,0e3h,0a3h,013h,08ah,002h,014h,014h,08ah,0feh,0a3h,014h,020h,08ah,002h,0a3h	; 5ff3   ........... ...
	defb 013h,014h,014h,0a3h,014h,08ah,0feh,020h,020h,020h,0e2h,020h,020h,020h,0e3h,0a3h	; 6003  .......   .   ..
	defb 015h,08ah,001h,094h,041h,02ch,02ch,02ch,025h,025h,08ah,0ffh,094h,000h,080h,030h	; 6013  ....A,,,%%.....0
	defb 05fh,08fh,001h,000h,0efh,025h,0e3h,025h,025h,025h,08dh,010h,004h,000h,0e5h,025h	; 6023  _....%.%%%.....%
	defb 0e3h,000h,000h,000h,025h,0e5h,000h,0e3h,000h,025h,0e5h,000h,0e3h,000h,025h,0e5h	; 6033  ....%....%....%.
	defb 081h,010h,030h,060h,000h,0e3h,000h,000h,000h,025h,025h,000h,0e5h,000h,0e3h,025h	; 6043  ..0`.....%%....%
	defb 000h,025h,000h,000h,000h,000h,000h,000h,000h,000h,025h,025h,000h,0e5h,000h,0e3h	; 6053  .%........%%....
	defb 000h,000h,025h,025h,025h,025h,025h,08dh,010h,00fh,000h,0e3h,000h,025h,000h,081h	; 6063  ..%%%%%......%..
	defb 010h,06dh,060h,000h,025h,025h,025h,08dh,010h,01ch,000h,0e3h,000h,025h,000h,081h	; 6073  .m`.%%%......%..
	defb 010h,07dh,060h,025h,0e3h,000h,000h,025h,000h,000h,025h,025h,025h,0e2h,025h,025h	; 6083  .}`%...%..%%%.%%
	defb 025h,0e3h,025h,025h,025h,025h,025h,080h,02dh,060h	; 6093  %.%%%%%.-`

; ----------------------------------------------------------------------
; DATOS son_06: Musica 0x06: el espacio
;   0x609d..0x6816  (1913 bytes)
DATA_son_06:
	defb 089h,00ch,061h,000h,001h,00dh,000h,000h,000h,06bh,000h,03dh,061h,007h,000h,001h	; 609d  ..a......k.=a...
	defb 001h,00ah,000h,003h,000h,06bh,005h,03bh,061h,009h,000h,002h,001h,00bh,012h,000h	; 60ad  .....k.;a.......
	defb 000h,06bh,001h,03dh,061h,00bh,000h,003h,001h,00ch,004h,000h,000h,06bh,006h,023h	; 60bd  .k.=a........k.#
	defb 065h,00eh,000h,004h,001h,00bh,000h,000h,000h,06bh,003h,048h,062h,00eh,000h,005h	; 60cd  e........k.Hb...
	defb 001h,00bh,002h,000h,00ch,06bh,007h,048h,062h,00bh,000h,006h,001h,009h,000h,000h	; 60dd  .....k.Hb.......
	defb 000h,06bh,004h,035h,061h,007h,000h,007h,001h,00dh,002h,000h,018h,06bh,008h,023h	; 60ed  .k.5a........k.#
	defb 065h,00ah,000h,008h,001h,00dh,000h,000h,000h,06bh,002h,008h,064h,001h,001h,004h	; 60fd  e........k..d...
	defb 000h,001h,00ch,007h,004h,000h,06bh,000h,03dh,061h,001h,001h,00ch,004h,000h,000h	; 610d  ......k.=a......
	defb 06bh,001h,023h,065h,002h,001h,00eh,004h,000h,000h,06bh,002h,048h,062h,003h,00eh	; 611d  k.#e......k.Hb..
	defb 00eh,004h,000h,000h,06bh,001h,0fbh,066h,000h,0e0h,007h,080h,03dh,061h,097h,004h	; 612d  ....k..f....=a..
	defb 089h,0ffh,035h,0e3h,033h,000h,035h,000h,033h,035h,033h,035h,000h,033h,000h,032h	; 613d  ..5.3.5.3535.3.2
	defb 000h,030h,000h,033h,032h,000h,030h,0efh,000h,0e3h,033h,032h,000h,033h,000h,032h	; 614d  .0.32.0...32.3.2
	defb 033h,032h,033h,000h,032h,000h,030h,000h,02eh,000h,030h,032h,000h,029h,0efh,000h	; 615d  323.2.0...02.)..
	defb 0e3h,02bh,0ech,02dh,02eh,0e3h,000h,033h,0ech,032h,030h,0e5h,032h,0ech,02eh,02bh	; 616d  .+.-...3.20.2..+
	defb 0e3h,000h,029h,0e9h,02bh,0ech,02dh,02eh,0e3h,000h,033h,0ech,032h,02eh,0e3h,000h	; 617d  ..).+.-...3.2...
	defb 030h,02eh,030h,032h,000h,030h,032h,033h,035h,0e9h,02eh,0e3h,02eh,000h,02eh,02eh	; 618d  0.02.0235.......
	defb 000h,02eh,000h,02eh,000h,02eh,000h,035h,0e5h,033h,032h,0e3h,032h,000h,032h,032h	; 619d  .......5.32.2.22
	defb 033h,035h,02eh,0e9h,000h,0e3h,02eh,02eh,000h,02eh,02eh,000h,02eh,000h,02eh,000h	; 61ad  35..............
	defb 02eh,000h,035h,0e5h,033h,031h,0e3h,030h,02eh,0edh,033h,0e3h,031h,030h,0edh,035h	; 61bd  ..5.31.0..3.10.5
	defb 0e9h,03ah,089h,001h,035h,0e3h,033h,000h,035h,000h,033h,035h,033h,035h,000h,033h	; 61cd  .:..5.3.5.3535.3
	defb 000h,032h,000h,030h,000h,033h,032h,000h,030h,0efh,000h,0e3h,033h,032h,000h,033h	; 61dd  .2.0.32.0...32.3
	defb 000h,032h,033h,032h,033h,000h,032h,000h,030h,000h,02eh,000h,030h,032h,000h,029h	; 61ed  .2323.2.0...02.)
	defb 0efh,000h,0e3h,02bh,0ech,02dh,02eh,0e3h,000h,033h,0ech,032h,030h,0e5h,032h,0ech	; 61fd  ...+.-...3.20.2.
	defb 02eh,02bh,0e3h,000h,029h,0e9h,02bh,0ech,02dh,02eh,0e3h,000h,033h,0ech,032h,02eh	; 620d  .+..).+.-...3.2.
	defb 0e3h,000h,030h,030h,030h,030h,000h,030h,030h,000h,035h,035h,035h,035h,000h,035h	; 621d  ..0000.00.5555.5
	defb 035h,000h,03ah,0e9h,03ch,0e7h,03dh,03dh,0e9h,038h,03bh,03ah,0e7h,038h,038h,0edh	; 622d  5.:.<.==.8;:.88.
	defb 037h,0e3h,035h,037h,0e9h,000h,0e0h,060h,080h,03dh,061h,089h,0ffh,016h,0e3h,016h	; 623d  7.57...`.=a.....
	defb 000h,016h,000h,016h,016h,016h,016h,000h,016h,000h,016h,000h,016h,000h,014h,014h	; 624d  ................
	defb 000h,014h,014h,000h,014h,000h,014h,014h,000h,014h,014h,000h,014h,000h,00fh,00fh	; 625d  ................
	defb 000h,00fh,000h,00fh,00fh,00fh,00fh,000h,00fh,000h,00fh,000h,00fh,000h,011h,011h	; 626d  ................
	defb 000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h,011h,000h,00fh,000h	; 627d  ................
	defb 00fh,00fh,000h,00fh,00fh,000h,00fh,000h,00fh,00fh,000h,00fh,00fh,000h,011h,000h	; 628d  ................
	defb 011h,011h,000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h,00fh,000h	; 629d  ................
	defb 00fh,00fh,000h,00fh,00fh,000h,00fh,000h,00fh,00fh,000h,00fh,00fh,000h,011h,000h	; 62ad  ................
	defb 011h,011h,000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h,016h,016h	; 62bd  ................
	defb 000h,016h,016h,000h,016h,000h,016h,000h,016h,000h,016h,000h,016h,000h,014h,014h	; 62cd  ................
	defb 000h,014h,014h,000h,014h,000h,014h,014h,000h,014h,014h,000h,014h,000h,013h,013h	; 62dd  ................
	defb 000h,013h,013h,000h,013h,000h,013h,000h,013h,000h,013h,000h,013h,000h,012h,012h	; 62ed  ................
	defb 000h,012h,012h,000h,012h,000h,014h,014h,000h,014h,014h,000h,014h,000h,016h,016h	; 62fd  ................
	defb 000h,016h,016h,000h,016h,000h,016h,016h,000h,016h,016h,014h,015h,016h,089h,001h	; 630d  ................
	defb 016h,016h,000h,016h,000h,016h,016h,016h,016h,000h,016h,000h,016h,000h,016h,000h	; 631d  ................
	defb 014h,014h,000h,014h,014h,000h,014h,000h,014h,014h,000h,014h,014h,000h,014h,000h	; 632d  ................
	defb 00fh,00fh,000h,00fh,000h,00fh,00fh,00fh,00fh,000h,00fh,000h,00fh,000h,00fh,000h	; 633d  ................
	defb 011h,011h,000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h,011h,000h	; 634d  ................
	defb 00fh,000h,00fh,00fh,000h,00fh,00fh,000h,00fh,000h,00fh,00fh,000h,00fh,00fh,000h	; 635d  ................
	defb 011h,000h,011h,011h,000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h	; 636d  ................
	defb 00fh,000h,00fh,00fh,000h,00fh,00fh,000h,00fh,000h,00fh,00fh,000h,00fh,00fh,000h	; 637d  ................
	defb 011h,000h,011h,011h,000h,011h,011h,000h,011h,000h,011h,011h,000h,011h,011h,000h	; 638d  ................
	defb 089h,0fch,016h,016h,000h,016h,016h,000h,016h,000h,016h,000h,016h,000h,016h,000h	; 639d  ................
	defb 016h,000h,089h,0fdh,014h,014h,000h,014h,014h,000h,014h,000h,014h,014h,000h,014h	; 63ad  ................
	defb 014h,000h,014h,000h,089h,004h,013h,013h,000h,013h,013h,000h,013h,000h,013h,000h	; 63bd  ................
	defb 013h,000h,013h,000h,013h,000h,012h,012h,000h,012h,012h,000h,012h,000h,012h,012h	; 63cd  ................
	defb 000h,012h,012h,012h,012h,012h,012h,012h,000h,012h,000h,012h,012h,012h,012h,000h	; 63dd  ................
	defb 012h,000h,012h,000h,012h,000h,012h,012h,000h,012h,012h,000h,012h,000h,012h,012h	; 63ed  ................
	defb 000h,012h,012h,089h,003h,012h,013h,014h,080h,048h,062h,08dh,010h,002h,0c8h,0e3h	; 63fd  .........Hb.....
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c6h,0c8h,0c6h,0c8h,0c8h	; 640d  ................
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,081h	; 641d  ................
	defb 010h,00bh,064h,08dh,010h,004h,0c8h,0e3h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h	; 642d  ..d.............
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,081h,010h,033h,064h,08dh,010h,002h,0c8h,0e3h	; 643d  .........3d.....
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c6h,0c8h,0c6h,0c8h,0c8h	; 644d  ................
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,081h	; 645d  ................
	defb 010h,04bh,064h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c6h	; 646d  .Kd.............
	defb 0c6h,0c6h,0c6h,08dh,010h,002h,0c8h,0e3h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h	; 647d  ................
	defb 0c8h,0c6h,0c8h,0c6h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h	; 648d  ................
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,081h,010h,083h,064h,08dh,010h,004h,0c8h,0e3h	; 649d  ..........d.....
	defb 0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,081h	; 64ad  ................
	defb 010h,0abh,064h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c6h	; 64bd  ..d.............
	defb 0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h	; 64cd  ................
	defb 0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c6h	; 64dd  ................
	defb 0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c6h,0c6h,0c6h,0c6h,0c6h,000h	; 64ed  ................
	defb 0c6h,0c6h,0c6h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c6h	; 64fd  ................
	defb 0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,000h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c6h,000h	; 650d  ................
	defb 0c6h,0c6h,0c6h,080h,008h,064h,089h,0ffh,022h,0e3h,02eh,03ah,022h,022h,02eh,035h	; 651d  .....d.."..:"".5
	defb 02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,0feh,022h,02eh,03ah,022h,022h	; 652d  .".:"".5...".:""
	defb 02eh,035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,0fbh,022h,02eh,03ah	; 653d  .5.".:"".5...".:
	defb 022h,022h,02eh,035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,002h,022h	; 654d  "".5.".:"".5..."
	defb 02eh,03ah,022h,022h,02eh,035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h	; 655d  .:"".5.".:"".5..
	defb 005h,01bh,01fh,022h,027h,02bh,02eh,033h,037h,01bh,01fh,022h,027h,02bh,02eh,033h	; 656d  ..."'+.37.."'+.3
	defb 037h,01dh,021h,024h,029h,02dh,030h,035h,039h,01dh,021h,024h,029h,02dh,030h,035h	; 657d  7.!$)-059.!$)-05
	defb 039h,01bh,01fh,022h,027h,02bh,02eh,033h,037h,01bh,01fh,022h,027h,02bh,02eh,033h	; 658d  9.."'+.37.."'+.3
	defb 037h,01dh,021h,024h,029h,02dh,030h,035h,039h,01dh,021h,024h,029h,02dh,030h,035h	; 659d  7.!$)-059.!$)-05
	defb 039h,000h,0ech,0a3h,007h,0a7h,008h,089h,0e8h,0a5h,088h,006h,08ah,0feh,083h,003h	; 65ad  9...............
	defb 02eh,0e3h,02eh,000h,02eh,02eh,000h,02eh,000h,02eh,000h,02eh,000h,035h,0e5h,033h	; 65bd  .............5.3
	defb 032h,0e3h,032h,000h,032h,032h,033h,035h,02eh,0e9h,000h,0e3h,02eh,02eh,000h,02eh	; 65cd  2.2.2235........
	defb 02eh,000h,02eh,000h,02eh,000h,02eh,000h,0e0h,006h,0a2h,0f6h,065h,0a7h,006h,0a3h	; 65dd  ............e...
	defb 00eh,0a7h,008h,0a3h,00ah,0a7h,008h,089h,018h,0a5h,088h,002h,083h,000h,08ah,001h	; 65ed  ................
	defb 02ah,0e3h,01eh,025h,02ah,031h,025h,02ah,036h,02ch,020h,027h,02ch,033h,027h,02ch	; 65fd  *..%*1%*6, ',3',
	defb 038h,0a3h,007h,0a7h,008h,089h,0e8h,0a5h,088h,006h,083h,003h,02eh,0e9h,032h,0a2h	; 660d  8.............2.
	defb 02bh,066h,0a7h,006h,0a3h,00eh,0a7h,008h,0a3h,00ah,0a7h,008h,089h,018h,0a5h,088h	; 661d  +f..............
	defb 002h,083h,000h,089h,001h,022h,0e3h,02eh,03ah,022h,022h,02eh,035h,02eh,022h,02eh	; 662d  ....."..:"".5.".
	defb 03ah,022h,022h,02eh,035h,02eh,089h,0feh,022h,02eh,03ah,022h,022h,02eh,035h,02eh	; 663d  :"".5...".:"".5.
	defb 022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,0fbh,022h,02eh,03ah,022h,022h,02eh	; 664d  ".:"".5...".:"".
	defb 035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,002h,022h,02eh,03ah,022h	; 665d  5.".:"".5...".:"
	defb 022h,02eh,035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,089h,005h,08dh,010h	; 666d  ".5.".:"".5.....
	defb 004h,01bh,01fh,022h,027h,02bh,02eh,033h,037h,01bh,01fh,022h,027h,02bh,02eh,033h	; 667d  ..."'+.37.."'+.3
	defb 037h,09ch,004h,0f7h,066h,081h,010h,07eh,066h,0a3h,007h,0a7h,008h,089h,0e8h,000h	; 668d  7...f..~f.......
	defb 0ech,0a5h,088h,006h,083h,001h,08ah,0ffh,03ah,0e9h,03ch,0e7h,03dh,03dh,0e9h,038h	; 669d  ........:.<.==.8
	defb 03bh,03ah,0e7h,038h,038h,0edh,037h,0e3h,035h,037h,0e0h,00fh,0a2h,0c8h,066h,0a7h	; 66ad  ;:.88.7.57....f.
	defb 006h,0a3h,00eh,0a7h,008h,0a3h,00ah,0a7h,008h,089h,018h,0a5h,088h,002h,083h,000h	; 66bd  ................
	defb 08ah,002h,089h,0f9h,022h,0e3h,02eh,03ah,022h,022h,02eh,035h,02eh,022h,02eh,03ah	; 66cd  ...."..:"".5.".:
	defb 022h,022h,02eh,035h,02eh,022h,02eh,03ah,022h,022h,02eh,035h,02eh,022h,02eh,03ah	; 66dd  "".5.".:"".5.".:
	defb 022h,022h,089h,007h,02bh,02ch,02dh,080h,023h,065h,002h,0feh,002h,0feh,08dh,010h	; 66ed  ""..+,-.#e......
	defb 002h,000h,0e3h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,0c6h,000h,0c6h,000h	; 66fd  ................
	defb 0c6h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,000h,0c6h,000h,000h	; 670d  ................
	defb 000h,000h,081h,010h,0feh,066h,08dh,010h,004h,000h,0e3h,000h,000h,0c6h,000h,000h	; 671d  .....f..........
	defb 000h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,081h,010h,026h,067h,08dh,010h	; 672d  ............&g..
	defb 002h,000h,0e3h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,0c6h,000h,0c6h,000h	; 673d  ................
	defb 0c6h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,000h,0c6h,000h,000h	; 674d  ................
	defb 000h,000h,081h,010h,03eh,067h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 675d  ....>g..........
	defb 000h,0c6h,0c6h,0c6h,0c6h,0c6h,08dh,010h,002h,000h,0e3h,000h,000h,0c6h,000h,000h	; 676d  ................
	defb 000h,000h,000h,000h,0c6h,000h,0c6h,000h,0c6h,000h,000h,000h,000h,0c6h,000h,000h	; 677d  ................
	defb 000h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,081h,010h,076h,067h,08dh,010h	; 678d  ............vg..
	defb 004h,000h,0e3h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h,000h,0c6h,000h,000h	; 679d  ................
	defb 000h,000h,081h,010h,09eh,067h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 67ad  .....g..........
	defb 0c6h,000h,0c6h,000h,0c6h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 67bd  ................
	defb 000h,0c6h,000h,000h,000h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 67cd  ................
	defb 0c6h,000h,0c6h,000h,0c6h,000h,000h,000h,000h,0c6h,000h,000h,000h,0c6h,0c6h,0c6h	; 67dd  ................
	defb 0c6h,0c6h,000h,0c6h,0c6h,0c6h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 67ed  ................
	defb 0c6h,000h,0c6h,000h,0c6h,000h,000h,000h,000h,0c6h,000h,000h,000h,000h,000h,000h	; 67fd  ................
	defb 000h,0c6h,000h,0c6h,0c6h,0c6h,080h,0fbh,066h	; 680d  ........f

; ----------------------------------------------------------------------
; DATOS son_07: Musica 0x07: el otro universo, y la capitana pirata
;   0x6816..0x6ccf  (1209 bytes)
DATA_son_07:
	defb 089h,085h,068h,000h,001h,00ch,000h,000h,00ch,09dh,000h,0b0h,068h,005h,000h,001h	; 6816  ..h.........h...
	defb 001h,00ch,000h,000h,00ch,09dh,005h,0aeh,068h,00ah,000h,002h,001h,00ch,000h,000h	; 6826  ........h.......
	defb 000h,09dh,001h,092h,069h,003h,000h,003h,001h,00ch,002h,000h,00ch,09dh,006h,092h	; 6836  ....i...........
	defb 069h,00bh,000h,004h,001h,00ch,000h,000h,000h,09dh,003h,079h,06bh,00eh,000h,005h	; 6846  i..........yk...
	defb 001h,00ch,002h,000h,000h,09dh,007h,079h,06bh,00bh,000h,006h,001h,00ah,000h,003h	; 6856  .......yk.......
	defb 00ch,09dh,004h,0e5h,06ah,005h,000h,007h,001h,00ch,000h,000h,000h,09dh,008h,0e5h	; 6866  ....j...........
	defb 06ah,004h,000h,008h,001h,00eh,000h,000h,000h,09dh,002h,004h,06ch,001h,001h,004h	; 6876  j...........l...
	defb 000h,001h,00dh,004h,000h,000h,09dh,000h,0b0h,068h,001h,001h,00ch,002h,000h,000h	; 6886  .........h......
	defb 09dh,001h,092h,069h,002h,001h,00dh,002h,000h,000h,09dh,002h,079h,06bh,003h,00eh	; 6896  ...i........yk..
	defb 00eh,004h,000h,000h,09dh,002h,069h,06ch,097h,002h,000h,0ebh,000h,0e0h,036h,02eh	; 68a6  ......il......6.
	defb 0e5h,02ch,02ah,02ch,02eh,02ah,027h,083h,001h,000h,033h,033h,033h,031h,033h,000h	; 68b6  .,*,.*'...33313.
	defb 033h,083h,000h,000h,02eh,02ch,02ah,02ch,02eh,02ah,027h,083h,001h,000h,033h,033h	; 68c6  3....,*,.*'...33
	defb 033h,031h,033h,000h,02ah,0e0h,02ah,000h,0e5h,029h,0e0h,02ah,000h,0e5h,083h,000h	; 68d6  313.*.*..).*....
	defb 029h,029h,027h,025h,027h,000h,025h,025h,027h,000h,027h,000h,029h,000h,02ah,000h	; 68e6  ))'%'.%%'.'.).*.
	defb 02eh,000h,02eh,02ch,02ah,02ch,02eh,02ah,083h,001h,027h,000h,033h,033h,033h,031h	; 68f6  ...,*,.*..'.3331
	defb 033h,000h,033h,083h,000h,000h,02eh,02ch,02ah,02ch,02eh,029h,083h,001h,025h,000h	; 6906  3.3....,*,.)..%.
	defb 033h,033h,033h,031h,033h,000h,033h,000h,02eh,02ch,02ah,02ch,02eh,02ah,083h,001h	; 6916  33313.3..,*,.*..
	defb 027h,000h,033h,033h,033h,031h,033h,000h,033h,000h,02eh,02ch,02ah,02ch,02eh,029h	; 6926  '.33313.3..,*,.)
	defb 025h,000h,02eh,000h,02eh,000h,02eh,000h,02eh,036h,000h,0e0h,00ch,036h,0e5h,000h	; 6936  %........6...6..
	defb 0e0h,00ch,038h,0e5h,000h,029h,02ah,02ch,029h,02ah,02ch,025h,02ch,028h,02ah,02ch	; 6946  ..8..)*,)*,%,(*,
	defb 028h,02ah,02ch,025h,02ch,02ah,028h,027h,028h,027h,025h,023h,020h,000h,024h,025h	; 6956  (*,%,*('('%# .$%
	defb 027h,028h,02ah,02ch,02eh,031h,033h,035h,031h,033h,035h,02ch,038h,031h,033h,034h	; 6966  '(*,.135135,8134
	defb 031h,033h,034h,02ch,038h,036h,034h,033h,034h,033h,031h,02fh,02ch,000h,02eh,030h	; 6976  134,8643431/,..0
	defb 031h,033h,035h,036h,038h,03ah,000h,0e0h,02ah,080h,0b2h,068h,000h,0e5h,033h,031h	; 6986  13568:..*..h..31
	defb 033h,000h,033h,031h,033h,000h,0e5h,033h,031h,033h,000h,033h,031h,033h,000h,033h	; 6996  3.313..313.313.3
	defb 031h,033h,000h,033h,031h,033h,000h,033h,031h,033h,03ah,0e3h,03bh,03ah,038h,03ah	; 69a6  13.313.313:.;:8:
	defb 038h,036h,035h,000h,0e5h,033h,031h,033h,000h,033h,031h,033h,000h,033h,031h,033h	; 69b6  865..313.313.313
	defb 03ah,0e3h,03bh,03ah,038h,03ah,038h,036h,035h,02fh,031h,033h,035h,031h,033h,035h	; 69c6  :.;:8:865/135135
	defb 036h,033h,035h,036h,038h,035h,036h,038h,03ah,031h,033h,035h,036h,033h,035h,036h	; 69d6  63568568:1356356
	defb 038h,035h,036h,038h,03ah,036h,038h,03ah,03bh,000h,0e5h,033h,031h,033h,000h,033h	; 69e6  8568:68:;..313.3
	defb 031h,033h,000h,03ah,000h,03ah,000h,03ah,000h,03ah,000h,033h,031h,033h,000h,033h	; 69f6  13.:.:.:.:.313.3
	defb 031h,033h,08dh,010h,003h,000h,033h,031h,033h,03ah,0e3h,03bh,03ah,038h,03ah,038h	; 6a06  13....313:.;:8:8
	defb 036h,035h,000h,0e5h,033h,031h,033h,000h,033h,031h,033h,081h,010h,00bh,06ah,033h	; 6a16  65..313.313...j3
	defb 0e3h,035h,036h,038h,035h,036h,038h,03ah,036h,038h,03ah,03bh,038h,03ah,03bh,03dh	; 6a26  .568568:68:;8:;=
	defb 03ah,0e5h,000h,0e0h,00ch,03ah,0e5h,000h,0e0h,00ch,03ch,0e5h,000h,031h,0e3h,035h	; 6a36  :....:....<..1.5
	defb 038h,035h,031h,035h,038h,035h,031h,035h,038h,035h,031h,035h,038h,035h,031h,034h	; 6a46  8515851585158514
	defb 038h,034h,031h,034h,038h,034h,031h,034h,038h,034h,031h,034h,038h,034h,02fh,033h	; 6a56  84148414841484/3
	defb 036h,033h,02fh,033h,036h,033h,02fh,033h,036h,033h,02fh,033h,036h,033h,02fh,033h	; 6a66  63/363/363/363/3
	defb 036h,033h,02fh,033h,036h,033h,02fh,033h,036h,033h,020h,0e1h,024h,027h,029h,02ah	; 6a76  63/363/363 .$')*
	defb 02ch,030h,033h,0e0h,005h,031h,0e3h,035h,038h,035h,031h,035h,038h,035h,031h,035h	; 6a86  ,03..1.585158515
	defb 038h,035h,031h,035h,038h,035h,031h,034h,038h,034h,031h,034h,038h,034h,031h,034h	; 6a96  8515851484148414
	defb 038h,034h,031h,034h,038h,034h,02fh,033h,036h,033h,02fh,033h,036h,033h,02fh,033h	; 6aa6  841484/363/363/3
	defb 036h,033h,02fh,033h,036h,033h,02fh,033h,036h,033h,02fh,033h,036h,033h,02fh,033h	; 6ab6  63/363/363/363/3
	defb 036h,033h,020h,0e1h,024h,027h,029h,02ah,02ch,030h,033h,0e0h,005h,0a5h,088h,002h	; 6ac6  63 .$')*,03.....
	defb 036h,0e5h,0a5h,088h,003h,033h,031h,033h,000h,033h,031h,033h,080h,09bh,069h,000h	; 6ad6  6....313.313..i.
	defb 0ebh,000h,0e0h,03fh,02eh,0e5h,02ch,02ah,02ch,02eh,02ah,027h,083h,001h,000h,033h	; 6ae6  ...?..,*,.*'...3
	defb 033h,033h,031h,033h,000h,033h,083h,000h,000h,02eh,02ch,02ah,02ch,02eh,02ah,027h	; 6af6  3313.3....,*,.*'
	defb 083h,001h,000h,033h,033h,033h,031h,033h,000h,02ah,0e0h,02ah,000h,0e5h,029h,0e0h	; 6b06  ...33313.*.*..).
	defb 02ah,000h,0e5h,083h,000h,029h,029h,027h,025h,027h,000h,025h,025h,0e3h,000h,0e5h	; 6b16  *....))'%'.%%...
	defb 01eh,000h,020h,000h,022h,000h,025h,0a5h,088h,005h,083h,001h,036h,0edh,038h,03ah	; 6b26  .. .".%.....6.8:
	defb 0e0h,018h,033h,0e7h,036h,03ah,038h,0edh,035h,031h,0e0h,03ch,036h,0edh,038h,03ah	; 6b36  ..3.6:8.51.<6.8:
	defb 0e0h,018h,033h,0e7h,036h,03ah,038h,0edh,03ah,038h,0e0h,024h,03ah,0e9h,03ah,000h	; 6b46  ..3.6:8.:8.$:.:.
	defb 0e7h,03ch,08ah,0fdh,03dh,0ebh,03dh,03bh,038h,0e7h,033h,035h,036h,03dh,0ebh,03dh	; 6b56  .<..=.=;8.356=.=
	defb 03bh,08ah,002h,083h,001h,038h,083h,000h,0a5h,088h,002h,036h,0e5h,000h,0e0h,02ah	; 6b66  ;....8.....6...*
	defb 080h,0e7h,06ah,08dh,010h,006h,00fh,0e5h,00fh,00dh,00fh,000h,00dh,00fh,00dh,081h	; 6b76  ..j.............
	defb 010h,07ch,06bh,017h,017h,017h,017h,000h,017h,017h,017h,016h,016h,016h,016h,000h	; 6b86  .|k.............
	defb 016h,016h,016h,00fh,00fh,00dh,00fh,000h,00dh,00fh,00dh,000h,016h,000h,016h,000h	; 6b96  ................
	defb 016h,000h,017h,08dh,010h,002h,017h,017h,01bh,017h,01dh,017h,01eh,017h,017h,017h	; 6ba6  ................
	defb 01bh,017h,01dh,017h,01eh,017h,016h,016h,019h,016h,01bh,016h,01dh,016h,016h,016h	; 6bb6  ................
	defb 019h,016h,01bh,016h,01dh,016h,081h,010h,0ach,06bh,014h,000h,0e0h,00ch,014h,0e5h	; 6bc6  .........k......
	defb 000h,014h,014h,014h,08dh,010h,002h,019h,019h,019h,019h,019h,014h,019h,014h,015h	; 6bd6  ................
	defb 015h,015h,015h,015h,010h,015h,010h,017h,017h,017h,017h,017h,012h,017h,012h,014h	; 6be6  ................
	defb 014h,014h,014h,014h,00fh,014h,00fh,081h,010h,0ddh,06bh,080h,079h,06bh,08dh,010h	; 6bf6  ..........k.yk..
	defb 009h,0c6h,0e5h,0c8h,0c6h,0c8h,0c8h,0e3h,0c8h,0c8h,0c8h,0c6h,0e5h,0c8h,081h,010h	; 6c06  ................
	defb 007h,06ch,0c6h,0c6h,0c6h,0c8h,0c6h,0c6h,0c6h,0c8h,08dh,010h,007h,0c6h,0c8h,0c6h	; 6c16  .l..............
	defb 0c8h,0c8h,0e3h,0c8h,0c8h,0c8h,0c6h,0e5h,0c8h,081h,010h,023h,06ch,0c6h,0c6h,0c6h	; 6c26  ...........#l...
	defb 0c8h,0c6h,0c6h,0c6h,0e3h,0c6h,0c6h,0c6h,0c6h,0e5h,0c6h,0c6h,0c8h,0c6h,0c6h,0c6h	; 6c36  ................
	defb 0e3h,0c6h,0c6h,0c6h,08dh,010h,007h,0c6h,0e5h,0c8h,0c6h,0c8h,0c8h,0e3h,0c8h,0c8h	; 6c46  ................
	defb 0c8h,0c6h,0e5h,0c8h,081h,010h,04dh,06ch,0c6h,0c6h,0c6h,0c8h,0c6h,0c6h,0c6h,0c8h	; 6c56  ......Ml........
	defb 080h,004h,06ch,08dh,010h,009h,0c6h,0e5h,000h,0c6h,000h,000h,0e3h,000h,000h,000h	; 6c66  ..l.............
	defb 0c6h,0e5h,000h,081h,010h,06ch,06ch,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c6h,000h,08dh	; 6c76  .....ll.........
	defb 010h,007h,0c6h,000h,0c6h,000h,000h,0e3h,000h,000h,000h,0c6h,0e5h,000h,081h,010h	; 6c86  ................
	defb 088h,06ch,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c6h,0c6h,0e3h,0c6h,0c6h,0c6h,0c6h,0e5h	; 6c96  .l..............
	defb 0c6h,0c6h,000h,0c6h,0c6h,0c6h,0e3h,0c6h,0c6h,0c6h,08dh,010h,007h,0c6h,0e5h,000h	; 6ca6  ................
	defb 0c6h,000h,000h,0e3h,000h,000h,000h,0c6h,0e5h,000h,081h,010h,0b3h,06ch,0c6h,0c6h	; 6cb6  .............l..
	defb 0c6h,000h,0c6h,0c6h,0c6h,000h,080h,069h,06ch	; 6cc6  .......il

; ----------------------------------------------------------------------
; DATOS son_08: Musica 0x08: los campos
;   0x6ccf..0x6f19  (586 bytes)
DATA_son_08:
	defb 089h,03eh,06dh,000h,001h,00ch,000h,000h,000h,080h,000h,05fh,06dh,005h,000h,001h	; 6ccf  .>m........_m...
	defb 001h,00ah,000h,000h,00ch,080h,001h,05fh,06dh,005h,000h,002h,001h,00bh,000h,000h	; 6cdf  ......._m.......
	defb 000h,080h,002h,05dh,06dh,004h,000h,003h,001h,00ch,000h,000h,000h,080h,003h,01eh	; 6cef  ...]m...........
	defb 06eh,005h,000h,004h,001h,00bh,000h,000h,000h,080h,004h,01eh,06eh,00bh,000h,005h	; 6cff  n...........n...
	defb 001h,00bh,004h,000h,000h,080h,005h,01eh,06eh,003h,000h,006h,001h,00dh,000h,000h	; 6d0f  ........n.......
	defb 000h,080h,006h,0beh,06eh,00eh,000h,007h,001h,00ah,000h,000h,000h,080h,007h,0beh	; 6d1f  ....n...........
	defb 06eh,00bh,000h,008h,001h,00eh,000h,000h,0f4h,080h,008h,0beh,06eh,00ah,000h,003h	; 6d2f  n...........n...
	defb 000h,001h,00dh,009h,002h,000h,080h,000h,05fh,06dh,001h,001h,00ch,009h,002h,000h	; 6d3f  ........_m......
	defb 080h,001h,01eh,06eh,002h,001h,00eh,004h,000h,000h,080h,002h,0beh,06eh,000h,0e4h	; 6d4f  ...n.........n..
	defb 035h,0edh,033h,0e3h,031h,030h,0edh,031h,0e3h,033h,036h,0edh,035h,0e3h,033h,033h	; 6d5f  5.3.10.1.36.5.33
	defb 0e6h,035h,036h,03ah,0edh,035h,0e3h,036h,035h,0edh,035h,0e3h,036h,035h,0e9h,03ah	; 6d6f  .56:.5.65.5.65.:
	defb 03ah,0e4h,038h,036h,035h,0e6h,036h,0e4h,033h,0e6h,035h,0e4h,036h,038h,036h,035h	; 6d7f  :.865.6.3.5.6865
	defb 0edh,035h,0e3h,033h,031h,0e9h,038h,0e4h,036h,035h,033h,0e6h,035h,0e4h,036h,035h	; 6d8f  .5.31.8.653.5.65
	defb 036h,038h,036h,038h,035h,0edh,035h,0e3h,036h,035h,0edh,035h,0e3h,036h,03ah,0e4h	; 6d9f  68685.5.65.5.6:.
	defb 038h,036h,035h,0e6h,036h,0e4h,033h,0e6h,035h,0e4h,036h,038h,036h,035h,0edh,035h	; 6daf  865.6.3.5.6865.5
	defb 0e3h,033h,031h,0e9h,038h,0e4h,036h,035h,033h,0e6h,035h,0e4h,036h,035h,036h,038h	; 6dbf  .31.8.653.5.6568
	defb 036h,038h,03ah,0edh,035h,0e3h,036h,038h,0edh,035h,0e3h,036h,033h,0edh,035h,0e5h	; 6dcf  68:.5.68.5.63.5.
	defb 036h,0e4h,038h,036h,035h,036h,035h,031h,0edh,038h,0e0h,01eh,036h,0edh,038h,0e5h	; 6ddf  6.865651.8..6.8.
	defb 03ah,0e4h,03bh,03ah,038h,03ah,038h,03ah,0e7h,038h,036h,03ah,033h,0edh,035h,0e5h	; 6def  :.;:8:8:.86:3.5.
	defb 036h,0e4h,038h,036h,035h,036h,035h,031h,0edh,038h,0e0h,01eh,036h,0edh,038h,0e5h	; 6dff  6.865651.8..6.8.
	defb 03ah,0e4h,03bh,03ah,038h,03ah,038h,03ah,0e7h,03fh,041h,03eh,080h,07fh,06dh,029h	; 6e0f  :.;:8:8:.?A>..m)
	defb 0e3h,02ah,02ch,029h,02ah,02ch,029h,02ah,02ch,029h,02ah,02ch,029h,02ah,02ch,029h	; 6e1f  .*,)*,)*,)*,)*,)
	defb 02ah,02ch,02eh,02ah,02ch,02eh,02ah,02ch,02eh,02ah,02ch,02eh,02ah,02ch,02eh,02ah	; 6e2f  *,.*,.*,.*,.*,.*
	defb 033h,0e9h,032h,033h,035h,02ah,0e9h,02eh,02ch,0e7h,02ah,02ch,029h,027h,0e9h,02ah	; 6e3f  3.235*..,.*,)'.*
	defb 029h,0e7h,02ah,02ch,029h,02ah,0e9h,02eh,02ch,0e7h,02ah,02ch,029h,027h,0e9h,02ah	; 6e4f  ).*,)*..,.*,)'.*
	defb 029h,0e7h,02ah,02ch,02eh,000h,023h,0e3h,023h,027h,023h,020h,0e6h,022h,023h,022h	; 6e5f  ).*,..#.#'# ."#"
	defb 0e9h,022h,0e3h,020h,022h,023h,025h,025h,027h,029h,000h,0e7h,023h,0e3h,023h,027h	; 6e6f  .". "#%%')..#.#'
	defb 023h,020h,0e6h,022h,023h,022h,0e9h,022h,0e3h,020h,022h,023h,029h,026h,027h,029h	; 6e7f  # ."#".". "#)&')
	defb 000h,0e7h,023h,0e3h,023h,027h,023h,020h,0e6h,022h,023h,022h,0e9h,022h,0e3h,020h	; 6e8f  ..#.#'# ."#".". 
	defb 022h,023h,025h,025h,027h,029h,000h,0e7h,023h,0e3h,023h,027h,023h,020h,0e6h,022h	; 6e9f  "#%%')..#.#'# ."
	defb 023h,026h,0e9h,026h,0e3h,022h,026h,029h,029h,026h,029h,02eh,080h,044h,06eh,016h	; 6eaf  #&.&."&))&)..Dn.
	defb 0e7h,01dh,019h,016h,017h,01eh,01bh,017h,016h,01bh,01dh,01ah,022h,0e6h,01dh,01ah	; 6ebf  ............"...
	defb 01dh,01ah,016h,08dh,010h,007h,01bh,0e5h,01bh,022h,01bh,01bh,022h,01bh,01bh,09ch	; 6ecf  .........".."...
	defb 007h,00bh,06fh,081h,010h,0d5h,06eh,016h,016h,01dh,016h,016h,01bh,01dh,01ah,014h	; 6edf  ..o...n.........
	defb 0e7h,000h,0e5h,014h,01bh,0e7h,000h,08dh,010h,007h,09ch,007h,012h,06fh,016h,000h	; 6eef  .............o..
	defb 0e5h,016h,01dh,0e7h,000h,081h,010h,0f9h,06eh,080h,0d2h,06eh,0feh,0feh,0ffh,005h	; 6eff  ........n..n....
	defb 0feh,0feh,004h,000h,001h,0ffh,0feh,002h,001h,0ffh	; 6f0f  ..........

; ----------------------------------------------------------------------
; DATOS son_0A: Musica 0x0A: los pueblos
;   0x6f19..0x73c4  (1195 bytes)
DATA_son_0A:
	defb 089h,088h,06fh,000h,001h,00bh,000h,000h,00ch,05dh,000h,0a9h,06fh,002h,000h,001h	; 6f19  ..o......]..o...
	defb 001h,00dh,000h,000h,000h,05dh,005h,0a9h,06fh,003h,000h,002h,001h,00dh,000h,000h	; 6f29  .....]..o.......
	defb 000h,05dh,001h,0e9h,070h,00ch,000h,003h,001h,007h,000h,001h,000h,05dh,006h,0e7h	; 6f39  .]..p........]..
	defb 070h,003h,000h,004h,001h,009h,000h,001h,000h,05dh,003h,0a7h,06fh,003h,000h,005h	; 6f49  p........]..o...
	defb 001h,00bh,000h,003h,000h,05dh,007h,0bdh,071h,004h,000h,006h,001h,00dh,000h,000h	; 6f59  .....]..q.......
	defb 000h,05dh,004h,013h,072h,00eh,000h,007h,001h,00ch,002h,000h,00ch,05dh,008h,013h	; 6f69  .]..r........]..
	defb 072h,00bh,000h,008h,001h,00dh,000h,000h,000h,05dh,002h,012h,073h,001h,001h,003h	; 6f79  r........]..s...
	defb 000h,001h,00dh,009h,001h,000h,05dh,000h,0a9h,06fh,001h,001h,00eh,002h,003h,000h	; 6f89  ......]..o......
	defb 05dh,001h,013h,072h,002h,002h,00fh,004h,000h,000h,05dh,002h,012h,073h,000h,0ech	; 6f99  ]..r......]..s..
	defb 000h,0e2h,025h,0e1h,000h,0e2h,025h,000h,0e4h,02ah,0e2h,000h,0e4h,025h,0e2h,000h	; 6fa9  ..%...%..*...%..
	defb 0e4h,02ah,0e2h,000h,0e4h,025h,0e2h,000h,0e4h,02ah,0e3h,031h,0e2h,000h,0e4h,02fh	; 6fb9  .*...%...*.1.../
	defb 0e2h,000h,0e4h,02fh,0e3h,02eh,0e2h,000h,0e4h,02fh,0e2h,000h,0e4h,02eh,0e3h,02ch	; 6fc9  .../...../.....,
	defb 0e2h,000h,0e0h,01ch,025h,0e1h,000h,0e2h,025h,0e3h,000h,029h,000h,025h,0e2h,000h	; 6fd9  ....%...%..).%..
	defb 0e4h,029h,0e2h,000h,0e4h,025h,0e2h,000h,0e4h,029h,0e3h,02fh,0e2h,000h,0e4h,02eh	; 6fe9  .)...%...)./....
	defb 0e2h,000h,0e4h,02eh,0e3h,02ch,0e2h,000h,0e4h,02eh,0e2h,000h,0e4h,02ch,0e3h,02ah	; 6ff9  .....,.......,.*
	defb 000h,0e0h,01bh,025h,0e3h,025h,000h,02ah,0e2h,000h,0e4h,025h,0e2h,000h,0e4h,02ah	; 7009  ...%.%.*...%...*
	defb 0e2h,000h,0e4h,025h,0e2h,000h,0e4h,02ah,0e3h,031h,0e2h,000h,0e4h,02fh,0e2h,000h	; 7019  ...%...*.1.../..
	defb 0e4h,02fh,0e3h,02eh,0e2h,000h,0e4h,02fh,0e2h,000h,0e4h,02eh,0e3h,02ch,0e2h,000h	; 7029  ./...../.....,..
	defb 0e0h,01ch,025h,0e3h,025h,0e2h,000h,0e4h,029h,0e2h,000h,0e4h,025h,0e2h,000h,0e4h	; 7039  ..%.%...)...%...
	defb 029h,0e2h,000h,0e4h,025h,0e2h,000h,0e4h,029h,0e3h,02fh,0e2h,000h,0e4h,02eh,0e3h	; 7049  )...%...)./.....
	defb 000h,02eh,02ch,0e2h,000h,0e4h,02eh,0e2h,000h,0e4h,02ch,0e3h,02ah,000h,0e9h,033h	; 7059  ..,.......,.*..3
	defb 0e0h,00ch,02fh,02ah,033h,0ech,031h,0e0h,006h,031h,0e3h,02fh,000h,02eh,02fh,0e2h	; 7069  ../*3.1..1./../.
	defb 000h,0e4h,031h,0e0h,021h,027h,0e3h,000h,029h,000h,02ah,000h,029h,000h,0ech,02ah	; 7079  ..1.!'..).*.)..*
	defb 0e2h,000h,0e0h,007h,02ch,0e2h,000h,0e0h,034h,02eh,0e1h,000h,0e2h,02eh,000h,0e4h	; 7089  ....,...4.......
	defb 031h,0e2h,000h,0e4h,02eh,0e1h,000h,0e0h,005h,031h,0e2h,000h,0e4h,02eh,0e2h,000h	; 7099  1........1......
	defb 0e4h,031h,0e3h,036h,0e2h,000h,0e4h,03bh,0e2h,000h,0e4h,03bh,0e3h,03ah,0e2h,000h	; 70a9  .1.6...;...;.:..
	defb 0e4h,038h,0e3h,036h,0e2h,000h,0e4h,035h,0e2h,000h,0e0h,01fh,031h,0e2h,000h,0e4h	; 70b9  .8.6...5....1...
	defb 033h,0e2h,000h,0e4h,035h,0e2h,000h,0e4h,033h,0e2h,000h,0e4h,031h,0e2h,000h,0e4h	; 70c9  3...5...3...1...
	defb 02fh,0e3h,031h,0e2h,000h,0e4h,02eh,0e2h,000h,0e0h,031h,080h,0a9h,06fh,000h,0e4h	; 70d9  /.1.......1..o..
	defb 000h,0e2h,031h,0e3h,036h,038h,03ah,038h,036h,031h,000h,031h,036h,038h,03ah,038h	; 70e9  ..1.68:861.168:8
	defb 036h,031h,000h,033h,038h,03ah,03bh,03ah,038h,033h,000h,033h,038h,03ah,03bh,03ah	; 70f9  61.38:;:83.38:;:
	defb 038h,033h,000h,033h,038h,03ah,03bh,03ah,038h,033h,0e2h,000h,0e4h,033h,0e3h,038h	; 7109  83.38:;:83...3.8
	defb 03ah,03bh,03ah,038h,033h,000h,031h,036h,038h,03ah,038h,036h,031h,000h,031h,036h	; 7119  :;:83.168:861.16
	defb 038h,03ah,038h,036h,031h,000h,031h,036h,038h,03ah,038h,036h,031h,000h,031h,036h	; 7129  8:861.168:861.16
	defb 038h,03ah,038h,036h,031h,000h,033h,038h,03ah,03bh,03ah,038h,033h,000h,033h,038h	; 7139  8:861.38:;:83.38
	defb 03ah,03bh,03ah,038h,033h,000h,033h,038h,03ah,03bh,03ah,038h,033h,0e2h,000h,0e4h	; 7149  :;:83.38:;:83...
	defb 033h,0e3h,038h,03ah,03bh,03ah,038h,033h,000h,031h,036h,038h,03ah,038h,036h,031h	; 7159  3.8:;:83.168:861
	defb 000h,031h,036h,038h,03ah,038h,036h,031h,000h,0e0h,060h,000h,0e0h,063h,031h,0e3h	; 7169  .168:861..`..c1.
	defb 036h,038h,03ah,038h,036h,031h,000h,031h,036h,038h,03ah,038h,036h,031h,000h,033h	; 7179  68:861.168:861.3
	defb 038h,03ah,03bh,03ah,038h,033h,000h,033h,038h,03ah,03bh,03ah,038h,033h,000h,033h	; 7189  8:;:83.38:;:83.3
	defb 038h,03ah,03bh,03ah,038h,033h,0e2h,000h,0e4h,033h,0e3h,038h,03ah,03bh,03ah,038h	; 7199  8:;:83...3.8:;:8
	defb 033h,000h,031h,036h,038h,03ah,038h,036h,031h,000h,031h,036h,038h,03ah,038h,036h	; 71a9  3.168:861.168:86
	defb 031h,080h,0e9h,070h,000h,0e0h,060h,000h,000h,000h,000h,000h,0e0h,062h,025h,0e3h	; 71b9  1..p..`......b%.
	defb 025h,000h,02ah,0e2h,000h,0e4h,025h,0e2h,000h,0e4h,02ah,0e2h,000h,0e4h,025h,0e2h	; 71c9  %.*...%...*...%.
	defb 000h,0e4h,02ah,0e3h,031h,0e2h,000h,0e4h,033h,0e2h,000h,0e4h,033h,0e3h,031h,000h	; 71d9  ..*.1...3...3.1.
	defb 02fh,02eh,0e2h,000h,0e4h,02ch,0e2h,000h,0e0h,01fh,029h,0e3h,000h,02ah,0e2h,000h	; 71e9  /....,....)..*..
	defb 0e4h,02ch,0e2h,000h,0e4h,02ah,0e3h,000h,029h,0e2h,000h,0e4h,027h,0e3h,029h,0e2h	; 71f9  .,...*..)...'.).
	defb 000h,0e4h,02ah,0e2h,000h,0e0h,031h,080h,0bdh,071h,0a5h,088h,004h,000h,0e2h,012h	; 7209  ..*...1..q......
	defb 0e3h,011h,0e5h,012h,0e3h,000h,011h,0e2h,000h,0e4h,012h,0e2h,000h,0e0h,019h,014h	; 7219  ................
	defb 0e3h,012h,000h,014h,0e2h,000h,0e4h,012h,0e2h,000h,0e4h,014h,0e3h,000h,0edh,019h	; 7229  ................
	defb 0e2h,000h,0e4h,019h,0e3h,018h,0e2h,000h,0e4h,019h,0e2h,000h,0e4h,018h,0e2h,000h	; 7239  ................
	defb 0e4h,019h,0e3h,000h,0e9h,012h,0e3h,011h,0e2h,000h,0e4h,012h,0e3h,000h,011h,000h	; 7249  ................
	defb 012h,000h,0e9h,012h,0e3h,011h,0e5h,012h,0e3h,000h,011h,0e2h,000h,0e4h,012h,0e2h	; 7259  ................
	defb 000h,0e0h,019h,014h,0e3h,012h,000h,014h,0e2h,000h,0e4h,012h,0e2h,000h,0e4h,014h	; 7269  ................
	defb 0e3h,000h,0edh,019h,0e2h,000h,0e4h,019h,0e3h,018h,0e2h,000h,0e4h,019h,0e2h,000h	; 7279  ................
	defb 0e4h,018h,0e2h,000h,0e4h,019h,0e3h,000h,0e9h,012h,0e3h,011h,0e2h,000h,0e4h,012h	; 7289  ................
	defb 0e3h,000h,011h,000h,012h,000h,0e0h,015h,017h,0e0h,006h,023h,017h,023h,017h,023h	; 7299  ...........#.#.#
	defb 017h,023h,016h,022h,016h,022h,016h,022h,016h,022h,014h,0e1h,000h,0e0h,032h,019h	; 72a9  .#."."."."....2.
	defb 0ech,019h,0e2h,000h,0e4h,019h,0e2h,000h,0e4h,019h,0e2h,000h,0e0h,00ah,019h,0e0h	; 72b9  ................
	defb 00fh,012h,0e3h,011h,0e5h,012h,0e3h,000h,011h,0e2h,000h,0e4h,012h,0e2h,000h,0e0h	; 72c9  ................
	defb 019h,014h,0e3h,012h,000h,014h,0e2h,000h,0e4h,012h,0e2h,000h,0e4h,014h,0e3h,000h	; 72d9  ................
	defb 0edh,019h,0e2h,000h,0e4h,019h,0e3h,018h,0e2h,000h,0e4h,019h,0e2h,000h,0e4h,018h	; 72e9  ................
	defb 0e2h,000h,0e4h,019h,0e3h,000h,0e9h,012h,0e3h,011h,0e2h,000h,0e4h,012h,0e3h,000h	; 72f9  ................
	defb 011h,000h,012h,000h,0e0h,015h,080h,013h,072h,0c8h,0e2h,0c8h,0e3h,0c8h,0c8h,0c6h	; 7309  ........r.......
	defb 0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,08dh,010h,006h,0c8h	; 7319  ................
	defb 0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,081h	; 7329  ................
	defb 010h,028h,073h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c6h,0c8h	; 7339  .(s.............
	defb 0c8h,0c8h,0c7h,0e2h,08dh,010h,002h,000h,0e4h,0c6h,0e2h,000h,0e4h,0c7h,0e2h,000h	; 7349  ................
	defb 0e4h,0c6h,0e2h,000h,0e4h,0c7h,0e2h,000h,0e4h,0c6h,0e2h,000h,0e4h,0c7h,0e2h,000h	; 7359  ................
	defb 0e4h,0c6h,0e2h,000h,0e4h,0c7h,0e2h,081h,010h,050h,073h,000h,0e0h,00ah,0c8h,0e2h	; 7369  .........Ps.....
	defb 000h,0e0h,00ah,0c8h,0e2h,000h,0e0h,00ah,0c8h,0e2h,000h,0e0h,00dh,0c6h,0e2h,000h	; 7379  ................
	defb 0e0h,007h,0c6h,0e2h,000h,0e4h,0c6h,0e2h,000h,0e4h,0c6h,0e2h,000h,0e0h,016h,0c8h	; 7389  ................
	defb 0e0h,003h,08dh,010h,003h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h	; 7399  ................
	defb 0c6h,0c8h,0c8h,0c8h,0c8h,081h,010h,09eh,073h,0c8h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h	; 73a9  ........s.......
	defb 0c8h,0c6h,0c8h,0c8h,0c6h,0c8h,0c8h,0c8h,080h,012h,073h	; 73b9  ..........s

; ----------------------------------------------------------------------
; DATOS son_0B: Musica 0x0B: las cuevas
;   0x73c4..0x752e  (362 bytes)
DATA_son_0B:
	defb 089h,033h,074h,000h,001h,00dh,000h,003h,0f4h,055h,000h,056h,074h,00ah,000h,001h	; 73c4  .3t......U.Vt...
	defb 001h,00dh,000h,000h,000h,055h,005h,056h,074h,00ah,000h,002h,001h,00bh,000h,000h	; 73d4  .....U.Vt.......
	defb 000h,055h,001h,084h,074h,00ch,000h,003h,001h,00dh,000h,000h,000h,055h,006h,054h	; 73e4  .U..t........U.T
	defb 074h,007h,000h,004h,001h,00dh,000h,003h,000h,055h,003h,0c4h,074h,00eh,000h,005h	; 73f4  t........U..t...
	defb 001h,00bh,000h,000h,000h,055h,007h,0c2h,074h,00dh,000h,006h,001h,00bh,007h,003h	; 7404  .....U..t.......
	defb 00ch,055h,004h,0c0h,074h,00dh,000h,007h,001h,00ch,000h,000h,000h,055h,002h,000h	; 7414  .U..t........U..
	defb 075h,00bh,000h,008h,001h,009h,000h,003h,000h,055h,008h,052h,074h,00ah,000h,003h	; 7424  u........U.Rt...
	defb 000h,001h,00eh,009h,003h,000h,055h,000h,056h,074h,001h,001h,00ch,002h,001h,000h	; 7434  ......U.Vt......
	defb 055h,001h,084h,074h,002h,001h,00fh,004h,000h,000h,055h,002h,0c4h,074h,000h,0ech	; 7444  U..t......U..t..
	defb 097h,0fch,028h,0e0h,02fh,027h,0ebh,026h,020h,028h,027h,026h,020h,0a5h,088h,004h	; 7454  ..(./'.& ('& ...
	defb 02eh,0e0h,003h,0a5h,088h,009h,02dh,02ch,02bh,0e5h,026h,0e0h,021h,0a5h,088h,004h	; 7464  ......-,+.&.!...
	defb 02eh,0e0h,003h,0a5h,088h,009h,02dh,02ch,02bh,0e5h,026h,0e0h,021h,080h,056h,074h	; 7474  ......-,+.&.!.Vt
	defb 03bh,0e2h,03ah,0e3h,039h,038h,037h,038h,039h,03ah,03bh,03ah,039h,038h,037h,038h	; 7484  ;.:.98789:;:9878
	defb 039h,03ah,03bh,08dh,010h,008h,03ah,039h,038h,037h,038h,039h,03ah,03bh,03ah,039h	; 7494  9:;...:98789:;:9
	defb 038h,037h,038h,039h,03ah,03bh,081h,010h,09ah,074h,03ah,039h,038h,037h,038h,039h	; 74a4  8789:;...t:98789
	defb 03ah,03bh,03ah,039h,038h,037h,038h,039h,03ah,080h,084h,074h,000h,0e5h,097h,0fch	; 74b4  :;:98789:..t....
	defb 01bh,0e2h,01ch,0e3h,01bh,01ah,01bh,01ch,01bh,01ah,01bh,01ch,01bh,01ah,01bh,01ch	; 74c4  ................
	defb 01bh,01ah,01bh,08dh,010h,008h,01ch,01bh,01ah,01bh,01ch,01bh,01ah,01bh,01ch,01bh	; 74d4  ................
	defb 01ah,01bh,01ch,01bh,01ah,01bh,081h,010h,0dah,074h,01ch,01bh,01ah,01bh,01ch,01bh	; 74e4  .........t......
	defb 01ah,01bh,01ch,01bh,01ah,01bh,01ch,01bh,01ah,080h,0c4h,074h,000h,0e0h,0bfh,02dh	; 74f4  ...........t...-
	defb 0e1h,000h,0e0h,02fh,02ch,0e1h,000h,0e0h,02fh,02bh,0e1h,000h,0e0h,02fh,026h,0e1h	; 7504  .../,.../+.../&.
	defb 000h,0e0h,02fh,034h,0e0h,003h,033h,032h,031h,0e5h,02ch,0e0h,021h,034h,0e0h,003h	; 7514  ../4..321.,.!4..
	defb 033h,032h,031h,0e5h,02ch,0e0h,021h,080h,000h,075h	; 7524  321.,.!..u

; ----------------------------------------------------------------------
; DATOS son_0C: Musica 0x0C: la sintonia del colgante: al acabar vuelve la
;   musica que hubiera
;   0x752e..0x75e3  (181 bytes)
DATA_son_0C:
	defb 000h,0cdh,09fh,058h,089h,0a1h,075h,000h,021h,00eh,009h,000h,00ch,055h,000h,0c2h	; 752e  ...X..u.!....U..
	defb 075h,007h,000h,001h,001h,00eh,009h,000h,00ch,055h,001h,0d5h,075h,007h,000h,002h	; 753e  u........U..u...
	defb 001h,00eh,009h,000h,00ch,055h,002h,0ddh,075h,007h,000h,003h,001h,00ch,009h,001h	; 754e  .....U..u.......
	defb 00ch,055h,003h,0c0h,075h,007h,000h,004h,001h,00ch,009h,001h,00ch,055h,004h,0d3h	; 755e  .U..u........U..
	defb 075h,007h,000h,005h,001h,00ch,009h,001h,00ch,055h,005h,0dbh,075h,007h,000h,006h	; 756e  u........U..u...
	defb 001h,00ch,009h,001h,000h,055h,006h,0c2h,075h,007h,000h,007h,001h,00ch,009h,001h	; 757e  .....U..u.......
	defb 000h,055h,007h,0d5h,075h,007h,000h,008h,001h,00ch,009h,001h,000h,055h,008h,0ddh	; 758e  .U..u........U..
	defb 075h,007h,000h,003h,003h,001h,00eh,009h,000h,000h,055h,000h,0c2h,075h,004h,001h	; 759e  u.........U..u..
	defb 00eh,009h,000h,000h,055h,001h,0d5h,075h,005h,001h,00eh,009h,000h,000h,055h,002h	; 75ae  ....U..u......U.
	defb 0ddh,075h,000h,0e4h,029h,0e4h,02ch,031h,096h,04ch,02bh,02eh,033h,096h,044h,02dh	; 75be  .u..).,1.L+.3.D-
	defb 030h,035h,0e0h,010h,082h,000h,0e4h,020h,0e7h,022h,024h,0e9h,082h,000h,0e4h,019h	; 75ce  05..... ."$.....
	defb 0e7h,01bh,01dh,0e9h,0aah	; 75de

; ----------------------------------------------------------------------
; DATOS son_0E: Musica 0x0E: los momentos tristes
;   0x75e3..0x78a4  (705 bytes)
DATA_son_0E:
	defb 089h,052h,076h,000h,001h,00eh,000h,001h,000h,066h,000h,073h,076h,00ch,000h,002h	; 75e3  .Rv......f.sv...
	defb 001h,00dh,000h,001h,000h,066h,004h,071h,076h,00ch,000h,003h,001h,00eh,000h,000h	; 75f3  .....f.qv.......
	defb 000h,066h,001h,0fah,076h,004h,000h,004h,001h,00ch,000h,000h,000h,066h,006h,0f8h	; 7603  .f..v........f..
	defb 076h,004h,000h,005h,001h,00bh,000h,000h,000h,066h,008h,0f6h,076h,004h,000h,006h	; 7613  v........f..v...
	defb 001h,00fh,007h,000h,000h,066h,002h,013h,078h,00eh,000h,006h,001h,00fh,007h,000h	; 7623  .....f..x.......
	defb 000h,066h,007h,011h,078h,00eh,000h,007h,001h,00ch,002h,000h,000h,066h,005h,013h	; 7633  .f..x........f..
	defb 078h,00bh,000h,008h,001h,00dh,009h,000h,000h,066h,003h,076h,078h,00bh,000h,003h	; 7643  x........f.vx...
	defb 000h,001h,00dh,006h,002h,000h,066h,000h,073h,076h,001h,001h,00dh,009h,000h,000h	; 7653  ......f.sv......
	defb 066h,001h,0fah,076h,002h,001h,00bh,004h,002h,000h,066h,002h,076h,078h,000h,0e4h	; 7663  f..v......f.vx..
	defb 0a5h,08ah,0ffh,03ah,0e0h,060h,03ah,0e0h,041h,038h,0e0h,03ch,035h,0e0h,03fh,035h	; 7673  ...:.`:.A8.<5.?5
	defb 0e0h,034h,0a5h,088h,009h,033h,0e0h,030h,0a5h,08ah,001h,033h,0e0h,048h,033h,0e6h	; 7683  .4...3.0...3.H3.
	defb 033h,033h,033h,0e9h,035h,036h,0ebh,000h,0e0h,02ah,035h,0e2h,036h,038h,03ah,0e6h	; 7693  333.56...*5.68:.
	defb 03dh,03bh,03ah,038h,03ah,03ah,0e0h,060h,033h,0e0h,048h,033h,0e6h,033h,033h,035h	; 76a3  =;:8::.`3.H3.335
	defb 0e9h,033h,02fh,0e0h,05ah,027h,0e2h,02ah,02eh,033h,036h,03ah,0e0h,014h,035h,0e7h	; 76b3  .3/.Z'.*.36:..5.
	defb 036h,033h,0e0h,060h,03bh,0e5h,038h,035h,032h,038h,035h,032h,02fh,035h,032h,02fh	; 76c3  63.`;.852852/52/
	defb 02ch,032h,02fh,02ch,029h,02ah,0e9h,02ch,02eh,0ebh,000h,0e7h,038h,0e6h,038h,038h	; 76d3  ,2/,)*.,....8.88
	defb 038h,038h,0e4h,038h,038h,0e0h,02ah,000h,0e0h,00eh,033h,0e0h,054h,000h,0e0h,060h	; 76e3  88.88.*...3.T..`
	defb 080h,08bh,076h,000h,0e2h,000h,0e4h,01bh,0e5h,022h,027h,029h,0e7h,027h,0e5h,022h	; 76f3  ..v......"').'."
	defb 02ah,0e0h,00ch,027h,0e5h,022h,029h,0e7h,027h,0e5h,022h,0e7h,017h,0e5h,023h,027h	; 7703  *..'.").'."...#'
	defb 029h,0e7h,027h,0e5h,023h,02ah,0e0h,00ch,027h,0e5h,023h,029h,0e7h,027h,0e5h,023h	; 7713  ).'.#*..'.#).'.#
	defb 0e7h,016h,0e5h,022h,027h,029h,0e7h,027h,0e5h,022h,0e7h,016h,0e5h,022h,026h,029h	; 7723  ..."').'."..."&)
	defb 0e7h,026h,0e5h,022h,0e7h,01bh,0e5h,022h,027h,029h,0e7h,027h,0e5h,022h,0e7h,022h	; 7733  .&."..."').'."."
	defb 0e3h,027h,02ah,08ah,0ffh,022h,027h,02ah,08ah,0ffh,022h,027h,02ah,08ah,0ffh,022h	; 7743  .'*.."'*.."'*.."
	defb 027h,02ah,08ah,0ffh,022h,027h,02ah,022h,08ah,004h,0a5h,088h,009h,08dh,010h,002h	; 7753  '*.."'*"........
	defb 01bh,0e5h,022h,027h,029h,0e7h,027h,0e5h,022h,02ah,0e0h,00ch,027h,0e5h,022h,029h	; 7763  .."').'."*..'.")
	defb 0e7h,027h,0e5h,022h,0e7h,017h,0e5h,023h,027h,029h,0e7h,027h,0e5h,023h,02ah,0e0h	; 7773  .'."...#').'.#*.
	defb 00ch,027h,0e5h,023h,029h,0e7h,027h,0e5h,023h,0e7h,016h,0e5h,022h,027h,029h,0e7h	; 7783  .'.#).'.#..."').
	defb 027h,0e5h,022h,0e7h,016h,0e5h,022h,026h,029h,0e7h,026h,0e5h,022h,0e7h,01bh,0e5h	; 7793  '."..."&).&."...
	defb 022h,027h,029h,0e7h,027h,0e5h,022h,0e7h,022h,0e3h,027h,02ah,0e0h,02ah,081h,010h	; 77a3  "').'.".".'*.*..
	defb 063h,077h,020h,0e5h,023h,027h,02eh,0e7h,02ch,0e5h,027h,0e7h,01dh,0e5h,022h,026h	; 77b3  cw .#'..,.'..."&
	defb 029h,0e7h,026h,0e5h,022h,0e7h,01bh,0e5h,022h,027h,02ah,019h,020h,025h,029h,017h	; 77c3  ).&."..."'*. %).
	defb 01eh,023h,027h,0e0h,01eh,016h,0e5h,01dh,022h,026h,0e7h,022h,0e5h,01dh,022h,0e3h	; 77d3  .#'....."&."..".
	defb 026h,029h,0e5h,029h,08ah,0ffh,029h,029h,08ah,0ffh,029h,029h,08ah,0ffh,029h,08ah	; 77e3  &).)..))..))..).
	defb 0ffh,029h,08ah,004h,01bh,022h,027h,029h,0e7h,027h,0e5h,022h,0e7h,029h,0ebh,01bh	; 77f3  .)..."').'.".)..
	defb 0e5h,022h,027h,029h,0e7h,027h,0e5h,022h,0e7h,029h,0ebh,080h,05dh,077h,097h,004h	; 7803  ."').'.".)..]w..
	defb 01bh,0e0h,048h,000h,0e5h,01eh,0e7h,01dh,0e5h,017h,0e0h,048h,000h,0e5h,01eh,0e7h	; 7813  ..H........H....
	defb 01dh,0e5h,016h,0ebh,01dh,0e0h,02ah,01ah,0e5h,01bh,0e0h,060h,01bh,0e0h,048h,01bh	; 7823  ......*....`..H.
	defb 0e6h,01dh,01eh,017h,0e0h,060h,016h,0e0h,05ah,016h,0e5h,01bh,0e0h,060h,01bh,0e0h	; 7833  .....`..Z....`..
	defb 048h,01bh,0e6h,01dh,01eh,017h,0e0h,060h,016h,0e0h,05ah,016h,0e5h,01bh,0e9h,01dh	; 7843  H......`..Z.....
	defb 01eh,022h,020h,0e0h,02ah,01eh,0e5h,01dh,0e9h,01dh,0e6h,01dh,01dh,01eh,0e0h,02ah	; 7853  ." .*..........*
	defb 01dh,0e5h,01bh,0ebh,01dh,01dh,01bh,0e0h,05ah,01bh,0e5h,01bh,0e0h,054h,01bh,0e7h	; 7863  ........Z....T..
	defb 080h,02fh,078h,08dh,010h,003h,038h,0e5h,03ah,036h,03ah,035h,03ah,033h,03ah,032h	; 7873  ./x...8.:6:5:3:2
	defb 03ah,033h,03ah,035h,03ah,036h,03ah,081h,010h,079h,078h,038h,03ah,036h,03ah,035h	; 7883  :3:5:6:..yx8:6:5
	defb 03ah,033h,03ah,03ah,0ebh,000h,0e5h,0a5h,08ah,001h,0a5h,088h,007h,0a2h,05dh,077h	; 7893  :3::..........]w
	defb 082h	; 78a3

; ----------------------------------------------------------------------
; DATOS son_20: Ruido 0x20: saltar en el espacio
;   0x78a4..0x78db  (55 bytes)
DATA_son_20:
	defb 081h,0b3h,078h,009h,001h,00fh,000h,000h,000h,000h,008h,0beh,078h,002h,000h,001h	; 78a4  ..x.........x...
	defb 003h,001h,00dh,000h,000h,000h,000h,001h,0beh,078h,055h,0e1h,049h,03dh,031h,025h	; 78b4  .........xU.I=1%
	defb 019h,00dh,08dh,010h,004h,031h,033h,081h,010h,0c9h,078h,093h,084h,014h,089h,001h	; 78c4  .....13...x.....
	defb 031h,038h,03dh,095h,0d2h,078h,082h	; 78d4

; ----------------------------------------------------------------------
; DATOS son_21: Ruido 0x21: la senial rara
;   0x78db..0x7928  (77 bytes)
DATA_son_21:
	defb 001h,009h,063h,00ch,000h,000h,000h,084h,001h,0e6h,078h,049h,0ebh,08dh,010h,002h	; 78db  ..c.......xI....
	defb 05eh,0e1h,027h,019h,04eh,018h,01dh,03ah,020h,060h,025h,042h,00dh,035h,04bh,02eh	; 78eb  ^.'.N..: `%B.5K.
	defb 01bh,049h,060h,01bh,05ah,03ch,052h,055h,044h,035h,04bh,060h,03ah,01bh,049h,060h	; 78fb  .I`.Z<RUD5K`:.I`
	defb 05eh,04bh,05eh,061h,05eh,019h,00ah,02ah,044h,024h,057h,046h,049h,019h,020h,05eh	; 790b  ^K^a^..*D$WFI. ^
	defb 04dh,033h,02ah,024h,052h,033h,020h,049h,081h,010h,0ebh,078h,082h	; 791b  M3*$R3 I...x.

; ----------------------------------------------------------------------
; DATOS son_22: Ruido 0x22: un cofre
;   0x7928..0x793e  (22 bytes)
DATA_son_22:
	defb 001h,009h,001h,00dh,000h,000h,000h,000h,001h,033h,079h,093h,08ah,030h,094h,0c6h	; 7928  .........3y..0..
	defb 044h,0e5h,095h,038h,079h,082h	; 7938

; ----------------------------------------------------------------------
; DATOS son_23: Ruido 0x23: el disparo
;   0x793e..0x7973  (53 bytes)
DATA_son_23:
	defb 081h,04dh,079h,009h,001h,00eh,000h,000h,000h,000h,008h,058h,079h,002h,000h,001h	; 793e  .My........Xy...
	defb 003h,001h,00dh,000h,000h,000h,000h,001h,058h,079h,055h,0e1h,049h,03dh,031h,025h	; 794e  ........XyU.I=1%
	defb 08dh,010h,00ah,049h,0e1h,04ah,04bh,081h,010h,061h,079h,093h,084h,030h,049h,04ah	; 795e  ...I.JK..ay..0IJ
	defb 04bh,095h,06ch,079h,082h	; 796e

; ----------------------------------------------------------------------
; DATOS son_24: Ruido 0x24: el rayo del enemigo
;   0x7973..0x79a8  (53 bytes)
DATA_son_24:
	defb 081h,082h,079h,009h,001h,00eh,000h,000h,000h,000h,008h,08dh,079h,002h,000h,001h	; 7973  ..y.........y...
	defb 003h,001h,00dh,000h,000h,000h,000h,001h,08dh,079h,055h,0e1h,049h,03dh,031h,025h	; 7983  .........yU.I=1%
	defb 08dh,010h,00ah,044h,0e1h,045h,044h,081h,010h,096h,079h,093h,084h,030h,044h,045h	; 7993  ...D.ED...y..0DE
	defb 044h,095h,0a1h,079h,082h	; 79a3

; ----------------------------------------------------------------------
; DATOS son_25: Ruido 0x25: la espada del enemigo
;   0x79a8..0x79d9  (49 bytes)
DATA_son_25:
	defb 081h,0b7h,079h,009h,003h,00eh,000h,000h,000h,000h,001h,0c2h,079h,000h,000h,001h	; 79a8  ..y.........y...
	defb 003h,003h,00eh,000h,000h,000h,000h,001h,0c2h,079h,08fh,001h,055h,0e1h,049h,03dh	; 79b8  .........y..U.I=
	defb 019h,00dh,001h,014h,015h,016h,017h,093h,084h,050h,055h,0e1h,061h,095h,0d2h,079h	; 79c8  .........PU.a..y
	defb 082h	; 79d8

; ----------------------------------------------------------------------
; DATOS son_26: Ruido 0x26: la espada del heroe
;   0x79d9..0x7a0a  (49 bytes)
DATA_son_26:
	defb 081h,0e8h,079h,009h,003h,00eh,000h,000h,0fbh,000h,001h,0f3h,079h,000h,000h,001h	; 79d9  ..y.........y...
	defb 003h,003h,00eh,000h,000h,0fbh,000h,001h,0f3h,079h,08fh,005h,055h,0e1h,049h,03dh	; 79e9  .........y..U.I=
	defb 019h,00dh,001h,014h,015h,016h,017h,093h,084h,050h,055h,0e1h,061h,095h,003h,07ah	; 79f9  .........PU.a..z
	defb 082h	; 7a09

; ----------------------------------------------------------------------
; DATOS son_27: Ruido 0x27: el enemigo revienta
;   0x7a0a..0x7a5d  (83 bytes)
DATA_son_27:
	defb 003h,009h,061h,00fh,000h,000h,004h,000h,000h,029h,07ah,00ah,003h,00fh,000h,000h	; 7a0a  ..a......)z.....
	defb 000h,000h,001h,03bh,07ah,00bh,001h,00ah,000h,000h,000h,000h,002h,04ch,07ah,031h	; 7a1a  ...;z........Lz1
	defb 0e1h,02ch,025h,020h,019h,014h,093h,084h,020h,00dh,0e2h,008h,001h,095h,033h,07ah	; 7a2a  .,% .... .....3z
	defb 082h,061h,0e1h,055h,049h,03dh,031h,025h,093h,084h,020h,019h,00dh,001h,095h,045h	; 7a3a  .a.UI=1%.. ....E
	defb 07ah,082h,093h,084h,020h,055h,0e1h,04bh,05eh,052h,050h,055h,04dh,089h,001h,095h	; 7a4a  z... U.K^RPUM...
	defb 04fh,07ah,082h	; 7a5a

; ----------------------------------------------------------------------
; DATOS son_28: Ruido 0x28: el heroe revienta
;   0x7a5d..0x7aad  (80 bytes)
DATA_son_28:
	defb 003h,009h,061h,00fh,000h,000h,004h,000h,000h,07ch,07ah,00ah,003h,00fh,000h,000h	; 7a5d  ..a......|z.....
	defb 000h,000h,001h,089h,07ah,00bh,001h,00ch,000h,000h,000h,000h,002h,09ch,07ah,094h	; 7a6d  ....z.........z.
	defb 083h,093h,084h,00ah,001h,0e7h,089h,001h,095h,081h,07ah,082h,093h,084h,010h,061h	; 7a7d  ..........z....a
	defb 0e1h,055h,049h,03dh,031h,025h,019h,00dh,001h,089h,0ffh,095h,08ch,07ah,082h,093h	; 7a8d  .UI=1%.......z..
	defb 080h,010h,061h,0e1h,04bh,05eh,052h,050h,061h,04dh,089h,001h,095h,09fh,07ah,082h	; 7a9d  ..a.K^RPaM....z.

; ----------------------------------------------------------------------
; DATOS son_29: Ruido 0x29: la nave se va, y la persiana
;   0x7aad..0x7b04  (87 bytes)
DATA_son_29:
	defb 003h,00bh,003h,00fh,000h,000h,000h,000h,000h,0ceh,07ah,00ah,003h,00fh,000h,000h	; 7aad  ..........z.....
	defb 000h,000h,001h,0cch,07ah,009h,061h,008h,000h,000h,000h,0c8h,002h,0eeh,07ah,097h	; 7abd  ....z.a.......z.
	defb 004h,08fh,01fh,055h,0e1h,049h,03dh,031h,025h,019h,00dh,08dh,010h,014h,090h,002h	; 7acd  ...U.I=1%.......
	defb 08fh,0ffh,046h,0e3h,081h,010h,0dbh,07ah,093h,084h,012h,046h,0e5h,095h,0e8h,07ah	; 7add  ..F....z...F...z
	defb 082h,055h,0e1h,049h,03dh,031h,025h,019h,00dh,08dh,010h,009h,03ah,0e5h,081h,010h	; 7aed  .U.I=1%.....:...
	defb 0f9h,07ah,094h,086h,03ah,0efh,082h	; 7afd

; ----------------------------------------------------------------------
; DATOS son_2A: Ruido 0x2A: ningun programa lo pide
;   0x7b04..0x7b5b  (87 bytes)
DATA_son_2A:
	defb 003h,009h,003h,00fh,000h,000h,000h,000h,000h,025h,07bh,00ah,003h,00fh,000h,000h	; 7b04  .........%{.....
	defb 000h,000h,001h,023h,07bh,00bh,001h,00bh,000h,000h,000h,0c8h,002h,045h,07bh,097h	; 7b14  ...#{........E{.
	defb 004h,08fh,01fh,055h,0e1h,049h,03dh,031h,025h,019h,00dh,08dh,010h,014h,090h,002h	; 7b24  ...U.I=1%.......
	defb 08fh,0ffh,046h,0e5h,081h,010h,032h,07bh,093h,084h,045h,046h,0e5h,095h,03fh,07bh	; 7b34  ..F...2{..EF..?{
	defb 082h,055h,0e1h,049h,03dh,031h,025h,019h,00dh,08dh,010h,009h,03ah,0e5h,081h,010h	; 7b44  .U.I=1%.....:...
	defb 0f9h,07ah,094h,086h,03ah,0ebh,082h	; 7b54

; ----------------------------------------------------------------------
; DATOS son_2B: Ruido 0x2B: el Bright Limit
;   0x7b5b..0x7b8f  (52 bytes)
DATA_son_2B:
	defb 003h,009h,003h,007h,000h,000h,000h,05ah,000h,07ch,07bh,00ah,003h,007h,000h,000h	; 7b5b  .......Z.|{.....
	defb 000h,05ah,001h,07ah,07bh,00bh,003h,007h,000h,000h,001h,05ah,002h,07ch,07bh,097h	; 7b6b  .Z.z{......Z.|{.
	defb 004h,093h,00fh,020h,08fh,01fh,025h,0e5h,095h,081h,07bh,093h,084h,050h,025h,0e3h	; 7b7b  ... ..%...{..P%.
	defb 095h,089h,07bh,082h	; 7b8b

; ----------------------------------------------------------------------
; DATOS son_2C: Ruido 0x2C: la gran explosion
;   0x7b8f..0x7cae  (287 bytes)
DATA_son_2C:
	defb 089h,034h,07ch,000h,061h,00fh,000h,000h,000h,032h,000h,000h,07ch,016h,000h,001h	; 7b8f  .4|.a....2..|...
	defb 001h,00fh,000h,000h,001h,032h,001h,000h,07ch,016h,000h,002h,001h,00fh,000h,000h	; 7b9f  .....2..|.......
	defb 002h,032h,002h,000h,07ch,016h,000h,003h,001h,00fh,000h,000h,000h,032h,003h,0feh	; 7baf  .2..|........2..
	defb 07bh,016h,000h,004h,001h,00fh,000h,000h,001h,032h,004h,0feh,07bh,016h,000h,005h	; 7bbf  {........2..{...
	defb 001h,00fh,000h,000h,002h,032h,005h,0feh,07bh,016h,000h,006h,001h,00fh,001h,000h	; 7bcf  .....2..{.......
	defb 000h,0c8h,006h,019h,07ch,007h,000h,007h,001h,00fh,000h,000h,001h,0c8h,007h,019h	; 7bdf  ....|...........
	defb 07ch,007h,000h,008h,001h,00fh,001h,000h,002h,0c8h,008h,019h,07ch,007h,000h,000h	; 7bef  |...........|...
	defb 0e5h,001h,0ebh,0a3h,017h,001h,0e9h,0a3h,01ah,001h,0a3h,01ah,08ah,0ffh,001h,0a3h	; 7bff  ................
	defb 01ah,093h,084h,005h,001h,0ebh,095h,013h,07ch,082h,099h,061h,0e1h,055h,049h,03dh	; 7c0f  ........|..a.UI=
	defb 031h,025h,019h,00dh,001h,096h,032h,00fh,0ebh,00fh,0e9h,093h,084h,005h,00fh,0ebh	; 7c1f  1%....2.........
	defb 095h,02dh,07ch,099h,082h,003h,009h,062h,00fh,000h,000h,000h,000h,000h,098h,07ch	; 7c2f  .-|....b.......|
	defb 00ah,001h,00fh,000h,000h,000h,000h,001h,070h,07ch,00bh,001h,00fh,000h,000h,000h	; 7c3f  ........p|......
	defb 000h,002h,053h,07ch,093h,087h,020h,031h,0e1h,02ch,025h,020h,019h,014h,00dh,008h	; 7c4f  ..S|.. 1.,% ....
	defb 001h,095h,056h,07ch,08ah,008h,093h,081h,004h,094h,085h,001h,0ebh,095h,068h,07ch	; 7c5f  ..V|..........h|
	defb 082h,08dh,010h,005h,061h,0e1h,019h,00dh,061h,001h,019h,001h,089h,0ffh,081h,010h	; 7c6f  ....a...a.......
	defb 073h,07ch,093h,080h,004h,019h,0e1h,014h,00dh,001h,0e1h,020h,00dh,001h,0e1h,008h	; 7c7f  s|......... ....
	defb 00dh,001h,0e1h,020h,001h,095h,084h,07ch,082h,08fh,001h,08dh,010h,01eh,03dh,0e1h	; 7c8f  ... ...|......=.
	defb 081h,010h,09dh,07ch,093h,080h,004h,08fh,0ffh,03dh,0e7h,095h,0a6h,07ch,082h	; 7c9f  ...|.....=...|.

; ----------------------------------------------------------------------
; DATOS son_2D: Ruido 0x2D: el golpe que recibe el heroe
;   0x7cae..0x7cd3  (37 bytes)
DATA_son_2D:
	defb 001h,009h,003h,00fh,000h,000h,004h,000h,001h,0b9h,07ch,08fh,01fh,061h,0e1h,031h	; 7cae  ..........|..a.1
	defb 02ch,025h,020h,019h,014h,093h,087h,070h,08fh,0feh,001h,02ch,00dh,019h,025h,020h	; 7cbe  ,% ....p...,..% 
	defb 014h,095h,0c6h,07ch,082h	; 7cce

; ----------------------------------------------------------------------
; DATOS son_2E: Ruido 0x2E: un estallido
;   0x7cd3..0x7cf8  (37 bytes)
DATA_son_2E:
	defb 001h,009h,003h,00fh,000h,000h,004h,000h,001h,0deh,07ch,08fh,00ch,061h,0e1h,031h	; 7cd3  ..........|..a.1
	defb 02ch,025h,020h,019h,014h,093h,087h,070h,08fh,002h,001h,02ch,00dh,019h,025h,020h	; 7ce3  ,% ....p...,..% 
	defb 014h,095h,0ebh,07ch,082h	; 7cf3
