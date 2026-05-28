; ==============================================================================
; game/player/mario/collision.s - Mario Collision Response
;
; Relies on get_tile_type_safe from engine/collision.s.
; current_collision_map must be set to the active level map before calling.
; ==============================================================================

.segment "CODE"

; ==============================================================================
; mario_check_floor
; ==============================================================================
mario_check_floor:
    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 1)
    STA temp2

    ; left foot probe
    LDA mario_x+1
    CLC
    ADC #(MARIO_X_OFFSET + 1)
    STA temp
    JSR get_tile_type_safe
    JSR @check_type
    BCS @landed

    ; right foot probe
    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 2)
    STA temp
    JSR get_tile_type_safe
    JSR @check_type
    BCS @landed

    ; center probe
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
; ==============================================================================
mario_check_ceiling:
    LDA mario_vel_y+1
    BPL @done

    LDA mario_y+1
    STA temp2

    LDA mario_x+1
    CLC
    ADC #(MARIO_X_OFFSET + 1)
    STA temp
    JSR get_tile_type_safe
    CMP #$01
    BEQ @hit

    LDA mario_x+1
    CLC
    ADC #(MARIO_X_RIGHT - 2)
    STA temp
    JSR get_tile_type_safe
    CMP #$01
    BNE @done

@hit:
    LDA temp2
    ORA #$07
    CLC
    ADC #$01
    STA mario_y+1
    LDA #$00
    STA mario_y
    STA mario_vel_y
    STA mario_vel_y+1
@done:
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
    CMP #$01
    BEQ @hit

    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 4)
    STA temp2
    JSR get_tile_type_safe
    CMP #$01
    BNE @done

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
    CMP #$01
    BEQ @hit

    LDA mario_y+1
    CLC
    ADC #(MARIO_H - 4)
    STA temp2
    JSR get_tile_type_safe
    CMP #$01
    BNE @done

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
