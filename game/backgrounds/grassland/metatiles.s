; ==============================================================================
; game/backgrounds/grassland/metatiles.s
; ==============================================================================

MT_GRASSLAND_TOP                  = $00
MT_GRASSLAND_FILL                 = $01
MT_GRASSLAND_FILL_L               = $02
MT_GRASSLAND_FILL_R               = $03
MT_GRASSLAND_CAP_L                = $04
MT_GRASSLAND_CAP_R                = $05
MT_GRASSLAND_CAP_FILL_L           = $06
MT_GRASSLAND_CAP_FILL_R           = $07
MT_GRASSLAND_WALL_L               = $08
MT_GRASSLAND_WALL_R               = $09
MT_GRASSLAND_CORNER_OUTER_L       = $0A
MT_GRASSLAND_CORNER_OUTER_R       = $0B
MT_GRASSLAND_CORNER_OUTER_FILL_L  = $0C
MT_GRASSLAND_CORNER_OUTER_FILL_R  = $0D
MT_GRASSLAND_CORNER_INNER_L       = $0E
MT_GRASSLAND_CORNER_INNER_R       = $0F

.segment "RODATA"

Metatiles_Grassland:
    ;              TL    TR    BL    BR
    .byte $00,$01,$04,$03   ; $00 MT_GRASSLAND_TOP
    .byte $02,$03,$04,$03   ; $01 MT_GRASSLAND_FILL
    .byte $0F,$04,$10,$02   ; $02 MT_GRASSLAND_FILL_L
    .byte $11,$12,$02,$04   ; $03 MT_GRASSLAND_FILL_R
    .byte $0D,$01,$10,$03   ; $04 MT_GRASSLAND_CAP_L
    .byte $00,$0E,$04,$12   ; $05 MT_GRASSLAND_CAP_R
    .byte $13,$01,$10,$0F   ; $06 MT_GRASSLAND_CAP_FILL_L
    .byte $02,$14,$11,$12   ; $07 MT_GRASSLAND_CAP_FILL_R
    .byte $06,$03,$07,$02   ; $08 MT_GRASSLAND_WALL_L
    .byte $02,$11,$04,$12   ; $09 MT_GRASSLAND_WALL_R
    .byte $05,$01,$06,$02   ; $0A MT_GRASSLAND_CORNER_OUTER_L
    .byte $00,$09,$04,$0A   ; $0B MT_GRASSLAND_CORNER_OUTER_R
    .byte $15,$01,$06,$02   ; $0C MT_GRASSLAND_CORNER_OUTER_FILL_L
    .byte $00,$16,$04,$0A   ; $0D MT_GRASSLAND_CORNER_OUTER_FILL_R
    .byte $08,$03,$04,$02   ; $0E MT_GRASSLAND_CORNER_INNER_L
    .byte $02,$0C,$04,$02   ; $0F MT_GRASSLAND_CORNER_INNER_R
