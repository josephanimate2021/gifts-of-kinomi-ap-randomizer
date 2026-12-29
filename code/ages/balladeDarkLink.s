; ==================================================================================================
; BALLADE: Dark Link (la Tour Sans-Nuit, 2F ; ENEMY_LINK_MIMIC, object_code/ages/enemies/linkMimic.s).
;
<<<<<<< HEAD
; Plus un reflet des gestes de Link, un vrai duel (Denis : « il faudrait qu'il soit autonome ») :
=======
; Plus un reflet des gestes de Link, un vrai duel :
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; il tourne autour de Link à bonne distance et esquive ses coups d'épée d'un bond en arrière ;
; aligné et assez près, il se met en garde, puis se fend sur Link ; après la fente, il rebondit en
; arrière et souffle un instant : c'est là qu'on le touche.
;
; Ici, il réfléchit (la banque des ennemis est pleine) ; linkMimic.s le fait bouger (bit 0 de var34)
; et l'anime (bit 1), et met var35 à 1 s'il a buté contre un mur.
;
<<<<<<< HEAD
; Denis (28/10) : « il m'envoie même pas de coup d'épée, il faut juste me foncer dessus, je veux
; qu'il me balance des bombes, qu'il m'envoie des flèches dans la gueule ! » : sa fente est un coup
=======
; Épée, bombes et flèches : sa fente est un coup
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; d'épée (on voit l'épée, devant lui : le coup d'épée de Marine, INTERAC_BALLADE_CREUSE $1b, qui ne
; touche pas les ennemis) ; en garde, de temps en temps, il tire une flèche (PART_ENEMY_ARROW) s'il
; est aligné avec Link, sinon il lance une bombe (PART_BOMB, qui explose en tombant).
;
<<<<<<< HEAD
; Denis (27/12) : « il fait qu'envoyer des bombes alors que je suis à côté ! » (de travers, il ne savait
; que ça : 31 bombes et 4 coups d'épée en une minute à côté de lui). Maintenant : tout près, l'épée,
; même de travers ; les flèches et les bombes, seulement de loin (DARKLINK_FAR). Il garde sa direction
; 8 images (en diagonale, il hésitait à chaque image) et, contre un mur, il part dans l'autre sens.
; Battu, il ne revient plus (il revenait dès qu'on repassait dans la salle).
;
; Puis : « il est trop simple, il prend cinq coups d'épée ; j'en veux au moins 20, puis il devient tout
; clignotant orange et gris, on comprend qu'il est en berserker et violent ». Sa vie se compte en coups
=======
; Tout près, l'épée,
; même de travers ; les flèches et les bombes, seulement de loin (DARKLINK_FAR). Il garde sa direction
; 8 images (sinon, en diagonale, il hésite à chaque image) et, contre un mur, il part dans l'autre sens.
; Battu, il ne revient plus.
;
; Sa vie se compte en coups
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
; (collisionEffects.s : un point par coup, quelle que soit l'épée) : 20, puis DARKLINK_BERSERK en
; berserker : il se fige (la terre tremble), clignote, n'esquive plus, fonce, enchaîne deux ou trois
; fentes, tire plus vite, puis souffle un instant sur place.
;
; var30 : l'animation (la direction où il regarde) ; var31 : la phase ; var32 : le sens où il
; tourne ; var33 : l'épée de Link déjà vue pendant ce coup-ci ; var36 : le bond qui suit une fente ;
; var3a : son épée (l'emplacement de l'objet, 0 sans) ; var3b : l'attente avant de tirer ; var3c :
; la bombe qu'il va lancer (l'emplacement de la part, 0 sans) ; var37 : images avant de choisir une
; autre direction ; var38 : 1 = berserker ; var39 : les fentes qui restent à enchaîner.
; ==================================================================================================

.define DARKLINK_NEAR	36	; (écart vertical + écart horizontal) : un coup d'épée, même de travers
.define DARKLINK_LUNGE	48	; un coup d'épée s'il est aligné
.define DARKLINK_FAR	52	; au-delà : les flèches et les bombes

;;
; @param	d	Dark Link
think:
	; Déjà battu : il ne revient pas
	call getThisRoomFlags
	and $80
	jp nz,enemyDelete

	ld e,Enemy.var34
	xor a
	ld (de),a
	call @rage
	call @throwBomb
	call @swordFollows
	ld e,Enemy.var31
	ld a,(de)
	rst_jumpTable
	.dw @guard
	.dw @windup
	.dw @lunge
	.dw @recover
	.dw @hop
	.dw @explode

;;
; Le mode berserker : il commence quand il ne reste que DARKLINK_BERSERK coups ; ensuite, il clignote
; (la palette 7, son gris ; la 3, l'orange)
@rage:
	ld h,d
	ld l,Enemy.var38
	ld a,(hl)
	or a
	jr nz,@flash
	ld l,Enemy.health
	ld a,(hl)
	cp DARKLINK_BERSERK+1
	ret nc
	ld l,Enemy.var38
	ld (hl),$01
	ld l,Enemy.var31
	ld (hl),$05
	ld l,Enemy.zh
	ld (hl),$00
	ld l,Enemy.counter1
	ld (hl),70
	; (intouchable, sans le clignotement du jeu)
	ld l,Enemy.invincibilityCounter
	ld (hl),-70
	ld a,40
	call setScreenShakeCounter
	ld a,SND_RUMBLE2
	call playSound
	ld h,d
@flash:
	ld b,$07
	ld a,(wFrameCounter)
	and $04
	jr z,+
	ld b,$03
+
	ld l,Enemy.oamFlagsBackup
	ld a,(hl)
	and $f8
	or b
	ldi (hl),a
	ld (hl),a
	ret

;;
; @param[out]	zflag	nz s'il est en berserker (et toujours nc)
@isBerserk:
	ld e,Enemy.var38
	ld a,(de)
	or a
	ret

; Il explose de colère : immobile, puis il fonce
@explode:
	call @faceLink
	ld h,d
	ld l,Enemy.counter1
	dec (hl)
	ret nz
	xor a
	ld l,Enemy.counter2
	ld (hl),a
	ld l,Enemy.var36
	ld (hl),a
	ld l,Enemy.var37
	ld (hl),a
	ld l,Enemy.var31
	ld (hl),a
	ret

; En garde : il tourne autour de Link ; tout près, ou aligné et un peu plus loin, il prépare son coup
; d'épée ; loin, une flèche ou une bombe de temps en temps
@guard:
	call @checkDodge
	ret c
	ld c,DARKLINK_FAR
	call objectCheckLinkWithinDistance
	jr c,+
	call @rangedAttack
	jr @move
+
	ld h,d
	ld l,Enemy.counter2
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	jr @move
+
	ld c,DARKLINK_NEAR
	call objectCheckLinkWithinDistance
	jr c,@attack
	ld c,DARKLINK_LUNGE
	call objectCheckLinkWithinDistance
	jr nc,@move
	call @aligned
	jr nc,@move
@attack:
	; La garde (14 images, immobile) ; en berserker, 7, et deux ou trois fentes de suite
	call @faceLink
	ld bc,$0e00
	call @isBerserk
	jr z,+
	call getRandomNumber
	and $01
	inc a
	ld b,7
	ld c,a
+
	ld h,d
	ld l,Enemy.var31
	ld (hl),$01
	ld l,Enemy.counter1
	ld (hl),b
	ld l,Enemy.var39
	ld (hl),c
	ret

@move:
	; Il a buté : il tourne dans l'autre sens
	ld h,d
	ld l,Enemy.var35
	ld a,(hl)
	ld (hl),$00
	or a
	jr nz,@turnBack
	; La même direction pendant 8 images
	ld l,Enemy.var37
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ld l,Enemy.var34
	ld (hl),$03
	ret
+
	; Berserker : droit sur Link
	call @isBerserk
	ld b,$00
	jr nz,@go
	; Trop près : il recule ; trop loin : il se place en face de Link (pour sa flèche), puis il
	; approche ; sinon, il tourne autour (le sens change de temps en temps)
	ld c,28
	call objectCheckLinkWithinDistance
	ld b,$10
	jr c,@go
	ld c,56
	call objectCheckLinkWithinDistance
	jr nc,@lineUp
	call getRandomNumber
	and $07
	jr nz,@around
@turnBack:
	ld e,Enemy.var32
	ld a,(de)
	xor $10
	ld (de),a
@around:
	ld e,Enemy.var32
	ld a,(de)
	add $08
	ld b,a
@go:
	push bc
	call @faceLink
	call objectGetAngleTowardLink
	pop bc
	add b
	and $1f
@goAngle:
	ld h,d
	ld l,Enemy.angle
	ld (hl),a
	ld l,Enemy.speed
	ld (hl),SPEED_100
	call @isBerserk
	jr z,+
	ld l,Enemy.speed
	ld (hl),SPEED_180
+
	ld l,Enemy.var37
	ld (hl),7
	ld l,Enemy.var34
	ld (hl),$03
	ret

; Loin : le plus petit des deux écarts d'abord
@lineUp:
	call @aligned
	ld b,$00
	jr c,@go
	call @faceLink
	ld h,d
	ld l,Enemy.yh
	ld a,(w1Link.yh)
	sub (hl)
	call @abs
	ld b,a
	ld l,Enemy.xh
	ld a,(w1Link.xh)
	sub (hl)
	call @abs
	cp b
	jr c,+
	ld l,Enemy.yh
	ld a,(w1Link.yh)
	cp (hl)
	ld a,$00
	jr c,@goAngle
	ld a,$10
	jr @goAngle
+
	ld a,(w1Link.xh)
	cp (hl)
	ld a,$18
	jr c,@goAngle
	ld a,$08
	jr @goAngle

; La garde : il regarde Link, puis se fend droit sur lui
@windup:
	ld h,d
	ld l,Enemy.counter1
	dec (hl)
	ret nz
	call @faceLink
	call objectGetAngleTowardLink
	ld h,d
	ld l,Enemy.angle
	ld (hl),a
	ld l,Enemy.speed
	ld (hl),SPEED_300
	ld l,Enemy.counter1
	ld (hl),16
	ld l,Enemy.var35
	ld (hl),$00
	ld l,Enemy.var31
	ld (hl),$02
	call @swing
	ld a,SND_SWORDSLASH
	jp playSound

; La fente (16 images, ou jusqu'au mur), puis il souffle (40 images)
@lunge:
	ld h,d
	ld l,Enemy.var35
	ld a,(hl)
	or a
	jr nz,@stop
	ld l,Enemy.counter1
	dec (hl)
	jr z,@stop
	ld l,Enemy.var34
	ld (hl),$03
	ret
@stop:
	; Berserker : une autre fente, tout de suite
	ld h,d
	ld l,Enemy.var39
	ld a,(hl)
	or a
	jr z,@lastLunge
	dec (hl)
	ld l,Enemy.var31
	ld (hl),$01
	ld l,Enemy.counter1
	ld (hl),9
	ret
@lastLunge:
	; Berserker : à bout de souffle, sur place (44 images) : c'est là qu'on le touche
	call @isBerserk
	jr z,@bounce
	ld l,Enemy.var31
	ld (hl),$03
	ld l,Enemy.counter1
	ld (hl),44
	ret
@bounce:
	; Il rebondit en arrière (sans rester collé à Link), puis il souffle (var36 : après le bond)
	ld h,d
	ld l,Enemy.var36
	ld (hl),$01
	jp @hopAway

; Il souffle : immobile, sans esquive ; puis il se remet en garde (45 images avant une autre fente)
@recover:
	ld h,d
	ld l,Enemy.counter1
	dec (hl)
	ret nz
	ld l,Enemy.var31
	ld (hl),$00
	ld l,Enemy.counter2
	ld (hl),45
	call @isBerserk
	ret z
	ld (hl),8
	ret

; Le bond en arrière
@hop:
	ld e,Enemy.var34
	ld a,$01
	ld (de),a
	ld c,$20
	call objectUpdateSpeedZ_paramC
	ret nz
	; Posé : en garde, ou essoufflé après une fente (50 images)
	ld h,d
	ld l,Enemy.var36
	ld a,(hl)
	ld (hl),$00
	ld l,Enemy.var31
	or a
	jr nz,+
	ld (hl),a
	ret
+
	ld (hl),$03
	ld l,Enemy.counter1
	ld (hl),50
	ret

;;
; Quand l'épée de Link apparaît à moins de 28 pixels (une fois par coup), trois fois sur quatre il
; bondit en arrière. En berserker, jamais.
; @param[out]	cflag	c s'il bondit
@checkDodge:
	call @isBerserk
	ret nz
	ld a,(w1WeaponItem.enabled)
	or a
	jr z,@noSword
	ld a,(w1WeaponItem.id)
	cp ITEM_SWORD
	jr nz,@noSword
	ld e,Enemy.var33
	ld a,(de)
	or a
	ret nz			; (déjà vue : nc)
	ld h,d
	ld l,Enemy.yh
	ld a,(w1WeaponItem.yh)
	sub (hl)
	call @abs
	cp 28
	ret nc
	ld l,Enemy.xh
	ld a,(w1WeaponItem.xh)
	sub (hl)
	call @abs
	cp 28
	ret nc
	ld e,Enemy.var33
	ld a,$01
	ld (de),a
	call getRandomNumber
	and $03
	ret z			; (une fois sur quatre, il encaisse : nc)
	call @hopAway
	scf
	ret

;;
; Le bond : à l'opposé de Link
@hopAway:
	call objectGetAngleTowardLink
	xor $10
	ld h,d
	ld l,Enemy.angle
	ld (hl),a
	ld l,Enemy.speed
	ld (hl),SPEED_200
	ld l,Enemy.var31
	ld (hl),$04
	ld bc,-$200
	call objectSetSpeedZ
	ld a,SND_JUMP
	jp playSound
@noSword:
	ld e,Enemy.var33
	xor a
	ld (de),a
	ret

;;
; @param[out]	cflag	c si Link est sur la même ligne ou la même colonne (à 10 pixels près)
@aligned:
	ld h,d
	ld l,Enemy.yh
	ld a,(w1Link.yh)
	sub (hl)
	call @abs
	cp 10
	ret c
	ld l,Enemy.xh
	ld a,(w1Link.xh)
	sub (hl)
	call @abs
	cp 10
	ret

;;
; Il regarde Link (l'animation de la direction : 0 haut, 1 droite, 2 bas, 3 gauche)
@faceLink:
	call objectGetAngleTowardLink
	add $04
	and $18
	rrca
	rrca
	rrca
	ld h,d
	ld l,Enemy.var30
	cp (hl)
	ret z
	ld (hl),a
	jp enemySetAnimation

@abs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Le coup d'épée de la fente : l'épée de Marine (INTERAC_BALLADE_CREUSE $1b) devant lui, dans sa
; direction ; elle ne touche pas les ennemis (var31-var32 : « déjà touchés », tous)
@swing:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$1b
	ld e,Enemy.var30
	ld a,(de)
	push hl
	ld hl,@swordDirections
	rst_addAToHl
	ld a,(hl)
	pop hl
	ld l,Interaction.var30
	ld (hl),a
	inc l
	ld (hl),$ff
	inc l
	ld (hl),$ff
	ld e,Enemy.var3a
	ld a,h
	ld (de),a
	jr @placeSword

; L'épée suit Dark Link pendant la fente (tant qu'elle est là)
@swordFollows:
	ld e,Enemy.var3a
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,@noSword2
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,@noSword2
	inc l
	ld a,(hl)
	cp $1b
	jr nz,@noSword2
@placeSword:
	ld e,Enemy.var30
	ld a,(de)
	add a
	push hl
	ld hl,@swordOffsets
	rst_addAToHl
	ld b,(hl)
	inc hl
	ld c,(hl)
	pop hl
	ld e,Enemy.yh
	ld a,(de)
	add b
	ld l,Interaction.yh
	ld (hl),a
	ld e,Enemy.xh
	ld a,(de)
	add c
	ld l,Interaction.xh
	ld (hl),a
	ret
@noSword2:
	xor a
	ld (de),a
	ret

; Sa direction (0 haut, 1 droite, 2 bas, 3 gauche) -> celle de l'épée de Marine (bas, haut, gauche,
; droite) ; la place de l'épée devant lui
@swordDirections:
	.db $01 $03 $00 $02
@swordOffsets:
	.db $f2 $00, $00 $0e, $0e $00, $00 $f2

;;
; Loin de Link, de temps en temps (toutes les 1,3 à 1,8 s) : aligné, une flèche (trois fois sur
; quatre) ; sinon, une fois sur deux une bombe (l'autre fois, il réessaie 12 images plus tard)
@rangedAttack:
	ld h,d
	ld l,Enemy.var3b
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	call getRandomNumber
	and $1f
	ld c,a
	call @isBerserk
	ld a,80
	jr z,+
	ld a,30
+
	add c
	ld h,d
	ld l,Enemy.var3b
	ld (hl),a
	; pas aligné : une fois sur deux une bombe, sinon il réessaie bientôt (pour une flèche)
	call @aligned
	jr c,+
	call getRandomNumber
	rrca
	jr c,@bomb
	ld h,d
	ld l,Enemy.var3b
	ld (hl),12
	ret
+
	; (une fois sur quatre, une bombe quand même)
	call getRandomNumber
	and $03
	jr z,@bomb
	; La flèche, droit sur Link
	call getFreePartSlot
	ret nz
	ld (hl),PART_ENEMY_ARROW
	call objectCopyPosition
	push hl
	call objectGetAngleTowardLink
	add $04
	and $18
	pop hl
	ld l,Part.angle
	ld (hl),a
	ld a,SND_THROW
	jp playSound

	; La bombe : elle apparaît dans sa main ; il la lance à l'image suivante (@throwBomb)
@bomb:
	ld e,Enemy.var3c
	ld a,(de)
	or a
	ret nz
	call getFreePartSlot
	ret nz
	ld (hl),PART_BOMB
	call objectCopyPosition
	ld l,Part.relatedObj1
	ld (hl),Enemy.start
	inc l
	ld (hl),d
	ld e,Enemy.var3c
	ld a,h
	ld (de),a
	ret

; La bombe prête (dans sa main : son état 1) : il la lance vers Link
@throwBomb:
	ld e,Enemy.var3c
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Part.id
	ld a,(hl)
	cp PART_BOMB
	jr nz,@noBomb
	ld l,Part.state
	ld a,(hl)
	or a
	ret z
	cp $01
	jr nz,@noBomb
	ld (hl),$02
	push hl
	call objectGetAngleTowardLink
	pop hl
	ld l,Part.angle
	ld (hl),a
	ld a,SND_THROW
	call playSound
@noBomb:
	ld e,Enemy.var3c
	xor a
	ld (de),a
	ret
