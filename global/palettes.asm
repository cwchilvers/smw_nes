; ==============================================================================
; global/palettes.asm - Global Palette Definitions
; ==============================================================================

; Active palette loaded at boot (8 entries x 4 bytes = 32 bytes)
GamePalettes:
    ; BG Palettes (4 slots)
    .db $22,$08,$18,$37     ; BG Slot 0 - PAL_GREEN_BG
    .db $00,$00,$00,$00     ; BG Slot 1 - unused
    .db $00,$00,$00,$00     ; BG Slot 2 - unused
    .db $00,$00,$00,$00     ; BG Slot 3 - unused
    ; Sprite Palettes (4 slots)
    .db $21,$0D,$1C,$36     ; SPR Slot 0 - PAL_BLUE_SPR (Rex)
    .db $21,$0D,$16,$36     ; SPR Slot 1 - PAL_RED_SPR (Mario)
    .db $00,$00,$00,$00     ; SPR Slot 2 - unused
    .db $00,$00,$00,$00     ; SPR Slot 3 - unused

; --- Named palette definitions (for reference, not loaded directly) -----------

; Red
PAL_RED_BG:     .db $00,$00,$00,$00
PAL_RED_SPR:    .db $21,$0D,$16,$36

; Orange
PAL_ORANGE_BG:  .db $00,$00,$00,$00
PAL_ORANGE_SPR: .db $21,$06,$27,$37

; Yellow
PAL_YELLOW_BG:  .db $00,$00,$00,$00
PAL_YELLOW_SPR: .db $00,$00,$00,$00

; Green
PAL_GREEN_BG:   .db $22,$08,$18,$37
PAL_GREEN_SPR:  .db $21,$0A,$1A,$37

; Blue
PAL_BLUE_BG:    .db $00,$00,$00,$00
PAL_BLUE_SPR:   .db $21,$0D,$1C,$36

; Purple
PAL_PURPLE_BG:  .db $00,$00,$00,$00
PAL_PURPLE_SPR: .db $00,$00,$00,$00

; Pink
PAL_PINK_BG:    .db $00,$00,$00,$00
PAL_PINK_SPR:   .db $00,$00,$00,$00

; Black
PAL_BLACK_BG:   .db $00,$00,$00,$00
PAL_BLACK_SPR:  .db $00,$00,$00,$00

; Grey
PAL_GREY_BG:    .db $00,$00,$00,$00
PAL_GREY_SPR:   .db $00,$00,$00,$00

; White
PAL_WHITE_BG:   .db $00,$00,$00,$00
PAL_WHITE_SPR:  .db $00,$00,$00,$00
