; ==============================================================================
; SMW_NES.asm - Main File
; ==============================================================================
 
; iNES Header
    .inesprg 1      ; 16KB PRG
    .ineschr 1      ; 8KB CHR
    .inesmap 0      ; Mapper 0 = NROM
    .inesmir 1      ; Vertical mirroring (horizontal scrolling)
 
; --- Variables & Constants ---
    .include "constants.asm"
 
; --- PRG Bank 0 ---
    .bank 0
    .org $C000
    .include "init.asm"
    .include "controller.asm"
    .include "mario.asm"
    .include "dragon.asm"
    .include "nmi.asm"
 
; --- PRG Bank 1 (Data) ---
    .bank 1
    .org $E000
    .include "data_palettes.asm"
    .include "data_sprites.asm"
    .include "data_background.asm"
    .include "vectors.asm"
 
; --- CHR Bank ---
    .bank 2
    .org $0000
    .incbin "SuperMarioWorld_NES.chr"