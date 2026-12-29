; ==================================================================================================
<<<<<<< HEAD
; BALLADE: les picross de Zelda, en plein écran (Denis : « Zelda c'est une cérébrale, donc faudrait
; inventer un picross pour elle » ; « une sélection de 20 sprites, et tu fais 20 niveaux »). Zelda, en
=======
; BALLADE: les picross de Zelda, en plein écran.
; Zelda, en
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; visite sur l'île de Marine (balladeFin.zeldaVisit), l'ouvre comme la liste des musiques : c'est le
; menu de voyage (MENU_BALLADE_VOYAGE) qui passe la main ici (var38 de Zelda).
;
; Croix : la case ; A : noircir (ou effacer) ; B : une croix (ou l'effacer) ; bouton tenu, en marchant :
; on continue la même chose sur les cases qui étaient pareilles. Une ligne juste : ses chiffres
<<<<<<< HEAD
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
=======
; pâlissent. Start : retour sur l'île, la grille est gardée (tant que la console est allumée).
; Tout est juste : le sprite se déroule en grand, dans ses couleurs, avec son nom ; A : la suivante.
;
; Trois cœurs :
; noircir une case qui doit rester blanche en coûte un ; une
; croix s'y met, l'écran tremble, le fond rougit, et Zelda surgit pour râler. Au troisième, elle dit ce
; qu'elle en pense (TX_5c98), et on recommence la grille (ou la leçon).
;
; Sa berceuse, en doux (MUS_BALLADE_PICROSS) ; Select : la liste des musiques (balladeMusiques.s), pour en
; choisir une autre, puis retour à la grille (var38 de Zelda : + $80 à l'aller, + $40 au retour) ; elle sert
; aussi les fois suivantes. En partant, la musique de l'île revient.
;
; La grille : w5BalladePicross. Les grilles, les images : tools/make_picross.py.
;
; La leçon : la première fois, et chaque fois qu'on la
; demande (var38 de Zelda : 2). Une petite grille à part (w5BalladeLecon) ; Zelda, en grand à droite, explique
; une idée, montre des cases en jaune, et attend qu'on les remplisse ; ailleurs, elle râle. À la fin, la
; Triforce devient d'or, et on passe à la vraie grille. Les étapes, ses visages : tools/make_lecon.py ; ses
; phrases : TX_5c59, TX_5c8d-5c96. Les palettes : 0 la boîte de texte, 1-4 les chiffres (et les cases que
; Zelda montre), 5 les cases, 6 et 7 le fond et Zelda ; la 7 devient celle du sprite, une fois trouvé.
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
					; la leçon : 5 une étape, 6 Zelda parle, 7 à Link, 8 bien !, 9 raté, 10 fini
=======
					; la leçon : 5 une étape, 6 Zelda parle, 7 à Link, 8 bien !, 9 raté, 10 fini ;
					; 11 un coup, 12 perdu, 13 on recommence, 14 vers les musiques
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
.define picrossTimer wMenuUnionStart+13
.define picrossLesson wMenuUnionStart+14	; la leçon : son étape (1...) ; 0 : une vraie grille
.define picrossFace wMenuUnionStart+15	; ... le visage de Zelda

.define PICROSS_SOLUTION 6		; dans une grille : la solution, les couleurs, les chiffres
.define PICROSS_COLORS PICROSS_SOLUTION+30
.define PICROSS_CLUES PICROSS_COLORS+8
.define PICROSS_SAVED $f0		; dans w5BalladePicross : le numéro de la grille gardée ;
					; $f1 : son contraire (à l'allumage d'une vraie console, la mémoire est au hasard)
<<<<<<< HEAD
=======
.define PICROSS_LIVES $f2		; (dans w5BalladeLecon aussi) les cœurs qui restent
.define PICROSS_BACK $f3		; la case, l'étape de la leçon, pendant qu'on choisit une musique
.define PICROSS_SONG $f5		; la musique choisie, et son contraire
.define PICROSS_ROSE $f7		; la couleur du fond, pendant un coup
.define PICROSS_HIT_TIME 60		; un coup : l'écran tremble, puis Zelda râle ce temps-là
.define PICROSS_HIT_ZELDA 36
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
<<<<<<< HEAD
	jr nz,@run
	ld hl,wMenuActiveState
	inc (hl)
=======
	jp nz,@run
	ld hl,wMenuActiveState
	inc (hl)
	ld hl,wMenuUnionStart
	ld b,$10
	call clearMemory
	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	; les grilles (var38 de Zelda : 1), ou la leçon (2)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	ld a,(hl)
<<<<<<< HEAD
	dec a
	ld (picrossLesson),a

; Une grille : l'écran éteint, tout est chargé
=======
	bit 6,a
	jr nz,@backFromMusic
	dec a
	ld (picrossLesson),a
	; la musique : la berceuse, ou celle qu'on a choisie la dernière fois
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_SONG
	ldi a,(hl)
	ld b,a
	ld a,(hl)
	cpl
	cp b
	jr nz,+
	dec a
	cp SND_GETITEM-1	; (le premier bruitage, après les musiques)
	jr c,++
+
	ld b,MUS_BALLADE_PICROSS
++
	ld a,b
	call @playMusic

; Une grille neuve, ou la première étape de la leçon
@fresh:
	xor a
	ld (picrossFrom),a

; Une grille : l'écran éteint, tout est chargé (picrossFrom : 1 si on revient de la liste des musiques)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	call @loadLevel
=======
	ld hl,picrossHeartTiles
	ld de,PICROSS_HEARTS_ADDRESS
	ldbc $05, :picrossHeartTiles
	call queueDmaTransfer
	call @loadLevel
	ld a,(picrossFrom)
	or a
	call nz,@findPlace
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	push af
	call z,@drawCursor
	pop af
	call nz,@lessonSprites
	jp fastFadeinFromWhite

=======
	jr nz,+
	call @drawCursor
	call @drawHearts
	jr ++
+
	call @lessonSprites
++
	jp fastFadeinFromWhite

; De retour de la liste des musiques : la chanson qui joue est la nôtre, on reprend où on en était
@backFromMusic:
	and $3f
	ld (hl),a
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(wActiveMusic)
	ld hl,w5BalladePicross+PICROSS_SONG
	ldi (hl),a
	cpl
	ld (hl),a
	ld a,(w5BalladePicross+PICROSS_BACK+1)
	ld (picrossLesson),a
	ld a,$01
	ld (picrossFrom),a
	jp @begin

; La case où l'on était ; dans la leçon, à Link de jouer (Zelda a déjà expliqué)
@findPlace:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(w5BalladePicross+PICROSS_BACK)
	ld (picrossCursor),a
	ld a,(picrossLesson)
	or a
	ret z
	ld a,$07
	ld (picrossMode),a
	ret

;;
; @param	a	Une musique (rien si elle joue déjà)
@playMusic:
	ld hl,wActiveMusic
	cp (hl)
	ret z
	ld (hl),a
	jp playSound

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
=======
	.dw @hit
	.dw @lost
	.dw @again
	.dw @toMusic
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

;;
; On joue
@play:
	call @drawCursor
<<<<<<< HEAD
=======
	; (la leçon : avec Zelda)
	ld a,(picrossLesson)
	or a
	call z,@drawHearts
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	ld c,a
<<<<<<< HEAD
	and BTN_START | BTN_SELECT
	jp nz,@close
=======
	bit BTN_BIT_START,c
	jp nz,@close
	bit BTN_BIT_SELECT,c
	jp nz,@askMusic
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld (hl),b
=======
	; (la leçon : @lessonRefuse s'en est chargé)
	ld a,(picrossLesson)
	or a
	jr nz,+
	ld a,b
	dec a
	jr nz,+
	call @isBlack
	jp z,@mistake
+
	call @setCell
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,b
	dec a
	ld a,SND_SELECTITEM
	jr z,+
	ld a,SND_MENU_MOVE
+
	push de
	call playSound
	pop de
<<<<<<< HEAD
	push de
	call @drawCell
	pop de
	call @drawClues
	call @copyMap
=======
	call @showCell
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
; Juste : un instant, puis le sprite
@solved:
=======
; @param	b	Ce qu'on met
; @param	e	... dans cette case (bc, de gardés)
@setCell:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld (hl),b
	ret

;;
; @param	e	Une case qui vient de changer : à l'écran, avec les chiffres de sa rangée et de sa colonne
@showCell:
	push de
	call @drawCell
	pop de
	call @drawClues
	jp @copyMap

;;
; @param	e	Une case
; @param[out]	zflag	nz : elle est noire dans la solution (bc, de gardés)
@isBlack:
	push bc
	ld a,e
	swap a
	and $0f
	add a
	add PICROSS_SOLUTION
	call @data
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld a,e
	and $0f
	jr z,+
-
	srl b
	rr c
	dec a
	jr nz,-
+
	bit 0,c
	pop bc
	ret

; --- Les fautes

; Noircir une case qui doit rester blanche : une croix à la place, et un cœur en moins
@mistake:
	ld b,$02
	call @setCell
	call @showCell

; Un cœur en moins
@loseHeart:
	ld a,$ff
	ld (picrossPaint),a
	ld a,$0b
	ld (picrossMode),a
	ld a,PICROSS_HIT_TIME
	ld (picrossTimer),a
	; (le fondu ne va pas tout à fait au bout : la couleur du fond est celle de maintenant)
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2FadingBgPalettes+6*8
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ROSE
	ld (hl),c
	inc l
	ld (hl),b
	call @lives
	dec (hl)
	ld a,SND_DAMAGE_LINK
	jr nz,+
	ld a,SND_LINK_DEAD
+
	jp playSound

;;
; @param[out]	a	Les cœurs qui restent
; @param[out]	hl	... où ils sont
@lives:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,PICROSS_LIVES
	ld a,(hl)
	ret

;;
; Les trois cœurs, en haut à gauche ; pendant le coup, celui qu'on perd clignote
@drawHearts:
	call @lives
	ld e,a
	ld a,(picrossMode)
	cp $0b
	jr nz,+
	ld a,(picrossTimer)
	bit 2,a
	jr z,+
	inc e
+
	ld d,$00
	ldbc 14, 1
-
	ld a,d
	cp e
	ld hl,picrossHeartSprite
	jr c,+
	ld hl,picrossHeartLostSprite
+
	push de
	push bc
	call addSpritesToOam_withOffset
	pop bc
	pop de
	ld a,c
	add $08
	ld c,a
	inc d
	ld a,d
	cp $03
	jr c,-
	ret

;;
; Un coup : l'écran tremble, le fond clignote en rouge ; puis (dans une vraie grille) Zelda surgit et râle
@hit:
	ld a,(picrossLesson)
	or a
	jr nz,@@withZelda
	ld a,(picrossTimer)
	cp PICROSS_HIT_ZELDA+1
	jr c,+
	call @drawCursor
	call @drawHearts
	jr ++
@@withZelda:
	call @drawCursor
+
	call @lessonSprites
++
	ld hl,picrossTimer
	dec (hl)
	jr z,@@over
	ld a,(hl)
	sub PICROSS_HIT_ZELDA
	jr c,@@scold
	jr z,@@enter
	ld e,a
	and $03
	ld hl,@@shake
	rst_addAToHl
	ld a,(hl)
	call @scroll
	bit 2,e
	ld bc,LESSON_HIT
	jr nz,@backColor
	jr @backRose

@@shake:
	.db $00 $03 $00 $fd

@@enter:
	; (a = 0)
	call @scroll
	call @backRose
	; (la leçon : elle est déjà là, elle le dit tout de suite)
	ld a,(picrossLesson)
	or a
	jr nz,@@over
	jp @zeldaIn

@@scold:
	ld a,(hl)
	bit 3,a
	ld a,LESSON_RALE
	jr z,+
	ld a,LESSON_GRONDE
+
	jp @lessonFace

@@over:
	call @lives
	or a
	jr z,+
	ld a,(picrossLesson)
	or a
	jp nz,@lessonScold
	ld (picrossMode),a
	jp @zeldaOut
+
	; le dernier : perdu
	ld (picrossFrom),a
	ld a,$0c
	ld (picrossMode),a
	ret

;;
; @param	a	De combien l'écran est décalé
@scroll:
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	ret

;;
; Le fond, comme avant le coup
@backRose:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ROSE
	ldi a,(hl)
	ld b,(hl)
	ld c,a

;;
; @param	bc	La couleur du fond
@backColor:
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2FadingBgPalettes+6*8
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,hDirtyBgPalettes
	set 6,(hl)
	ret

;;
; Zelda, par-dessus la grille : ce qu'il y a dessous est gardé plus à droite, hors de l'écran
@zeldaIn:
	ld b,$00
	call @underZelda
	ld de,lessonMap
	ldbc $00, LESSON_X
	ld hl,LESSON_H<<8|LESSON_W
	call @copyBoth
	ld a,LESSON_RALE
	call @drawFace
	jp @copyMap

; Elle s'en va
@zeldaOut:
	ld b,$01
	call @underZelda
	jp @copyMap

;;
; @param	b	0 : de l'écran vers la réserve ; 1 : l'inverse
@underZelda:
	ld hl,w4TileMap+LESSON_X
	call @@block
	ld hl,w4AttributeMap+LESSON_X
@@block:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld c,LESSON_H
--
	push bc
	push hl
	ld d,h
	ld a,l
	add 11
	ld e,a
	bit 0,b
	jr z,+
	ld a,l
	ld l,e
	ld e,a
+
	ld b,LESSON_W
	call copyMemory
	pop hl
	ld a,$20
	rst_addAToHl
	pop bc
	dec c
	jr nz,--
	ret

;;
; Perdu : elle le dit, puis on recommence
@lost:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	jp nz,@lessonAngry
	ld hl,picrossFrom
	ld a,(hl)
	or a
	jr nz,+
	inc (hl)
	ld c,<TX_5c98
	jp @lessonText
+
	ld hl,picrossMode
	inc (hl)
	ld a,LESSON_RALE
	call @lessonFace
	jp fastFadeoutToWhite

@again:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	; la leçon depuis le début, ou la même grille, vide
	ld hl,picrossLesson
	ld a,(hl)
	or a
	jr z,+
	ld (hl),$01
	jp @fresh
+
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	xor a
	ld (w5BalladePicross+PICROSS_SAVED),a
	jp @fresh

; --- Select : la liste des musiques

@askMusic:
	ld a,$0e
	ld (picrossMode),a
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

@toMusic:
	ld a,(picrossLesson)
	or a
	jr z,+
	call @lessonSprites
	jr ++
+
	call @drawHearts
++
	call @drawCursor
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_BACK
	ld a,(picrossCursor)
	ldi (hl),a
	ld a,(picrossLesson)
	ld (hl),a
	; (balladeVoyage.main passera la main à balladeMusiques.main, qui repart de zéro)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	set 7,(hl)
	xor a
	ld (wMenuActiveState),a
	ret

;;
; Juste : un instant, puis le sprite (ses couleurs, dans la palette de Zelda)
@solved:
	call @drawHearts
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld hl,picrossTimer
	dec (hl)
	ret nz
	dec hl
	inc (hl)
<<<<<<< HEAD
=======
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld a,PICROSS_COLORS
	call @data
	push hl
	ld de,w2TilesetBgPalettes+7*8
	ld b,$08
	call copyMemory
	pop hl
	ld de,w2FadingBgPalettes+7*8
	ld b,$08
	call copyMemory
	ld hl,hDirtyBgPalettes
	set 7,(hl)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	ld e,$06
=======
	ld e,$07
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	jr ++
@@name:
	; (ses 40 tuiles : banque 1)
	and $01
<<<<<<< HEAD
	ld a,$80
	jr z,+
	ld a,$80+20
=======
	ld a,LESSON_HINT
	jr z,+
	ld a,LESSON_HINT+20
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
+
	ld c,20
-
	ldi (hl),a
	inc a
	dec c
	jr nz,-
<<<<<<< HEAD
	ld e,$0d
=======
	ld e,$0e
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	jp @begin
=======
	jp @fresh
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

@close:
	xor a
	ld (wcbaa+1),a
<<<<<<< HEAD
=======
	; la musique de l'île
	ld a,(wActiveMusic2)
	call @playMusic
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
=======
	call @loadZelda
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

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
<<<<<<< HEAD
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

=======
	ld de,LESSON_HINT_ADDRESS+1
	ld b,39
	call queueDmaTransfer

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
=======
	ld l,PICROSS_LIVES
	ld (hl),$03
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld l,$00
	ld b,PICROSS_SAVED
	jp clearMemory

;;
<<<<<<< HEAD
=======
; Zelda (elle explique, ou elle râle) : ses tuiles ; et toutes les couleurs, dans les palettes « de base »
; (le fondu part de là)
@loadZelda:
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

	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,lessonTextPalette
	ld de,w2TilesetBgPalettes
	ld b,$08
	call copyMemory
	ld hl,picrossBgPalettes
	ld b,$20
	call copyMemory
	ld hl,lessonPalettes
	ld b,$18
	call copyMemory
	ld hl,picrossSpritePalette
	ld de,w2TilesetSprPalettes
	ld b,$08
	call copyMemory
	ld hl,lessonSpritePalettes
	ld b,$10
	call copyMemory
	ld hl,picrossHeartPalette
	ld b,$08
	jp copyMemory

;;
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
	ld a,$05
=======
	ld a,$06
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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
<<<<<<< HEAD
=======
	ld a,$05
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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

<<<<<<< HEAD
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
=======
; La fin de @loadLevel : l'aide, sa grille vide (sauf si on revient de la liste des musiques)
@lessonLoad:
	ld a,$05
	ld (picrossMode),a
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,(wActiveLanguage)
	or a
	ld hl,lessonHintFr
	jr nz,+
	ld hl,lessonHintEn
+
	ld de,LESSON_HINT_ADDRESS+1
	ldbc 79, :lessonHintFr
	call queueDmaTransfer
<<<<<<< HEAD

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

=======
	ld a,(picrossFrom)
	or a
	ret nz
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld b,$00
<<<<<<< HEAD
	jp clearMemory
=======
	call clearMemory
	ld a,$03
	ld (w5BalladeLecon+PICROSS_LIVES),a
	ret
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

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
<<<<<<< HEAD
	ld (hl),a
	ld hl,lessonFaces
	rst_addDoubleIndex
	ldi a,(hl)
	ld d,(hl)
	ld e,a
	ldbc LESSON_FACE_Y, LESSON_FACE_X
	ld hl,LESSON_FACE_H<<8|LESSON_FACE_W
	call @copyBoth
=======
	call @drawFace
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	; seulement ces rangées : la boîte de texte n'est pas dans notre carte
	ld hl,w4TileMap+LESSON_FACE_Y*$20
	ld de,$9800+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4TileMap
	call queueDmaTransfer
	ld hl,w4AttributeMap+LESSON_FACE_Y*$20
	ld de,$9801+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4AttributeMap
	jp queueDmaTransfer

<<<<<<< HEAD
=======
; (dans la carte seulement)
@drawFace:
	ld (picrossFace),a
	ld hl,lessonFaces
	rst_addDoubleIndex
	ldi a,(hl)
	ld d,(hl)
	ld e,a
	ldbc LESSON_FACE_Y, LESSON_FACE_X
	ld hl,LESSON_FACE_H<<8|LESSON_FACE_W
	jr @copyBoth

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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

<<<<<<< HEAD
=======
; Ce qui est en sprites : ses yeux, ses bijoux ; sa colère ; les cœurs
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@lessonSprites:
	ld a,(picrossFace)
	ld hl,lessonFaceSprites
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
<<<<<<< HEAD
	jp addSpritesToOam
=======
	call addSpritesToOam
	ld a,(picrossFace)
	cp LESSON_RALE
	jr z,+
	cp LESSON_GRONDE
	jr nz,++
+
	ld a,(wFrameCounter)
	and $08
	rrca
	rrca
	rrca
	add 4
	ld b,a
	ld c,LESSON_X*8+70
	ld hl,picrossAngerSprite
	call addSpritesToOam_withOffset
++
	jp @drawHearts
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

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
<<<<<<< HEAD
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
=======
	call @typing
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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

<<<<<<< HEAD
=======
;;
; @param[out]	c	(bit 3) ouvrir la bouche ? Seulement tant qu'une ligne s'écrit
@typing:
	ld hl,picrossTimer
	inc (hl)
	ld c,(hl)
	ld a,:w7TextDisplayState
	ld ($ff00+R_SVBK),a
	ld a,(w7TextDisplayState)
	; (2, 4 et $0a : une ligne s'écrit)
	cp $02
	ret z
	cp $04
	ret z
	cp $0a
	ret z
	ld c,$00
	ret

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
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

<<<<<<< HEAD
; Pas cette case, ou pas ce bouton
@lessonRefuse:
=======
;;
; Pas cette case, ou pas ce bouton ; noircir une case blanche coûte un cœur, comme dans les vraies grilles
; @param	b	Ce qu'on voulait poser
; @param	e	... où
@lessonRefuse:
	push bc
	push de
	ld a,LESSON_RALE
	call @lessonFace
	pop de
	pop bc
	ld a,b
	dec a
	jr nz,+
	call @isBlack
	jp z,@loseHeart
+
	ld a,SND_ERROR
	call playSound

; Elle râle
@lessonScold:
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,$ff
	ld (picrossPaint),a
	ld a,$09
	ld (picrossMode),a
<<<<<<< HEAD
	ld a,SND_ERROR
	call playSound
	ld a,LESSON_RALE
	call @lessonFace
=======
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	call @step
	inc hl
	ld c,(hl)
	jp @lessonText

@lessonWrong:
	call @lessonSprites
	call @drawCursor
	ld a,(wTextIsActive)
	or a
<<<<<<< HEAD
	ret nz
=======
	jr nz,@lessonAngry
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld (picrossTimer),a
	ld a,$07
	ld (picrossMode),a
	xor a
	jp @lessonFace

<<<<<<< HEAD
=======
; Elle gronde, tant que les lettres s'écrivent
@lessonAngry:
	call @typing
	bit 3,c
	ld a,LESSON_GRONDE
	jr nz,+
	ld a,LESSON_RALE
+
	jp @lessonFace

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@lessonLeave:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld (picrossLesson),a
<<<<<<< HEAD
	jp @begin
=======
	jp @fresh
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

.include "code/ages/balladePicrossData.s"
.include "code/ages/balladeLeconData.s"
