; ==================================================================================================
<<<<<<< HEAD
; BALLADE: la salle secrète de l'île de Marine (5:ef) : la veillée sur la plage (Denis, 28/12/2026). Le
=======
; BALLADE: la salle secrète de l'île de Marine (5:ef) : la veillée sur la plage. Le
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; soleil se couche, un feu de camp, tous les habitants autour, peints dans le décor (tools/make_foule.py :
; la salle, qui est où) ; Marine, Zelda et Tarkin en vrai, au bord de l'eau. La première fois :
; Link va s'asseoir près du feu, l'acclamation (« BRAVO! 100 %! »), puis les trois racontent l'histoire de
; Soaresden, et le dernier mot. Ensuite on parle à tout le monde ; Marine pose sa question (« Comme tu
; as ma bague... ») : non, elle blague ; oui, le second générique (cutscenes/generique.s), la vraie fin.
; ==================================================================================================

.include "code/ages/balladeFouleData.s"

; wBalladeTerrierTmp, ici : ce que font Marine, Zelda et Tarkin
.define FOULE_JUMP	$01	; l'acclamation : ils sautent de joie, tous les trois, sans arrêt
				; $30-$32 (le subid de celui qui prend la parole) : un seul bond
.define FOULE_ASK	$80	; on a parlé à Marine : la question
; Dans les listes de répliques (tellLines), au lieu de celui qui parle
.define TELL_ERASE	$02	; la musique du Veilleur Creux (un boss), l'écran tremble
.define TELL_MUSIC	$03	; la musique revient
.define TELL_CHEER	$04	; tout le monde applaudit et saute
.define TELL_NOBODY	$05
; Où Link s'assied, près du feu ; ce que la caméra regarde pendant l'histoire : le soleil
.define FOULE_SEAT_Y	$78
.define FOULE_SEAT_X	$78
.define FOULE_VIEW_Y	$40

;;
; La foule ($4c, invisible) : chacun parle (l'objet se met tout seul sur la case devant Link : c'est à
; lui que A s'adresse), et toute la scène. var30 son temps ; var31 la réplique ; var34 celui qui est
; devant Link ; var35 l'attente avant la salve de bravos suivante
crowd:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @wait
	.dw @walk
	.dw @pan
	.dw @party
	.dw @story
	.dw @after
	.dw crowdTalk
	.dw @answer
	.dw @no
	.dw @yes
	.dw @end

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
	ld a,$07
	jp @setState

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
	ld a,$01
	ld (wMenuDisabled),a
	; il marche tout seul (wSimulatedInputValue, tenu : le bit 7)
	ld a,$ff
	ld (wUseSimulatedInput),a
	jp interactionIncState

; ... vers la gauche, puis vers le haut, jusqu'au feu
@walk:
	ld b,BTN_LEFT
	ld a,(w1Link.xh)
	cp FOULE_SEAT_X+1
	jr nc,+
	ld b,BTN_UP
	ld a,(w1Link.yh)
	cp FOULE_SEAT_Y+1
	jr nc,+
	xor a
	ld (wSimulatedInputValue),a
	ld (wUseSimulatedInput),a
	ld (w1Link.direction),a
	call @freeze
	; la caméra monte vers le soleil
	ld h,d
	ld l,Interaction.yh
	ld (hl),FOULE_VIEW_Y
	ld l,Interaction.xh
	ld (hl),FOULE_SEAT_X
	call setCameraFocusedObject
	ld h,d
	ld l,Interaction.var30
	ld (hl),70
	jp interactionIncState
+
	ld a,b
	ld (wSimulatedInputValue),a
	ret

@pan:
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
	ld a,FOULE_JUMP
	ld (wBalladeTerrierTmp),a
	ld a,MUS_GET_ESSENCE
	jp playSound

; L'acclamation : les bravos (une salve après l'autre), puis le texte ; elle dure au moins 4 secondes
@party:
	call @cheer
	cp 80
	ld bc,TX_5c5b
	jp z,showText
	cp 240
	ret c
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (wBalladeTerrierTmp),a
	call @roomMusic
	call @startLines
	jp interactionIncState

<<<<<<< HEAD
; L'histoire de Soaresden, racontée par les trois ; puis le dernier mot
=======
; L'histoire, racontée par les trois ; puis le dernier mot
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@story:
	ld hl,storyLines
	call tellLines
	ret nz
	; plus rien à voir (TX_5c72)... Zelda : et mes picross ? (TX_5c73)
	ld a,$30
	ld (wBalladeTerrierTmp),a
	call interactionIncState
	call picrossRemaining
	ld bc,TX_5c72
	jp nc,showText
	inc c
	jp showText

; Le dernier mot est dit : Link bouge
@after:
	ld a,(wTextIsActive)
	or a
	ret nz
	call setCameraFocusedObjectToLink
@free:
	xor a
	ld (wBalladeTerrierTmp),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld e,Interaction.pressedAButton
	ld (de),a
	ld h,d
	ld l,Interaction.yh
	ld (hl),$08
	ld l,Interaction.xh
	ld (hl),$08
	ld a,$07
@setState:
	ld e,Interaction.state
	ld (de),a
	ret

; Marine a posé sa question
@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	call @startLines
	call interactionIncState
	ld a,(wSelectedTextOption)
	or a
	ret nz
	; oui
	ld a,$0a
	jr @setState

<<<<<<< HEAD
; Non : « Tu blagues, en vrai ?! » (Denis). Elle menace d'effacer la sauvegarde (RIEN n'y touche), et avoue
=======
; Non : « Tu blagues, en vrai ?! ». Elle menace d'effacer la sauvegarde (RIEN n'y touche), et avoue
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@no:
	ld hl,noLines
	call tellLines
	ret nz
	jr @free

@yes:
	ld hl,yesLines
	call tellLines
	ret nz
	ld h,d
	ld l,Interaction.var30
	ld (hl),$00
	ld l,Interaction.var35
	ld (hl),200
	jp interactionIncState

; Encore un peu de bravos, et le second générique ; il ramène Link ici, à la même place
@end:
	call @cheer
	cp 100
	ret c
	ld a,(w1Link.yh)
	and $f0
	ld b,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or b
	ld (wTmpcbbf),a
	xor a
	ld (wBalladeTerrierTmp),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,CUTSCENE_BALLADE_GENERIQUE
	ld (wCutsceneTrigger),a
	jp interactionDelete

;;
; Une salve de bravos toutes les 200 images
; @param[out]	a	Le temps passé (var30), 250 au plus
@cheer:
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
	ret z
	inc (hl)
	ret

@freeze:
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ret

@startLines:
	ld h,d
	ld l,Interaction.var30
	ld (hl),20
	inc l
	ld (hl),$00
	ret

; La musique de la salle revient
@roomMusic:
	ld a,(wActiveMusic2)
	ld (wActiveMusic),a
	jp playSound

;;
; Une liste de répliques, l'une après l'autre : qui parle (il fait un petit bond ; ou un TELL_), et
; l'octet bas du texte (le groupe $5c ; $00 : aucun). $00 : la fin
; @param	hl	La liste
; @param[out]	zflag	Tout est dit
tellLines:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	dec a
	ld (de),a
	ret nz
	ld a,12
	ld (de),a
	inc e
	ld a,(de)		; var31
	rst_addDoubleIndex
	ld a,(hl)
	or a
	ret z
	ld a,(de)
	inc a
	ld (de),a
	ldi a,(hl)
	ld c,(hl)
	cp TELL_NOBODY
	jr z,@say
	jr nc,@hop
	push bc
	cp TELL_MUSIC
	jr z,@music
	jr nc,@cheer
<<<<<<< HEAD
	; l'écran tremble, une musique de boss (Denis)
=======
	; l'écran tremble, une musique de boss
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,60
	ld (wScreenShakeCounterY),a
	ld a,MUS_BALLADE_VEILLEUR
	call playSound
	ld a,SND_RUMBLE2
	call playSound
	ld e,Interaction.var30
	ld a,70
	ld (de),a
	jr @popSay
@music:
	call crowd@roomMusic
	jr @popSay
@cheer:
	ld a,FOULE_JUMP
	ld (wBalladeTerrierTmp),a
	ld a,SND_BALLADE_BRAVO
	call playSound
	ld a,MUS_GET_ESSENCE
	call playSound
@popSay:
	pop bc
	jr @say
@hop:
	ld (wBalladeTerrierTmp),a
@say:
	ld a,c
	or a
	jr z,+
	ld b,>TX_5c00
	call showText
+
	or d			; (nz : ce n'est pas fini)
	ret

storyLines:
	.db $30, <TX_5c75
	.db $31, <TX_5c76
	.db $32, <TX_5c77
	.db $31, <TX_5c78
	.db $30, <TX_5c79
	.db $32, <TX_5c7a
	.db $31, <TX_5c7b
	.db $30, <TX_5c7c
	.db $32, <TX_5c7d
	.db $30, <TX_5c7e
	.db $31, <TX_5c7f
	.db $32, <TX_5c80
	.db $31, <TX_5c81
	.db $30, <TX_5c82
	.db $00
noLines:
	.db $30, <TX_5c83
	.db $30, <TX_5c84
	.db TELL_ERASE, $00
	.db TELL_NOBODY, <TX_5c85
	.db TELL_MUSIC, $00
	.db $30, <TX_5c86
	.db $30, <TX_5c87
	.db $30, <TX_5c88
	.db $30, <TX_5c89
	.db $31, <TX_5c8a
	.db $00
yesLines:
	.db $30, <TX_5c8b
	.db TELL_CHEER, <TX_5c8c
	.db $00

;;
; Les picross qui restent à finir : cf s'il y en a, leur nombre pour le texte (\num1)
picrossRemaining:
	ld a,(wBalladePicross)
	ld b,a
	ld a,20
	sub b
	jr z,+
	jr c,+
	call hexToDec		; c les dizaines, a les unités
	swap c
	or c
	ld (wTextNumberSubstitution),a
	xor a
	ld (wTextNumberSubstitution+1),a
	scf
	ret
+
	xor a
	ret

;;
; Qui est devant Link ? L'objet y va ; A : il parle
crowdTalk:
	ld a,(wBalladeTerrierTmp)
	cp FOULE_ASK
	jr nz,+
	xor a
	ld (wBalladeTerrierTmp),a
	ld a,$08
	ld (de),a
	call crowd@freeze
	ld bc,TX_5c5c
	jp showText
+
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
; Marine ($30), Zelda ($31) et Tarkin ($32), au bord de l'eau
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
	cp FOULE_JUMP
	jr z,+
	; un seul bond : celui qui prend la parole
	ld b,a
	ld e,Interaction.subid
	ld a,(de)
	cp b
	jr nz,@look
	xor a
	ld (wBalladeTerrierTmp),a
+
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
	push af
	ld a,(wBalladeTerrierTmp)
	cp FOULE_JUMP
	ld a,$01
	jr z,+
	dec a
+
	ld e,a			; e = 1 : l'acclamation
	pop af
	ld a,e
	ld e,$10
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
	cp $30
	jr nz,+
	; Marine : sa question (crowd)
	ld a,FOULE_ASK
	ld (wBalladeTerrierTmp),a
	ret
+
	ld bc,TX_5c5e
	cp $32
	jp z,showText
	; Zelda : elle n'oublie pas ses picross
	call picrossRemaining
	ld bc,TX_5c5d
	jp nc,showText
	ld c,<TX_5c74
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
; Le feu de camp ($33) : la flamme se retourne
campfire:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	call objectSetVisible83
+
	ld a,(wFrameCounter)
	and $07
	ret nz
	ld a,(wFrameCounter)
	rrca
	rrca
	rrca
	and $01
	ld c,a
	ld b,$00
	jp friendShow

;;
; La porte tournante de la salle secrète ($48, balladeObjects.easterMirror), dans la palissade, en bas à
<<<<<<< HEAD
; droite (Denis) : Link arrive, la porte tourne ; il la pousse (bas) : elle tourne, et le ramène chez
=======
; droite : Link arrive, la porte tourne ; il la pousse (bas) : elle tourne, et le ramène chez
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; Marine. var30 le temps ; var32 l'image montrée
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
	ld a,PALH_TERRIER
	call loadPaletteHeader
	ld a,$18
	call doorPose
	call objectSetVisible82
	; (le retour du second générique : Link n'est pas à la porte, elle ne tourne pas)
	ld a,(w1Link.yh)
	cp $90
	jr nc,+
	ld h,d
	ld l,Interaction.state
	inc (hl)
	ret
+
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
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
	ld a,$18
	call doorPose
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
	.db $0c $14 $14 $10 $0c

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
