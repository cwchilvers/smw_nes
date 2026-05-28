; ==============================================================================
; global/palettes.s - Global Palette Definitions
; ==============================================================================

.segment "RODATA"

GamePalettes:
    ; BG Palettes
    .byte $22,$09,$19,$27   ; BG Slot 0 - PAL_GREEN_BG
    .byte $22,$07,$27,$37   ; BG Slot 1 - PAL_YELLOW_BG
    .byte $00,$00,$00,$00   ; BG Slot 2 - unused
    .byte $00,$00,$00,$00   ; BG Slot 3 - unused
    ; Sprite Palettes
    .byte $21,$0D,$1C,$36   ; SPR Slot 0 - PAL_BLUE_SPR (Rex)
    .byte $21,$0D,$16,$36   ; SPR Slot 1 - PAL_RED_SPR (Mario)
    .byte $00,$00,$00,$00   ; SPR Slot 2 - unused
    .byte $00,$00,$00,$00   ; SPR Slot 3 - unused

; --- Named palette definitions (reference) ------------------------------------

PAL_RED_BG:     .byte $00,$00,$00,$00
PAL_RED_SPR:    .byte $21,$0D,$16,$36

PAL_ORANGE_BG:  .byte $00,$00,$00,$00
PAL_ORANGE_SPR: .byte $21,$06,$27,$37

PAL_YELLOW_BG:  .byte $22,$07,$27,$37
PAL_YELLOW_SPR: .byte $00,$00,$00,$00

PAL_GREEN_BG:   .byte $22,$09,$19,$27
PAL_GREEN_SPR:  .byte $21,$0A,$1A,$37

PAL_BLUE_BG:    .byte $00,$00,$00,$00
PAL_BLUE_SPR:   .byte $21,$0D,$1C,$36

PAL_PURPLE_BG:  .byte $00,$00,$00,$00
PAL_PURPLE_SPR: .byte $00,$00,$00,$00

PAL_PINK_BG:    .byte $00,$00,$00,$00
PAL_PINK_SPR:   .byte $00,$00,$00,$00

PAL_BLACK_BG:   .byte $00,$00,$00,$00
PAL_BLACK_SPR:  .byte $00,$00,$00,$00

PAL_GREY_BG:    .byte $00,$00,$00,$00
PAL_GREY_SPR:   .byte $00,$00,$00,$00

PAL_WHITE_BG:   .byte $00,$00,$00,$00
PAL_WHITE_SPR:  .byte $00,$00,$00,$00
