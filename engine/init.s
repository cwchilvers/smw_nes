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

    ; Disable MMC3 scanline IRQ. It fires by default and without this
    ; the IRQ vector gets hit mid-frame, corrupting registers and PPU state.
    STA $E000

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

; --- Load level (CHR-RAM, nametable, attributes) ------------------------------
    JSR loadLevel1

; --- Init rotating blocks -----------------------------------------------------
    JSR init_rotating_blocks

; --- Load Mario initial frame into CHR-RAM ------------------------------------
load_sprite_chr:
    LDA #<MarioChrWalk0
    STA chr_src_ptr
    LDA #>MarioChrWalk0
    STA chr_src_ptr+1
    JSR loadMarioFrame
    LDA #MARIO_CHR_WALK_0
    STA mario_chr_current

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

; --- Init Mario OAM -----------------------------------------------------------
    JSR init_mario

; --- Enable Rendering ---------------------------------------------------------
    LDA #%10001000
    STA PPU_CTRL
    LDA #%00011110
    STA PPU_MASK

; --- Main Loop ----------------------------------------------------------------
main_loop:
    LDA nmi_ready
    BEQ main_loop
    LDA #$00
    STA nmi_ready
    JSR read_controller
    JSR update_mario
    JSR update_rotating_blocks
    JMP main_loop
