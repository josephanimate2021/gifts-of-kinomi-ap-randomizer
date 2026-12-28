; Généré par tools/make_image_fin.py (ne pas modifier à la main) : les couleurs et les sprites de la
; dernière image (inclus par code/ages/cutscenes/generique.s)
.define IMAGE_FIN_SPRITE_BLOCKS 96 ; les tuiles des sprites (blocs de 16 octets)
.define IMAGE_FIN_LETTER_BLOCKS 22 ; celles des mots de la fin

; Les 8 palettes du décor, puis celles des sprites (la couleur 0 : transparente)
imageFinPalettes:
	.dw $1422 $2863 $3ca7 $4ced
	.dw $1422 $4ced $5135 $45bd
	.dw $1422 $45bd $2e7f $375f
	.dw $45bd $2e7f $375f $63df
	.dw $4ced $5135 $45bd $63df
	.dw $1422 $3484 $5109 $45bd
	.dw $3484 $45bd $2e7f $63df
	.dw $1422 $3484 $2628 $2f1e
	.dw $0000 $1422 $2628 $3354
	.dw $0000 $1422 $26dd $4f5f
	.dw $0000 $1422 $1517 $223f
	.dw $0000 $1422 $2cbd $77ff
	.dw $0000 $1422 $77ff $6ad7
	.dw $0000 $1422 $271f $5bdf
imageFinPalettesEnd:

imageFin_couple:
	.db 20
	.db $5c $4c $00 $00
	.db $5c $54 $02 $00
	.db $5c $5c $04 $00
	.db $6f $4c $06 $01
	.db $6f $5c $08 $01
	.db $54 $37 $0a $05
	.db $54 $3f $0c $05
	.db $64 $30 $0e $01
	.db $64 $38 $10 $01
	.db $64 $40 $12 $01
	.db $74 $30 $14 $01
	.db $74 $38 $16 $01
	.db $74 $40 $18 $01
	.db $67 $77 $1a $03
	.db $64 $68 $1c $02
	.db $64 $70 $1e $02
	.db $64 $78 $20 $02
	.db $74 $68 $22 $02
	.db $74 $70 $24 $02
	.db $74 $78 $26 $02

imageFin_penche1:
	.db 21
	.db $69 $73 $1a $03
	.db $66 $64 $1c $02
	.db $66 $6c $1e $02
	.db $66 $74 $20 $02
	.db $76 $64 $28 $02
	.db $76 $6c $2a $02
	.db $76 $74 $2c $02
	.db $76 $7c $2e $02
	.db $5c $4c $00 $00
	.db $5c $54 $02 $00
	.db $5c $5c $04 $00
	.db $6f $4c $06 $01
	.db $6f $5c $08 $01
	.db $54 $37 $0a $05
	.db $54 $3f $0c $05
	.db $64 $30 $0e $01
	.db $64 $38 $10 $01
	.db $64 $40 $12 $01
	.db $74 $30 $14 $01
	.db $74 $38 $16 $01
	.db $74 $40 $18 $01

imageFin_penche2:
	.db 21
	.db $6b $6e $1a $03
	.db $68 $5f $1c $02
	.db $68 $67 $1e $02
	.db $68 $6f $20 $02
	.db $78 $5f $30 $02
	.db $78 $67 $32 $02
	.db $78 $6f $34 $02
	.db $78 $77 $36 $02
	.db $5c $4c $00 $00
	.db $5c $54 $02 $00
	.db $5c $5c $04 $00
	.db $6f $4c $06 $01
	.db $6f $5c $08 $01
	.db $54 $37 $0a $05
	.db $54 $3f $0c $05
	.db $64 $30 $0e $01
	.db $64 $38 $10 $01
	.db $64 $40 $12 $01
	.db $74 $30 $14 $01
	.db $74 $38 $16 $01
	.db $74 $40 $18 $01

imageFin_bisou:
	.db 22
	.db $6c $71 $1a $03
	.db $67 $63 $38 $01
	.db $67 $63 $3a $02
	.db $67 $6b $3c $02
	.db $67 $73 $3e $02
	.db $77 $63 $40 $02
	.db $77 $6b $42 $02
	.db $77 $73 $44 $02
	.db $77 $7b $46 $02
	.db $5c $4c $00 $00
	.db $5c $54 $02 $00
	.db $5c $5c $04 $00
	.db $6f $4c $06 $01
	.db $6f $5c $08 $01
	.db $54 $37 $0a $05
	.db $54 $3f $0c $05
	.db $64 $30 $0e $01
	.db $64 $38 $10 $01
	.db $64 $40 $12 $01
	.db $74 $30 $14 $01
	.db $74 $38 $16 $01
	.db $74 $40 $18 $01

imageFin_coeur:
	.db 1
	.db $10 $08 $48 $03

imageFin_note:
	.db 1
	.db $10 $08 $4a $03

imageFin_gull1:
	.db 2
	.db $10 $08 $4c $04
	.db $10 $10 $4e $04

imageFin_gull2:
	.db 2
	.db $10 $08 $50 $04
	.db $10 $10 $52 $04

imageFin_fin:
	.db 4
	.db $0e $4b $00 $0d
	.db $0e $53 $02 $0d
	.db $0e $5b $04 $0d
	.db $0e $63 $06 $08

imageFin_end:
	.db 7
	.db $0e $3d $08 $0d
	.db $0e $45 $0a $0d
	.db $0e $4d $0c $0d
	.db $0e $55 $0e $0d
	.db $0e $5d $10 $0d
	.db $0e $65 $12 $0d
	.db $0e $6d $14 $0d

imageFin_signeFr1:
	.db 1
	.db $92 $7f $54 $03

imageFin_signeFr2:
	.db 2
	.db $92 $7f $54 $03
	.db $92 $87 $56 $03

imageFin_signeFr3:
	.db 3
	.db $92 $7f $54 $03
	.db $92 $87 $56 $03
	.db $92 $8f $58 $03

imageFin_signeFr4:
	.db 4
	.db $92 $7f $54 $03
	.db $92 $87 $56 $03
	.db $92 $8f $58 $03
	.db $92 $97 $5a $03

imageFin_signeFr5:
	.db 5
	.db $92 $7f $54 $03
	.db $92 $87 $56 $03
	.db $92 $8f $58 $03
	.db $92 $97 $5a $03
	.db $92 $9f $5c $03

imageFin_signeEn1:
	.db 1
	.db $92 $84 $54 $03

imageFin_signeEn2:
	.db 2
	.db $92 $84 $54 $03
	.db $92 $8c $56 $03

imageFin_signeEn3:
	.db 3
	.db $92 $84 $54 $03
	.db $92 $8c $56 $03
	.db $92 $94 $58 $03

imageFin_signeEn4:
	.db 4
	.db $92 $84 $54 $03
	.db $92 $8c $56 $03
	.db $92 $94 $58 $03
	.db $92 $9c $5a $03

imageFin_signeEn5:
	.db 5
	.db $92 $84 $54 $03
	.db $92 $8c $56 $03
	.db $92 $94 $58 $03
	.db $92 $9c $5a $03
	.db $92 $a4 $5e $00
