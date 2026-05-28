; ==============================================================================
; game/backgrounds/blocks/rotating_block/rotating_block.s
;
; Rotating block system. Each block is a 2x2 metatile that spins when Mario
; hits it from below, then stops after BLOCK_SPIN_FRAMES frames.
;
; The nametable PPU address for each block is computed once at level load
; (init_rotating_blocks) and stored in block_ppu_top/bot tables. The NMI
; redraw function uses these stored addresses directly — no runtime math.
;
; Collision map uses TILE_TYPE_ROTATING_BLOCK ($03) at block tile positions.
; mario_check_ceiling detects this type and calls trigger_rotating_block.
;
; Only one block redraw happens per NMI (block_redraw_pending holds the index).
; If a second block needs redrawing before the first is done, it waits one frame.
; ==============================================================================

.segment "CODE"

; ==============================================================================
; init_rotating_blocks
; Scans the metatile map for MT_ROTATING_BLOCK_NORMAL, records PPU addresses.
; Call once during level load, before rendering is enabled.
; Clobbers A, X, Y, temp, temp2, metatile_ptr, metatile_row_count,
;          metatile_col_count.
; ==============================================================================
init_rotating_blocks:
    LDA #$00
    STA block_count
    LDA #BLOCK_REDRAW_NONE
    STA block_redraw_pending    ; $FF = nothing pending

    LDA current_metatile_map
    STA metatile_ptr
    LDA current_metatile_map+1
    STA metatile_ptr+1

    LDA #$00
    STA metatile_row_count

init_row_loop:
    LDA metatile_row_count
    CMP #15
    BNE :+
    JMP init_done
:  

    LDA #$00
    STA metatile_col_count

init_col_loop:
    LDA metatile_col_count
    CMP #16
    BNE :+
    JMP init_next_row
:  

    ; Read this metatile
    LDY #$00
    LDA (metatile_ptr), y
    CMP #MT_ROTATING_BLOCK_NORMAL
    BNE init_skip_cell

    ; Guard against overflow
    LDA block_count
    CMP #MAX_ROTATING_BLOCKS
    BEQ init_skip_cell

    TAX                         ; X = block index

    ; Initialise block state
    LDA #BLOCK_STATE_STOPPED
    STA block_state, x
    LDA #BLOCK_SPIN_FRAMES_HI
    STA block_timer_hi, x
    LDA #BLOCK_SPIN_FRAMES_LO
    STA block_timer_lo, x
    LDA #$00
    STA block_anim_tick, x
    STA block_visual, x
    LDA metatile_row_count
    STA block_mt_row, x
    LDA metatile_col_count
    STA block_mt_col, x

    ; Compute PPU top address: $2000 + (mt_row * 64) + (mt_col * 2)
    ; mt_row * 64: shift left 6 bits (16-bit)
    LDA #$00
    STA temp2+1
    LDA metatile_row_count
    STA temp2
    ASL temp2
    ROL temp2+1
    ASL temp2
    ROL temp2+1
    ASL temp2
    ROL temp2+1
    ASL temp2
    ROL temp2+1
    ASL temp2
    ROL temp2+1
    ASL temp2
    ROL temp2+1
    ; Add mt_col * 2
    LDA metatile_col_count
    ASL A
    CLC
    ADC temp2
    STA temp2
    LDA temp2+1
    ADC #$00
    STA temp2+1
    ; Add $2000
    LDA temp2+1
    CLC
    ADC #$20
    STA temp2+1
    ; Store top address
    LDA temp2+1
    STA block_ppu_top_hi, x
    LDA temp2
    STA block_ppu_top_lo, x
    ; Bottom address = top + 32
    LDA temp2
    CLC
    ADC #32
    STA block_ppu_bot_lo, x
    LDA temp2+1
    ADC #$00
    STA block_ppu_bot_hi, x

    INC block_count

init_skip_cell:
    INC metatile_ptr
    BNE init_inc_col
    INC metatile_ptr+1
init_inc_col:
    INC metatile_col_count
    JMP init_col_loop

init_next_row:
    INC metatile_row_count
    JMP init_row_loop

init_done:
    RTS

; ==============================================================================
; update_rotating_blocks
; Call once per frame from main_loop (after NMI wait).
; Ticks spinning blocks, toggles animation, schedules redraws.
; Clobbers A, X.
; ==============================================================================
update_rotating_blocks:
    LDX #$00

update_loop:
    CPX block_count
    BEQ update_done

    LDA block_state, x
    CMP #BLOCK_STATE_SPINNING
    BNE update_next_block

    ; Decrement 16-bit spin timer
    LDA block_timer_lo, x
    BNE update_dec
    DEC block_timer_hi, x
update_dec:
    DEC block_timer_lo, x

    ; Check if timer reached zero
    LDA block_timer_lo, x
    ORA block_timer_hi, x
    BNE update_anim_tick

    ; Timer expired — stop the block, show normal frame
    LDA #BLOCK_STATE_STOPPED
    STA block_state, x
    LDA #BLOCK_SPIN_FRAMES_HI
    STA block_timer_hi, x
    LDA #BLOCK_SPIN_FRAMES_LO
    STA block_timer_lo, x
    LDA #$00
    STA block_anim_tick, x
    STA block_visual, x
    JSR schedule_block_redraw
    JMP update_next_block

update_anim_tick:
    INC block_anim_tick, x
    LDA block_anim_tick, x
    CMP #BLOCK_ANIM_INTERVAL
    BNE update_next_block
    ; Toggle visual frame
    LDA #$00
    STA block_anim_tick, x
    LDA block_visual, x
    EOR #$01
    STA block_visual, x
    JSR schedule_block_redraw

update_next_block:
    INX
    JMP update_loop

update_done:
    RTS

; ==============================================================================
; schedule_block_redraw
; Requests a nametable redraw for block X next NMI.
; If a redraw is already pending, the current block waits until next frame.
; X must be the block index. Clobbers A.
; ==============================================================================
schedule_block_redraw:
    LDA block_redraw_pending
    CMP #BLOCK_REDRAW_NONE
    BNE schedule_done           ; already one pending, skip (next frame will catch it)
    STX block_redraw_pending
schedule_done:
    RTS

; ==============================================================================
; trigger_rotating_block
; Starts block X spinning. If already spinning, does nothing.
; Call from mario_check_ceiling when a block tile is hit.
; X must be the block index. Clobbers A.
; ==============================================================================
trigger_rotating_block:
    LDA block_state, x
    CMP #BLOCK_STATE_SPINNING
    BEQ trigger_done            ; already spinning

    LDA #BLOCK_STATE_SPINNING
    STA block_state, x
    LDA #BLOCK_SPIN_FRAMES_HI
    STA block_timer_hi, x
    LDA #BLOCK_SPIN_FRAMES_LO
    STA block_timer_lo, x
    LDA #$00
    STA block_anim_tick, x
    LDA #$01
    STA block_visual, x
    JSR schedule_block_redraw

trigger_done:
    RTS

; ==============================================================================
; find_block_by_tile
; Finds the block at the probe position (temp=pixel X, temp2=pixel Y).
; Converts pixel coords to metatile row/col and matches against block_mt_row/col.
; Returns X = block index, or X = BLOCK_REDRAW_NONE if not found.
; Clobbers A, X, temp, temp2.
; ==============================================================================
find_block_by_tile:
    ; Convert pixel X -> metatile col
    LDA temp
    LSR A
    LSR A
    LSR A
    LSR A
    STA temp                    ; temp = metatile col

    ; Convert pixel Y -> metatile row
    LDA temp2
    LSR A
    LSR A
    LSR A
    LSR A
    STA temp2                   ; temp2 = metatile row

    LDX #$00
find_scan:
    CPX block_count
    BEQ find_not_found
    LDA block_mt_col, x
    CMP temp
    BNE find_next
    LDA block_mt_row, x
    CMP temp2
    BEQ find_found
find_next:
    INX
    JMP find_scan

find_not_found:
    LDX #BLOCK_REDRAW_NONE
    RTS
find_found:
    RTS

; ==============================================================================
; redraw_rotating_block
; Writes 4 tile bytes to the PPU nametable for the pending block.
; Called from NMI only — must run during VBlank.
;
; Follows SMB3's TileChng_VRAMCommit pattern exactly:
;   - One PPU_STATUS read at the top to reset the latch
;   - Write top address, write 2 bytes
;   - Write bottom address (top_lo + 32, same hi byte), write 2 bytes
;   - No second PPU_STATUS read — latch stays consistent throughout
; ==============================================================================
redraw_rotating_block:
    LDX block_redraw_pending

    ; One latch reset before any PPU_ADDR writes — matches SMB3
    LDA PPU_STATUS

    ; Pick tile IDs based on current visual frame
    LDA block_visual, x
    BNE @spin_tiles

@normal_tiles:
    LDA #BLOCK_TILE_NORMAL_TL
    STA temp
    LDA #BLOCK_TILE_NORMAL_TR
    STA temp+1
    LDA #BLOCK_TILE_NORMAL_BL
    STA temp2
    LDA #BLOCK_TILE_NORMAL_BR
    STA temp2+1
    JMP @do_write

@spin_tiles:
    LDA #BLOCK_TILE_SPIN_TL
    STA temp
    LDA #BLOCK_TILE_SPIN_TR
    STA temp+1
    LDA #BLOCK_TILE_SPIN_BL
    STA temp2
    LDA #BLOCK_TILE_SPIN_BR
    STA temp2+1

@do_write:
    ; Write top row — hi byte already in Y from the latch reset above
    LDA block_ppu_top_hi, x
    STA PPU_ADDR
    LDA block_ppu_top_lo, x
    STA PPU_ADDR
    LDA temp
    STA PPU_DATA
    LDA temp+1
    STA PPU_DATA

    ; Write bottom row — same hi byte, lo + 32
    ; No second PPU_STATUS read (matches SMB3 — latch is already in correct state)
    LDA block_ppu_top_hi, x
    STA PPU_ADDR
    LDA block_ppu_bot_lo, x
    STA PPU_ADDR
    LDA temp2
    STA PPU_DATA
    LDA temp2+1
    STA PPU_DATA

    RTS
