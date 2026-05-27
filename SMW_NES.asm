; ==============================================================================
; SMW_NES.asm - Main Entry Point
; ==============================================================================

; iNES Header
    .inesprg 1      ; 16KB PRG
    .ineschr 1      ; 8KB CHR
    .inesmap 0      ; Mapper 0 = NROM
    .inesmir 1      ; Vertical mirroring (horizontal scrolling)

; Global
    .include "global/global.asm"

; PRG Bank 0
    .bank 0
    .org $C000
    .include "engine/engine.asm"
    .include "game/player/player.asm"
    .include "game/enemies/enemies.asm"

; PRG Bank 1
    .bank 1
    .org $E000
    .include "game/backgrounds/backgrounds.asm"
    .include "game/levels/levels.asm"
    .include "engine/vectors.asm"

; CHR Bank
    .bank 2
    .org $0000
    .incbin "blank.chr"
