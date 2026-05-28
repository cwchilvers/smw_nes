; ==============================================================================
; engine/vectors.s - Interrupt Vectors
; ==============================================================================

.segment "CODE"

; MMC3 fires scanline IRQs by default. Acknowledge and return.
IRQ:
    RTI

.segment "VECTORS"

.word NMI
.word RESET
.word IRQ
