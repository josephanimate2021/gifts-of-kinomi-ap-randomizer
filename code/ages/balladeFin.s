; ==================================================================================================
<<<<<<< HEAD
; BALLADE: la fin du jeu et l'après-jeu (INTERAC_BALLADE_CREUSE $10-$18). Voir story/iles.md, « La
; fin » : à raconter simplement.
=======
; BALLADE: la fin du jeu et l'après-jeu (INTERAC_BALLADE_CREUSE $10-$18).
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
;
; 1. En haut de la Tour Sans-Nuit (5:c7), Ganon battu après l'Insomnis ($10) : Zelda apparaît, en
;    rêve ($11).
;    Depuis que Link a disparu en mer, elle ne dort plus ; l'Insomnis se nourrissait de son
;    inquiétude. Marine comprend, et lui chante sa chanson complète (le huitième couplet), comme une
;    berceuse ; Zelda lui répond avec la sienne, elles chantent ensemble, et leur chant rend Marine
;    humaine. Zelda s'endort. Fondu : la plage du réveil (1:aa).
; 2. L'épilogue ($12, sur la plage du réveil, wBalladeEpilogue = 1) : cette nuit-là, tout
;    l'archipel s'est endormi ; au matin, Marine est encore humaine, en plein jour ($13). Elle reste : elle a
;    son île, le Nid de la Mouette, près de son père. Le générique qui défile
;    (CUTSCENE_BALLADE_GENERIQUE), puis le jeu continue (GLOBALFLAG_BALLADE_FIN).
; 3. L'après-jeu, sur l'île de Marine (1:5b-6c) : Marine ($14 : le volley, parler), le coquillage
;    qui appelle Zelda ($15), le volley contre Marine ($16 le terrain, $17 le ballon, $18 Marine).
; ==================================================================================================


;;
; Link au milieu de la salle de Ganon (5:c7), tourné vers le haut ; l'écran avec lui
centerLink:
	push de
	ld hl,w1Link.yh
	ld (hl),$58
	ld l,<w1Link.xh
	ld (hl),$78
	ld l,<w1Link.direction
	ld (hl),DIR_UP
	call resetCamera
	pop de
	ret

;;
; La fin, en haut de la tour ($10). Zelda apparaît sur sa berceuse (MUS_BALLADE_BERCEUSE) ; puis le
<<<<<<< HEAD
; duo (MUS_BALLADE_DUO, music/duo.txt ; Denis : « fais en sorte que ce soit les deux qui chantent qui
; fait que Marine redevient humaine ; tu la fais chanter en mouette puis en humaine, et les deux
; finissent par chanter ensemble ») : la scène suit la musique à l'image près (@duoMoments).
=======
; duo (MUS_BALLADE_DUO, music/duo.txt) :
; la scène suit la musique à l'image près (@duoMoments).
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; wBalladeEpilogue pendant le duo : 5 la mouette chante, 6 Zelda chante avec elle, 7 la mouette
; redevient Marine (balladeMarine.finale), 4 Marine humaine chante (marine) avec Zelda.
; Variables : var30-var31 les images depuis le début du duo, var32 le prochain moment
towerEnding:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @waitBoss
	.dw @zeldaAppears
	.dw @zeldaTalks
	.dw @next		; Marine : « C'est elle, hein ? »
	.dw @next		; « Dors, princesse. Je connais une chanson »
	.dw @duo
	.dw @duoPlaying
	.dw @complete		; la chanson est complète : le huitième couplet
	.dw @zeldaSleeps
	.dw @fadeOut
	.dw @done
	.dw @toCenter
	.dw @centered

<<<<<<< HEAD
; Ganon battu (drapeau $80 de 5:c7 ; Denis, 01/11 : le rythme, puis Ganon, le boss final), un
=======
; Ganon battu (drapeau $80 de 5:c7 : le rythme, puis Ganon, le boss final), un
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; moment (une seule fois : après la fin, quand on refait la tour, rien)
@waitBoss:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,(wGroup5RoomFlags+$c7)
	rlca
	ret nc
	; Ganon finit de mourir (son explosion, le fondu blanc) : la scène fige les ennemis ; trop tôt,
<<<<<<< HEAD
	; l'explosion restait à l'écran, et ses images occupaient toute la place (huit planches au plus) :
	; Marine humaine était toute brouillée (Denis, 27/12/2026 : « oula, méchant bug »)
=======
	; l'explosion resterait à l'écran, et ses images occuperaient toute la place (huit planches au plus)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp ENEMY_GANON
	ret z
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	; ses images sont rendues
	call refreshObjectGfx
	ldh a,(<hActiveObject)
	ld d,a
<<<<<<< HEAD
	; La scène au milieu de l'écran (Denis : « on est collé à droite quoi ») : Ganon mort, Link est remis
=======
	; La scène au milieu de l'écran : Ganon mort, Link est remis
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	; au milieu pendant le fondu blanc (ganon.s) ; revenu plus tard par la porte, un fondu ici. Loin
	; des bords, l'écran suit Link : il est déjà au milieu
	ld a,(w1Link.yh)
	sub $40
	cp $31
	jr nc,@offCenter
	ld a,(w1Link.xh)
	sub $50
	cp $51
	jr c,@begin
@offCenter:
	ld e,Interaction.state
	ld a,$0b
	ld (de),a
	ld (wMenuDisabled),a
	jp fastFadeoutToWhite

@toCenter:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	call centerLink
	jp fadeinFromWhite

@centered:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
@begin:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	; (Link ne bouge plus)
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Marine sort de la tunique et se pose à côté de Link (balladeMarine.finale, var03 = 1)
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_MARINE
	inc l
	ld (hl),$09
	inc l
	ld (hl),$01
+
	ld e,Interaction.counter1
	ld a,100
	ld (de),a
	ret

@zeldaAppears:
	call interactionDecCounter1
	ret nz
	ld (hl),60
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Zelda, devant Link (la salle défile : on la met là où il regarde)
	; Link en bas de l'écran : les textes sont en haut (textbox.s, $48) et la cacheraient ; elle est
	; alors à côté de lui, de l'autre côté de Marine (à sa droite ; au bord droit, à sa gauche)
	ldh a,(<hCameraY)
	ld b,a
	ld a,(w1Link.yh)
	ld h,a
	sub b
	cp $48
	jr c,@inFront
	ld a,h
	sub $10
	ld h,a
	ld a,(w1Link.xh)
	cp $cc
	jr c,+
	sub $14 ; (Marine est à sa gauche : encore plus à gauche)
+
	sub $14
	cp $18
	jr nc,@place
	add $38 ; (au bord gauche : à droite de Marine)
	jr @place

@inFront:
	; (Link tout en haut : elle serait dans le mur ; plus bas que lui, alors)
	ld a,h
	cp $40
	jr nc,+
	add $50
+
	sub $28
	ld h,a
	ld a,(w1Link.xh)
@place:
	ld l,a
	ld b,$11
	call createFinObjectAt
	ld a,SND_FAIRYCUTSCENE
	call playSound
<<<<<<< HEAD
	; sa berceuse (la partition de Denis, music/berceuse.txt)
=======
	; sa berceuse (music/berceuse.txt)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,MUS_BALLADE_BERCEUSE
	ld (wActiveMusic),a
	jp playSound

@zeldaTalks:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5b00
	jp showText

; Les textes l'un après l'autre : l'état n (3-4) montre TX_5b01 + (n-3)
@next:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,(de)
	sub $03
	add <TX_5b01
	ld c,a
	ld b,>TX_5b01
	push bc
	call interactionIncState
	pop bc
	jp showText

; Le duo commence
@duo:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	; l'horloge du duo tourne aussi pendant les textes (sinon elle prendrait du retard sur la musique)
	call interactionSetAlwaysUpdateBit
	ld h,d
	ld l,Interaction.var30
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),a
	ld a,MUS_BALLADE_DUO
	ld (wActiveMusic),a
	jp playSound

; Une image de plus ; le prochain moment (@duoMoments) est-il arrivé ?
@duoPlaying:
	ld h,d
	ld l,Interaction.var30
	inc (hl)
	jr nz,+
	inc l
	inc (hl)
+
	ld l,Interaction.var32
	ld a,(hl)
	ld c,a
	add a
	add a
	add c
	ld hl,@duoMoments
	rst_addAToHl
	ld e,Interaction.var30
	ld a,(de)
	sub (hl)
	inc hl
	inc e
	ld a,(de)
	sbc (hl)
	ret c
	inc hl
	ldi a,(hl)
	cp $fe
	jp z,interactionIncState
	ld b,a
	ldi a,(hl)
	ld c,a
	ld e,(hl)
	; un texte : on attend que le précédent se soit fermé
	ld a,e
	or a
	jr z,+
	ld a,(wTextIsActive)
	or a
	ret nz
+
	ld a,b
	cp $ff
	jr z,++
	ld (wBalladeEpilogue),a
	; elle redevient humaine : la magie
	cp $07
	jr nz,++
	push bc
	push de
	ld a,SND_FAIRYCUTSCENE
	call playSound
	pop de
	pop bc
++
	ld b,e
	ld h,d
	ld l,Interaction.var32
	inc (hl)
	ld a,b
	or a
	ret z
	jp showText

; Les moments du duo (music/duo.txt, tempo 20 : MARINE 0, PONT 1280, ZELDA 1520, HUMAINE 2480,
; ENSEMBLE 3440, la fin 5000) : l'image, ce que devient wBalladeEpilogue ($ff rien, $fe la fin),
; le texte (0 aucun ; ils se ferment seuls, \wait)
@duoMoments:
	.dw    0
	.db $05
	.dw 0			; la mouette chante sa Ballade
	.dw   60
	.db $ff
	.dw TX_5b03		; « Dors, petite lumière.
	.dw  420
	.db $ff
	.dw TX_5c28		; Ce qu'on rêve fort...
	.dw  760
	.db $ff
	.dw TX_5c29		; ... ne se perd jamais. »
	.dw 1300
	.db $ff
	.dw TX_5c2a		; Zelda : « Et moi, j'ai la mienne. »
	.dw 1520
	.db $06
	.dw 0			; Zelda chante sa berceuse, la mouette avec elle
	.dw 1900
	.db $ff
	.dw TX_5c2b		; « Leurs deux airs se mêlèrent... »
	.dw 2480
	.db $07
	.dw 0			; Marine redevient humaine
	.dw 2540
	.db $ff
	.dw TX_5c2c		; « Ma voix ! Mes bras ! »
	.dw 2900
	.db $ff
	.dw TX_5c2d		; « Je chante avec ma vraie voix ! »
	.dw 3500
	.db $ff
	.dw TX_5c2e		; « Et leurs deux voix s'unirent. »
	.dw 5000
	.db $fe
	.dw 0

<<<<<<< HEAD
; « La Ballade de la Mouette est complète ! » : le huitième couplet, dans l'inventaire (Denis :
; « je vais finir par avoir la 8e dans mon inventaire ? » ; la 8e essence d'Ages)
=======
; « La Ballade de la Mouette est complète ! » : le huitième couplet, dans l'inventaire
; (la 8e essence d'Ages)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@complete:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	xor a
	ld (wBalladeEpilogue),a
	ld hl,wEssencesObtained
	set 7,(hl)
	ld a,SND_GETITEM
	call playSound
	ld bc,TX_5b04
	jp showText

; Zelda remercie, et s'endort (elle s'efface)
@zeldaSleeps:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld e,Interaction.counter1
	ld a,180
	ld (de),a
	ld a,$02
	ld (wBalladeEpilogue),a
	ld bc,TX_5b05
	jp showText

; Fondu : la plage du réveil, le matin
@fadeOut:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld a,$01
	ld (wBalladeEpilogue),a
	ld a,$81
	ld (wWarpDestGroup),a
	ld a,$aa
	ld (wWarpDestRoom),a
	ld a,$42
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ret

@done:
	ret


;;
; Zelda, en rêve ($11) : elle flotte doucement ; elle chante pendant le duo ; quand elle s'endort (wBalladeEpilogue = 2), elle
; s'efface peu à peu
zelda:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	ld a,PALH_ZELDA
	call loadPaletteHeader
	; elle chante aussi pendant les textes du duo
	call interactionSetAlwaysUpdateBit
+
	call finObjectInit
	ld a,(wFrameCounter)
	and $1f
	jr nz,+
	ld h,d
	ld l,Interaction.zh
	ld a,(hl)
	xor $ff
	ld (hl),a
+
	; pendant le duo, elle chante (une note qui s'envole, de temps en temps)
	ld a,(wBalladeEpilogue)
	cp $06
	jr z,+
	cp $04
	jr nz,++
+
	ld a,(wFrameCounter)
	and $3f
	ret nz
	call getRandomNumber
	and $01
	ld bc,$f800
	jp objectCreateFloatingMusicNote
++
	cp $02
	ret nz
	ld h,d
	ld l,Interaction.counter1
	inc (hl)
	ld a,(hl)
	cp 160
	jp nc,interactionDelete
	; de plus en plus effacée
	ld b,$07
	cp 60
	jr c,+
	ld b,$03
	cp 110
	jr c,+
	ld b,$01
+
	ld l,Interaction.visible
	set 7,(hl)
	ld a,(wFrameCounter)
	and b
	ret nz
	res 7,(hl)
	ret


;;
; L'épilogue ($12), sur la plage du réveil (1:aa) : Marine humaine, le générique
epilogue:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @narrator
	.dw @marine1
	.dw @marine2
	.dw @credits

@init:
	ld a,(wBalladeEpilogue)
	cp $01
	jp nz,interactionDelete
	; la salle prête
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	cpl
	and $01
	ret nz
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Marine, humaine, à côté de Link
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	add $14
	ld l,a
	ld b,$13
	call createFinObjectAt
	; le matin : la Ballade, tout en douceur, avec les mouettes (le générique la suit)
	ld a,MUS_TITLESCREEN
	call playSound
	ld e,Interaction.counter1
	ld a,90
	ld (de),a
	ret

@narrator:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5b06
	jp showText

@marine1:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld bc,TX_5b07
	jp showText

@marine2:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld bc,TX_5b08
	jp showText

<<<<<<< HEAD
; Le générique (Denis : « c'était d'une tristesse à appuyer sur A... un truc à défilement, comme
; DX » ; « pas de barre de texte ! ») : CUTSCENE_BALLADE_GENERIQUE (code/ages/cutscenes/generique.s),
=======
; Le générique :
; CUTSCENE_BALLADE_GENERIQUE (code/ages/cutscenes/generique.s),
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; les crédits qui montent sur un écran noir ; il ramène Link ici, sur la plage, et le jeu continue
; (Marine est partie vers son île). Le jeu est fini dès maintenant (GLOBALFLAG_BALLADE_FIN).
@credits:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_FIN
	call setGlobalFlag
	xor a
	ld (wBalladeEpilogue),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; (la case de Link, pour y revenir après le générique)
	ld a,(w1Link.yh)
	and $f0
	ld b,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or b
	ld (wTmpcbbf),a
	ld a,CUTSCENE_BALLADE_GENERIQUE
	ld (wCutsceneTrigger),a
	jp interactionDelete


;;
; Marine humaine : à la tour, quand le chant la rend humaine ; le matin de l'épilogue ($13)
marine:
	; (elle chante aussi pendant les textes : le duo, le générique)
	ld e,Interaction.state
	ld a,(de)
	or a
	call z,interactionSetAlwaysUpdateBit
	call finObjectInit
	ld a,(wBalladeEpilogue)
	; pendant le duo, elle chante en se balançant (sans changer la musique)
	cp $04
	ret nz
	ld e,Interaction.var36
	ld a,$01
	ld (de),a
	jp singNotes


;;
; Marine sur son île ($14) : A devant elle, « On fait quoi ? » : le volley, parler, rien
islandMarine:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @menu
	.dw @talk
	.dw @comes

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	; (elle est avec Link : c'est elle qui le suit, $19)
	ld a,(wBalladeMarineFollow)
	or a
	jp nz,interactionDelete
	call npcLikeInit
	; elle chantera dans une vingtaine de secondes
	ld h,d
	ld l,Interaction.var34
	ld (hl),$05
	ret

@idle:
	; (on part jouer au volley)
	ld a,(wBalladeVolleyState)
	or a
	ret nz
<<<<<<< HEAD
	; solide : Link ne lui passe pas à travers (Denis, 1:5c)
=======
	; solide : Link ne lui passe pas à travers (1:5c)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	call objectPreventLinkFromPassing
	; de temps en temps, elle chante la Ballade du Poisson-Rêve
	call islandSinging
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call stopSinging
<<<<<<< HEAD
	; tout fini (les quatre anneaux des jeux) : sa bague, « comme une bague de fiançailles » (Denis)
=======
	; tout fini (les quatre anneaux des jeux) : sa bague
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	call @allRings
	jr nz,+
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ld bc,TX_5b72
	call showText
	ld a,BALLADE_EASTER_RING
	ld bc,TREASURE_OBJECT_RING_2d
	jp balladeRingReward
+
	call interactionIncState
	ld bc,TX_5b10
	jp showText

; z : les quatre anneaux des jeux sont là, pas encore la bague
@allRings:
	ld hl,@rings
	ld b,$04
-
	ld a,(hl)
	push hl
	ld hl,wRingsObtained
	call checkFlag
	pop hl
	jr z,@missing
	inc hl
	dec b
	jr nz,-
	ld a,BALLADE_EASTER_RING
	ld hl,wRingsObtained
	jp checkFlag
@missing:
	or $ff
	ret

@rings:
	.db POWER_RING_L1, ARMOR_RING_L1, CHARGE_RING, BALLADE_CAMELEON_RING

@menu:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jr nz,+
	; le volley : la partie commence (le terrain, $16)
	ld a,$01
	ld (wBalladeVolleyState),a
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	; les règles ; Zelda arbitre, si on l'a invitée
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld bc,TX_5b11
	jp nz,showText
	ld bc,TX_5c50
	jp showText
+
	dec a
	jr z,@chat
	dec a
	jr nz,@back
	; « Viens ! » : elle prend son épée et suit Link
	ld e,Interaction.state
	ld a,$04
	ld (de),a
	ld bc,TX_5b24
	jp showText
@chat:
	; parler : le reflet du développeur, d'abord (TX_5c4f : la salle secrète, tant qu'on ne l'a pas
	; trouvée ; une fois par visite), puis une de ses phrases, au hasard
	call interactionIncState
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_VISITED
	jr nz,+
	ld h,d
	ld l,Interaction.var3b
	bit 7,(hl)
	ld bc,TX_5c4f
	set 7,(hl)
	jp z,showText
+
	call getRandomNumber
	and $03
	add <TX_5b19
	ld c,a
	ld b,>TX_5b19
	jp showText
@talk:
	ld a,(wTextIsActive)
	or a
	ret nz
@back:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

; Elle vient : celle qui suit Link ($19) prend sa place
@comes:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,$01
	ld (wBalladeMarineFollow),a
	call objectUnmarkSolidPosition
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.xh
	ld l,(hl)
	ld h,a
	ld b,$19
	call createFinObjectAt
	jp interactionDelete


;;
<<<<<<< HEAD
; Le téléphone qui appelle Zelda ($15), devant la maison de Marine (Denis : « on parle à Zelda depuis
; un téléphone ? y'a un sprite de téléphone dans Link DX ! et elle a une seule ligne de dialogue » ;
; « propose-la de venir aussi ») : art/braise.txt image 7. « Appeler Zelda ? » ; ça sonne ; une de
=======
; Le téléphone qui appelle Zelda ($15), devant la maison de Marine :
; art/braise.txt image 7. « Appeler Zelda ? » ; ça sonne ; une de
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; ses six répliques au hasard (TX_5c01-06) ; puis, tant qu'elle n'est pas venue, « je peux venir
; vous voir ? » : Oui -> GLOBALFLAG_BALLADE_ZELDA, elle est sur l'île (zeldaVisit, $24) ; venue :
; « Retourne-toi ! »
shell:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @ask
	.dw @ring
	.dw @invite
	.dw @answer

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	jp npcLikeInit

@idle:
	call objectPreventLinkFromPassing
	; l'appel fini (plus de texte) : la musique de l'île revient (ou celle qu'on a choisie)
	ld a,(wTextIsActive)
	or a
	jr nz,+
	ld a,(wActiveMusic2)
	ld b,a
	ld a,(wActiveMusic)
	cp b
	jr z,+
	ld a,b
	ld (wActiveMusic),a
	call playSound
+
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call interactionIncState
	ld bc,TX_5c00
	jp showText

@ask:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jr nz,@back
	call interactionIncState
	ld e,Interaction.counter1
	ld a,50
	ld (de),a
	; ça sonne
	ld a,SND_TEXT_2
	jp playSound

@ring:
	call interactionDecCounter1
	jr z,+
	ld a,(hl)
	and $0f
	ret nz
	ld a,SND_TEXT_2
	jp playSound
+
	call interactionIncState
	; elle décroche : sa berceuse (MUS_BALLADE_BERCEUSE ; la musique de l'île revient après l'appel)
	ld a,MUS_BALLADE_BERCEUSE
	ld (wActiveMusic),a
	call playSound
	; venue sur l'île : « Retourne-toi ! »
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld bc,TX_5c0a
	jp nz,showText
	call getRandomNumber
	and $07
	cp $06
	jr c,+
	sub $04
+
	add <TX_5c01
	ld c,a
	ld b,>TX_5c01
	jp showText

@invite:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	jr nz,@back
	ld bc,TX_5c07
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	ld bc,TX_5c09
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call setGlobalFlag
	ld bc,TX_5c08
+
	call showText
@back:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

;;
; Zelda en visite sur l'île de Marine ($24, 1:5b ; GLOBALFLAG_BALLADE_ZELDA : invitée au
<<<<<<< HEAD
; téléphone) : immobile, solide ; A : « On fait quoi ? » (Denis : « c'est Zelda qui doit nous dire si on
; veut écouter de la musique » ; « Zelda c'est une cérébrale, il faudrait un picross pour elle »).
; Musique : la liste (balladeMusiques.s) ; Picross : ses grilles (balladePicross.s), en plein écran, et
; la toute première fois sa leçon ; Leçon : la leçon, autant de fois qu'on veut (Denis : « si on se
; souvient plus, on peut refaire le tuto avec elle ») ; au retour, tant que la salle secrète (5:ef) n'est pas trouvée, elle en parle (TX_5c4d ; Denis : « il
; reste une salle cachée, non ? »). Non : une de ses répliques (TX_5c0b-0e), ou la salle cachée.
=======
; téléphone) : immobile, solide ; A : « On fait quoi ? ».
; Musique : la liste (balladeMusiques.s) ; Picross : ses grilles (balladePicross.s), en plein écran, et
; la toute première fois sa leçon ; Leçon : la leçon, autant de fois qu'on veut ;
; au retour, tant que la salle secrète (5:ef) n'est pas trouvée, elle en parle (TX_5c4d).
; Non : une de ses répliques (TX_5c0b-0e), ou la salle cachée.
; Ses 20 picross finis : elle offre son ocarina (TX_5c99),
; tout de suite, ou la prochaine fois qu'on lui parle.
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; var38 : l'écran choisi (0 à 2, dans l'ordre des choix) ; var39 : les picross finis en y entrant
zeldaVisit:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	jp z,interactionDelete
	ld a,PALH_ZELDA
	call loadPaletteHeader
	jp npcLikeInit
@run:
	call objectPreventLinkFromPassing
	ld e,Interaction.state
	ld a,(de)
	dec a
	jr z,@idle
	dec a
	jr z,@answer
	dec a
<<<<<<< HEAD
	jr z,@open
=======
	jp z,@open
	dec a
	jp nz,@gift
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

	; l'écran est refermé
	ld a,(wOpenedMenuType)
	or a
	ret nz
	ld (wDisabledObjects),a
	call @backToIdle
	; la 20e grille, pour la première fois
	ld e,Interaction.var39
	ld a,(de)
	cp $14
	jr nc,+
	ld a,(wBalladePicross)
	cp $14
<<<<<<< HEAD
	ld bc,TX_5c5a
	jp nc,showText
=======
	jr c,+
	ld a,$05
	ld e,Interaction.state
	ld (de),a
	ld bc,TX_5c5a
	jp showText
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
+
	call @secretFound
	ret nz
	ld bc,TX_5c4d
	jp showText

@idle:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
<<<<<<< HEAD
=======
	; (toutes ses grilles finies avant que l'ocarina existe)
	call @owesOcarina
	jr nz,+
	ld a,$05
	ld e,Interaction.state
	ld (de),a
	jr @gift
+
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	call interactionIncState
	; tant qu'aucune grille n'est finie, elle présente son carnet de picross
	ld bc,TX_5c4c
	ld a,(wBalladePicross)
	or a
	jp nz,showText
	ld c,<TX_5c5f
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	; la musique (0), les picross (1), la leçon (2), ou rien
	ld a,(wSelectedTextOption)
	cp $03
<<<<<<< HEAD
	jr nc,@chat
=======
	jp nc,@chat
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld b,a
	dec a
	jr nz,+
	; pas encore de grille finie, et jamais de leçon : la leçon d'abord
	ld a,(wBalladePicross)
	or a
	jr nz,+
	push bc
	ld a,GLOBALFLAG_BALLADE_LECON
	call checkGlobalFlag
	pop bc
	jr nz,+
	inc b
+
	ld h,d
	ld l,Interaction.var38
	ld (hl),b
	inc l
	ld a,(wBalladePicross)
	ld (hl),a
	ld a,b
	cp $02
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_LECON
	call setGlobalFlag
+
	jp interactionIncState

@open:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld a,d
	ld (wcbaa+1),a
	ld a,MENU_BALLADE_VOYAGE
	jp openMenu

<<<<<<< HEAD
=======
;;
; Les 20 grilles : elle offre son ocarina (5 : elle le dit, 6 : le voilà)
@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,(de)
	cp $05
	jr nz,+
	call @owesOcarina
	jr nz,@backToIdle
	call interactionIncState
	ld bc,TX_5c99
	jp showText
+
	ld a,GLOBALFLAG_BALLADE_OCARINA
	call setGlobalFlag
	call @backToIdle
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),TREASURE_12
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ldi (hl),a
	inc l
	ld a,(w1Link.xh)
	ld (hl),a
	ret

;;
; @param[out]	zflag	z : ses 20 grilles sont finies, et on n'a pas encore l'ocarina
@owesOcarina:
	ld a,(wBalladePicross)
	cp $14
	jr c,+
	ld a,GLOBALFLAG_BALLADE_OCARINA
	jp checkGlobalFlag
+
	or $01
	ret

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@chat:
	call @backToIdle
	call getRandomNumber
	and $07
	ld c,a
	; la salle cachée : une fois sur deux tant qu'elle ne l'est plus, sinon une sur huit
	call @secretFound
	ld a,c
	jr nz,+
	cp $04
	ld bc,TX_5c4d
	jp nc,showText
+
	cp $04
	ld bc,TX_5c4e
	jp z,showText
	and $03
	add <TX_5c0b
	ld c,a
	ld b,>TX_5c0b
	jp showText

@backToIdle:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

; @param[out]	zflag	nz : Link est déjà passé derrière le miroir de Marine (5:ef)
@secretFound:
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_VISITED
	ret

;;
; Un anneau gagné ($26, créé par balladeRingReward ; var30-31 : l'objet du trésor) : il attend que
; la voie soit libre (plus de texte, plus d'autre trésor en train d'être ramassé, 30 images de
; calme ; 10 secondes au plus), puis l'anneau apparaît sur Link, qui le brandit (son texte)
ringGiver:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionSetAlwaysUpdateBit
	ld h,d
	ld l,Interaction.counter1
	ld (hl),30
	inc l
	ld (hl),$02		; counter2 : la limite (x 256 images)
+
	; la limite
	ld h,d
	ld l,Interaction.var32
	inc (hl)
	jr nz,+
	ld l,Interaction.counter2
	dec (hl)
	jr z,@give
+
	ld a,(wTextIsActive)
	or a
	jr nz,@busy
	; un autre trésor (un quart de cœur...) pas encore ramassé
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,++
	inc l
	ld a,(hl)
	cp INTERAC_TREASURE
	jr z,@busy
++
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	call interactionDecCounter1
	ret nz
@give:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld e,Interaction.var30
	ld a,(de)
	ldi (hl),a
	inc e
	ld a,(de)
	ld (hl),a
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	jp interactionDelete

@busy:
	ld e,Interaction.counter1
	ld a,30
	ld (de),a
	ret


;;
<<<<<<< HEAD
; Tarkin, le voisin de Marine ($25, sa maison 3:2b, à côté de celle de Marine ; Denis : « comme
; Tarkin sera à côté de chez Marine, il devrait avoir d'autres lignes de dialogue ») : son sprite de
=======
; Tarkin, le voisin de Marine ($25, sa maison 3:2b, à côté de celle de Marine) :
; son sprite de
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; DX (PALH_TARKIN), de face ; A : une de ses répliques (TX_5c0f-13)
tarkinNeighbor:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	ld a,PALH_TARKIN
	call loadPaletteHeader
	jp npcLikeInit
@idle:
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call getRandomNumber
	and $07
	cp $05
	jr c,+
	sub $03
+
	add <TX_5c0f
	ld c,a
	ld b,>TX_5c0f
	jp showText


;;
; Un personnage immobile à qui l'on parle (A devant lui)
npcLikeInit:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisiblec2

;;
; La première image d'un objet : son dessin, visible
finObjectInit:
	ld e,Interaction.state
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	call interactionInitGraphics
	jp objectSetVisiblec2

;;
; Crée un objet (b = son sous-type) à la position h (y), l (x)
createFinObjectAt:
	ld a,b
	ld (wBalladeTerrierTmp),a
	ld a,h
	ld (wBalladeTerrierTmp+1),a
	ld a,l
	ld (wBalladeTerrierTmp+2),a
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld a,(wBalladeTerrierTmp)
	ld (hl),a
	ld l,Interaction.yh
	ld a,(wBalladeTerrierTmp+1)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(wBalladeTerrierTmp+2)
	ld (hl),a
	ret

;;
; Un nuage à la position h (y), l (x)
createFinPuffAt:
	push hl
	call getFreeInteractionSlot
	pop bc
	ret nz
	ld (hl),INTERAC_PUFF
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret


; ==================================================================================================
; Le volley contre Marine : l'arbitrage ($16, dans 1:5c et 3:2c), le ballon ($17), Marine ($18), Zelda
<<<<<<< HEAD
; arbitre ($2d), les chiffres du score ($2e), les cœurs ($2f). Refait le 28/12/2026, tout simple, comme
; Blobby Volley (Denis : « tu vois bien qu'y a pas de fioritures ») : sur la plage (1:5c), Marine dit les
=======
; arbitre ($2d), les chiffres du score ($2e), les cœurs ($2f). Sur la plage (1:5c), Marine dit les
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; règles ; la partie a son écran à elle (3:2c, tools/make_terrain_volley.py), vu de côté : le ciel, la
; mer, le sable, un poteau au milieu, le score en haut dans les coins.
;
; Link et Marine restent au sol (y = VOLLEY_Y), chacun dans son camp ; le ballon a une hauteur et une
; ombre. Il rebondit sur la tête de celui qui est dessous, et part selon l'endroit où il le touche (vers
<<<<<<< HEAD
; l'arrière de la tête : court, vers l'avant : loin). Le poteau monte jusqu'au milieu de l'écran (Denis :
; « le filet fait la moitié de l'écran sur Blobby ») ; le saut est haut et flotte un peu ; en haut du
; saut, on smashe : plus vite et plus à plat.
; Les règles (Denis : « 2 toucher c'est mort, c'est l'autre qui a le point ») : une touche par camp ; la
; deuxième de suite, ou le ballon dans le sable de son camp : le point est pour l'autre, qui sert.
; Premier à VOLLEY_WIN. Link gagne : un double bisou, des cœurs, et sa vie remonte (« rien, c'est tout »).
=======
; l'arrière de la tête : court, vers l'avant : loin). Le poteau monte jusqu'au milieu de l'écran ;
; le saut est haut et flotte un peu ; en haut du
; saut, on smashe : plus vite et plus à plat.
; Les règles : une touche par camp ; la
; deuxième de suite, ou le ballon dans le sable de son camp : le point est pour l'autre, qui sert.
; Premier à VOLLEY_WIN. Link gagne : un double bisou, des cœurs, et sa vie remonte.
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
;
; wBalladeVolleyState : 0 rien, 1 les règles à l'écran, 2 on y va (fondu), 3 l'écran apparaît, 4 en jeu,
;                       5 un point, 6 fini (Marine parle), 7 on rentre (fondu), 8 le bisou
; wBalladeVolleyScore : Link, Marine ; wBalladeVolleyServe : 1 Link sert (il a marqué), 0 Marine
; ==================================================================================================
.define VOLLEY_Y		$68
.define VOLLEY_NET		$50	; le poteau
.define VOLLEY_NET_HEIGHT	44
.define VOLLEY_SMASH		24	; à cette hauteur de saut
.define VOLLEY_WIN		5
.define VOLLEY_LINK_MIN		$0a
.define VOLLEY_LINK_MAX		$42
.define VOLLEY_MARINE_MIN	$5e
.define VOLLEY_MARINE_MAX	$96
.define VOLLEY_LINK_SERVE	$28
.define VOLLEY_MARINE_SERVE	$78
.define VOLLEY_UMPIRE_Y		$37	; Zelda, sur sa chaise haute, derrière le poteau
.define VOLLEY_UMPIRE_X		$60

;;
; Le déroulement ($16). var30 le temps qui reste (après un point, pendant le bisou), var31 Link est en l'air
volley:
	ld a,(wActiveGroup)
	cp $03
	jr z,@match

; Sur la plage (1:5c) : les règles lues, on y va
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	; en entrant dans la salle : pas de partie
	call interactionIncState
	xor a
	ld (wLinkTurningDisabled),a
	ld (wBalladeVolleyState),a
	ret
+
	ld a,(wBalladeVolleyState)
	dec a
	ret nz
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,$02
	ld bc,$832c
	ld l,$72
; Fondu vers la salle bc, à la case l ; wBalladeVolleyState = a
@warp:
	ld (wBalladeVolleyState),a
	ld a,b
	ld (wWarpDestGroup),a
	ld a,c
	ld (wWarpDestRoom),a
	ld a,l
	ld (wWarpDestPos),a
	xor a
	ld (wDisabledObjects),a
	ld (wWarpTransition),a
	ld a,$03
	ld (wWarpTransition2),a
	ret

; Le match (3:2c)
@match:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call interactionIncState
	; Chacun à sa place, derrière le fondu
	ld hl,wBalladeVolleyScore
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),$01		; (Link sert : wBalladeVolleyServe)
	ld a,$03
	ld (wBalladeVolleyState),a
	ld a,VOLLEY_LINK_SERVE
	ld (w1Link.xh),a
	ld hl,(VOLLEY_Y<<8)|VOLLEY_MARINE_SERVE
	ld b,$18
	call createFinObjectAt
<<<<<<< HEAD
	; Zelda arbitre, derrière le filet (« comme dans Mario Tennis »), si on l'a invitée
=======
	; Zelda arbitre, derrière le filet, si on l'a invitée
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld hl,(VOLLEY_UMPIRE_Y<<8)|VOLLEY_UMPIRE_X
	ld b,$2d
	call nz,createFinObjectAt
@run:
	call @keepLink
	ld a,(wBalladeVolleyState)
	sub $03
	rst_jumpTable
	.dw @ready
	.dw @nothing
	.dw @point
	.dw @over
	.dw @nothing
	.dw @kiss

<<<<<<< HEAD
; Link : rien que la plume (Denis : « juste la plume »), sur sa ligne, dans son camp ; il regarde
; toujours Marine, même en reculant (Denis : « ils doivent se faire face »)
=======
; Link : rien que la plume, sur sa ligne, dans son camp ; il regarde
; toujours Marine, même en reculant
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@keepLink:
	callab balladeCreuse.setFeatherLoadout
	ld a,VOLLEY_Y
	ld (w1Link.yh),a
	ld hl,w1Link.xh
	ld a,(hl)
	cp VOLLEY_LINK_MIN
	jr nc,+
	ld (hl),VOLLEY_LINK_MIN
+
	cp VOLLEY_LINK_MAX+1
	jr c,+
	ld (hl),VOLLEY_LINK_MAX
+
<<<<<<< HEAD
	; son saut (Denis : « un peu flottant ») : il part plus vite (-$260, 38 pixels de haut) et retombe plus
=======
	; son saut : il part plus vite (-$260, 38 pixels de haut) et retombe plus
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	; doucement ($13 au lieu de $20)
	ld a,(wLinkInAir)
	or a
	ld e,Interaction.var31
	jr z,@onGround
	ld a,(de)
	or a
	ld hl,w1Link.speedZ
	jr nz,+
	inc a
	ld (de),a
	ld a,<(-$260)
	ldi (hl),a
	ld (hl),>(-$260)
	jr ++
+
	ld a,(hl)
	sub $0d
	ldi (hl),a
	ld a,(hl)
	sbc $00
	ld (hl),a
	jr ++
@onGround:
	ld (de),a
++
	ld a,(wBalladeVolleyState)
	cp $08
	ld b,DIR_DOWN		; (le bisou : il nous regarde)
	jr z,+
	ld b,DIR_RIGHT
+
	ld a,$80
	ld (wLinkTurningDisabled),a
	ld a,b
	ld (w1Link.direction),a
@nothing:
	ret

@ready:
	; (la barre du haut s'est dessinée avant la plume : encore)
	ld a,(wFrameCounter)
	and $07
	jr nz,+
	dec a
	ld (wStatusBarNeedsRefresh),a
+
	ld a,(wPaletteThread_mode)
	or a
	ret nz
@serve:
	; le ballon attend un instant en l'air, au-dessus de celui qui sert
	ld a,(wBalladeVolleyServe)
	or a
	ld c,VOLLEY_LINK_SERVE
	jr nz,+
	ld c,VOLLEY_MARINE_SERVE
+
	ld e,Interaction.var30
	ld a,75
	ld (de),a
	ld a,$04
	ld (wBalladeVolleyState),a
	call findVolleyBall
	jr z,+
	ld h,VOLLEY_Y
	ld l,c
	ld b,$17
	jp createFinObjectAt
+
	ld l,Interaction.state
	ld (hl),$00
	ld l,Interaction.xh
	ld (hl),c
	ret

@point:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	jr z,@next
<<<<<<< HEAD
	; Marine a marqué : elle se moque (Denis : « elle se fout de notre gueule, c'est son caractère »)
=======
	; Marine a marqué : elle se moque
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,(hl)
	cp 30
	ret nz
	ld a,(wBalladeVolleyServe)
	or a
	ret nz
	ld a,(wBalladeVolleyScore+1)
	cp VOLLEY_WIN
	ret nc
	dec a
	add a
	ld c,a
	call getRandomNumber
	and $01
	add c
	add <TX_5c51
	ld c,a
	ld b,>TX_5c51
	jp showText
@next:
	ld bc,TX_5b12
	ld a,(wBalladeVolleyScore)
	cp VOLLEY_WIN
	jr nc,+
	ld bc,TX_5b13
	ld a,(wBalladeVolleyScore+1)
	cp VOLLEY_WIN
	jr c,@serve
+
	ld a,$06
	ld (wBalladeVolleyState),a
	jp showText

@over:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wBalladeVolleyScore)
	cp VOLLEY_WIN
	jr c,@leave
	; Link a gagné : elles viennent à côté de lui
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld a,$08
	ld (wBalladeVolleyState),a
	ld e,Interaction.var30
	ld a,240
	ld (de),a
	ret

<<<<<<< HEAD
; Le double bisou (Denis : « un double bisou à gagner, qui fait juste monter nos cœurs ») : d'un côté,
=======
; Le double bisou : d'un côté,
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; de l'autre, deux cœurs s'envolent, sa vie se remplit
@kiss:
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	ld a,(hl)
	jr z,@leave
	ld c,$09
	cp 110
	jr z,@heart
	ld c,-$09
	cp 80
	ret nz
	call @heart
	ld a,TREASURE_HEART_REFILL
	ld c,$40
	jp giveTreasure
@heart:
	ld a,(w1Link.xh)
	add c
	ld l,a
	ld h,VOLLEY_Y-$10
	ld b,$2f
	call createFinObjectAt
	ld a,SND_GAINHEART
	jp playSound

; On rentre sur la plage, à côté de Marine ; Link y retrouve ses objets (objectLoading.s)
@leave:
	ld a,$07
	ld bc,$815c
	ld l,$37
	jp @warp

;;
; Un point pour b (1 Link, 2 Marine) : le score, et il servira
volleyPoint:
	ld hl,wBalladeVolleyScore
	ld a,b
	dec a
	jr z,+
	inc hl
+
	inc (hl)
	xor $01
	ld (wBalladeVolleyServe),a
	ld a,$05
	ld (wBalladeVolleyState),a
	ld a,SND_WHISTLE
	jp playSound

;;
; Le ballon ($17) : var30-31 sa hauteur (8.8), var32 sa vitesse en hauteur (1/16 de pixel par image),
; var33-34 sa vitesse en x (8.8), var35 qui l'a touché (0 personne, 1 Link, 2 Marine), var36 le x où il
; retombera à hauteur de tête, var37 le nombre de touches, var38 l'angle, var39 l'attente du service,
; var3a un smash, var3b le temps avant qu'une deuxième touche compte, var3e-3f l'image montrée
volleyBall:
	ld a,(wBalladeVolleyState)
	or a
	jp z,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call finObjectInit
	call objectSetVisiblec1
	ld a,PALH_BALLADE_BALL
	call loadPaletteHeader
	ld h,d
	ld l,Interaction.var30
	ld b,$10
	xor a
-
	ldi (hl),a
	dec b
	jr nz,-
	ld l,Interaction.var31
	ld (hl),60
	ld l,Interaction.var39
	ld (hl),40
	jp @draw

@run:
	ld h,d
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	ld l,Interaction.var39
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	jp @draw
+
	; la pesanteur ; hauteur += vitesse / 16 (en 8.8 : vitesse x 16)
	ld l,Interaction.var32
	dec (hl)
	ld a,(hl)
	ld c,a
	rlca
	sbc a
	ld b,a
	ld a,$04
-
	sla c
	rl b
	dec a
	jr nz,-
	ld l,Interaction.var30
	ld a,(hl)
	add c
	ldi (hl),a
	ld a,(hl)
	adc b
	ld (hl),a
	bit 7,a
	call nz,@ground
	; en x (b : où il était)
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	inc l
	ld c,(hl)
	ld l,Interaction.xh
	ld b,(hl)
	dec l
	add (hl)
	ldi (hl),a
	ld a,(hl)
	adc c
	ld (hl),a
	; le filet : il s'y arrête, et retombe du côté d'où il vient
	ld c,a
	ld l,Interaction.var31
	ld a,(hl)
	cp VOLLEY_NET_HEIGHT
	jr nc,@noNet
	ld a,b
	cp VOLLEY_NET
	sbc a
	ld b,a
	ld a,c
	cp VOLLEY_NET
	sbc a
	cp b
	jr z,@noNet
	ld a,b
	or a
	ld a,VOLLEY_NET-$0a
	jr nz,+
	ld a,VOLLEY_NET+$0a
+
	ld l,Interaction.xh
	ld (hl),a
	ld l,Interaction.var33
	xor a
	ldi (hl),a
	ld (hl),a
	ld a,SND_CLINK
	call playSound
@noNet:
	; il tourne, dans le sens où il va : la vitesse / 32
	ld h,d
	ld l,Interaction.var33
	ld c,(hl)
	inc l
	ld a,(hl)
	sla c
	rla
	sla c
	rla
	sla c
	rla
	ld l,Interaction.var38
	add (hl)
	ld (hl),a
	; une tête dessous ? Il tombe, et la partie est en cours
	ld a,(wBalladeVolleyState)
	cp $04
	jr nz,@draw
	ld l,Interaction.var32
	bit 7,(hl)
	jr z,@draw
	ld a,(w1Link.zh)
	cpl
	inc a
	ld c,a			; la hauteur du saut
	ld a,(w1Link.xh)
	ld b,$01
	call @head
	jr c,@draw
	ld a,(wBalladeVolleyMarineJump)
	ld c,a
	ld a,(wBalladeVolleyMarineX)
	ld b,$02
	call @head

@draw:
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	cpl
	inc a
	ld l,Interaction.zh
	ld (hl),a
	; l'image : huit huitièmes de tour, les quatre derniers la tête en bas (l'animation 7)
	ld l,Interaction.var38
	ld a,(hl)
	swap a
	rrca
	and $07
	ld b,a
	and $03
	add a
	add a
	call showRelativeTile
	ld l,Interaction.var3f
	ld a,b
	and $04
	cp (hl)
	ret z
	ld (hl),a
	or a
	jr z,+
	ld a,$07
+
	jp interactionSetAnimation

; Il touche le sable : le point est pour l'autre camp ; il rebondit encore un peu
@ground:
	ld h,d
	ld l,Interaction.var30
	xor a
	ldi (hl),a
	ldi (hl),a
	ld a,(hl)
	cpl
	inc a
	srl a
	cp $05
	jr nc,+
	xor a
+
	ldi (hl),a	; (var32)
	inc l
	sra (hl)
	dec l
	rr (hl)
	or a
	ld a,SND_BOMB_LAND
	call nz,playSound
	ld a,(wBalladeVolleyState)
	cp $04
	ret nz
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	ld b,$02
	jp c,volleyPoint
	dec b
	jp volleyPoint

;;
; Une tête sous le ballon ? a = son x, b = qui (1 Link, 2 Marine), c = la hauteur de son saut
; @param[out]	cflag	set s'il l'a touché
@head:
	ld h,d
	ld l,Interaction.xh
	ld e,a
	ld a,(hl)
	sub e
	ld e,a			; e = de combien le ballon est à droite de sa tête
	call finAbs
	cp $0c
	ret nc			; trop loin
	ld l,Interaction.var31
	ld a,(hl)
	sub c
	jr c,@noHead
	cp $10
	ret nc			; trop haut
	cp $03
	jr c,@noHead		; à ses pieds
	ld l,Interaction.var35
	ld a,(hl)
	cp b
	jr nz,@fair
	; sa deuxième touche de suite : le point est pour l'autre
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	jr nz,@noHead
	ld a,b
	xor $03
	ld b,a
	call volleyPoint
	ld h,d
	ld l,Interaction.var32
	ld (hl),$10
	scf
	ret
@noHead:
	and a
	ret

@fair:
	ld (hl),b
	ld l,Interaction.var37
	inc (hl)
	ld l,Interaction.var3b
	ld (hl),30
	; en haut de son saut : un smash
	ld a,c
	cp VOLLEY_SMASH
	ld l,Interaction.var3a
	ld (hl),$00
	ld l,Interaction.var32
	ld (hl),$32
	ld c,$05
	ld a,SND_JUMP
	jr c,+
	ld (hl),$08
	ld l,Interaction.var3a
	ld (hl),$01
	ld c,$06
	ld a,SND_STRIKE
+
	call playSound
	; où il va tomber : Link, selon l'endroit de sa tête ; Marine, au hasard
	ld a,b
	dec a
	jr nz,+
	ld a,e
	add $0c
	srl a
	ld hl,@linkTargets
	jr ++
+
	call getRandomNumber
	and $07
	ld hl,@marineTargets
++
	rst_addAToHl
	ld a,(hl)
	; la vitesse : la distance x 2,5 (une cloche : 100 images de vol), x 6 (un smash : 43 images)
	ld h,d
	ld l,Interaction.xh
	sub (hl)
	ld b,a			; b = le sens (bit 7 : vers la gauche)
	call finAbs
	push de
	ld e,a
	ld d,$00
	ld hl,$0000
	push bc
-
	add hl,de
	dec c
	jr nz,-
	pop bc
	push bc
	ld a,c
	cp $05
	jr nz,+
	srl h
	rr l
+
	pop bc
	bit 7,b
	jr z,+
	ld a,l
	cpl
	ld l,a
	ld a,h
	cpl
	ld h,a
	inc hl
+
	ld a,e			; la distance
	ld b,h
	ld c,l
	pop de
	ld h,d
	ld l,Interaction.var33
	ld (hl),c
	inc l
	ld (hl),b
	; à hauteur de tête : tout le chemin
	bit 7,b
	jr z,+
	cpl
	inc a
+
	ld l,Interaction.xh
	add (hl)
	ld l,Interaction.var36
	ld (hl),a
	scf
	ret

; De l'arrière de la tête de Link à l'avant (tout à l'arrière : le filet)
@linkTargets:
	.db $50 $5e $62 $66 $6b $70 $75 $7b $81 $87 $8d $92
@marineTargets:
	.db $0f $15 $1b $22 $28 $2e $35 $3e

;;
; Montre l'image a (en tuiles) de l'objet, en relatif : le jeu recale oamTileIndexBase selon la place des
; images en mémoire vidéo. var3e l'image montrée. Rend h = d
showRelativeTile:
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret

finAbs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Marine sur le terrain ($18) : elle lit où le ballon va tomber (en se trompant un peu), y court après un
; temps de réaction, et parfois saute pour smasher (plus souvent quand Link mène).
; var31 où elle en est de son saut, var32 son temps de réaction, var33 où elle va, var34 la dernière touche
; vue, var35 1 : elle va smasher, var36 où le ballon va tomber, d'après elle
; Link a gagné : elle va lui faire un bisou
volleyMarine:
	ld a,(wBalladeVolleyState)
	or a
	jr nz,+
	ld (wBalladeVolleyMarineJump),a
	jp interactionDelete
+
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld e,Interaction.var33
	ld a,VOLLEY_MARINE_SERVE
	ld (de),a
+
	call findVolleyBall
	jp nz,@move
	ld b,h
	; une nouvelle touche ?
	ld l,Interaction.var37
	ld a,(hl)
	ld h,d
	ld l,Interaction.var34
	cp (hl)
	jr z,@wait
	ld (hl),a
	or a
	jr z,@wait
	ld h,b
	ld l,Interaction.var35
	ld a,(hl)
	cp $02
	jr z,@home
	; Link l'a renvoyé : où il va tomber, à peu près
	ld l,Interaction.var36
	ld c,(hl)
	ld l,Interaction.var3a
	ld b,(hl)
	call getRandomNumber
	and $0f
	ld hl,@errors
	rst_addAToHl
	ld a,(hl)
	add c
	ld h,d
	ld l,Interaction.var36
	ld (hl),a
	; le temps de réagir : 10 à 17 images, 14 à 21 pour un smash
	call getRandomNumber
	and $07
	add 10
	bit 0,b
	jr z,+
	add $04
+
	ld l,Interaction.var32
	ld (hl),a
	jr @move

; Elle l'a renvoyé : elle se replace, pas toujours au même endroit
@home:
	call getRandomNumber
	and $0f
	add VOLLEY_MARINE_SERVE-$08
	ld h,d
	ld l,Interaction.var33
	ld (hl),a
	ld l,Interaction.var35
	ld (hl),$00
	jr @move

@wait:
	; personne n'y a encore touché : c'est peut-être à elle de servir
	ld h,b
	ld l,Interaction.var35
	ld a,(hl)
	or a
	jr nz,+
	ld h,d
	ld l,Interaction.var33
	ld (hl),VOLLEY_MARINE_SERVE
	jr @move
+
	ld h,d
	ld l,Interaction.var32
	ld a,(hl)
	or a
	jr z,@move
	dec (hl)
	jr nz,@move
	ld l,Interaction.var36
	ld a,(hl)
	ld l,Interaction.var33
	ld (hl),a
	; un smash ? 4 fois sur 16, une de plus par point de Link
	ld a,(wBalladeVolleyScore)
	add $04
	ld c,a
	call getRandomNumber
	and $0f
	cp c
	jr nc,@move
	ld l,Interaction.var35
	ld (hl),$01
	; (elle le prendra plus haut, avant qu'il arrive : un peu plus près du filet)
	ld l,Interaction.var33
	ld a,(hl)
	sub $0a
	ld (hl),a

@move:
	ld h,d
	ld a,(wBalladeVolleyState)
	cp $08
	jr z,@kiss
	cp $05
	jr nc,@still
	ld l,Interaction.var33
	ld a,(hl)
	cp VOLLEY_MARINE_MIN
	jr nc,+
	ld a,VOLLEY_MARINE_MIN
+
	cp VOLLEY_MARINE_MAX
	jr c,+
	ld a,VOLLEY_MARINE_MAX
+
@goTo:
	call volleyWalk
	jr z,@still
	call volleyWalkPose
	jr @pose
; (à droite de Link)
@kiss:
	ld a,(w1Link.xh)
	add $0b
	jr @goTo
@still:
	ld a,$02
@pose:
	ld b,a
	ld a,(wBalladeVolleyState)
	cp $05
	jr nz,@jump
	; un point : si c'est le sien, elle saute de joie
	ld a,(wBalladeVolleyServe)
	or a
	jr nz,@jump
	ld l,Interaction.var31
	ld a,(hl)
	or a
	jr nz,@jump
	inc (hl)

@jump:
	ld l,Interaction.xh
	ld a,(hl)
	ld (wBalladeVolleyMarineX),a
	push bc
	call @jumpHeight
	pop bc
	ld (wBalladeVolleyMarineJump),a
	cpl
	inc a
	ld h,d
	ld l,Interaction.zh
	ld (hl),a
	ld a,b
	ld b,$00
	jp humanShow

; @param[out]	a	la hauteur de son saut
@jumpHeight:
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	or a
	jr nz,@inAir
	; au sol : elle saute quand elle a prévu un smash, qu'elle est en place, et que le ballon commence à
	; retomber : elle le prend en haut de son saut
	ld l,Interaction.var35
	ld a,(hl)
	or a
	ret z
	call findVolleyBall
	ld a,$00
	ret nz
	ld l,Interaction.var32
	ld a,(hl)
	add 13
	cp 5			; (de -13 à -9)
	ld a,$00
	ret nc
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	ld l,Interaction.xh
	sub (hl)
	call finAbs
	cp $04
	ld a,$00
	ret nc
	ld l,Interaction.var35
	ld (hl),a
	ld l,Interaction.var31
	inc (hl)
	ret
@inAir:
	inc (hl)
	ld bc,@jumpTable-1
	add c
	ld c,a
	jr nc,+
	inc b
+
	ld a,(bc)
	cp $ff
	ret nz
	xor a
	ld (hl),a
	ret

@jumpTable:
	.db 2 5 7 9 11 13 15 17 18 20 22 23 25 26 27 29 30 31 32 33 34 34
	.db 35 36 36 37 37 37 38 38 38 38 38 38 38 37 37 37 36 36 35 34 34 33
	.db 32 31 30 29 27 26 25 23 22 20 18 17 15 13 11 9 7 5 2 $ff

; Elle se trompe un peu : 3 fois sur 16, assez pour rater une cloche
@errors:
	.db 0 0 1 $ff 2 $fe 3 $fd 4 $fc 5 $fa 6 $f3 13 $f2

;;
; @param[out]	h	Le ballon ; zflag set s'il y en a un
findVolleyBall:
	ld h,$d2
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	inc l
	ld a,(hl)
	cp $17
	ret z
+
	inc h
	ld a,h
	cp $e0
	jr c,-
	or a
	ret

;;
; L'objet va vers x = a, un pixel par image ; z : il y est
volleyWalk:
	ld h,d
	ld l,Interaction.xh
	cp (hl)
	ret z
	jr c,+
	inc (hl)
	ret nz
	dec (hl)	; (jamais : x = $ff)
+
	dec (hl)
	or d
	ret

; Les deux pas du profil : l'image 2 ou 3
volleyWalkPose:
	ld a,(wFrameCounter)
	rrca
	rrca
	rrca
	and $01
	add $02
	ret


;;
<<<<<<< HEAD
; Zelda, l'arbitre ($2d ; Denis : « c'est Zelda qui fait l'arbitre, comme dans Mario Tennis ») : sur sa
=======
; Zelda, l'arbitre ($2d) : sur sa
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; chaise haute, elle suit le ballon des yeux ; à chaque point, elle se tourne vers celui qui marque. Link a
; gagné : elle vient lui faire un bisou, à sa gauche
volleyUmpire:
	ld a,(wBalladeVolleyState)
	or a
	jp z,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld a,PALH_ZELDA
	call loadPaletteHeader
+
	ld a,(wBalladeVolleyState)
	cp $08
	jr z,@kiss
	cp $05
	jr nc,@point
	call findVolleyBall
	jr nz,@front
	ld l,Interaction.xh
	ld a,(hl)
	cp VOLLEY_NET-$0c
	jr c,@left
	cp VOLLEY_NET+$0c
	jr nc,@right
@front:
	xor a
	ld b,a
	jp humanShow
@point:
	ld a,(wBalladeVolleyServe)
	or a
	jr z,@right
@left:
	ld b,$00
	jr +
@right:
	ld b,$01
+
	ld a,$02
	jp humanShow

@kiss:
	ld a,(w1Link.xh)
	sub $0b
	call volleyWalk
	ld b,a			; (le x où elle va)
	jr nz,+
	; arrivée derrière lui : elle descend sur la ligne
	ld l,Interaction.yh
	ld a,(hl)
	cp VOLLEY_Y
	jr z,@right
	inc (hl)
	call volleyWalkPose
	ld b,$01
	jp humanShow
+
	call volleyWalkPose
	ld b,$00
	jp humanShow

;;
; Un cœur du bisou ($2f) : il monte en se balançant, puis disparaît. var30 le temps qui reste
volleyHeart:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	call objectSetVisiblec0
	ld h,d
	ld l,Interaction.var30
	ld (hl),64
+
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	jp z,interactionDelete
	ld a,(hl)
	rrca
	ret c
	ld l,Interaction.yh
	dec (hl)
	and $0f
	cp $08
	ld l,Interaction.xh
	jr c,+
	inc (hl)
	ret
+
	dec (hl)
	ret

;;
; Un chiffre du score ($2e), en haut dans son coin : à gauche Link (vert), à droite Marine (orange). Quand
; il change, il clignote. var30 le temps qui reste à clignoter, var31 le chiffre montré
volleyDigit:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	jr c,+
	ld h,d
	ld l,Interaction.oamFlagsBackup
	ld a,$03
	ldi (hl),a
	ld (hl),a
+
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	ld a,(wBalladeVolleyScore)
	jr c,+
	ld a,(wBalladeVolleyScore+1)
+
	ld b,a
	ld h,d
	ld l,Interaction.var31
	cp (hl)
	jr z,+
	ld (hl),a
	dec l
	ld (hl),60
	ld a,b
	add a
	call showRelativeTile
+
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	or a
	ret z
	dec (hl)
	ld a,(hl)
	ld l,Interaction.visible
	set 7,(hl)
	and $08
	ret z
	res 7,(hl)
	ret


; ==================================================================================================
<<<<<<< HEAD
; Marine suit Link partout après la fin, avec son épée (Denis : « on lui donne une épée et elle joue
; avec nous ») : $19 Marine qui suit, $1a (plus utilisé : followRoomLoad la fait venir dans chaque
=======
; Marine suit Link partout après la fin, avec son épée :
; $19 Marine qui suit, $1a (plus utilisé : followRoomLoad la fait venir dans chaque
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; salle), $1b son coup d'épée. wBalladeMarineFollow : 1 quand elle suit Link.
; ==================================================================================================

;;
; Elle arrive avec Link dans la salle ($1a)
followSpawner:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,interactionDelete
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	ld l,a
	ld b,$19
	call createFinObjectAt
	jp interactionDelete

;;
; Marine qui suit Link ($19) : elle marche vers lui quand il s'éloigne ; quand l'épée de Link sort,
; elle frappe aussi ($1b) ; quand Link ne fait rien, elle chante. Chez elle (3:2a), elle reste là.
; var30 son attente entre deux coups, var31 sa direction (0 bas, 1 haut, 2 gauche, 3 droite) ; ses
; poses de DX : humanShow
follower:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @follow
	.dw @atHome

@init:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call followPlace
	call objectSetVisiblec2
	; chez elle (sa maison, 3:2a) : elle reste là, Link reviendra la chercher sur la plage
	ld a,(wActiveGroup)
	cp $03
	ret nz
	ld a,(wActiveRoom)
	cp $2a
	ret nz
	xor a
	ld (wBalladeMarineFollow),a
	call interactionIncState
	; elle chantera dans quelques secondes
	ld h,d
	ld l,Interaction.var34
	ld (hl),$01
	ld bc,TX_5b25
	jp showText

@follow:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,@home
	ld a,(wTextIsActive)
	or a
	ret nz
<<<<<<< HEAD
	call @bombCheck
=======
	call @bombThrow
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ret c
	call @idle
	call @walk
	jp @sword

<<<<<<< HEAD
; La bombe (Select : Marine l'emporte, INTERAC_MARINE $06) : humaine, elle ne peut pas venir de la
; tunique (Denis : « faut désincarner Marine vite fait ») : un nuage, la mouette s'envole de là où
; elle est, et la remporte ; la mouette rentrée, Marine réapparaît (un nuage) derrière Link.
; var3d : 1 pendant que la mouette vole. cflag : c tant qu'elle est cachée
@bombCheck:
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp INTERAC_MARINE
	jr nz,+
	inc l
	ld a,(hl)
	cp $06
	jr z,@carrier
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
=======
; La bombe que Link tenait (Select, balladeMarine.checkBombPower) : elle la prend, la lève au-dessus de sa
; tête et la lance, aussi loin que la mouette l'emportait, devant Link (dans son axe à lui : les énigmes
; du Coffre à Jouets restent les mêmes), par-dessus tout.
; var3d : la bombe (l'octet haut de son adresse ; 0 : rien) ; substate : 0 début, 1 elle la prend, 2 elle la
; lève, 3 la bombe vole ; var32 la direction de Link (4 : vers le haut, en vue de côté), var33-var34 où la
; bombe doit tomber ; counter1 le temps.
; @param[out]	cflag	c : elle est occupée
@bombThrow:
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld e,Interaction.var3d
	ld a,(de)
	or a
	ret z
<<<<<<< HEAD
	xor a
	ld (de),a
	call followPlace
	call objectSetVisiblec2
	call @puffHere
	or a
	ret
@carrier:
	ld e,Interaction.var3d
	ld a,(de)
	or a
	jr nz,++
	inc a
	ld (de),a
	; la mouette part de Marine, pas de la tunique de Link
	ld l,Interaction.yh
	ld e,l
	ld a,(de)
	ld (hl),a
	ld l,Interaction.xh
	ld e,l
	ld a,(de)
	ld (hl),a
	call stopSinging
	call @puffHere
	call objectSetInvisible
++
	scf
	ret

=======
	; toujours une bombe, pas en train d'exploser ?
	ld h,a
	ld l,Item.enabled
	ldi a,(hl)
	or a
	jr z,@@over
	ld a,(hl)
	cp ITEM_BOMB
	jr nz,@@over
	ld l,Item.var2f
	bit 4,(hl)
	jr nz,@@over
	; tant qu'elle la porte ou qu'elle vole, elle ne tombe pas
	ld l,Item.speedZ
	xor a
	ldi (hl),a
	ld (hl),a
	ld e,Interaction.substate
	ld a,(de)
	rst_jumpTable
	.dw @@start
	.dw @@take
	.dw @@lift
	.dw @@fly

@@over:
	ld h,d
	xor a
	ld l,Interaction.var3d
	ld (hl),a
	ld l,Interaction.substate
	ld (hl),a
	ld l,Interaction.zh
	ld (hl),a
	scf
	ret

@@start:
	call stopSinging
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),30
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ld a,(w1Link.direction)
	jr z,+
	ld a,$04
+
	ld e,Interaction.var32
	ld (de),a
	add a
	ld hl,@@reach
	rst_addAToHl
	ld a,(wRoomEdgeY)
	ld c,a
	ld a,(w1Link.yh)
	call @@target
	ld e,Interaction.var33
	ld (de),a
	inc hl
	ld a,(wRoomEdgeX)
	ld c,a
	ld a,(w1Link.xh)
	call @@target
	ld e,Interaction.var34
	ld (de),a
	; elle se tourne du même côté
	ld e,Interaction.var32
	ld a,(de)
	add a
	ld hl,@@poses
	rst_addAToHl
	ldi a,(hl)
	ld b,(hl)
	call humanShow
	scf
	ret

; La bombe vient au-dessus de sa tête
@@take:
	ld h,d
	ld l,Interaction.yh
	ld b,(hl)
	ld l,Interaction.xh
	ld c,(hl)
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	jr z,+
	ld a,b
	sub 14
	ld b,a
+
	call @@bombToward
	push af
	ld a,$f2
	call @@setHeight
	pop af
	jr z,+
	call interactionDecCounter1
	jr nz,@@busy
	call @@getBomb
	ld l,Item.yh
	ld (hl),b
	ld l,Item.xh
	ld (hl),c
+
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),12
@@busy:
	scf
	ret

; Elle prend son élan
@@lift:
	call @@getBomb
	ld a,$f0
	call @@setHeight
	call interactionDecCounter1
	jr nz,@@busy
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),$00
	ld a,SND_THROW
	call playSound
	scf
	ret

; La bombe vole, quatre pixels par image, en cloche ; Marine a sauté pour la lancer
@@fly:
	ld h,d
	ld l,Interaction.counter1
	inc (hl)
	ld a,(hl)
	cp 12
	jr c,+
	ld a,12
+
	ld hl,@@hop
	rst_addAToHl
	ld a,(hl)
	ld e,Interaction.zh
	ld (de),a
	ld h,d
	ld l,Interaction.var33
	ldi a,(hl)
	ld c,(hl)
	ld b,a
	call @@bombToward
	jp z,@@over
	; sa hauteur : 12 + (le temps passé * celui qui reste) / 8
	push hl
	ld l,Item.yh
	ld a,(hl)
	sub b
	call finAbs
	ld e,a
	ld l,Item.xh
	ld a,(hl)
	sub c
	call finAbs
	cp e
	jr nc,+
	ld a,e
+
	srl a
	srl a
	ld b,a
	ld e,Interaction.counter1
	ld a,(de)
	ld c,a
	xor a
	inc b
-
	add c
	jr nc,+
	ld a,$ff
	jr ++
+
	dec b
	jr nz,-
++
	srl a
	srl a
	srl a
	add 12
	cpl
	inc a
	pop hl
	call @@setHeight
	scf
	ret

; @param	a	La hauteur de la bombe (h) ; vue de côté : aucune, elle s'ajouterait à sa place à chaque image
@@setHeight:
	ld l,Item.zh
	ld (hl),a
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ret z
	ld (hl),$00
	ret

@@getBomb:
	ld e,Interaction.var3d
	ld a,(de)
	ld h,a
	ret

; La bombe avance vers un point, quatre pixels par image sur chaque axe
; @param	bc	Le point (y, x)
; @param[out]	h	La bombe
; @param[out]	zflag	z : elle y est
@@bombToward:
	call @@getBomb
	ld l,Item.xh
	ld a,(hl)
	ld e,c
	call @@step
	ld (hl),a
	ld l,Item.yh
	ld a,(hl)
	ld e,b
	call @@step
	ld (hl),a
	cp b
	ret nz
	ld l,Item.xh
	ld a,(hl)
	cp c
	ret

; a va vers e, de quatre au plus
@@step:
	cp e
	ret z
	jr c,+
	sub e
	cp $04
	jr c,++
	add e
	sub $04
	ret
+
	push bc
	ld b,a
	ld a,e
	sub b
	cp $04
	ld a,b
	pop bc
	jr c,++
	add $04
	ret
++
	ld a,e
	ret

; Un point devant Link, dans la salle (à huit pixels du bord au moins)
; @param	a	Où est Link sur cet axe
; @param	hl	De combien
; @param	c	Le bord de la salle
@@target:
	bit 7,(hl)
	jr nz,+
	add (hl)
	jr c,@@edge
	ld b,a
	ld a,c
	sub $08
	cp b
	ret c
	ld a,b
	ret
@@edge:
	ld a,c
	sub $08
	ret
+
	add (hl)
	jr nc,+
	cp $08
	ret nc
+
	ld a,$08
	ret

; Jusqu'où (y, x) : Link regarde en haut, à droite, en bas, à gauche ; vue de côté : au-dessus de lui
@@reach:
	.db -BALLADE_CARRY_FRAMES*2, 0
	.db 0, BALLADE_CARRY_FRAMES*2
	.db BALLADE_CARRY_FRAMES*2, 0
	.db 0, -BALLADE_CARRY_FRAMES*2
	.db -BALLADE_CARRY_FRAMES*3, 0
; Sa pose (humanShow) : de dos, de profil vers la droite, de face, de profil vers la gauche, de dos
@@poses:
	.db $01 $00, $02 $01, $00 $00, $02 $00, $01 $00
; Son petit saut
@@hop:
	.db $00 $fd $fb $f9 $f8 $f7 $f7 $f8 $f9 $fb $fd $ff $00

>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@puffHere:
	ld e,Interaction.yh
	ld a,(de)
	ld h,a
	ld e,Interaction.xh
	ld a,(de)
	ld l,a
	jp createFinPuffAt

; Quand Link ne fait rien (10 secondes sans bouger ni toucher un bouton), elle chante ; dès qu'il
; bouge, elle s'arrête. var38-var39 : où était Link ; var3a-var3b : depuis combien de temps
@idle:
	call singNotes
	ld a,(wGameKeysPressed)
	or a
	jr nz,@busy
	ld h,d
	ld l,Interaction.var38
	ld a,(w1Link.yh)
	cp (hl)
	jr nz,@busy
	inc l
	ld a,(w1Link.xh)
	cp (hl)
	jr nz,@busy
	ld l,Interaction.var3a
	inc (hl)
	jr nz,+
	inc l
	inc (hl)
+
	ld l,Interaction.var3b
	ld a,(hl)
	cp >600
	ret c
	dec l
	ld a,(hl)
	cp <600
	ret c
	jp startSinging
@busy:
	ld h,d
	ld l,Interaction.var38
	ld a,(w1Link.yh)
	ldi (hl),a
	ld a,(w1Link.xh)
	ldi (hl),a
	xor a
	ldi (hl),a
	ld (hl),a
	jp stopSinging

; Chez elle : elle reste là, et chante de temps en temps
@atHome:
	ld a,(wTextIsActive)
	or a
	ret nz
	jp islandSinging

@home:
	call stopSinging
	; elle rentre chez elle (un nuage)
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.xh
	ld l,(hl)
	ld h,a
	call createFinPuffAt
	jp interactionDelete

<<<<<<< HEAD
; Elle marche derrière Link, comme dans DX (Denis : « elle passe sur l'eau, elle nous suit pas ») :
=======
; Elle marche derrière Link, comme dans DX :
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; elle vise la case dans le dos de Link, un pixel par image sur chaque axe, sans marcher sur l'eau,
; un trou ou un mur ; coincée loin de lui 1,5 s : un nuage, elle réapparaît derrière lui.
; var3c : depuis combien de temps elle est coincée
@walk:
	ld a,(w1Link.direction)
	and $03
	add a
	ld hl,@behind
	rst_addAToHl
	ld a,(w1Link.yh)
	add (hl)
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	ld c,a
	; b, c = l'écart jusqu'à sa place
	ld h,d
	ld l,Interaction.yh
	ld a,b
	sub (hl)
	ld b,a
	ld l,Interaction.xh
	ld a,c
	sub (hl)
	ld c,a
	ld a,b
	call finAbs
	ld e,a
	ld a,c
	call finAbs
	add e
	cp 4
	ret c
	push bc
	ld e,$00		; les axes où elle a pu avancer
	; en y
	ld a,b
	or a
	jr z,+
	ld b,$01
	bit 7,a
	jr z,++
	ld b,$ff
++
	ld l,Interaction.yh
	ld a,(hl)
	add b
	add $04			; (ses pieds)
	ld b,a
	ld l,Interaction.xh
	ld c,(hl)
	call @walkable
	jr c,+
	ld h,d
	ld l,Interaction.yh
	ld a,b
	sub $04
	ld (hl),a
	inc e
+
	pop bc
	push bc
	; en x
	ld a,c
	or a
	jr z,+
	ld c,$01
	bit 7,a
	jr z,++
	ld c,$ff
++
	ld h,d
	ld l,Interaction.xh
	ld a,(hl)
	add c
	ld c,a
	ld l,Interaction.yh
	ld a,(hl)
	add $04
	ld b,a
	call @walkable
	jr c,+
	ld h,d
	ld l,Interaction.xh
	ld (hl),c
	inc e
+
	pop bc
	; coincée, et loin de Link : elle le rejoint d'un coup (un nuage)
	ld h,d
	ld l,Interaction.var3c
	ld a,e
	or a
	jr z,+
	ld (hl),$00
	jr @draw
+
	push bc
	ld c,40
	push hl
	call objectCheckLinkWithinDistance
	pop hl
	pop bc
	jr c,@draw
	inc (hl)
	ld a,(hl)
	cp 90
	jr c,@draw
	ld (hl),$00
	call @puffHere
	call followPlace
	call @puffHere
	ret

; @param	bc	La position à essayer (ses pieds)
; @param[out]	cflag	c si elle ne peut pas y aller (un mur, un trou, de l'eau)
@walkable:
	push bc
	push de
	call checkTileCollisionAt_disallowHoles
	pop de
	pop bc
	ret c
	push bc
	push de
	call checkTileAtPositionIsWater
	pop de
	pop bc
	ret

@behind:
	.db $10 $00, $00 $f0, $f0 $00, $00 $10	; Link regarde en haut, à droite, en bas, à gauche

@draw:
	ld h,d
	; son dessin : face, dos, profil (le plus grand des deux écarts)
	ld a,b
	call finAbs
	ld e,a
	ld a,c
	call finAbs
	cp e
	jr nc,@sideways
	bit 7,b
	ld a,$00		; vers le bas : de face
	jr z,@setDir
	ld a,$01		; vers le haut : de dos
	jr @setDir
@sideways:
	bit 7,c
	ld a,$03		; vers la droite
	jr z,@setDir
	ld a,$02		; vers la gauche
@setDir:
	ld l,Interaction.var31
	ld (hl),a
	; un pas toutes les 8 images, comme dans DX : de face et de dos, l'image retournée ; de profil,
	; l'image du pas (vers la droite : retournée)
	ld c,a
	ld a,(wFrameCounter)
	and $08
	rrca
	rrca
	rrca
	ld b,a			; b = le pas (0 ou 1)
	ld a,c
	cp $02
	jp c,humanShow		; a = 0 de face, 1 de dos ; b : retournée au pas
	sub $02
	ld c,a			; c = 1 vers la droite
	ld a,b
	add $02
	ld b,c
	jp humanShow

<<<<<<< HEAD
; Elle frappe toute seule un ennemi tout près (Denis : « elle ne tape que quand on tape, c'est
; débile ») : elle se tourne vers lui ; et aussi quand l'épée de Link sort, devant elle
=======
; Elle frappe toute seule un ennemi tout près :
; elle se tourne vers lui ; et aussi quand l'épée de Link sort, devant elle
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@sword:
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	call @nearEnemy
	jr c,+
	ld a,(w1WeaponItem.enabled)
	or a
	ret z
+
	ld h,d
	ld l,Interaction.var30
	ld (hl),30
	ld l,Interaction.var31
	ld a,(hl)
	add a
	ld hl,@swordOffsets
	rst_addAToHl
	ld b,(hl)
	inc hl
	ld c,(hl)
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	add b
	ld b,a
	ld l,Interaction.xh
	ld a,(hl)
	add c
	ld c,a
	ld l,Interaction.var31
	ld a,(hl)
	push af
	ld h,b
	ld l,c
	ld b,$1b
	call createFinObjectAt
	pop bc			; b = sa direction
	ret nz
	ld l,Interaction.var30	; (le coup d'épée : sa direction)
	ld (hl),b
	ld a,SND_SWORDSLASH
	jp playSound

@swordOffsets:
	.db $0e $00, $f2 $00, $00 $f2, $00 $0e	; bas, haut, gauche, droite

; Un ennemi à moins de 28 pixels (sur chaque axe) : elle se tourne vers lui (var31)
; @param[out]	cflag	c s'il y en a un
@nearEnemy:
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@nextEnemy
	ld l,Enemy.health
	ld a,(hl)
	or a
	jr z,@nextEnemy
	ld l,Enemy.yh
	ld b,(hl)
	ld e,Interaction.yh
	ld a,(de)
	sub b
	cpl
	inc a
	ld b,a			; b = y de l'ennemi - le sien
	ld l,Enemy.xh
	ld c,(hl)
	ld e,Interaction.xh
	ld a,(de)
	sub c
	cpl
	inc a
	ld c,a			; c = x de l'ennemi - le sien
	ld a,b
	call finAbs
	cp 28
	jr nc,@nextEnemy
	ld e,a
	ld a,c
	call finAbs
	cp 28
	jr nc,@nextEnemy
	cp e
	jr nc,@enemySide
	bit 7,b
	ld a,$00		; en bas
	jr z,@enemyDir
	inc a			; en haut
	jr @enemyDir
@enemySide:
	bit 7,c
	ld a,$03		; à droite
	jr z,@enemyDir
	dec a			; à gauche
@enemyDir:
	ld e,Interaction.var31
	ld (de),a
	scf
	ret
@nextEnemy:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	or a
	ret

;;
; Le coup d'épée de Marine ($1b) : un instant ; chaque ennemi qu'il touche perd 2 points de vie (une
; fois par coup : var31-var32, un bit par emplacement) ; les gros ennemis et les boss tiennent
marineSword:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisible81
	; sa direction (var30) : bas, haut (l'épée verticale, retournée en bas), gauche, droite
	; (horizontale)
	ld e,Interaction.var30
	ld a,(de)
	ld b,a
	ld h,d
	ld l,Interaction.oamTileIndexBase
	cp $02
	jr c,+
	ld a,(hl)
	add $04
	ld (hl),a
+
	ld l,Interaction.oamFlags
	ld a,b
	or a
	jr nz,+
	set 6,(hl)		; vers le bas : retournée
+
	cp $02
	jr nz,+
	; vers la gauche : retournée, ses deux moitiés échangées (l'animation 5 ; le miroir seul
<<<<<<< HEAD
	; (oamFlags bit 5) retournait chaque moitié sur place : l'épée à l'envers que Denis voyait)
=======
	; (oamFlags bit 5) retournerait chaque moitié sur place)
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	ld a,$05
	call interactionSetAnimation
+
	ld h,d
	ld l,Interaction.counter1
	ld (hl),12
	ret

@run:
	; les ennemis tout près tombent
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	ld l,Enemy.yh
	ld a,(hl)
	ld e,Interaction.yh
	ld b,a
	ld a,(de)
	sub b
	call finAbs
	cp $0e
	jr nc,+
	ld l,Enemy.xh
	ld a,(hl)
	ld e,Interaction.xh
	ld b,a
	ld a,(de)
	sub b
	call finAbs
	cp $0e
	jr nc,+
	; déjà touché par ce coup ?
	push hl
	ld a,h
	sub FIRST_ENEMY_INDEX
	ld b,a
	srl a
	srl a
	srl a
	add Interaction.var31
	ld e,a
	ld a,b
	and $07
	ld c,$01
	jr z,++
--
	sla c
	dec a
	jr nz,--
++
	ld a,(de)
	and c
	pop hl
	jr nz,+
	ld a,(de)
	or c
	ld (de),a
	ld l,Enemy.health
	ld a,(hl)
	sub $02
	jr nc,++
	xor a
++
	ld (hl),a
	ld a,SND_BOSS_DAMAGE
	call playSound
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jp c,-
	call interactionDecCounter1
	ret nz
	jp interactionDelete


;;
; Marine arrive avec Link dans la salle (appelé au chargement des objets de chaque salle, quand elle
; le suit : code/objectLoading.s), juste derrière lui
followRoomLoad:
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	ld l,a
	ld b,$19
	jp createFinObjectAt

;;
; Marine se place derrière Link (à sa première image dans la salle : au chargement de la salle, Link
; n'est pas encore à sa place)
followPlace:
	ld a,(w1Link.direction)
	and $03
	add a
	ld hl,@behind
	rst_addAToHl
	ld a,(w1Link.yh)
	add (hl)
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	ld c,a
	; derrière lui, c'est hors de l'écran (en entrant par le bord) : sur lui
	ld a,(wRoomEdgeY)
	dec a
	cp b
	jr c,+
	ld a,(wRoomEdgeX)
	dec a
	cp c
	jr nc,++
+
	ld a,(w1Link.yh)
	ld b,a
	ld a,(w1Link.xh)
	ld c,a
++
	ld h,d
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret

@behind:
	.db $10 $00, $00 $f0, $f0 $00, $00 $10	; Link regarde en haut, à droite, en bas, à gauche

;;
; Après la fin, en revenant dans un donjon (son nom s'affiche : INTERAC_DUNGEON_STUFF $00) : il est
; comme neuf. Ses portes à clé, ses énigmes, ses boss et ses coffres reviennent (les drapeaux de
; ses salles, sauf « visitée » ; dans la salle du boss, on garde le réceptacle déjà pris), ses
; petites clés et sa clé du boss repartent à zéro. (La Fosse de Bulle, $09, n'en fait pas partie.)
resetDungeon:
<<<<<<< HEAD
	; (Denis) La boussole et la carte : d'office, dans chaque donjon (leurs coffres donnent des
=======
	; La boussole et la carte : d'office, dans chaque donjon (leurs coffres donnent des
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	; rubis : postGameChest)
	ld a,(wDungeonIndex)
	cp $10
	jr nc,+
	push af
	ld hl,wDungeonCompasses
	call setFlag
	pop af
	ld hl,wDungeonMaps
	call setFlag
+
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	ret z
	ld a,(wDungeonIndex)
	cp $09
	ret z
	cp $0f
	ret nc
	push de
	; les petites clés, la clé du boss
	ld hl,wDungeonSmallKeys
	rst_addAToHl
	ld (hl),$00
	ld a,(wDungeonIndex)
	ld hl,wDungeonBossKeys
	call unsetFlag
	; les salles du donjon (w2DungeonLayout, banque 2 de la WRAM)
	ld c,$00
@nextRoom:
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w2DungeonLayout
	ld ($ff00+R_SVBK),a
	ld b,>w2DungeonLayout
	ld a,(bc)
	ld b,a
	pop af
	ld ($ff00+R_SVBK),a
	ld a,b
	or a
	jr z,@skip
	; la salle du boss garde son réceptacle (le drapeau $20)
	push bc
	call getRoomDungeonProperties
	ld a,b
	pop bc
	and DUNGEONROOMPROPERTY_BOSS
	ld e,$10		; on garde : visitée
	jr z,+
	ld e,$30		; (la salle du boss : visitée, le réceptacle pris)
+
	ld a,(wDungeonFlagsAddressH)
	ld h,a
	ld l,b
	ld a,(hl)
	and e
	ld (hl),a
@skip:
	inc c
	jr nz,@nextRoom
	pop de
	ret

;;
<<<<<<< HEAD
; Un coffre de boussole ou de carte (on les a d'office) donne 10 rubis (Denis : moins d'argent) ; après la fin, un coffre
=======
; Un coffre de boussole ou de carte (on les a d'office) donne 10 rubis (moins d'argent) ; après la fin, un coffre
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; qui donne un objet déjà eu (pas une clé, des rubis ni un quart de cœur) aussi
; @param	bc	Le contenu du coffre (le trésor, son sous-type) ; modifié
postGameChest:
	ld a,b
	or a
	ret z
	cp TREASURE_RUPEES
	ret z
	cp TREASURE_HEART_PIECE
	ret z
	cp TREASURE_SMALL_KEY
	ret z
	cp TREASURE_BOSS_KEY
	ret z
	; la boussole et la carte : on les a déjà (resetDungeon), toujours des rubis à la place
	cp TREASURE_COMPASS
	jr z,@rupees
	cp TREASURE_MAP
	jr z,@rupees
	push bc
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	pop bc
	ret z
	ld a,b
	push bc
	call checkTreasureObtained
	pop bc
	ret nc
@rupees:
	ld bc,TREASURE_OBJECT_RUPEES_02
	ret


;;
; Marine chante la Ballade du Poisson-Rêve (MUS_TITLESCREEN : la Ballade chantée par Marine) ; des
; notes s'envolent. var35 la musique d'avant, var36 elle chante, var37 le temps avant la note
startSinging:
	; (une musique choisie avec Zelda : elle l'écoute, elle ne la coupe pas)
	ld a,(wBalladeSong)
	or a
	ret nz
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	ld a,(wActiveMusic)
	ld e,Interaction.var35
	ld (de),a
	; (la musique en cours : en changeant d'écran, le jeu remet celle de l'écran)
	ld a,MUS_TITLESCREEN
	ld (wActiveMusic),a
	jp playSound

stopSinging:
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	; de nouveau de face
	ld b,a
	call humanShow
	ld e,Interaction.var35
	ld a,(de)
	ld (wActiveMusic),a
	jp playSound

; Pendant qu'elle chante : elle se balance (singPose) ; une note qui s'envole, de temps en temps
singNotes:
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret z
	call singPose
	ld h,d
	ld l,Interaction.var37
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld (hl),40
	call getRandomNumber
	and $01
	ld bc,$f800
	jp objectCreateFloatingMusicNote

;;
; Pendant qu'elle chante, elle se balance comme dans DX (MarinCreditsSpriteVariants 8, 8, 8, 9, 10,
; 10, 10, 9 : penchée, droite, penchée de l'autre côté, droite ; 16 images chacune)
singPose:
	ld a,(wFrameCounter)
	swap a
	and $07
	ld hl,@sway
	rst_addAToHl
	ld a,(hl)
	ld b,$00
	cp $06
	jr c,+
	ld a,$04		; (6 : la 4 retournée)
	inc b
+
	jp humanShow

@sway:
	.db $04 $04 $04 $05 $06 $06 $06 $05

;;
; Marine humaine (spr_marine_human, tools/make_marine_dx.py : ses poses de Link's Awakening DX) :
; montre l'image a (0 de face, 1 de dos, 2-3 de profil vers la gauche, 4-5 elle chante), retournée
; si b = 1 (l'animation 5 d'INTERAC_BALLADE_CREUSE). En relatif : le jeu recale oamTileIndexBase
; selon la place des images en mémoire vidéo. var3e l'image montrée (4 x l'image), var3f retournée
humanShow:
	add a
	add a
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ld l,Interaction.var3f
	ld a,(hl)
	cp b
	ret z
	ld (hl),b
	ld a,b
	or a
	jr z,+
	ld a,$05
+
	jp interactionSetAnimation

;;
; Marine sur son île : de temps en temps, elle chante (var33-var34 : le temps qui reste avant de
; chanter, ou de s'arrêter)
islandSinging:
	call singNotes
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	inc l
	or (hl)
	jr nz,@wait
	; le moment de chanter, ou de s'arrêter
	ld e,Interaction.var36
	ld a,(de)
	or a
	jr nz,@stop
	call startSinging
	ld h,d
	ld l,Interaction.var33
	ld (hl),<600
	inc l
	ld (hl),>600
	ret
@stop:
	call stopSinging
	; la prochaine fois : dans 20 à 40 secondes
	call getRandomNumber
	and $07
	add $05
	ld h,d
	ld l,Interaction.var34
	ld (hl),a
	dec l
	ld (hl),$00
	ret
@wait:
	ld l,Interaction.var33
	ld a,(hl)
	sub $01
	ldi (hl),a
	ld a,(hl)
	sbc $00
	ld (hl),a
	ret
