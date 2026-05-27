; ==============================================================================
; engine/init.asm - RESET Handler, Memory Clear, Boot Sequence
; ==============================================================================

RESET:
    SEI
    CLD
    LDX #$40
    STX $4017
    LDX #$FF
    TXS
    INX
    STX PPU_CTRL
    STX PPU_MASK
    STX $4010

vblank_1:
    BIT PPU_STATUS
    BPL vblank_1

clear_memory:
    LDA #$00
    STA $0000, x
    STA $0100, x
    STA $0300, x
    STA $0400, x
    STA $0500, x
    STA $0600, x
    STA $0700, x
    INX
    BNE clear_memory

vblank_2:
    BIT PPU_STATUS
    BPL vblank_2

; --- Load Palettes ------------------------------------------------------------
load_palettes:
    LDA PPU_STATUS
    LDA #$3F
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR
    LDX #$00
load_palettes_loop:
    LDA GamePalettes, x
    STA PPU_DATA
    INX
    CPX #$20
    BNE load_palettes_loop

; --- Enable Rendering ---------------------------------------------------------
    LDA #%10010000
    STA PPU_CTRL
    LDA #%00011110
    STA PPU_MASK

; --- Main Loop ----------------------------------------------------------------
main_loop:
    JMP main_loop
