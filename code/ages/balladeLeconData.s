<<<<<<< HEAD
; Généré par tools/make_lecon.py (ne pas modifier à la main) : la leçon de picross de Zelda
=======
; Généré par tools/make_lecon.py (ne pas modifier à la main) : le tuto de picross de Zelda
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
.define LESSON_TILE_BLOCKS 128
.define LESSON_TILE_BLOCKS_2 22
.define LESSON_SPRITE_BLOCKS 28
.define LESSON_HINT $30 ; (banque 1)
.define LESSON_HINT_ADDRESS $9300
<<<<<<< HEAD
.define LESSON_STEPS 7
=======
.define LESSON_STEPS 8
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
.define LESSON_X 10 ; Zelda : sa place, sa taille
.define LESSON_W 10
.define LESSON_H 12
.define LESSON_FACE_X 12 ; ce qui change quand son visage change
.define LESSON_FACE_Y 3
.define LESSON_FACE_W 6
.define LESSON_FACE_H 4
.define LESSON_SOURIT 0
.define LESSON_PARLE 1
.define LESSON_FERME 2
.define LESSON_CLIN 3
.define LESSON_RALE 4
.define LESSON_RIT 5
<<<<<<< HEAD
.define LESSON_GOLD $1eff
=======
.define LESSON_GRONDE 6
.define LESSON_GOLD $1eff
.define LESSON_HIT $1cbd ; le fond, quand on se trompe
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb

; Le texte (la palette 0) ; la grille, Zelda (de la 5 à la 7) ; ses sprites (1 et 2)
lessonTextPalette:
	.dw $1eff $21ff $77ff $0000
lessonPalettes:
	.dw $77ff $733a $6233 $30a6
	.dw $452f $1c43 $1eff $4b3f
	.dw $1c43 $1eff $4b3f $579f
lessonSpritePalettes:
	.dw $0000 $7fff $6d85 $7ecf
	.dw $0000 $15de $251b $4b3f

; Les étapes : le texte, celui d'une erreur, ce qu'on pose (+ $80 : à trouver, rien en jaune), les cases
lessonSteps:
<<<<<<< HEAD
	.dw lessonStep1 lessonStep2 lessonStep3 lessonStep4 lessonStep5 lessonStep6 lessonStep7
=======
	.dw lessonStep1 lessonStep2 lessonStep3 lessonStep4 lessonStep5 lessonStep6 lessonStep7 lessonStep8
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
lessonStep1:
	.db <TX_5c59, <TX_5c59, $00, $ff
lessonStep2:
	.db <TX_5c8d, <TX_5c93, $01, $30, $31, $32, $34, $35, $36, $ff
lessonStep3:
	.db <TX_5c8e, <TX_5c94, $02, $20, $10, $00, $26, $16, $06, $ff
lessonStep4:
	.db <TX_5c8f, <TX_5c93, $01, $21, $25, $ff
lessonStep5:
<<<<<<< HEAD
	.db <TX_5c90, <TX_5c93, $01, $12, $13, $14, $ff
lessonStep6:
	.db <TX_5c91, <TX_5c95, $81, $03, $ff
lessonStep7:
=======
	.db <TX_5c96, <TX_5c94, $02, $11, $01, $15, $05, $ff
lessonStep6:
	.db <TX_5c90, <TX_5c93, $01, $12, $13, $14, $ff
lessonStep7:
	.db <TX_5c91, <TX_5c95, $81, $03, $ff
lessonStep8:
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
	.db <TX_5c92, <TX_5c92, $00, $ff

; La grille, comme les autres (balladePicrossData.s), sans image
picrossLesson_level: ; la Triforce
	.db 7 4 3 5 2 2
	.dw $0008 $001c $0022 $0077 $0000 $0000 $0000 $0000 $0000 $0000 $0000 $0000 $0000 $0000 $0000
	.dw $0000 $0000 $0000 $0000
	.db $80 $92
	.db $80 $94
	.db $92 $92
	.db $94 $94
	.db $80 $80 $92 $80 $92 $80 $80
	.db $92 $93 $92 $93 $92 $93 $92

lessonMap: ; Zelda : ses tuiles, puis leurs palettes
	.db $80 $80 $81 $82 $83 $84 $85 $86 $80 $80
	.db $80 $87 $88 $89 $8a $8b $8c $8d $8e $80
	.db $80 $8f $90 $91 $92 $93 $94 $95 $96 $97
	.db $80 $98 $99 $9a $9b $9c $9d $9e $9f $a0
	.db $a1 $a2 $a3 $a4 $a5 $a6 $a7 $a8 $a9 $aa
	.db $ab $ac $ad $ae $af $b0 $b1 $b2 $b3 $97
	.db $b4 $b5 $b6 $b7 $b8 $b9 $ba $bb $bc $bd
	.db $be $bf $c0 $c1 $c2 $c3 $c4 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $cc $cd $ce $cf $d0 $d1
	.db $80 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9 $da
	.db $80 $db $dc $dd $de $df $e0 $e1 $e2 $e3
	.db $db $e4 $e5 $e6 $e7 $e8 $e9 $ea $eb $80
	.db $0e $0e $0e $0e $0e $0e $0e $0e $0e $0e
	.db $0e $0e $0e $0f $0f $0f $0f $0e $0e $0e
	.db $0e $0e $0f $0f $0f $0f $0f $0f $0e $0e
	.db $0e $0e $0f $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0e $0f $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0f $0f $0f $0f $0f $0f $0f $0e $0e
	.db $0e $0f $0f $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0f $0f $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0e $0f $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0e $0e $0f $0f $0f $0f $0f $0f $0e
	.db $0e $0e $0e $0f $0f $0f $0f $0f $0e $0e
	.db $0e $0e $0f $0f $0f $0f $0f $0e $0e $0e

lessonFaces:
<<<<<<< HEAD
	.dw lessonFace0 lessonFace1 lessonFace2 lessonFace3 lessonFace4 lessonFace5
=======
	.dw lessonFace0 lessonFace1 lessonFace2 lessonFace3 lessonFace4 lessonFace5 lessonFace6
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
lessonFace0: ; sourit
	.db $99 $9a $9b $9c $9d $9e
	.db $a3 $a4 $a5 $a6 $a7 $a8
	.db $ad $ae $af $b0 $b1 $b2
	.db $b6 $b7 $b8 $b9 $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
lessonFace1: ; parle
	.db $99 $9a $9b $9c $9d $9e
	.db $a3 $a4 $a5 $a6 $a7 $a8
	.db $ad $ae $ec $ed $b1 $b2
	.db $b6 $b7 $ee $ef $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
lessonFace2: ; ferme
	.db $f0 $ae $f1 $f2 $f3 $f4
	.db $f5 $f6 $f7 $f8 $f9 $fa
	.db $ad $ae $af $fb $fc $fd
	.db $b6 $b7 $b8 $b9 $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
lessonFace3: ; clin
	.db $99 $9a $9b $f2 $fe $f4
	.db $a3 $a4 $a5 $ff $00 $01
	.db $ad $ae $02 $03 $04 $05
	.db $b6 $b7 $06 $07 $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
lessonFace4: ; rale
	.db $08 $09 $0a $f2 $0b $9e
	.db $a3 $a4 $a5 $0c $0d $0e
	.db $ad $ae $ae $0f $b1 $b2
	.db $b6 $b7 $10 $11 $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
lessonFace5: ; rit
	.db $f0 $ae $f1 $f2 $f3 $f4
	.db $f5 $f6 $f7 $f8 $f9 $fa
	.db $ad $ae $12 $13 $fc $fd
	.db $b6 $b7 $14 $15 $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
<<<<<<< HEAD

lessonFaceSprites:
	.dw lessonSprites0 lessonSprites1 lessonSprites2 lessonSprites3 lessonSprites4 lessonSprites5
=======
lessonFace6: ; gronde
	.db $08 $09 $0a $f2 $0b $9e
	.db $a3 $a4 $a5 $0c $0d $0e
	.db $ad $ae $ec $ed $b1 $b2
	.db $b6 $b7 $ee $ef $ba $bb
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f
	.db $0f $0f $0f $0f $0f $0f

lessonFaceSprites:
	.dw lessonSprites0 lessonSprites1 lessonSprites2 lessonSprites3 lessonSprites4 lessonSprites5 lessonSprites6
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
lessonSprites0:
	.db 7
	.db $1e $81 $04 $01
	.db $2d $6e $06 $01
	.db $2e $76 $08 $01
	.db $2f $86 $0a $01
	.db $30 $8e $0c $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
lessonSprites1:
	.db 8
	.db $1e $81 $04 $01
	.db $2d $6e $06 $01
	.db $2e $76 $08 $01
	.db $2f $86 $0a $01
	.db $30 $8e $0c $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
	.db $40 $7d $12 $02
lessonSprites2:
	.db 3
	.db $1e $81 $04 $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
lessonSprites3:
	.db 5
	.db $1e $81 $04 $01
	.db $2d $6e $06 $01
	.db $2e $76 $08 $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
lessonSprites4:
	.db 8
	.db $1e $81 $04 $01
	.db $2f $6e $14 $01
	.db $30 $76 $16 $01
	.db $31 $89 $18 $01
	.db $32 $86 $1a $01
	.db $32 $91 $1c $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
lessonSprites5:
	.db 4
	.db $1e $81 $04 $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
	.db $40 $7c $1e $02
<<<<<<< HEAD
=======
lessonSprites6:
	.db 9
	.db $1e $81 $04 $01
	.db $2f $6e $14 $01
	.db $30 $76 $16 $01
	.db $31 $89 $18 $01
	.db $32 $86 $1a $01
	.db $32 $91 $1c $01
	.db $24 $65 $0e $02
	.db $30 $9a $10 $02
	.db $40 $7d $12 $02
>>>>>>> 14df56b96f0e581d870966c3d898880bff072efb
