; ==================================================================================================
; BALLADE: la liste des musiques, en plein écran (Denis : « à la fin du jeu, un sound test, où on a les
; musiques qu'on a composées, sur l'île de Marine » ; « c'est Zelda qui doit nous dire si on veut
; écouter de la musique »). Zelda, en visite (balladeFin.zeldaVisit), l'ouvre : c'est le menu de voyage
; (MENU_BALLADE_VOYAGE ; la banque 2 est pleine) qui passe la main ici quand l'objet est elle.
; Haut / Bas : l'air ; Gauche / Droite : huit d'un coup ; A : écouter ; B, Start ou Select : retour sur
; l'île, et la chanson continue (Denis : « quand on fait B, on puisse retourner sur l'île et écouter la
; chanson ») : wBalladeSong remplace la musique de l'île, dehors et chez Marine (roomMusic), jusqu'à ce
; qu'on reprenne le bateau, ou qu'on choisisse la Ballade de la Mouette (celle de l'île).
;
; Les 32 noms ne tiennent pas ensemble en mémoire vidéo : huit places de 32 tuiles (banque 1), l'air n
; va dans la place n modulo 8. Une seule chose par image : la carte, ou deux noms (1 Ko). Un nom pas
; encore copié est une ligne vide : jamais une place à l'écran pendant qu'on la remplit.
; Les images, les numéros : tools/make_musiques.py (balladeMusiques{Data,Gfx,Fr,En}.s).
; ==================================================================================================
.define musicCursor wMenuUnionStart	; l'air choisi (0-31)
.define musicScroll wMenuUnionStart+1	; le premier air à l'écran (0-24)
.define musicPlaying wMenuUnionStart+2	; l'air qu'on écoute ; $ff : aucun de la liste
.define musicDirty wMenuUnionStart+3	; la carte est à refaire
.define musicSlots wMenuUnionStart+4	; (8 octets) l'air dans chaque place ; $ff : rien
.define musicRow wMenuUnionStart+12	; la ligne qu'on dessine

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@run

	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
	ld hl,musicSlots
	ld b,$08
	ld a,$ff
-
	ldi (hl),a
	dec b
	jr nz,-
	; l'air de l'île est peut-être dans la liste
	ld a,(wActiveMusic)
	ld c,a
	ld hl,musicNumbers
	ld b,$00
-
	ldi a,(hl)
	cp c
	jr z,+
	inc b
	ld a,b
	cp MUSIC_COUNT
	jr c,-
	ld b,$ff
+
	ld a,b
	ld (musicPlaying),a

	call disableLcd
	ld hl,musicSprites
	ld de,$8000
	ldbc MUSIC_SPRITE_BLOCKS-1, :musicSprites
	call queueDmaTransfer
	ld hl,musicTitleFr
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld hl,musicTitleEn
+
	ld de,$8800
	ldbc MUSIC_TITLE_BLOCKS-1, :musicTitleFr
	call queueDmaTransfer
-
	call @loadName
	jr nz,-
	call @drawMap
	call @loadPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld hl,wMenuActiveState
	inc (hl)
	call @drawSprites
	jp fastFadeinFromWhite

@run:
	call @drawSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	; la carte, ou deux noms qui manquent (puis la carte, qui les montre)
	ld hl,musicDirty
	ld a,(hl)
	or a
	jr z,+
	ld (hl),$00
	call @drawMap
	jr @input
+
	call @loadName
	jr z,@input
	call @loadName
	ld a,$01
	ld (musicDirty),a

@input:
	call getInputWithAutofire
	ld c,a
	and BTN_B | BTN_START | BTN_SELECT
	jr nz,@close
	bit BTN_BIT_A,c
	jr nz,@play
	ld a,(musicCursor)
	bit BTN_BIT_DOWN,c
	jr nz,@down
	bit BTN_BIT_UP,c
	jr nz,@up
	bit BTN_BIT_RIGHT,c
	jr nz,@right
	bit BTN_BIT_LEFT,c
	ret z
	; Gauche : huit plus haut
	sub $08
	jr nc,@move
	xor a
	jr @move
@right:
	add $08
	cp MUSIC_COUNT
	jr c,@move
	ld a,MUSIC_COUNT-1
	jr @move
@down:
	inc a
	cp MUSIC_COUNT
	jr c,@move
	xor a
	jr @move
@up:
	sub $01
	jr nc,@move
	ld a,MUSIC_COUNT-1
@move:
	ld hl,musicCursor
	cp (hl)
	ret z
	ldi (hl),a
	; la liste suit
	cp (hl)
	jr nc,+
	ld (hl),a
+
	sub $07
	jr c,+
	cp (hl)
	jr c,+
	ld (hl),a
+
	ld a,$01
	ld (musicDirty),a
	ld a,SND_MENU_MOVE
	jp playSound

@play:
	ld a,$01
	ld (musicDirty),a
	ld a,(musicCursor)
	ld (musicPlaying),a
	ld hl,musicNumbers
	rst_addAToHl
	ld a,(hl)
	ld (wBalladeSong),a
	ld (wActiveMusic2),a
	ld (wActiveMusic),a
	jp playSound

@close:
	xor a
	ld (wcbaa+1),a
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; L'air d'une ligne, et sa place
; @param	c	La ligne (0-7)
; @param[out]	b	L'air
; @param[out]	a	Sa place (0-7)
; @param[out]	hl	Ce qu'il y a dans cette place
@getRow:
	ld a,(musicScroll)
	add c
	ld b,a
	and $07
	ld hl,musicSlots
	rst_addAToHl
	ld a,b
	and $07
	ret

;;
; Copier le premier nom qui manque
; @param[out]	zflag	Il n'en manque pas
@loadName:
	ld c,$00
-
	call @getRow
	ld a,(hl)
	cp b
	jr nz,@@load
	inc c
	ld a,c
	cp $08
	jr c,-
	xor a
	ret
@@load:
	ld (hl),b
	; la place : $8800 + place * 512, banque 1
	ld a,b
	and $07
	add a
	add $88
	ld d,a
	ld e,$01
	; le nom : l'air * 512
	ld a,b
	add a
	ld b,a
	ld a,(wActiveLanguage)
	or a
	ld hl,musicNamesFr
	ld c,:musicNamesFr
	jr nz,+
	ld hl,musicNamesEn
	ld c,:musicNamesEn
+
	ld a,h
	add b
	ld h,a
	ld b,$1f
	call queueDmaTransfer
	or d
	ret

;;
; La carte (w4TileMap) et les palettes (w4AttributeMap), puis à l'écran
@drawMap:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,musicTitleMapFr
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld hl,musicTitleMapEn
+
	ld de,w4TileMap
	ld b,20
	call copyMemory
	ld de,w4TileMap+$20
	ld b,20
	call copyMemory
	ld hl,w4AttributeMap
	ld b,$40
	call clearMemory
	xor a
	ld (musicRow),a

@@line:
	ld a,(musicRow)
	ld c,a
	call @getRow
	; e la 1re tuile du nom, d le pas, c la banque ; un nom pas encore copié : une ligne vide
	swap a
	add a
	xor $80
	ld e,a
	ld d,$01
	ld c,$08
	ld a,(hl)
	cp b
	jr z,+
	ld de,MUSIC_BLANK
	ld c,d
+
	; b la palette : l'air choisi, celui qu'on écoute, les autres
	ld a,(musicCursor)
	cp b
	ld a,$02
	jr z,+
	ld a,(musicPlaying)
	cp b
	ld a,$03
	jr z,+
	ld a,$01
+
	ld b,a
	; la place de la ligne : deux rangées de 32 cases, après les deux du titre
	ld a,(musicRow)
	inc a
	swap a
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	push de
	push hl
	ld de,w4AttributeMap
	add hl,de
	call @@attributes
	call @@attributes
	pop hl
	ld de,w4TileMap
	add hl,de
	pop de
	call @@tiles
	call @@tiles
	ld hl,musicRow
	inc (hl)
	ld a,(hl)
	cp $08
	jr c,@@line
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

; Une rangée : quatre cases (le dessin), puis le nom
@@attributes:
	ld e,$04
	ld a,b
-
	ldi (hl),a
	dec e
	jr nz,-
	ld e,28
	or c
-
	ldi (hl),a
	dec e
	jr nz,-
	ret

@@tiles:
	ld b,$04
	ld a,MUSIC_BLANK
-
	ldi (hl),a
	dec b
	jr nz,-
	ld b,16
-
	ld a,e
	ldi (hl),a
	add d
	ld e,a
	dec b
	jr nz,-
	ld a,12
	rst_addAToHl
	ret

;;
; Le cadre de l'air choisi (devant tout : le premier), la note qui danse devant l'air qu'on écoute, les
; flèches s'il y en a d'autres plus haut ou plus bas, les dessins (celui de l'air choisi saute)
@drawSprites:
	ld a,(musicScroll)
	ld b,a
	ld a,(musicCursor)
	sub b
	inc a
	swap a
	ld b,a
	ld hl,music_cadre
	call @@put
	ld a,(musicPlaying)
	ld hl,musicScroll
	sub (hl)
	cp $08
	jr nc,+
	inc a
	swap a
	ld b,a
	call @@hop
	ld hl,music_note
	call @@put
+
	ld a,(wFrameCounter)
	and $20
	jr z,@@icons
	ld a,(musicScroll)
	or a
	ld b,$10
	ld hl,music_haut
	call nz,@@put
	ld a,(musicScroll)
	cp MUSIC_COUNT-8
	ld b,$80
	ld hl,music_bas
	call c,@@put

@@icons:
	ld c,$00
-
	push bc
	ld a,c
	inc a
	swap a
	ld b,a		; y = la ligne * 16
	ld a,(musicScroll)
	add c
	ld c,a
	ld a,(musicCursor)
	cp c
	call z,@@hop
	ld a,c
	ld hl,musicIcons
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	call @@put
	pop bc
	inc c
	ld a,c
	cp $08
	jr c,-
	ret

@@hop:
	ld a,(wFrameCounter)
	rrca
	rrca
	and $07
	ld hl,@hopHeights
	rst_addAToHl
	ld a,b
	sub (hl)
	ld b,a
	ret

@@put:
	push bc
	ld c,$00
	call addSpritesToOam_withOffset
	pop bc
	ret

@hopHeights:
	.db 0 1 2 2 2 1 0 0

;;
; Les couleurs, dans les palettes « de base » (le fondu part de là)
@loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,musicBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$20
	call copyMemory
	ld hl,musicSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$40
	jp copyMemory

;;
; La musique d'une salle (bank1.s checkPlayRoomMusic) : sur l'île de Marine (les seules salles qui ont la
; Ballade), celle qu'on a choisie ; dehors ailleurs, on est parti : plus rien de choisi
roomMusic:
	ld a,(wActiveMusic2)
	cp MUS_BALLADE_THEME
	jr z,@island
	ld a,(wActiveGroup)
	dec a
	ret nz
	ld (wBalladeSong),a
	ret
@island:
	ld a,(wBalladeSong)
	or a
	ret z
	cp $4c
	ret nc
	ld (wActiveMusic2),a
	ret

.include "code/ages/balladeMusiquesData.s"
