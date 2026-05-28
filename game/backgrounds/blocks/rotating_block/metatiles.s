; ==============================================================================
; game/backgrounds/blocks/rotating_block/metatiles.s
; ==============================================================================

MT_ROTATING_BLOCK_NORMAL   = $10
MT_ROTATING_BLOCK_SPINNING = $11

.segment "RODATA"

Metatiles_RotatingBlock:
    ;              TL    TR    BL    BR
    .byte $17,$18,$19,$1A   ; $10 MT_ROTATING_BLOCK_NORMAL
    .byte $1B,$1C,$1D,$1E   ; $11 MT_ROTATING_BLOCK_SPINNING
