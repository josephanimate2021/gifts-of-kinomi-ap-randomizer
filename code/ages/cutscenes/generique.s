; ==================================================================================================
; BALLADE: le générique de fin (CUTSCENE_BALLADE_GENERIQUE), qui défile comme celui de Link's
; Awakening (Denis : « le générique, il fallait reprendre celui de Link's Awakening ! pas de barre
; de texte ! »). Lancé par l'épilogue (balladeFin.epilogue), après Marine. Un écran noir ; les
; crédits (story/generique.txt, tools/make_credits.py : la police du jeu, les titres en or) montent
; doucement sur la musique de fin (MUS_BALLADE_GENERIQUE), la dernière ligne s'arrête au milieu ;
; puis, sur la dernière reprise de la Ballade, la dernière image (tools/make_image_fin.py ; Denis :
; « un beau pixel art à la fin », puis « j'aurais bien voulu voir Zelda aussi ») : Zelda, Link et
; Marine, de dos, devant le soleil couchant ; Zelda chante, Marine pose la tête sur l'épaule de
; Link, puis lui fait un bisou ; « FIN » ; elle signe, comme la photo de Peach dans Link's Awakening
; DX. Un bouton (ou la fin de la reprise suivante) : un
; fondu au blanc et une téléportation sur place ramènent Link sur la plage (comme les photos,
; code/ages/cutscenes/photos.s).
; La carte de l'écran (32 x 32 tuiles) tourne : la rangée L des crédits va dans la rangée L & 31 ;
; quand une rangée sort par le haut, la suivante prend sa place (queueDmaTransfer, copiée au
; prochain vblank).
; wTmpcbb3-b4 : les images depuis le début ; wTmpcbb5 : la fraction de pixel ; wTmpcbb6-b7 : le
; défilement (pixels) ; wTmpcbb8-b9 : les rangées chargées ; wTmpcbbf : la case de Link (le retour).
; Pendant la dernière image : wTmpcbb3-b4 : les images depuis son début ; wTmpcbb8 : le chargement.
; ==================================================================================================

run:
	ld a,(wCutsceneState)
	rst_jumpTable
	.dw @start
	.dw @load
	.dw @roll
	.dw @pictureFade
	.dw @pictureLoad
	.dw @picture
	.dw @back
	.dw @done

@start:
	ld hl,wCutsceneState
	inc (hl)
	jp fadeoutToBlack

	; L'écran noir, les tuiles des lettres, les 32 premières rangées ; la musique
@load:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call disableLcd
	call clearOam
	ld hl,creditsTiles
	ld de,$8800
	ld b,CREDITS_TILES-1
	ld c,:creditsTiles
	call queueDmaTransfer
	ld hl,wTmpcbb3
	ld b,7
	call clearMemory
-
	call loadRow
	ld a,(wTmpcbb8)
	cp 32
	jr c,-
	call setPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld a,MUS_BALLADE_GENERIQUE
	ld (wActiveMusic),a
	call playSound
	ld hl,wCutsceneState
	inc (hl)
	jp fadeinFromBlack

	; Une image : le texte monte (jusqu'à la dernière ligne au milieu) ; une rangée de plus quand il
	; le faut ; puis le fondu au noir
@roll:
	ld hl,wTmpcbb3
	inc (hl)
	jr nz,+
	inc hl
	inc (hl)
+
	; arrivé au bout ?
	call getLanguageData
	ld hl,wTmpcbb6
	ldi a,(hl)
	ld e,a
	ld d,(hl)
	ld a,e
	sub c
	ld a,d
	sbc b
	jr nc,@scrolled
	ld hl,wTmpcbb5
	ld a,(hl)
	add CREDITS_STEP_FR		; (la même vitesse en anglais : vérifié par make_credits)
	ld (hl),a
	jr nc,@scrolled
	inc de
	ld hl,wTmpcbb6
	ld (hl),e
	inc hl
	ld (hl),d
	ld a,e
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	; la rangée suivante, quand la plus haute est sortie : défilement >= (L - 31) * 8
	ld hl,wTmpcbb8
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld bc,-31
	add hl,bc
	add hl,hl
	add hl,hl
	add hl,hl
	ld a,e
	sub l
	ld a,d
	sbc h
	call nc,loadRow
@scrolled:
	ld hl,wTmpcbb3
	ldi a,(hl)
	sub <CREDITS_PICTURE_FRAME
	ld a,(hl)
	sbc >CREDITS_PICTURE_FRAME
	ret c
	ld hl,wCutsceneState
	inc (hl)
	jp fadeoutToBlack

	; L'écran est noir : la dernière image se charge, un morceau par vblank (sans éteindre l'écran : il
	; deviendrait blanc)
@pictureFade:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld (wTmpcbb8),a
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	ld hl,wCutsceneState
	inc (hl)
	ret

@pictureLoad:
	ld hl,wTmpcbb8
	ld a,(hl)
	inc (hl)
	cp (@picturePartsEnd-@pictureParts)/5
	jr nc,@pictureReady
	ld c,a
	add a
	add a
	add c
	ld hl,@pictureParts
	rst_addAToHl
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	ldi a,(hl)
	ld b,a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld c,:imageFinTiles
	jp queueDmaTransfer

@pictureReady:
	ld hl,imageFinPalettes
	ld b,imageFinPalettesEnd-imageFinPalettes
	call copyPalettes
	xor a
	ld hl,wTmpcbb3
	ldi (hl),a
	ld (hl),a
	call drawPicture
	ld hl,wCutsceneState
	inc (hl)
	jp fadeinFromBlack

; La destination (bit 0 : la banque de la VRAM), les blocs - 1, la source
@pictureParts:
	.dw $8801
	.db 63
	.dw imageFinTiles
	.dw $8c01
	.db 63
	.dw imageFinTiles+$400
	.dw $9001
	.db 63
	.dw imageFinTiles+$800
	.dw $9401
	.db 63
	.dw imageFinTiles+$c00
	.dw $8000
	.db IMAGE_FIN_SPRITE_BLOCKS-1
	.dw imageFinSprites
	.dw $9800
	.db 35
	.dw imageFinMap
	.dw $9801
	.db 35
	.dw imageFinAttributes
@picturePartsEnd:

	; La dernière image, jusqu'à un bouton (une fois la signature écrite) ou la fin de la reprise suivante
@picture:
	ld hl,wTmpcbb3
	inc (hl)
	jr nz,+
	inc hl
	inc (hl)
+
	call drawPicture
	ld hl,wTmpcbb3
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld bc,-PICTURE_BUTTON
	add hl,bc
	ret nc
	ld bc,-(PICTURE_END-PICTURE_BUTTON)
	add hl,bc
	jr c,+
	ld a,(wKeysJustPressed)
	and BTN_A | BTN_B | BTN_START
	ret z
+
	ld hl,wCutsceneState
	inc (hl)
	ld a,SNDCTRL_MEDIUM_FADEOUT
	call playSound
	jp fadeoutToWhite

	; Le retour sur la plage (la salle, les sprites communs et la barre d'état se rechargent), la
	; musique de l'île
@back:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	; (les couleurs du jeu, les sprites et la boîte de texte : l'image a pris leur place)
	ld a,PALH_0f
	call loadPaletteHeader
	ld a,PALH_0e
	call loadPaletteHeader
	call clearOam
	ld hl,wCutsceneState
	inc (hl)
	ld a,MUS_BALLADE_ILE
	ld (wActiveMusic),a
	call playSound
	ld a,(wActiveGroup)
	or $80
	ld (wWarpDestGroup),a
	ld a,(wActiveRoom)
	ld (wWarpDestRoom),a
	ld a,(wTmpcbbf)
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ret

@done:
	ret

;;
; La langue : en anglais (wActiveLanguage = 0), la carte anglaise
; @param[out]	bc	Le défilement final (FIN au milieu)
; @param[out]	de	La carte
; @param[out]	hl	Les palettes des rangées
; @param[out]	a	La banque de la carte
getLanguageData:
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld bc,CREDITS_SCROLL_END_EN
	ld de,creditsMapEn
	ld hl,creditsPalettesEn
	ld a,:creditsMapEn
	ret
+
	ld bc,CREDITS_SCROLL_END_FR
	ld de,creditsMapFr
	ld hl,creditsPalettesFr
	ld a,:creditsMapFr
	ret

;;
; Charge la rangée L (wTmpcbb8) des crédits dans la rangée L & 31 de l'écran (ses tuiles, puis ses
; attributs : la palette), et passe à la suivante
loadRow:
	call getLanguageData
	push af
	; la palette de la rangée
	ld a,(wTmpcbb8)
	ld c,a
	ld a,(wTmpcbb9)
	ld b,a
	add hl,bc
	ld a,(hl)
	ld (wTmpcbbe),a
	; la source : la carte + L * 32
	ld h,b
	ld l,c
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,de
	; la destination : $9800 + (L & 31) * 32
	ld a,(wTmpcbb8)
	and $1f
	ld e,a
	ld d,$00
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	sla e
	rl d
	ld a,d
	add $98
	ld d,a
	pop af
	ld c,a
	ld b,$01
	push de
	call queueDmaTransfer
	pop de
	; ses attributs (VRAM 1)
	inc e
	ld hl,creditsAttr0
	ld a,(wTmpcbbe)
	or a
	jr z,+
	ld hl,creditsAttr1
+
	ld b,$01
	ld c,:creditsAttr0
	call queueDmaTransfer
	ld hl,wTmpcbb8
	inc (hl)
	ret nz
	inc hl
	inc (hl)
	ret

; Les moments de la dernière image (en images depuis son début ; Zelda chante : une note, de l'image
; 128 à 223, puis une autre 256 images plus tard, et ainsi de suite)
.define PICTURE_LEAN	330 ; Marine penche la tête sur l'épaule de Link
.define PICTURE_KISS	540 ; elle se redresse, un bisou, et elle reprend sa place
.define PICTURE_FIN	690 ; « FIN »
.define PICTURE_SIGN	750 ; la signature, « ♥Marine », un sprite toutes les 12 images
.define PICTURE_BUTTON	860 ; un bouton : retour au jeu
.define PICTURE_END	2000 ; retour au jeu, sans bouton

;;
; Les sprites de la dernière image : Zelda, Link et Marine, la signature, FIN ou END, les cœurs, la
; note de Zelda, les deux mouettes
drawPicture:
	call clearOam
	ld hl,@poses
	call @pick
	call addSpritesToOam
	ld hl,@signEn
	ld a,(wActiveLanguage)
	or a
	jr z,+
	ld hl,@signFr
+
	call @pick
	call nc,addSpritesToOam
	ld bc,PICTURE_FIN
	call @since
	jr c,@hearts
	ld hl,imageFin_fin
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld hl,imageFin_end
+
	call addSpritesToOam

	; les cœurs du bisou : 1 pixel toutes les 3 images, en se balançant
@hearts:
	ld bc,PICTURE_KISS+16
	ld e,88
	call @heart
	ld bc,PICTURE_KISS+50
	ld e,82
	call @heart

	; la note de Zelda, pareil
	ld a,(wTmpcbb3)
	sub 128
	jr c,@gulls
	cp 96
	jr nc,@gulls
	ld l,a
	ld c,62
	ld de,imageFin_note
	call @rise

	; les mouettes : vers la gauche, 1 pixel toutes les 2 images ; elles battent des ailes
@gulls:
	ld a,(wTmpcbb4)
	ld h,a
	ld a,(wTmpcbb3)
	ld l,a
	push hl
	call @swing
	add 30
	ld b,a
	pop hl
	srl h
	rr l
	ld a,190
	sub l
	ld c,a
	push hl
	ld a,l
	call @wings
	call addSpritesToOam_withOffset
	pop hl
	ld a,l
	add 24
	call @swing
	add 14
	ld b,a
	ld a,212
	sub l
	ld c,a
	ld a,l
	add 5
	call @wings
	jp addSpritesToOam_withOffset

; Ce que Marine fait : l'image où ça commence, le dessin
@poses:
	.dw 0, imageFin_couple
	.dw PICTURE_LEAN, imageFin_penche1
	.dw PICTURE_LEAN+12, imageFin_penche2
	.dw PICTURE_KISS, imageFin_penche1
	.dw PICTURE_KISS+10, imageFin_bisou
	.dw PICTURE_KISS+90, imageFin_penche1
	.dw PICTURE_KISS+100, imageFin_penche2
	.dw $ffff
@signFr:
	.dw PICTURE_SIGN, imageFin_signeFr1
	.dw PICTURE_SIGN+12, imageFin_signeFr2
	.dw PICTURE_SIGN+24, imageFin_signeFr3
	.dw PICTURE_SIGN+36, imageFin_signeFr4
	.dw PICTURE_SIGN+48, imageFin_signeFr5
	.dw $ffff
@signEn:
	.dw PICTURE_SIGN, imageFin_signeEn1
	.dw PICTURE_SIGN+12, imageFin_signeEn2
	.dw PICTURE_SIGN+24, imageFin_signeEn3
	.dw PICTURE_SIGN+36, imageFin_signeEn4
	.dw PICTURE_SIGN+48, imageFin_signeEn5
	.dw $ffff

; @param	hl	Une table comme celles-là
; @param[out]	hl	Le dernier dessin commencé
; @param[out]	cflag	Aucun
@pick:
	ld a,(wTmpcbb3)
	ld c,a
	ld a,(wTmpcbb4)
	ld b,a
	ld de,$0000
-
	ld a,c
	sub (hl)
	inc hl
	ld a,b
	sbc (hl)
	inc hl
	jr c,+
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	jr -
+
	ld h,d
	ld l,e
	ld a,d
	or e
	ret nz
	scf
	ret

; @param	bc	Le moment où ce cœur part
; @param	e	x
@heart:
	call @since
	ret c
	ld a,h
	or a
	ret nz
	ld a,l
	cp 96
	ret nc
	ld c,e
	ld de,imageFin_coeur
	; (la suite : @rise)

; Un sprite qui monte, de y = 66 à y = 34
; @param	l	Le compteur (0-95)
; @param	c	x
; @param	de	Le sprite
@rise:
	ld a,l
	ld b,66
-
	sub 3
	jr c,+
	dec b
	jr -
+
	ld a,l
	call @swing
	add c
	ld c,a
	ld h,d
	ld l,e
	jp addSpritesToOam_withOffset

; @param	a	Un compteur
; @param[out]	hl	Les ailes en haut ou en bas
@wings:
	and $10
	ld hl,imageFin_gull1
	ret z
	ld hl,imageFin_gull2
	ret

; @param	a	Un compteur
; @param[out]	a	0 à 3 (un balancement ; garde bc, de et hl)
@swing:
	push hl
	swap a
	and $07
	ld hl,@swingTable
	rst_addAToHl
	ld a,(hl)
	pop hl
	ret
@swingTable:
	.db 0 1 2 3 3 2 1 0

; @param	bc	Un moment
; @param[out]	hl	Les images depuis ce moment
; @param[out]	cflag	Pas encore
@since:
	ld a,(wTmpcbb3)
	sub c
	ld l,a
	ld a,(wTmpcbb4)
	sbc b
	ld h,a
	ret

;;
; Les couleurs : le fond noir ; palette 0 les noms en blanc, palette 1 les titres en or (les
; palettes « de base », w2TilesetBgPalettes : le fondu part de là)
setPalettes:
	ld hl,creditsColors
	ld b,16

;;
; @param	hl	Des couleurs
; @param	b	Le nombre d'octets, depuis la palette 0 du décor (les sprites : 64 octets plus loin)
copyPalettes:
	ld a,$02
	ld ($ff00+R_SVBK),a
	ld de,w2TilesetBgPalettes
-
	ldi a,(hl)
	ld (de),a
	inc de
	dec b
	jr nz,-
	xor a
	ld ($ff00+R_SVBK),a
	ret

creditsColors:
	m_RGB16 $00 $00 $00
	m_RGB16 $08 $08 $0a
	m_RGB16 $14 $14 $16
	m_RGB16 $1f $1f $1f
	m_RGB16 $00 $00 $00
	m_RGB16 $0a $07 $02
	m_RGB16 $18 $12 $04
	m_RGB16 $1f $19 $08

;;
; BALLADE: la progression (MENU_BALLADE_PROGRESS, un menu du jeu ; Denis : « l'écran comme les secrets
; d'Ages, et ça te le dit tout simplement »). Demandée dans l'inventaire (3e page, B) : balladeTracker.s
; compte, garde les nombres dans son objet (var30-36 : couplets, cœurs, quarts, objets, anneaux,
; coffres, pour cent ; son adresse : wcbaa+1) et ouvre ce menu. Un écran noir : le titre en or, une
; ligne par sorte (le nombre, son maximum), le total ; A, B ou Start : retour au jeu, comme de
; l'inventaire. (C'était une cinématique qui finissait par une téléportation sur place : pendant un
; mini-boss, le combat repartait de zéro, portes déjà fermées, et Link restait figé pour toujours.)
; Les libellés : tools/make_credits.py (progressMapFr / En, mêmes tuiles que le générique).
progress:
	ld a,(wMenuActiveState)
	or a
	jp nz,@wait

	call disableLcd
	call clearOam
	ld hl,creditsTiles
	ld de,$8800
	ld b,CREDITS_TILES-1
	ld c,:creditsTiles
	call queueDmaTransfer
	; l'écran éteint : on écrit directement la carte (20 tuiles par rangée), puis les attributs
	ld hl,progressMapFr
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld hl,progressMapEn
+
	ld de,$9800
	ld c,18
--
	ld b,20
-
	ldi a,(hl)
	ld (de),a
	inc de
	dec b
	jr nz,-
	ld a,e
	add 12
	ld e,a
	jr nc,+
	inc d
+
	dec c
	jr nz,--
	; (hl = les palettes des rangées, juste après la carte)
	ld a,$01
	ld ($ff00+R_VBK),a
	ld de,$9800
	ld c,18
--
	ldi a,(hl)
	ld b,20
-
	ld (de),a
	inc de
	dec b
	jr nz,-
	ld a,e
	add 12
	ld e,a
	jr nc,+
	inc d
+
	dec c
	jr nz,--
	xor a
	ld ($ff00+R_VBK),a
	; les nombres : chaque sorte et son maximum, puis le total (l'objet de balladeTracker.s)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld b,$00
-
	push bc
	ld a,(wcbaa+1)
	ld h,a
	ld a,b
	add Interaction.var30
	ld l,a
	ld a,(hl)
	ld e,a
	ld a,b
	add a
	add PROGRESS_FIRST_ROW
	ld d,a
	ld c,PROGRESS_SLASH_COL-1
	ld a,e
	call drawNumber
	pop bc
	push bc
	ld a,b
	ld hl,@maximums
	rst_addAToHl
	ld e,(hl)
	ld a,b
	add a
	add PROGRESS_FIRST_ROW
	ld d,a
	; (le maximum commence juste après le « / »)
	ld c,PROGRESS_SLASH_COL+1
	ld a,e
	cp 10
	jr c,+
	inc c
+
	ld a,e
	call drawNumber
	pop bc
	inc b
	ld a,b
	cp 6
	jr c,-
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var36
	ld a,(hl)
	ld d,PROGRESS_TOTAL_ROW
	ld c,PROGRESS_SLASH_COL
	call drawNumber
	call setPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld hl,wMenuActiveState
	inc (hl)
	jp fastFadeinFromWhite

; Le maximum de chaque sorte (balladeTracker.s)
@maximums:
	.db 8, 11, 4, 18, 5, BALLADE_TRACKER_CHESTS

	; A, B ou Start : on revient (comme closeMenu, bank2.s)
@wait:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	and BTN_A | BTN_B | BTN_START
	ret z
	xor a
	ld (wcbaa+1),a
	ld hl,wMenuLoadState
	inc (hl)
	ld a,SND_CLOSEMENU
	call playSound
	jp fastFadeoutToWhite

;;
; Écrit le nombre a (0-199) en chiffres de la police, aligné à droite sur la colonne c, à la rangée
; d (et d + 1 : le bas des lettres) ; l'écran est éteint
drawNumber:
	call @divide10
	push bc
	call @put		; les unités
	pop bc
	ld a,b
	or a
	ret z
	dec c
	call @divide10
	push bc
	call @put		; les dizaines
	pop bc
	ld a,b
	or a
	ret z
	dec c
	; la centaine

; Le chiffre a, en colonne c, rangée d (garde bc et de)
@put:
	push bc
	push de
	add a
	ld hl,progressDigits
	rst_addAToHl
	ldi a,(hl)
	ld b,(hl)
	push af
	; $9800 + d * 32 + c
	ld l,d
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld a,l
	add c
	ld l,a
	ld a,h
	adc $98
	ld h,a
	pop af
	ld (hl),a
	ld a,l
	add 32
	ld l,a
	jr nc,+
	inc h
+
	ld (hl),b
	pop de
	pop bc
	ret

; a -> a mod 10 ; b = a / 10
@divide10:
	ld b,$00
-
	cp 10
	ret c
	sub 10
	inc b
	jr -

.include "code/ages/balladeCreditsData.s"
.include "code/ages/balladeImageFinData.s"
