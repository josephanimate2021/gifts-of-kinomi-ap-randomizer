; ==================================================================================================
; BALLADE: les gardes de la Tour Sans-Nuit (Link prisonnier, balladePrison.s) : leur regard, et la
; boîte où Link se cache (dessins faits à la main : art/gardes.txt).
;
; - La boîte en carton (INTERAC_BALLADE_CREUSE $04) : A devant une boîte, Link entre dedans ; elle
;   le suit, ses bottes dépassent ; Link est caché, sans collisions (bit 2 de
;   wDisableLinkCollisionsAndMenu : les gardes ne le voient pas) et sans objets (wccd8). A : il en
;   sort, la boîte reste par terre (wBalladeBox : la boîte portée, 0 sinon).
; - Le contrôleur ($05) crée le regard des gardes (deux points rouges devant chacun, $06).
;   Quand un garde aurait vu Link dans sa boîte, un « ? » apparaît au-dessus de lui ($07).
; ==================================================================================================

;;
; La boîte en carton (d = la boîte)
box:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @onFloor
	.dw @worn

@init:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	xor a
	ld (wBalladeBox),a
	jp objectSetVisiblec2

@onFloor:
	; Par terre, elle est solide (on passait dessous)
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld a,(wBalladeBox)
	or a
	ret nz
	; Link entre dans la boîte : l'image avec ses bottes
	ld a,d
	ld (wBalladeBox),a
	call interactionIncState
	ld e,Interaction.oamTileIndexBase
	ld a,(de)
	sub $04
	ld (de),a
	call @hideLink
	ld a,SND_PICKUP
	jp playSound

@worn:
	; La boîte suit Link ; Link reste caché
	ld hl,w1Link
	call objectTakePosition
	call @hideLink
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wGameKeysJustPressed)
	and BTN_A
	ret z
	; A : Link sort ; la boîte reste par terre
	ld hl,wDisableLinkCollisionsAndMenu
	res 2,(hl)
	xor a
	ld (wccd8),a
	ld (wBalladeBox),a
	ld hl,w1Link.visible
	set 7,(hl)
	ld l,<w1Link.collisionType
	set 7,(hl)
	ld e,Interaction.oamTileIndexBase
	ld a,(de)
	add $04
	ld (de),a
	ld e,Interaction.pressedAButton
	xor a
	ld (de),a
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ld a,SND_DOORCLOSE
	jp playSound

@hideLink:
	ld hl,w1Link.visible
	res 7,(hl)
	ld l,<w1Link.collisionType
	res 7,(hl)
	; (le code de Link remet ses collisions à chaque image : celles-ci, les gardes les lisent
	; aussi, checkLinkCollisionsEnabled)
	ld hl,wDisableLinkCollisionsAndMenu
	set 2,(hl)
	ld a,$01
	ld (wccd8),a
	ret


;;
; Le contrôleur : crée le regard des gardes, puis les surveille (d = le contrôleur ;
; var30-var3f : l'attente avant un autre « ? », un octet par emplacement d'ennemi)
controller:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	inc a
	ld (de),a
	; Vu par deux gardes à la fois : le 1er réveille Link à l'escalier (ambiGuard.s, il débloque
	; tout), mais le 2e a déjà rebloqué le menu (wMenuDisabled = $80) juste avant ; la salle
	; rechargée, plus personne ne le débloquait (le menu et les escaliers bloqués pour de bon)
	xor a
	ld (wMenuDisabled),a
	ld (wDisabledObjects),a
	ld (wDisableScreenTransitions),a
	; Pour chaque garde : deux points de regard
	ld h,FIRST_ENEMY_INDEX
@nextGuard:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@skipGuard
	inc l
	ld a,(hl)
	cp ENEMY_AMBI_GUARD
	jr nz,@skipGuard
	push hl
	ld b,$06
	ld c,h
	ld e,$01
	call @createK
	pop hl
	push hl
	ld b,$06
	ld c,h
	ld e,$02
	call @createK
	pop hl
@skipGuard:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@nextGuard
	ret

@watch:
	; Link dans sa boîte : un garde qui le « voit » ne voit qu'une boîte : « ? »
	ld h,FIRST_ENEMY_INDEX
@nextEnemy:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@nextOne
	inc l
	ld a,(hl)
	cp ENEMY_AMBI_GUARD
	jr nz,@nextOne
	; son attente
	push hl
	ld a,h
	and $0f
	add Interaction.var30
	ld l,a
	ld h,d
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	ld b,(hl)
	ld c,l
	pop hl
	ld a,(wBalladeBox)
	or a
	jr z,@nextOne
	ld l,Enemy.var34
	bit 0,(hl)
	jr z,@nextOne
	res 0,(hl)
	ld a,b
	or a
	jr nz,@nextOne
	; « ? » au-dessus de lui, et il attend un peu avant le prochain
	push hl
	ld l,c
	ld h,d
	ld (hl),90
	pop hl
	push hl
	call getFreeInteractionSlot
	jr nz,++
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$07
	ld b,h
	pop hl
	push hl
	ld l,Enemy.yh
	ld a,(hl)
	sub $14
	ld c,a
	ld l,Enemy.xh
	ld a,(hl)
	ld h,b
	ld l,Interaction.xh
	ld (hl),a
	ld l,Interaction.yh
	ld (hl),c
++
	pop hl
@nextOne:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@nextEnemy
	ret

;;
; Crée un objet : b = son sous-type, c = sa cible (emplacement), e = sa distance
@create:
	ld e,$00
@createK:
	push bc
	push de
	call getFreeInteractionSlot
	pop de
	pop bc
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),b
	inc l
	ld (hl),c		; var03 : la cible
	ld l,Interaction.var30
	ld (hl),e		; la distance (le regard)
	ret


;;
; Un point du regard ($06) : devant son garde (var03), à var30 x 14 pixels
gaze:
	call initObject
	ld e,Interaction.var03
	ld a,(de)
	ld h,a
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jp z,interactionDelete
	; caché quand le garde a vu Link, ou quand il scintille
	ld l,Enemy.visible
	ld a,(hl)
	ld e,Interaction.visible
	and $80
	ld b,a
	ld l,Enemy.state
	ld a,(hl)
	cp $0f
	jr c,+
	ld b,$00
+
	ld a,(de)
	and $7f
	or b
	ld (de),a
	; sa direction (la plus proche des quatre)
	ld l,Enemy.angle
	ld a,(hl)
	add $04
	and $18
	rrca
	rrca
	ld c,a			; 0 haut, 2 droite, 4 bas, 6 gauche
	ld e,Interaction.var30
	ld a,(de)
	ld b,a			; 1 ou 2
	push hl
	ld hl,@offsets
	ld a,c
	rst_addAToHl
	ld c,(hl)		; dy
	inc hl
	ld e,(hl)		; dx
	pop hl
	ld a,c
	dec b
	jr z,+
	add c
	ld c,a
	ld a,e
	add e
	ld e,a
	jr ++
+
	ld a,e
++
	; a = dx, c = dy
	ld b,a
	ld l,Enemy.xh
	ld a,(hl)
	add b
	ld b,a
	ld l,Enemy.yh
	ld a,(hl)
	add c
	ld e,Interaction.yh
	ld (de),a
	ld e,Interaction.xh
	ld a,b
	ld (de),a
	ret

@offsets:
	.db -14, 0,  0, 14,  14, 0,  0, -14	; haut, droite, bas, gauche (dy, dx)

;;
; La première image : son dessin, visible au-dessus de tout
initObject:
	ld e,Interaction.state
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	call interactionInitGraphics
	jp objectSetVisible80


;;
; « ? » ($07) : une seconde, puis il s'en va
question:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call initObject
	ld e,Interaction.counter1
	ld a,60
	ld (de),a
	ret
+
	call interactionDecCounter1
	ret nz
	jp interactionDelete
