; ==================================================================================================
; BALLADE: INTERAC_BALLADE_CREUSE ($eb) : chaque sous-type a son code, dans sa propre section
; (object_code/ages/interactions/balladeCreuse.s saute ici : la banque $10 est presque pleine).
; ==================================================================================================
dispatch:
	ld e,Interaction.subid
	ld a,(de)
	rst_jumpTable
	.dw @creuse		; $00 le Creuse-Rubis du forain (code/ages/balladeCreuse.s)
	.dw @pac		; $01 le Labyrinthe des Lynels (balladePac.s)
	.dw @mamono		; $02 l'arène du Mamono (balladeMamono.s)
	.dw @tresor		; $03 la carte au trésor (balladeTresor.s)
<<<<<<< HEAD
	.dw @box		; $04-$09 Ghost Babel (balladeGhost.s)
	.dw @ghostController
	.dw @gaze
	.dw @question
	.dw @radar
	.dw @radarDot
=======
	.dw @box		; $04-$07 la boîte en carton, les gardes de la Tour (balladeGardes.s)
	.dw @ghostController
	.dw @gaze
	.dw @question
	.dw @unused		; $08-$09 libres
	.dw @unused
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	.dw @terrier		; $0a-$0f le Terrier des Serpents (balladeTerrier.s)
	.dw @soul
	.dw @rex
	.dw @gauntlet
	.dw @jar
	.dw @terrierGhost
	.dw @fin		; $10-$1f la fin du jeu et l'après-jeu (balladeFin.s)
	.dw @zelda
	.dw @epilogue
	.dw @marine
	.dw @islandMarine
	.dw @shell
	.dw @volley
	.dw @volleyBall
	.dw @volleyMarine
	.dw @follower		; $19-$1b Marine suit Link, avec son épée (balladeFin.s)
	.dw @followSpawner
	.dw @marineSword
	.dw @songesNest		; $1c-$22 les Songes des Héros (balladeSonges.s)
	.dw @songesBubble
	.dw @songesForest
	.dw @songesFairy
	.dw @songesMasks
	.dw @songesMask
	.dw @songesSky
<<<<<<< HEAD
	.dw @noItem		; $23 Ghost Babel : « NO ITEM » (balladeGhost.s)
=======
	.dw @unused		; $23 libre
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	.dw @zeldaVisit		; $24 Zelda en visite sur l'île de Marine (balladeFin.s)
	.dw @tarkinNeighbor	; $25 Tarkin, le voisin de Marine (balladeFin.s)
	.dw @ringGiver		; $26 un anneau gagné, donné quand la voie est libre (balladeFin.s)
	.dw @danseArrow		; $27-$28 le boss du Terrier en rythme : une flèche, les cibles (balladeTerrier.s)
	.dw @danseTargets
	.dw @dark		; $29 l'étage dans le noir (balladeDark.s)
	.dw @pattern		; $2a une énigme de blocs (balladePuzzles.s)
	.dw @refill		; $2b un pot : toujours des bombes (balladePuzzles.s)
	.dw @refill		; $2c un pot : toujours des graines de feu (balladePuzzles.s)
	.dw @volleyUmpire	; $2d-$2f le volley : Zelda arbitre, un chiffre du score, un cœur (balladeFin.s)
	.dw @volleyDigit
	.dw @volleyHeart
	.dw @friend		; $30-$32 la salle secrète : Marine, Zelda, Tarkin (balladeFoule.s)
	.dw @friend
	.dw @friend
	.dw @campfire		; $33 son feu de camp

@creuse:
	jpab balladeCreuse.main
@pac:
	jpab balladePac.main
@mamono:
	jpab balladeMamono.main
@tresor:
	jpab balladeTresor.main
@box:
<<<<<<< HEAD
	jpab balladeGhost.box
@ghostController:
	jpab balladeGhost.controller
@gaze:
	jpab balladeGhost.gaze
@question:
	jpab balladeGhost.question
@radar:
	jpab balladeGhost.radar
@radarDot:
	jpab balladeGhost.radarDot
=======
	jpab balladeGardes.box
@ghostController:
	jpab balladeGardes.controller
@gaze:
	jpab balladeGardes.gaze
@question:
	jpab balladeGardes.question
@unused:
	jp interactionDelete
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@terrier:
	jpab balladeTerrier.controller
@soul:
	jpab balladeTerrier.soul
@rex:
	jpab balladeTerrier.rex
@gauntlet:
	jpab balladeTerrier.gauntlet
@jar:
	jpab balladeTerrier.jar
@terrierGhost:
	jpab balladeTerrier.ghost
@fin:
	jpab balladeFin.towerEnding
@zelda:
	jpab balladeFin.zelda
@epilogue:
	jpab balladeFin.epilogue
@marine:
	jpab balladeFin.marine
@islandMarine:
	jpab balladeFin.islandMarine
@shell:
	jpab balladeFin.shell
@volley:
	jpab balladeFin.volley
@volleyBall:
	jpab balladeFin.volleyBall
@volleyMarine:
	jpab balladeFin.volleyMarine
@volleyUmpire:
	jpab balladeFin.volleyUmpire
@volleyDigit:
	jpab balladeFin.volleyDigit
@friend:
	jpab balladeFoule.friend
@campfire:
	jpab balladeFoule.campfire
@volleyHeart:
	jpab balladeFin.volleyHeart
@follower:
	jpab balladeFin.follower
@followSpawner:
	jpab balladeFin.followSpawner
@marineSword:
	jpab balladeFin.marineSword
@songesNest:
	jpab balladeSonges.nest
@songesBubble:
	jpab balladeSonges.bubble
@songesForest:
	jpab balladeSonges.forest
@songesFairy:
	jpab balladeSonges.fairy
@songesMasks:
	jpab balladeSonges.masks
@songesMask:
	jpab balladeSonges.mask
@songesSky:
	jpab balladeSonges.sky
<<<<<<< HEAD
@noItem:
	jpab balladeGhost.noItem
=======
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
@zeldaVisit:
	jpab balladeFin.zeldaVisit
@tarkinNeighbor:
	jpab balladeFin.tarkinNeighbor
@ringGiver:
	jpab balladeFin.ringGiver
@danseArrow:
	jpab balladeTerrier.danseArrow
@danseTargets:
	jpab balladeTerrier.danseTargets
@dark:
	jpab balladeDark.controller
@pattern:
	jpab balladePuzzles.pattern
@refill:
	jpab balladePuzzles.refill
