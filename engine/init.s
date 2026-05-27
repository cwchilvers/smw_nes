; ==============================================================================
; engine/init.s - RESET Handler, Memory Clear, Boot Sequence
; ==============================================================================

.segment "CODE"

RESET:
    SEI
    CLD
    LDX #$FF
    TXS
    INX
    STX PPU_CTRL
    STX PPU_MASK

; --- MMC3 Bank Init -----------------------------------------------------------
    LDA #$06
    STA a:$8000
    LDA #$02
    STA a:$8001
    LDA #$07
    STA a:$8000
    LDA #$03
    STA a:$8001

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

; --- Load Nametable (1024 bytes via 16-bit pointer) ---------------------------
load_nametable:
    LDA PPU_STATUS
    LDA #$20
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR

    LDA #<W1_L1_Nametable
    STA nametable_ptr
    LDA #>W1_L1_Nametable
    STA nametable_ptr+1

    LDY #$00
    LDX #$04

load_nametable_page:
    LDA (nametable_ptr), y
    STA PPU_DATA
    INY
    BNE load_nametable_page
    INC nametable_ptr+1
    DEX
    BNE load_nametable_page

; --- Enable Rendering ---------------------------------------------------------
    LDA #%10000000
    STA PPU_CTRL
    LDA #%00011110
    STA PPU_MASK

; --- Main Loop ----------------------------------------------------------------
main_loop:
    JMP main_loop