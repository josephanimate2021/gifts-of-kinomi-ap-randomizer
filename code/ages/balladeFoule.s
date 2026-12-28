; ==================================================================================================
; BALLADE: la salle secrète de l'île de Marine (5:ef), quand tout le monde y est (Denis, 28/12/2026) :
; les habitants des îles et les monstres du bestiaire, dans le décor (tools/make_foule.py : la salle,
; ses dessins, qui est où) ; Marine, Zelda et Tarkin en vrai, animés, à coté de la porte. La première fois,
; l'acclamation : « BRAVO! 100 %! ».
; ==================================================================================================

.include "code/ages/balladeFouleData.s"

; wBalladeTerrierTmp, ici : 1 pendant l'acclamation (Marine, Zelda et Tarkin sautent de joie)

;;
; La foule ($4c, invisible) : chacun parle (l'objet se met tout seul sur la case devant Link : c'est à
; lui que A s'adresse), et l'acclamation. var30 son temps ; var34 celui qui est devant Link ; var35
; l'attente avant la salve de bravos suivante
crowd:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr z,@init
	dec a
	jr z,@wait
	dec a
	jr z,@party
	jp crowdTalk

@init:
	ld (wBalladeTerrierTmp),a
	call interactionSetAlwaysUpdateBit
	ld l,Interaction.state
	inc (hl)
	ld l,Interaction.collisionRadiusY
	ld a,$08
	ldi (hl),a
	ld (hl),a
	ld l,Interaction.var30
	ld (hl),20
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_ITEM
	ret z
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ret

; Link arrive (la porte tourne : door)
@wait:
	ld a,(wPaletteThread_mode)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	ret nz
	ld l,Interaction.state
	inc (hl)
	ld l,Interaction.var35
	ld (hl),$01
	ld hl,wGroup5RoomFlags+$ef
	set ROOMFLAG_BIT_ITEM,(hl)
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld (wBalladeTerrierTmp),a
	ld a,MUS_GET_ESSENCE
	jp playSound

; L'acclamation : les bravos (une salve après l'autre), puis le texte ; elle dure au moins 4 secondes
@party:
	ld h,d
	ld l,Interaction.var35
	dec (hl)
	jr nz,+
	ld (hl),200
	ld a,SND_BALLADE_BRAVO
	call playSound
	ld h,d
+
	ld l,Interaction.var30
	ld a,(hl)
	cp 250
	jr z,+
	inc (hl)
+
	cp 80
	ld bc,TX_5c5b
	jp z,showText
	cp 240
	ret c
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (wBalladeTerrierTmp),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld l,Interaction.state
	inc (hl)
	; la musique de la salle revient
	ld a,(wActiveMusic2)
	ld (wActiveMusic),a
	jp playSound

;;
; Qui est devant Link ? L'objet y va ; A : il parle
crowdTalk:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	jr z,+
	xor a
	ld (de),a
	ld e,Interaction.var34
	ld a,(de)
	add <TX_5c60
	ld c,a
	ld b,>TX_5c60
	jp showText
+
	ld a,(w1Link.direction)
	and $03
	ld hl,@offsets
	rst_addDoubleIndex
	ld a,(w1Link.yh)
	add (hl)
	and $f0
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	swap a
	and $0f
	or b
	ld b,a
	ld hl,fouleCells-1
-
	inc hl
	ldi a,(hl)
	cp $ff
	jr z,@nobody
	cp b
	jr nz,-
	ld a,(hl)
	ld e,Interaction.var34
	ld (de),a
	ld a,b
	ld l,Interaction.yh
	jr +
@nobody:
	xor a
+
	ld b,a
	ld h,d
	ld l,Interaction.yh
	and $f0
	add $08
	ldi (hl),a
	inc l
	ld a,b
	swap a
	and $f0
	add $08
	ld (hl),a
	ret

; (les mêmes que linkInteractWithAButtonSensitiveObjects)
@offsets:
	.db $f6 $00
	.db $00 $0a
	.db $0a $00
	.db $00 $f6

;;
; Marine ($30), Zelda ($31) et Tarkin ($32), à coté de la porte
friend:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call interactionInitGraphics
	call interactionIncState
	ld l,Interaction.collisionRadiusY
	ld a,$06
	ldi (hl),a
	ld (hl),a
	call interactionSetAlwaysUpdateBit
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	ld a,PALH_ZELDA
	call loadPaletteHeader
	jp objectSetVisiblec2

@run:
	call objectPreventLinkFromPassing
	; elle saute de joie, chacun son élan
	ld c,$20
	call objectUpdateSpeedZ_paramC
	jr nz,@look
	ld a,(wBalladeTerrierTmp)
	or a
	jr z,@look
	ld e,Interaction.subid
	ld a,(de)
	sub $30
	add a
	ld hl,@jumps
	rst_addAToHl
	ldi a,(hl)
	ld e,Interaction.speedZ
	ld (de),a
	inc e
	ld a,(hl)
	ld (de),a

@look:
	; ils regardent Link, où qu'il soit (0 de face, 1 de dos, 2-3 de profil), en piétinant : les deux
	; images du profil, ou la même, retournée
	ld hl,w1Link.yh
	ldi a,(hl)
	ld b,a
	inc l
	ld c,(hl)
	ld h,d
	ld l,Interaction.yh
	ld a,b
	sub (hl)
	ld b,a			; b = Link au-dessus (négatif) ou en dessous
	ld l,Interaction.xh
	ld a,c
	sub (hl)
	ld c,a			; c = Link à gauche (négatif) ou à droite
	bit 7,a
	jr z,+
	cpl
	inc a
+
	ld e,a
	ld a,b
	bit 7,a
	jr z,+
	cpl
	inc a
+
	cp e
	; e = le pas (0 ou 1), plus vite pendant l'acclamation
	ld e,$10
	ld a,(wBalladeTerrierTmp)
	jr nc,@vertical
	or a
	jr z,+
	ld e,$08
+
	ld a,(wFrameCounter)
	and e
	ld b,$02
	jr z,+
	inc b
+
	ld a,c
	rlca
	and $01
	xor $01
	ld c,a
	jr @show
@vertical:
	or a
	jr z,+
	ld e,$08
+
	ld a,(wFrameCounter)
	and e
	ld c,$00
	jr z,+
	inc c
+
	ld a,b
	rlca
	and $01
	ld b,a
@show:
	call friendShow

@talk:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld e,Interaction.subid
	ld a,(de)
	add <TX_5c5c-$30
	ld c,a
	ld b,>TX_5c5c
	jp showText

@jumps:
	.dw -$1c0, -$160, -$190

;;
; Montre l'image b, retournée si c = 1 (comme balladeFin.humanShow : var3e, var3f)
friendShow:
	ld a,b
	add a
	add a
	ld h,d
	ld l,Interaction.var3e
	ld b,(hl)
	ld (hl),a
	sub b
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ld l,Interaction.var3f
	ld a,(hl)
	cp c
	ret z
	ld (hl),c
	ld a,c
	or a
	jr z,+
	ld a,$05
+
	jp interactionSetAnimation

;;
; La porte à sens unique de la salle secrète ($48, balladeObjects.easterMirror), dans le mur du bas, à
; droite (Denis) : Link arrive, la porte tourne ; il la pousse (bas) : elle tourne, et le ramène chez
; Marine. Le miroir de Marine, la tête en bas. var30 le temps ; var32 l'image montrée
door:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @arrive
	.dw @idle
	.dw @leave

@init:
	call interactionInitGraphics
	call interactionIncState
	ld l,Interaction.oamFlags
	set 6,(hl)
	ld l,Interaction.oamFlagsBackup
	set 6,(hl)
	ld a,PALH_TERRIER
	call loadPaletteHeader
	ld a,$14
	call doorPose
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call objectSetVisible82
	; (jusqu'à ce que la porte ait tourné, on ne voit pas Link)
@hideLink:
	ld hl,w1Link.visible
	res 7,(hl)
	ret

@arrive:
	call @hideLink
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	inc (hl)
	cp 16
	ret c
	ld a,SND_SWORDSPIN
	call z,playSound
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	sub 17
	cp 5*8
	jr c,@turn
	ld (hl),$00
	ld l,Interaction.state
	inc (hl)
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld (w1Link.direction),a
	ld hl,w1Link.visible
	set 7,(hl)
	ret

@turn:
	rrca
	rrca
	rrca
	and $07
	ld hl,@poses
	rst_addAToHl
	ld a,(hl)
	jp doorPose

@poses:
	.db $0c $10 $00 $10 $14

; Link juste au-dessus, tourné vers le bas, qui pousse un moment
@idle:
	ld h,d
	ld a,(w1Link.direction)
	cp DIR_DOWN
	jr nz,@reset
	ld a,(wGameKeysPressed)
	and BTN_DOWN
	jr z,@reset
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	add $08
	cp $11
	jr nc,@reset
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld b,a
	ld a,(hl)
	sub b
	cp $18
	jr nc,@reset
	ld l,Interaction.var30
	inc (hl)
	ld a,(hl)
	cp 30
	ret c
	ld (hl),$00
	ld l,Interaction.state
	inc (hl)
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call @hideLink
	ld a,SND_SWORDSPIN
	jp playSound
@reset:
	ld l,Interaction.var30
	ld (hl),$00
	ret

@leave:
	call @hideLink
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	inc (hl)
	cp 5*8
	jr c,@turn
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld (wWarpTransition),a
	ld hl,w1Link.visible
	set 7,(hl)
	ld a,$83		; chez Marine (3:2a), devant le miroir
	ld (wWarpDestGroup),a
	ld a,$2a
	ld (wWarpDestRoom),a
	ld a,$26
	ld (wWarpDestPos),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,SND_ENERGYTHING
	call playSound
	jp interactionDelete

;;
; L'image A (4 x la pose), en relatif (balladeObjects.easterMirror)
doorPose:
	ld h,d
	ld l,Interaction.var32
	ld b,(hl)
	ld (hl),a
	sub b
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret
