; ==============================================================================
; game/backgrounds/blocks/rotating_block/variables.s
; ==============================================================================

.segment "ZEROPAGE"

; Index of block pending a nametable redraw this NMI, or BLOCK_REDRAW_NONE.
block_redraw_pending:   .res 1

.segment "BSS"

; Number of rotating blocks active in the current level.
block_count:            .res 1

; Per-block tables indexed 0..block_count-1.
block_state:            .res 8      ; BLOCK_STATE_STOPPED or BLOCK_STATE_SPINNING
block_timer_hi:         .res 8      ; spin countdown, high byte
block_timer_lo:         .res 8      ; spin countdown, low byte
block_anim_tick:        .res 8      ; frames since last visual toggle
block_visual:           .res 8      ; 0 = normal tiles, 1 = spin tiles
block_mt_row:           .res 8      ; metatile row (for collision lookup)
block_mt_col:           .res 8      ; metatile col (for collision lookup)
block_ppu_top_hi:       .res 8      ; PPU addr high byte for top tile row
block_ppu_top_lo:       .res 8      ; PPU addr low byte for top tile row
block_ppu_bot_hi:       .res 8      ; PPU addr high byte for bottom tile row
block_ppu_bot_lo:       .res 8      ; PPU addr low byte for bottom tile row
