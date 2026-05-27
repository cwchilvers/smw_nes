; ==============================================================================
; nmi.asm - NMI Handler (runs every frame)
; ==============================================================================

NMI:
    ; --- OAM DMA (push sprite buffer to PPU) ----------------------------------
    LDA #$00
    STA OAM_ADDR
    LDA #$02
    STA OAM_DMA

    ; --- Game Logic -----------------------------------------------------------
    JSR read_controller
    JSR update_mario
    JSR update_dragon

    ; --- PPU Cleanup (must happen during VBlank) ------------------------------
PPU_Cleanup:
    LDA #%10010000      ; Enable NMI, sprites from pattern 0, BG from pattern 1
    STA $2000
    LDA #%00011110      ; Enable sprites and background
    STA $2001
    LDA #$00            ; No scrolling (for now)
    STA PPU_SCROLL
    STA PPU_SCROLL

    RTI