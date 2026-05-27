; ==============================================================================
; header.s - iNES Header
; ==============================================================================

.segment "HEADER"

.byte "NES", $1A    ; Magic
.byte 2             ; PRG ROM: 2 x 16KB = 32KB
.byte 2             ; CHR ROM: 2 x 8KB  = 16KB
.byte $41           ; Flags 6: mapper low nibble = 4 (MMC3), vertical mirroring
.byte $00           ; Flags 7: mapper high nibble = 0
.byte $00,$00,$00,$00,$00,$00,$00,$00  ; padding
