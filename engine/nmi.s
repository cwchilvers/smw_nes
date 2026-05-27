; ==============================================================================
; engine/nmi.s - NMI Handler (runs every frame)
; ==============================================================================

.segment "CODE"

NMI:
    ; OAM DMA
    LDA #$00
    STA OAM_ADDR
    LDA #$02
    STA OAM_DMA

    ; Game logic
    JSR read_controller

    ; PPU cleanup
    LDA #%10000000
    STA PPU_CTRL
    LDA #%00011110
    STA PPU_MASK
    LDA #$00
    STA PPU_SCROLL
    STA PPU_SCROLL

    RTI