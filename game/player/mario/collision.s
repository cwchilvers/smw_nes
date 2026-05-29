; ==============================================================================
; game/player/mario/collision.s - Mario Collision Response
; ==============================================================================

.segment "CODE"

; ==============================================================================
; is_rotating_block_solid
; temp = probe pixel X, temp2 = probe pixel Y.
; Returns carry set = stopped (solid), carry clear = spinning (passthrough).
; ==============================================================================
is_rotating_block_solid:
    JSR find_block_by_tile
    CPX #BLOCK_REDRAW_NONE
    BEQ @solid
    LDA block_state, x
    CMP #BLOCK_STATE_SPINNING
    BEQ @passthrough
@solid:
    SEC
    RTS
@passthrough:
    CLC
    RTS

; ==============================================================================
; check_wall_tile
; A = tile type. Returns carry set = solid, carry clear = passthrough.
; ==============================================================================
check_wall_tile:
    CMP #$01
    BEQ check_wall_solid
    CMP #TILE_TYPE_ROTATING_BLOCK
    BNE check_wall_clear
    JSR is_rotating_block_solid
    RTS
check_wall_solid:
    SEC
    RTS
check_wall_clear:
    CLC
    RTS

; ==============================================================================
; mario_check_floor
; ==============================================================================
mario_check_floor:
    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 1)
    STA temp2

    LDA mario_x+1
    CLC
    ADC #(MARIO_X_OFFSET + 1)
    STA temp
    JSR get_tile_type_safe
    JSR @check_type
    BCS @landed

    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 2)
    STA temp
    JSR get_tile_type_safe
    JSR @check_type
    BCS @landed

    LDA mario_x+1
    CLC
    ADC #(MARIO_W / 2)
    STA temp
    JSR get_tile_type_safe
    JSR @check_type
    BCS @landed

    LDA #$00
    STA mario_on_ground
    RTS

@check_type:
    CMP #$01
    BEQ @check_vel
    CMP #TILE_TYPE_ROTATING_BLOCK
    BNE @check_one_way
    ; Save temp and temp2 — find_block_by_tile (called by is_rotating_block_solid)
    ; clobbers them. We need temp2 intact for the @landed Y snap.
    LDA temp
    PHA
    LDA temp2
    PHA
    JSR is_rotating_block_solid
    PLA
    STA temp2
    PLA
    STA temp
    BCS @check_vel
    CLC
    RTS
@check_one_way:
    CMP #$02
    BNE @no_land
@check_vel:
    LDA mario_vel_y+1
    BMI @no_land
@should_land:
    SEC
    RTS
@no_land:
    CLC
    RTS

@landed:
    LDA temp2
    AND #$F8
    SEC
    SBC #(MARIO_H - 1)
    STA mario_y+1
    LDA #$00
    STA mario_y
    STA mario_vel_y
    STA mario_vel_y+1
    LDA #$01
    STA mario_on_ground
    RTS

; ==============================================================================
; mario_check_ceiling
; Handles solid tiles ($01) and rotating blocks ($03).
; Rotating block: if stopped, bounces Mario and triggers spin.
;                 if spinning, Mario passes through.
; ==============================================================================
mario_check_ceiling:
    LDA mario_vel_y+1
    BPL @done

    ; Save Mario's top pixel Y — find_block_by_tile will overwrite temp2.
    LDA mario_y+1
    STA temp2

    ; Left probe
    LDA mario_x+1
    CLC
    ADC #(MARIO_X_OFFSET + 1)
    STA temp
    JSR get_tile_type_safe
    JSR @eval_tile
    BCS @bounce

    ; Right probe (only runs if left probe didn't hit)
    LDA mario_y+1
    STA temp2
    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 2)
    STA temp
    JSR get_tile_type_safe
    JSR @eval_tile
    BCS @bounce

@done:
    RTS

; ------------------------------------------------------------------------------
; @eval_tile
; A = tile type from collision map.
; temp  = probe pixel X (set by caller before get_tile_type_safe)
; temp2 = Mario's top pixel Y (set by mario_check_ceiling before each probe)
; Returns: carry set = solid (bounce), carry clear = passthrough.
; IMPORTANT: does not modify temp or temp2 on the solid/bounce path.
; find_block_by_tile DOES overwrite temp and temp2, so we save mario_y+1
; into a separate variable before calling it.
; ------------------------------------------------------------------------------
@eval_tile:
    CMP #$01
    BEQ @is_solid
    CMP #TILE_TYPE_ROTATING_BLOCK
    BNE @passthrough

    ; It's a rotating block. Save Y before find clobbers temp2.
    LDA temp2
    PHA

    JSR find_block_by_tile      ; returns X = block index or BLOCK_REDRAW_NONE
    CPX #BLOCK_REDRAW_NONE
    BEQ @block_not_found

    ; Check if spinning — spinning blocks are passthrough
    LDA block_state, x
    CMP #BLOCK_STATE_SPINNING
    BEQ @block_spinning

    ; Stopped — trigger it
    JSR trigger_rotating_block

    ; Restore saved Y for bounce snap, then treat as solid
    PLA
    STA temp2
    SEC
    RTS

@block_spinning:
    PLA                         ; discard saved Y
    CLC
    RTS

@block_not_found:
    PLA                         ; discard saved Y
@passthrough:
    CLC
    RTS

@is_solid:
    SEC
    RTS

@bounce:
    ; temp2 = Mario's top pixel Y (saved before find_block_by_tile)
    LDA temp2
    ORA #$07
    CLC
    ADC #$01
    STA mario_y+1
    LDA #$00
    STA mario_y
    STA mario_vel_y
    STA mario_vel_y+1
    RTS

; ==============================================================================
; mario_check_left_wall
; ==============================================================================
mario_check_left_wall:
    LDA #$00
    STA mario_on_wall_l

    LDA mario_x+1
    CLC
    ADC #MARIO_X_OFFSET
    STA temp

    LDA mario_y+1
    CLC
    ADC #$04
    STA temp2
    JSR get_tile_type_safe
    JSR check_wall_tile
    BCS @hit

    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 4)
    STA temp2
    JSR get_tile_type_safe
    JSR check_wall_tile
    BCC @done

@hit:
    LDA #$01
    STA mario_on_wall_l
    LDA mario_vel_x+1
    BPL @done
    LDA mario_x+1
    CLC
    ADC #MARIO_X_OFFSET
    ORA #$07
    SEC
    SBC #(MARIO_X_OFFSET - 1)
    STA mario_x+1
    LDA #$00
    STA mario_x
    STA mario_vel_x
    STA mario_vel_x+1
    LDA mario_on_ground
    BEQ @done
    LDA #$00
    STA mario_vel_y
    STA mario_vel_y+1
@done:
    RTS

; ==============================================================================
; mario_check_right_wall
; ==============================================================================
mario_check_right_wall:
    LDA #$00
    STA mario_on_wall_r

    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 1)
    STA temp

    LDA mario_y+1
    CLC
    ADC #$04
    STA temp2
    JSR get_tile_type_safe
    JSR check_wall_tile
    BCS @hit

    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 4)
    STA temp2
    JSR get_tile_type_safe
    JSR check_wall_tile
    BCC @done

@hit:
    LDA #$01
    STA mario_on_wall_r
    LDA mario_vel_x+1
    BMI @done
    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 1)
    AND #$F8
    SEC
    SBC #(MARIO_X_RIGHT - 1)
    STA mario_x+1
    LDA #$00
    STA mario_x
    STA mario_vel_x
    STA mario_vel_x+1
    LDA mario_on_ground
    BEQ @done
    LDA #$00
    STA mario_vel_y
    STA mario_vel_y+1
@done:
    RTS
