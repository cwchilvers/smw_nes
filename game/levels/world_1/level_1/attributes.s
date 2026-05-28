; ==============================================================================
; game/levels/world_1/level_1/attributes.s
; PPU attribute table for level 1.
; Controls which BG palette each 2x2 metatile region uses.
;
; Palette assignments:
;   0 = BG Slot 0 = PAL_GREEN_BG  (grassland)
;   1 = BG Slot 1 = PAL_YELLOW_BG (rotating blocks)
;
; Each byte covers a 2x2 metatile block (4x4 CHR tiles, 32x32 px).
; Bits: 7-6=BR quad, 5-4=BL quad, 3-2=TR quad, 1-0=TL quad.
; ==============================================================================

.segment "LEVELDATA"

W1_L1_Attributes:
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 0
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 2
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 3
    .byte $00,$05,$01,$00,$00,$00,$00,$00  ; row 4 - rotating blocks use palette 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 5
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 6
    .byte $00,$00,$00,$00,$00,$00,$00,$00  ; row 7
