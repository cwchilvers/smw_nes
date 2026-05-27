; ==============================================================================
; vectors.asm - Interrupt Vectors
; ==============================================================================

    .org $FFFA
    .dw NMI     ; NMI vector
    .dw RESET   ; Reset vector
    .dw 0       ; IRQ vector (unused)