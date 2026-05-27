; ==============================================================================
; init.asm - RESET Handler, Memory Clear, Load Routines
; ==============================================================================

RESET:
    SEI             ; Disable IRQs
    CLD             ; Disable decimal mode
    LDX #$40
    STX $4017       ; Disable APU frame IRQs
    LDX #$FF
    TXS             ; Set up stack
    INX             ; X = 0
    STX $2000       ; Disable NMI
    STX $2001       ; Disable rendering
    STX $4010       ; Disable DMC IRQs

vblank_1:
    BIT PPU_STATUS
    BPL vblank_1

clear_memory:
    LDA #$00
    STA $0000, x
    STA $0100, x
                    ; Skip $0200 (OAM sprite data)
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
LOAD_Palettes:
    LDA PPU_STATUS
    LDA #$3F
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR
    LDX #$00
LOAD_Palettes_LOOP:
    LDA Palettes, x
    STA PPU_DATA
    INX
    CPX #$20
    BNE LOAD_Palettes_LOOP
    LDX #$00

; --- Load Sprites into OAM buffer ---------------------------------------------
LOAD_Sprites_LOOP:
    LDA Sprites, x
    STA $0200, x
    INX
    CPX #$48
    BNE LOAD_Sprites_LOOP

; --- Load Background (Nametable) ----------------------------------------------
LOAD_Background:
    LDA PPU_STATUS
    LDA #$20
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR
    LDX #$00

LOAD_Background_T8_LOOP:
    LDA Background_Top8, x
    STA PPU_DATA
    INX
    CPX #$00
    BNE LOAD_Background_T8_LOOP
LOAD_Background_TM8_LOOP:
    LDA Background_TopMiddle8, x
    STA PPU_DATA
    INX
    CPX #$00
    BNE LOAD_Background_TM8_LOOP
LOAD_Background_BM8_LOOP:
    LDA Background_BottomMiddle8, x
    STA PPU_DATA
    INX
    CPX #$00
    BNE LOAD_Background_BM8_LOOP
LOAD_Background_B8_LOOP:
    LDA Background_Bottom8, x
    STA PPU_DATA
    INX
    CPX #$00
    BNE LOAD_Background_B8_LOOP

; --- Load Attributes ----------------------------------------------------------
LOAD_Attributes:
    LDA PPU_STATUS
    LDA #$23
    STA PPU_ADDR
    LDA #$C0
    STA PPU_ADDR
    LDX #$00
LOAD_Attributes_LOOP:
    LDA Attributes, x
    STA PPU_DATA
    INX
    CPX #$40
    BNE LOAD_Attributes_LOOP

; --- Enable Rendering ---------------------------------------------------------
Enable_Sprite_Drawing:
    LDA #%10010000
    STA $2000
    LDA #%00011110
    STA $2001

; --- Main Loop ----------------------------------------------------------------
NMI_LOOP:
    JMP NMI_LOOP
