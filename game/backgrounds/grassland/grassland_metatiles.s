; ==============================================================================
; game/backgrounds/grassland/grassland_metatiles.s
; ==============================================================================

.segment "RODATA"

MT_GRASSLAND_TOP            = $00
MT_GRASSLAND_FILL           = $01
MT_GRASSLAND_FILL_L         = $02
MT_GRASSLAND_FILL_R         = $03
MT_GRASSLAND_CAP_L          = $04
MT_GRASSLAND_CAP_R          = $05
MT_GRASSLAND_WALL_L         = $06
MT_GRASSLAND_WALL_R         = $07
MT_GRASSLAND_CORNER_OUTER_L = $08
MT_GRASSLAND_CORNER_OUTER_R = $09
MT_GRASSLAND_CORNER_INNER_L = $0A
MT_GRASSLAND_CORNER_INNER_R = $0B

Metatiles_Grassland:
    .byte $00,$01,$04,$03   ; MT_GRASSLAND_TOP
    .byte $02,$03,$04,$03   ; MT_GRASSLAND_FILL
    .byte $0F,$10,$03,$02   ; MT_GRASSLAND_FILL_L
    .byte $11,$12,$02,$04   ; MT_GRASSLAND_FILL_R
    .byte $0D,$01,$10,$0F   ; MT_GRASSLAND_CAP_L
    .byte $02,$0E,$11,$12   ; MT_GRASSLAND_CAP_R
    .byte $0F,$03,$10,$02   ; MT_GRASSLAND_WALL_L
    .byte $02,$11,$04,$12   ; MT_GRASSLAND_WALL_R
    .byte $05,$01,$06,$02   ; MT_GRASSLAND_CORNER_OUTER_L
    .byte $00,$09,$04,$0A   ; MT_GRASSLAND_CORNER_OUTER_R
    .byte $08,$00,$04,$02   ; MT_GRASSLAND_CORNER_INNER_L
    .byte $02,$0C,$04,$02   ; MT_GRASSLAND_CORNER_INNER_R
