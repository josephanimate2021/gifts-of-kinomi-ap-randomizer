; ==================================================================================================
; BALLADE: les picross de Zelda, en plein écran (Denis : « Zelda c'est une cérébrale, donc faudrait
; inventer un picross pour elle » ; « une sélection de 20 sprites, et tu fais 20 niveaux »). Zelda, en
; visite sur l'île de Marine (balladeFin.zeldaVisit), l'ouvre comme la liste des musiques : c'est le
; menu de voyage (MENU_BALLADE_VOYAGE) qui passe la main ici (var38 de Zelda).
;
; Croix : la case ; A : noircir (ou effacer) ; B : une croix (ou l'effacer) ; bouton tenu, en marchant :
; on continue la même chose sur les cases qui étaient pareilles. Une ligne juste : ses chiffres
; pâlissent. Start ou Select : retour sur l'île, la grille est gardée (tant que la console est allumée).
; Tout est juste : le sprite se déroule en grand, dans ses couleurs, avec son nom ; A : la suivante.
;
; La grille : w5BalladePicross. Les grilles, les images : tools/make_picross.py.
;
; La leçon (Denis : « en gros c'est un picross commenté ») : la première fois, et chaque fois qu'on la
; demande (var38 de Zelda : 2). Une petite grille à part (w5BalladeLecon) ; Zelda, en grand à droite, explique
; une idée, montre des cases en jaune, et attend qu'on les remplisse ; ailleurs, elle râle. À la fin, la
; Triforce devient d'or, et on passe à la vraie grille. Les étapes, ses visages : tools/make_lecon.py ; ses
; phrases : TX_5c59, TX_5c8d-5c95.
; ==================================================================================================
.define picrossLevel wMenuUnionStart	; la grille (0-19)
.define picrossCursor wMenuUnionStart+1	; la case choisie : y*16 + x
.define picrossW wMenuUnionStart+2	; (six octets copiés de la grille) sa largeur
.define picrossH wMenuUnionStart+3	; sa hauteur
.define picrossGx wMenuUnionStart+4	; sa place à l'écran, en tuiles
.define picrossGy wMenuUnionStart+5
.define picrossLeft wMenuUnionStart+6	; les colonnes de chiffres, à gauche
.define picrossTop wMenuUnionStart+7	; les rangées de chiffres, en haut
.define picrossData wMenuUnionStart+8	; (2 octets) son adresse
.define picrossPaint wMenuUnionStart+10	; ce qu'on pose tant que le bouton est tenu ; $ff : rien
.define picrossFrom wMenuUnionStart+11	; ... sur les cases qui sont comme ça
.define picrossMode wMenuUnionStart+12	; 0 on joue, 1 juste !, 2 le dessin se déroule, 3 il est là, 4 la suivante ;
					; la leçon : 5 une étape, 6 Zelda parle, 7 à Link, 8 bien !, 9 raté, 10 fini
.define picrossTimer wMenuUnionStart+13
.define picrossLesson wMenuUnionStart+14	; la leçon : son étape (1...) ; 0 : une vraie grille
.define picrossFace wMenuUnionStart+15	; ... le visage de Zelda

.define PICROSS_SOLUTION 6		; dans une grille : la solution, les couleurs, les chiffres
.define PICROSS_COLORS PICROSS_SOLUTION+30
.define PICROSS_CLUES PICROSS_COLORS+8
.define PICROSS_SAVED $f0		; dans w5BalladePicross : le numéro de la grille gardée ;
					; $f1 : son contraire (à l'allumage d'une vraie console, la mémoire est au hasard)

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jr nz,@run
	ld hl,wMenuActiveState
	inc (hl)
	; les grilles (var38 de Zelda : 1), ou la leçon (2)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	ld a,(hl)
	dec a
	ld (picrossLesson),a

; Une grille : l'écran éteint, tout est chargé
@begin:
	call disableLcd
	ld hl,picrossTiles
	ld de,$8800
	ldbc PICROSS_TILE_BLOCKS-1, :picrossTiles
	call queueDmaTransfer
	ld hl,picrossCursorTiles
	ld de,$8000
	ldbc $03, :picrossCursorTiles
	call queueDmaTransfer
	call @loadLevel
	call @drawAll
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld a,(picrossLesson)
	or a
	push af
	call z,@drawCursor
	pop af
	call nz,@lessonSprites
	jp fastFadeinFromWhite

@run:
	ld a,(picrossMode)
	rst_jumpTable
	.dw @play
	.dw @solved
	.dw @unroll
	.dw @shown
	.dw @next
	.dw @lessonStep
	.dw @lessonTalk
	.dw @lessonPlay
	.dw @lessonWell
	.dw @lessonWrong
	.dw @lessonLeave

;;
; On joue
@play:
	call @drawCursor
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	ld c,a
	and BTN_START | BTN_SELECT
	jp nz,@close
	ld b,$01
	bit BTN_BIT_A,c
	jp nz,@press
	inc b
	bit BTN_BIT_B,c
	jp nz,@press
	ld a,(wKeysPressed)
	and BTN_A | BTN_B
	jr nz,+
	ld a,$ff
	ld (picrossPaint),a
+
	; la croix : la case d'à côté ; au bord, on passe de l'autre côté (pas en noircissant)
	call getInputWithAutofire
	ld c,a
	ld a,(picrossCursor)
	ld e,a
	bit BTN_BIT_RIGHT,c
	jp nz,@right
	bit BTN_BIT_LEFT,c
	jp nz,@left
	bit BTN_BIT_DOWN,c
	jp nz,@down
	bit BTN_BIT_UP,c
	ret z

	ld a,e
	sub $10
	jr nc,@move
	ld a,(picrossH)
	dec a
	swap a
	or e
	jr @wrap
@down:
	ld a,e
	add $10
	ld b,a
	swap a
	and $0f
	ld hl,picrossH
	cp (hl)
	ld a,b
	jr c,@move
	ld a,e
	and $0f
	jr @wrap
@left:
	ld a,e
	and $0f
	jr z,+
	ld a,e
	dec a
	jr @move
+
	ld a,(picrossW)
	dec a
	or e
	jr @wrap
@right:
	ld a,e
	and $0f
	inc a
	ld hl,picrossW
	cp (hl)
	ld a,e
	inc a
	jr c,@move
	ld a,e
	and $f0
@wrap:
	ld b,a
	ld a,(picrossPaint)
	inc a
	ret nz
	ld a,b

; La case a : les chiffres de l'ancienne et de la nouvelle ; le bouton tenu : on y pose la même chose
@move:
	ld hl,picrossCursor
	ld e,(hl)
	ld (hl),a
	push af
	call @drawClues
	pop af
	ld e,a
	ld a,(picrossPaint)
	ld b,a
	inc a
	jr z,+
	call @getCell
	ld hl,picrossFrom
	cp (hl)
	jr nz,+
	; (la leçon : seulement les cases qu'elle demande)
	call @allowed
	jr z,@put
+
	call @drawClues
	jp @copyMap

; A ou B (b = 1 ou 2) : on pose, ou on efface si elle y est déjà
@press:
	ld a,(picrossCursor)
	ld e,a
	call @allowed
	jp nz,@lessonRefuse
	call @getCell
	ld c,$00
	cp b
	jr nz,+
	; (la leçon n'efface rien)
	ld a,(picrossLesson)
	or a
	ld a,b
	jr nz,++
	ld c,b
	ld b,$00
+
	ld a,b
++
	ld (picrossPaint),a
	ld a,c
	ld (picrossFrom),a

;;
; @param	b	Ce qu'on pose (0 rien, 1 noircie, 2 une croix)
; @param	e	La case
@put:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld (hl),b
	ld a,b
	dec a
	ld a,SND_SELECTITEM
	jr z,+
	ld a,SND_MENU_MOVE
+
	push de
	call playSound
	pop de
	push de
	call @drawCell
	pop de
	call @drawClues
	call @copyMap
	ld a,(picrossLesson)
	or a
	jp nz,@lessonCheck

	; tout est juste ?
	ld a,(picrossH)
	ld d,a
-
	dec d
	call @rowRight
	ret nz
	ld a,d
	or a
	jr nz,-
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	xor a
	ld (w5BalladePicross+PICROSS_SAVED),a
	ld hl,wBalladePicross
	inc (hl)
	ld a,(hl)
	cp PICROSS_COUNT*2
	jr c,+
	ld (hl),PICROSS_COUNT
+
	ld hl,picrossMode
	inc (hl)
	inc hl
	ld (hl),30
	ld a,SND_SOLVEPUZZLE
	jp playSound

;;
; Juste : un instant, puis le sprite
@solved:
	ld hl,picrossTimer
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	ret

;;
; Il se déroule, une rangée par image ; à la fin, son nom
@unroll:
	ld a,(picrossTimer)
	ld b,a
	ld c,$00
	call @mapAddress
	ld a,b
	cp $10
	jr nc,@@name
	push hl
	call @picture
	ld a,b
	swap a
	rst_addAToHl
	ld d,h
	ld e,l
	pop hl
	ld a,PICROSS_SOLID
	ldi (hl),a
	ldi (hl),a
	ld c,$10
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	ld a,PICROSS_SOLID
	ldi (hl),a
	ld (hl),a
	ld e,$06
	jr ++
@@name:
	; (ses 40 tuiles : banque 1)
	and $01
	ld a,$80
	jr z,+
	ld a,$80+20
+
	ld c,20
-
	ldi (hl),a
	inc a
	dec c
	jr nz,-
	ld e,$0d
++
	ld c,$00
	call @attributeAddress
	ld c,20
	ld a,e
-
	ldi (hl),a
	dec c
	jr nz,-
	ld hl,picrossTimer
	inc (hl)
	ld a,(hl)
	cp 18
	jp c,@copyMap
	dec hl
	inc (hl)
	jp @copyMap

;;
; A : la grille suivante ; B, Start ou Select, ou la 20e : retour sur l'île
@shown:
	ld a,(wKeysJustPressed)
	ld c,a
	and BTN_B | BTN_START | BTN_SELECT
	jr nz,@close
	bit BTN_BIT_A,c
	ret z
	ld a,(picrossLevel)
	cp PICROSS_COUNT-1
	jr z,@close
	ld hl,picrossMode
	inc (hl)
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

@next:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	jp @begin

@close:
	xor a
	ld (wcbaa+1),a
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; La grille du moment : ses nombres, son nom, ses couleurs, ce qu'on y avait déjà fait
@loadLevel:
	ld a,(picrossLesson)
	or a
	ld a,PICROSS_COUNT	; (la dernière de la table : celle de la leçon)
	jr nz,+
	ld a,(wBalladePicross)
-
	cp PICROSS_COUNT
	jr c,+
	sub PICROSS_COUNT
	jr -
+
	ld (picrossLevel),a
	push af
	ld hl,picrossLevels
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld (picrossData),a
	ld a,h
	ld (picrossData+1),a
	ld de,picrossW
	ld b,$06
	call copyMemory
	xor a
	ld (picrossCursor),a
	ld (picrossMode),a
	dec a
	ld (picrossPaint),a

	; le nom : 640 octets chacun
	pop af
	cp PICROSS_COUNT
	jp z,@lessonLoad
	ld b,a
	ld h,a
	ld l,$00
	srl h
	rr l
	add a
	add h
	ld h,a
	ld de,picrossNamesFr
	ld c,:picrossNamesFr
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld de,picrossNamesEn
	ld c,:picrossNamesEn
+
	add hl,de
	push bc
	ld de,$8801
	ld b,39
	call queueDmaTransfer

	; les couleurs, dans les palettes « de base » (le fondu part de là)
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,picrossBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$30
	call copyMemory
	ld a,PICROSS_COLORS
	call @data
	ld b,$08
	call copyMemory
	ld hl,picrossSpritePalette
	ld de,w2TilesetSprPalettes
	ld b,$08
	call copyMemory

	; la grille gardée, ou une neuve
	pop bc
	inc b
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_SAVED
	ld a,(hl)
	cp b
	jr nz,+
	inc l
	cpl
	cp (hl)
	ret z
+
	ld l,PICROSS_SAVED
	ld a,b
	ldi (hl),a
	cpl
	ld (hl),a
	ld l,$00
	ld b,PICROSS_SAVED
	jp clearMemory

;;
; Toute la carte
@drawAll:
	ld a,(picrossLesson)
	or a
	jr z,+
	call @lessonScreen
	jr @drawNumbers
+
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	ld bc,$0240
	ld a,PICROSS_BLANK
	call fillMemoryBc
	ld hl,w4AttributeMap
	ld bc,$0240
	ld a,$05
	call fillMemoryBc
	; « 7/20 »
	ld hl,w4TileMap
	ld a,(picrossLevel)
	add PICROSS_NUMBER+1
	ldi (hl),a
	ld a,PICROSS_SLASH
	ldi (hl),a
	ld (hl),PICROSS_NUMBER+PICROSS_COUNT

	; les chiffres des rangées, puis des colonnes
@drawNumbers:
	ld a,PICROSS_CLUES
	call @data
	ld d,h
	ld e,l
	ld a,(picrossGy)
	ld b,a
	ld a,(picrossLeft)
	ld c,a
	ld a,(picrossGx)
	sub c
	ld c,a
	ld a,(picrossH)
	ld h,a
	ld a,(picrossLeft)
	ld l,a
	call @copyBlock
	ld a,(picrossTop)
	ld c,a
	ld a,(picrossGy)
	sub c
	ld b,a
	ld a,(picrossTop)
	ld h,a
	ld a,(picrossW)
	ld l,a
	ld a,(picrossGx)
	ld c,a
	call @copyBlock

	; les cases, et les couleurs des chiffres
@drawCells:
	ld a,(picrossH)
	dec a
	swap a
	ld e,a
--
	ld a,(picrossW)
	dec a
	or e
	ld e,a
-
	push de
	call @drawCell
	pop de
	ld a,e
	and $0f
	jr z,+
	dec e
	jr -
+
	ld a,e
	sub $10
	ld e,a
	jr nc,--
	; (une case par rangée et par colonne : la diagonale)
	ld b,$0f
-
	dec b
	ld a,(picrossH)
	call @@limit
	swap a
	ld e,a
	ld a,(picrossW)
	call @@limit
	or e
	ld e,a
	push bc
	call @drawClues
	pop bc
	ld a,b
	or a
	jr nz,-
	jr @copyMap

; Le plus petit de b et a - 1
@@limit:
	dec a
	cp b
	ret c
	ld a,b
	ret

@copyMap:
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

;;
; @param	b,c	La place à l'écran (y, x)
; @param	de	Des tuiles, dans la grille (de avance)
; @param	h,l	Combien de rangées, de colonnes
@copyBlock:
	push hl
	push bc
	push hl
	call @mapAddress
	pop bc
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	pop bc
	pop hl
	inc b
	dec h
	jr nz,@copyBlock
	ret

;;
; @param	a	Un endroit dans les données de la grille
; @param[out]	hl	Son adresse
@data:
	ld hl,picrossData
	push af
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	pop af
	rst_addAToHl
	ret

;;
; @param[out]	hl	Le sprite, après les chiffres des rangées et des colonnes (bc, de gardés)
@picture:
	ld a,PICROSS_CLUES
	call @data
	push bc
	ld a,(picrossLeft)
	ld c,a
	ld a,(picrossH)
	call @@skip
	ld a,(picrossW)
	ld c,a
	ld a,(picrossTop)
	call @@skip
	pop bc
	ret
@@skip:
	ld b,$00
-
	add hl,bc
	dec a
	jr nz,-
	ret

;;
; @param	e	Une case
; @param[out]	a	Ce qu'il y a dedans
@getCell:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld a,(hl)
	ret

;;
; @param[out]	h	Où est la grille : la vraie, ou celle de la leçon
@page:
	ld a,(picrossLesson)
	or a
	ld h,>w5BalladePicross
	ret z
	ld h,>w5BalladeLecon
	ret

;;
; @param	e	La case à dessiner, dans la carte
@drawCell:
	call @getCell
	add a
	add a
	add PICROSS_CELL
	ld d,a
	; un trait plus fort toutes les cinq cases
	ld a,e
	and $0f
	call @@fifth
	jr nz,+
	inc d
+
	ld a,e
	swap a
	and $0f
	call @@fifth
	jr nz,+
	inc d
	inc d
+
	ld a,(picrossGy)
	ld b,a
	ld a,e
	swap a
	and $0f
	add b
	ld b,a
	ld a,(picrossGx)
	ld c,a
	ld a,e
	and $0f
	add c
	ld c,a
	call @mapAddress
	ld (hl),d
	call @cellPalette
	push af
	call @attributeAddress
	pop af
	ld (hl),a
	ret
@@fifth:
	cp $04
	ret z
	cp $09
	ret z
	cp $0e
	ret

;;
; @param	b,c	Une tuile de l'écran (y, x)
; @param[out]	hl	Sa place dans la carte, ou dans celle des palettes (bc, de gardés)
@mapAddress:
	ld hl,w4TileMap
	jr +
@attributeAddress:
	ld hl,w4AttributeMap
+
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	push bc
	push hl
	ld l,b
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld b,h
	ld a,l
	add c
	ld c,a
	pop hl
	add hl,bc
	pop bc
	ret

;;
; Les couleurs des chiffres de la rangée et de la colonne d'une case : pâles si la ligne est juste, sur
; fond jaune pour celles du curseur
; @param	e	La case
@drawClues:
	push de
	ld a,e
	swap a
	and $0f
	ld d,a
	call @rowRight
	ld c,$01
	jr nz,+
	inc c
+
	ld a,(picrossCursor)
	xor e
	and $f0
	jr nz,+
	inc c
	inc c
+
	ld e,c
	ld a,(picrossGy)
	add d
	ld b,a
	ld a,(picrossLeft)
	ld d,a
	ld a,(picrossGx)
	sub d
	ld c,a
	call @attributeAddress
	ld a,e
-
	ldi (hl),a
	dec d
	jr nz,-

	pop de
	push de
	ld a,e
	and $0f
	ld d,a
	call @columnRight
	ld c,$01
	jr nz,+
	inc c
+
	ld a,(picrossCursor)
	xor e
	and $0f
	jr nz,+
	inc c
	inc c
+
	ld e,c
	ld a,(picrossGx)
	add d
	ld c,a
	ld a,(picrossTop)
	ld d,a
	ld a,(picrossGy)
	sub d
	ld b,a
	call @attributeAddress
	ld bc,$0020
-
	ld (hl),e
	add hl,bc
	dec d
	jr nz,-
	pop de
	ret

;;
; @param	d	Une rangée
; @param[out]	zflag	z : elle est juste (de, de gardés)
@rowRight:
	push de
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	; bc : ses cases noircies, celle de gauche dans le bit 0
	ld a,(picrossW)
	ld e,a
	ld a,d
	swap a
	add e
	dec a
	ld l,a
	call @page
	ld bc,$0000
-
	ld a,(hl)
	dec l
	xor $01
	sub $01		; (retenue : noircie)
	rl c
	rl b
	dec e
	jr nz,-
	ld a,d
	add a
	add PICROSS_SOLUTION
	call @data
	pop de
	ldi a,(hl)
	cp c
	ret nz
	ld a,(hl)
	cp b
	ret

;;
; @param	d	Une colonne
; @param[out]	zflag	z : elle est juste (de, de gardés)
@columnRight:
	push de
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(picrossH)
	ld b,a
	ld e,d
	ld a,PICROSS_SOLUTION
	call @data
-
	; c : la case voulue (le bit d du mot de cette rangée)
	push hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,d
	or a
	jr z,+
--
	srl h
	rr l
	dec a
	jr nz,--
+
	ld a,l
	and $01
	ld c,a
	call @page
	ld l,e
	ld a,(hl)
	cp $01
	jr z,+
	xor a
+
	cp c
	pop hl
	jr nz,+
	inc hl
	inc hl
	ld a,e
	add $10
	ld e,a
	dec b
	jr nz,-
+
	pop de
	ret

;;
; Le cadre rouge, autour de la case choisie
@drawCursor:
	ld a,(picrossCursor)
	ld d,a
	swap a
	and $0f
	ld b,a
	ld a,(picrossGy)
	add b
	add a
	add a
	add a
	ld b,a
	ld a,d
	and $0f
	ld c,a
	ld a,(picrossGx)
	add c
	add a
	add a
	add a
	ld c,a
	ld hl,picrossCursorSprites
	jp addSpritesToOam_withOffset

; --- La leçon

;;
; @param[out]	hl	L'étape : son texte, celui d'une erreur, ce qu'on pose (+ $80 : à trouver), les cases, $ff
@step:
	ld a,(picrossLesson)
	dec a
	ld hl,lessonSteps
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ret

;;
; @param	e	Une case
; @param[out]	a	Ce que l'étape y veut (+ $80 : à trouver) ; 0 : rien (bc, de gardés)
@wanted:
	push bc
	call @step
	inc hl
	inc hl
	ldi a,(hl)
	ld b,a
-
	ldi a,(hl)
	cp e
	jr z,+
	inc a
	jr nz,-
	ld b,a
+
	ld a,b
	pop bc
	ret

;;
; @param	b	Ce qu'on veut poser
; @param	e	La case
; @param[out]	zflag	z : on peut (toujours, hors de la leçon ; bc, de gardés)
@allowed:
	ld a,(picrossLesson)
	or a
	ret z
	call @wanted
	and $7f
	cp b
	ret

;;
; @param	e	Une case
; @param[out]	a	Sa palette : dans la leçon, jaune si Zelda la montre (bc, de gardés)
@cellPalette:
	ld a,(picrossLesson)
	or a
	ret z
	push bc
	call @wanted
	ld b,$05
	or a
	jr z,+
	bit 7,a
	jr nz,+
	ld c,a
	call @getCell
	cp c
	jr z,+
	dec b
+
	ld a,b
	pop bc
	ret

; La fin de @loadLevel : les couleurs, sa grille vide
@lessonLoad:
	ld a,$05
	ld (picrossMode),a
	xor a
	ld (picrossFace),a
	ld (picrossTimer),a

	ld hl,lessonTiles
	ld de,$8801
	ldbc LESSON_TILE_BLOCKS-1, :lessonTiles
	call queueDmaTransfer
	ld hl,lessonTiles+LESSON_TILE_BLOCKS*16
	ld de,$9001
	ldbc LESSON_TILE_BLOCKS_2-1, :lessonTiles
	call queueDmaTransfer
	ld hl,lessonSpriteTiles
	ld de,$8040
	ldbc LESSON_SPRITE_BLOCKS-1, :lessonSpriteTiles
	call queueDmaTransfer
	ld a,(wActiveLanguage)
	or a
	ld hl,lessonHintFr
	jr nz,+
	ld hl,lessonHintEn
+
	ld de,LESSON_HINT_ADDRESS+1
	ldbc 79, :lessonHintFr
	call queueDmaTransfer

	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,picrossBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$28
	call copyMemory
	ld hl,lessonPalettes
	ld b,$18
	call copyMemory
	ld hl,lessonTextPalette
	ld de,w2TilesetBgPalettes
	ld b,$08
	call copyMemory
	ld hl,picrossSpritePalette
	ld de,w2TilesetSprPalettes
	ld b,$08
	call copyMemory
	ld hl,lessonSpritePalettes
	ld b,$10
	call copyMemory

	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld b,$00
	jp clearMemory

; Le fond, Zelda, et l'aide sous la grille (la place de la boîte de texte)
@lessonScreen:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	ld bc,LESSON_H*$20
	ld a,PICROSS_BLANK
	call fillMemoryBc
	ld bc,$0240-LESSON_H*$20
	ld a,PICROSS_SOLID+3
	call fillMemoryBc
	ld hl,w4AttributeMap
	ld bc,LESSON_H*$20
	ld a,$06
	call fillMemoryBc
	ld bc,$0240-LESSON_H*$20
	xor a
	call fillMemoryBc

	ld d,LESSON_HINT
	ld b,LESSON_H+1
--
	ld c,$00
	call @mapAddress
-
	ld (hl),d
	inc d
	set 2,h
	ld (hl),$08
	res 2,h
	inc l
	inc c
	ld a,c
	cp 20
	jr c,-
	inc b
	ld a,b
	cp LESSON_H+5
	jr c,--

	ld de,lessonMap
	ldbc $00, LESSON_X
	ld hl,LESSON_H<<8|LESSON_W
	jr @copyBoth

;;
; @param	a	Le visage de Zelda (LESSON_SOURIT...) ; l'écran : seulement s'il change
@lessonFace:
	ld hl,picrossFace
	cp (hl)
	ret z
	ld (hl),a
	ld hl,lessonFaces
	rst_addDoubleIndex
	ldi a,(hl)
	ld d,(hl)
	ld e,a
	ldbc LESSON_FACE_Y, LESSON_FACE_X
	ld hl,LESSON_FACE_H<<8|LESSON_FACE_W
	call @copyBoth
	; seulement ces rangées : la boîte de texte n'est pas dans notre carte
	ld hl,w4TileMap+LESSON_FACE_Y*$20
	ld de,$9800+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4TileMap
	call queueDmaTransfer
	ld hl,w4AttributeMap+LESSON_FACE_Y*$20
	ld de,$9801+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4AttributeMap
	jp queueDmaTransfer

;;
; Des tuiles, puis leurs palettes (paramètres : @copyBlock)
@copyBoth:
	push bc
	push hl
	call @copyBlock
	pop hl
	pop bc
--
	push hl
	push bc
	push hl
	call @attributeAddress
	pop bc
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	pop bc
	pop hl
	inc b
	dec h
	jr nz,--
	ret

@lessonSprites:
	ld a,(picrossFace)
	ld hl,lessonFaceSprites
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	jp addSpritesToOam

;;
; @param	c	Ce que dit Zelda (TX_5cxx) : sans couleurs, la boîte en bas
@lessonText:
	ld a,TEXTBOXFLAG_NOCOLORS | TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	ld a,$03
	ld (wTextboxPosition),a
	ld b,>TX_5c59
	jp showText

;;
; Une étape commence : la croix rouge sur sa première case, les cases en jaune, et Zelda explique
@lessonStep:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld hl,picrossMode
	inc (hl)
	ld a,$ff
	ld (picrossPaint),a
	call @step
	ld c,(hl)
	push bc
	inc hl
	inc hl
	ldi a,(hl)
	or a
	jr nz,+
	; (rien à poser : elle présente, ou c'est la fin)
	ld a,(picrossLesson)
	cp LESSON_STEPS
	call z,@lessonGold
	jr ++
+
	bit 7,a
	jr nz,++
	ld a,(hl)
	ld (picrossCursor),a
++
	call @drawCells
	pop bc
	jr @lessonText

; Tout est juste : l'encre devient de l'or
@lessonGold:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld bc,LESSON_GOLD
	ld hl,w2TilesetBgPalettes+5*8+6
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,w2FadingBgPalettes+5*8+6
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,hDirtyBgPalettes
	set 5,(hl)
	ld a,SND_SOLVEPUZZLE
	jp playSound

;;
; Elle parle : sa bouche bouge tant que les lettres s'écrivent
@lessonTalk:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	jr z,@@over
	ld hl,picrossTimer
	inc (hl)
	ld c,(hl)
	ld a,:w7TextDisplayState
	ld ($ff00+R_SVBK),a
	ld a,(w7TextDisplayState)
	; (2, 4 et $0a : une ligne s'écrit)
	cp $02
	jr z,+
	cp $04
	jr z,+
	cp $0a
	jr z,+
	ld c,$00
+
	ld a,(picrossLesson)
	cp LESSON_STEPS
	jr z,@@laugh
	bit 3,c
	ld a,LESSON_PARLE
	jr nz,+
	xor a
+
	jp @lessonFace
@@laugh:
	bit 3,c
	ld a,LESSON_RIT
	jr nz,+
	ld a,LESSON_FERME
+
	jp @lessonFace

@@over:
	xor a
	ld (picrossTimer),a
	call @step
	inc hl
	inc hl
	ld a,(hl)
	or a
	jr z,@lessonNext
	ld hl,picrossMode
	inc (hl)
	xor a
	jp @lessonFace

; L'étape d'après ; après la dernière : les vraies grilles
@lessonNext:
	ld hl,picrossLesson
	ld a,(hl)
	cp LESSON_STEPS
	jr nc,+
	inc (hl)
	ld a,$05
	ld (picrossMode),a
	ret
+
	ld a,$0a
	ld (picrossMode),a
	ld a,LESSON_CLIN
	call @lessonFace
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

;;
; À Link de jouer ; de temps en temps, elle ferme les yeux
@lessonPlay:
	ld hl,picrossTimer
	inc (hl)
	ld a,(hl)
	cp $f4
	ld a,$00
	jr c,+
	ld a,LESSON_FERME
+
	call @lessonFace
	call @lessonSprites
	jp @play

; Une case posée : est-ce la dernière de l'étape ?
@lessonCheck:
	call @step
	inc hl
	inc hl
	ldi a,(hl)
	and $7f
	ld b,a
-
	ldi a,(hl)
	cp $ff
	jr z,+
	ld e,a
	push hl
	call @getCell
	pop hl
	cp b
	jr z,-
	ret
+
	ld a,$08
	ld (picrossMode),a
	ld a,40
	ld (picrossTimer),a
	ld a,LESSON_CLIN
	call @lessonFace
	ld a,SND_GETSEED
	jp playSound

; Bien ! Un clin d'œil, puis l'étape d'après
@lessonWell:
	call @lessonSprites
	ld hl,picrossTimer
	dec (hl)
	ret nz
	xor a
	call @lessonFace
	jr @lessonNext

; Pas cette case, ou pas ce bouton
@lessonRefuse:
	ld a,$ff
	ld (picrossPaint),a
	ld a,$09
	ld (picrossMode),a
	ld a,SND_ERROR
	call playSound
	ld a,LESSON_RALE
	call @lessonFace
	call @step
	inc hl
	ld c,(hl)
	jp @lessonText

@lessonWrong:
	call @lessonSprites
	call @drawCursor
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (picrossTimer),a
	ld a,$07
	ld (picrossMode),a
	xor a
	jp @lessonFace

@lessonLeave:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld (picrossLesson),a
	jp @begin

.include "code/ages/balladePicrossData.s"
.include "code/ages/balladeLeconData.s"
