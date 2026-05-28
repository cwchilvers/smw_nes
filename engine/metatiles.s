; ==============================================================================
; engine/metatiles.s - Metatile Expansion
;
; Expands a metatile map into the PPU nametable at level load.
; Each metatile = 16x16px = 2x2 CHR tiles.
; The metatile map is 16 wide x 15 tall = 240 bytes.
; The PPU nametable is 32 wide x 30 tall = 960 bytes.
;
; current_metatile_map must point to the level's .mtt data before calling.
; current_metatile_table must point to the level's metatile table before calling.
;
; Metatile table format: 4 bytes per entry (TL, TR, BL, BR tile IDs).
; $FF metatile ID = sky/empty, writes $FF to all 4 PPU slots.
; ==============================================================================

.segment "CODE"

; ==============================================================================
; expandMetatiles
; ==============================================================================
expandMetatiles:
    LDA PPU_STATUS
    LDA #$20
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR

    LDA current_metatile_map
    STA metatile_ptr
    LDA current_metatile_map+1
    STA metatile_ptr+1

    LDA #$00
    STA metatile_row_count

expand_row_loop:
    LDA metatile_row_count
    CMP #15
    BEQ expand_done
    JSR expand_top_row
    JSR expand_rewind
    JSR expand_bot_row
    INC metatile_row_count
    JMP expand_row_loop

expand_done:
    RTS

; ------------------------------------------------------------------------------
; expand_top_row
; Writes TL, TR for each metatile in the current row.
; ------------------------------------------------------------------------------
expand_top_row:
    LDA #$00
    STA metatile_col_count
expand_top_col_loop:
    LDA metatile_col_count
    CMP #16
    BEQ expand_top_row_done
    JSR expand_read_metatile
    CMP #$FF
    BNE expand_top_solid
    LDA #$FF
    STA PPU_DATA
    STA PPU_DATA
    JMP expand_top_col_next
expand_top_solid:
    ASL A
    ASL A
    TAY
    LDA (current_metatile_table), y  ; TL
    STA PPU_DATA
    INY
    LDA (current_metatile_table), y  ; TR
    STA PPU_DATA
expand_top_col_next:
    INC metatile_col_count
    JMP expand_top_col_loop
expand_top_row_done:
    RTS

; ------------------------------------------------------------------------------
; expand_rewind
; Rewinds metatile_ptr 16 bytes to re-read the same row for the bottom tiles.
; ------------------------------------------------------------------------------
expand_rewind:
    SEC
    LDA metatile_ptr
    SBC #16
    STA metatile_ptr
    LDA metatile_ptr+1
    SBC #$00
    STA metatile_ptr+1
    RTS

; ------------------------------------------------------------------------------
; expand_bot_row
; Writes BL, BR for each metatile in the current row.
; ------------------------------------------------------------------------------
expand_bot_row:
    LDA #$00
    STA metatile_col_count
expand_bot_col_loop:
    LDA metatile_col_count
    CMP #16
    BEQ expand_bot_row_done
    JSR expand_read_metatile
    CMP #$FF
    BNE expand_bot_solid
    LDA #$FF
    STA PPU_DATA
    STA PPU_DATA
    JMP expand_bot_col_next
expand_bot_solid:
    ASL A
    ASL A
    TAY
    INY
    INY                              ; skip TL, TR — point to BL
    LDA (current_metatile_table), y  ; BL
    STA PPU_DATA
    INY
    LDA (current_metatile_table), y  ; BR
    STA PPU_DATA
expand_bot_col_next:
    INC metatile_col_count
    JMP expand_bot_col_loop
expand_bot_row_done:
    RTS

; ------------------------------------------------------------------------------
; expand_read_metatile
; Reads next metatile ID from metatile_ptr, advances the pointer.
; Returns metatile ID in A.
; ------------------------------------------------------------------------------
expand_read_metatile:
    LDY #$00
    LDA (metatile_ptr), y
    INC metatile_ptr
    BNE expand_read_done
    INC metatile_ptr+1
expand_read_done:
    RTS

; ==============================================================================
; loadAttributes
; Writes 64 attribute bytes to PPU attribute table at $23C0.
; current_attribute_map must be set before calling.
; Call only during VBlank.
; ==============================================================================
loadAttributes:
    LDA PPU_STATUS
    LDA #$23
    STA PPU_ADDR
    LDA #$C0
    STA PPU_ADDR

    LDY #$00
load_attr_loop:
    LDA (current_attribute_map), y
    STA PPU_DATA
    INY
    CPY #64
    BNE load_attr_loop
    RTS
