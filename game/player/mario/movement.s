; ==============================================================================
; game/player/mario/movement.s - Mario Movement and Physics
; ==============================================================================

.segment "CODE"

; ==============================================================================
; mario_handle_jump
; ==============================================================================
mario_handle_jump:
    LDA controller_button
    AND #BTN_A
    BNE @a_is_held
    LDA #$01
    STA mario_jump_ready
    LDA #$00
    STA mario_jump_held
    RTS
@a_is_held:
    LDA controller_button_prev
    AND #BTN_A
    BNE @a_was_already_held
    LDA mario_on_ground
    BEQ @not_ready
    LDA mario_jump_ready
    BEQ @not_ready
    LDA #JUMP_VEL_SUB
    STA mario_vel_y
    LDA #JUMP_VEL
    STA mario_vel_y+1
    LDA #$00
    STA mario_on_ground
    STA mario_jump_ready
    LDA #$01
    STA mario_jump_held
    RTS
@not_ready:
    RTS
@a_was_already_held:
    LDA mario_on_ground
    BNE @landed_while_held
    LDA mario_vel_y+1
    BMI @still_rising
    LDA #$00
    STA mario_jump_held
    RTS
@still_rising:
    LDA #$01
    STA mario_jump_held
    RTS
@landed_while_held:
    LDA #$00
    STA mario_jump_held
    RTS

; ==============================================================================
; mario_handle_horizontal
; ==============================================================================
mario_handle_horizontal:
    LDA controller_button
    AND #BTN_B
    BEQ @walking
    LDA #MAX_RUN_HI
    STA temp
    LDA #MAX_RUN_LO
    STA temp+1
    JMP @check_right
@walking:
    LDA #MAX_WALK_HI
    STA temp
    LDA #MAX_WALK_LO
    STA temp+1
@check_right:
    LDA controller_button
    AND #BTN_RIGHT
    BEQ @check_left
    LDA mario_on_wall_r
    BEQ @can_go_right
    JMP @done_horiz
@can_go_right:
    LDA mario_on_ground
    BEQ @skip_face_right
    LDA #$00
    STA mario_facing
@skip_face_right:
    LDA mario_on_ground
    BNE @accel_right_ground
    CLC
    LDA mario_vel_x
    ADC #AIR_ACCEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    ADC #AIR_ACCEL_HI
    STA mario_vel_x+1
    JMP @no_clamp_right
@accel_right_ground:
    CLC
    LDA mario_vel_x
    ADC #ACCEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    ADC #ACCEL_HI
    STA mario_vel_x+1
    LDA mario_vel_x+1
    BMI @no_clamp_right
    CMP temp
    BCC @no_clamp_right
    BNE @clamp_right
    LDA mario_vel_x
    CMP temp+1
    BCC @no_clamp_right
@clamp_right:
    LDA temp
    STA mario_vel_x+1
    LDA temp+1
    STA mario_vel_x
@no_clamp_right:
    JMP @done_horiz
@check_left:
    LDA controller_button
    AND #BTN_LEFT
    BEQ @decelerate
    LDA mario_on_wall_l
    BEQ @can_go_left
    JMP @done_horiz
@can_go_left:
    LDA mario_on_ground
    BEQ @skip_face_left
    LDA #$01
    STA mario_facing
@skip_face_left:
    LDA mario_on_ground
    BNE @accel_left_ground
    SEC
    LDA mario_vel_x
    SBC #AIR_ACCEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    SBC #AIR_ACCEL_HI
    STA mario_vel_x+1
    JMP @no_clamp_left
@accel_left_ground:
    SEC
    LDA mario_vel_x
    SBC #ACCEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    SBC #ACCEL_HI
    STA mario_vel_x+1
    LDA mario_vel_x+1
    BPL @done_horiz
    SEC
    LDA #$00
    SBC mario_vel_x
    TAX
    LDA #$00
    SBC mario_vel_x+1
    CMP temp
    BCC @no_clamp_left
    BNE @clamp_left
    CPX temp+1
    BCC @no_clamp_left
@clamp_left:
    SEC
    LDA #$00
    SBC temp+1
    STA mario_vel_x
    LDA #$00
    SBC temp
    STA mario_vel_x+1
@no_clamp_left:
    JMP @done_horiz
@decelerate:
    LDA mario_vel_x+1
    BEQ @check_sub_decel
    BPL @decel_pos
@decel_neg:
    CLC
    LDA mario_vel_x
    ADC #DECEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    ADC #DECEL_HI
    STA mario_vel_x+1
    BPL @zero_vel_x
    JMP @done_horiz
@decel_pos:
    SEC
    LDA mario_vel_x
    SBC #DECEL_LO
    STA mario_vel_x
    LDA mario_vel_x+1
    SBC #DECEL_HI
    STA mario_vel_x+1
    BMI @zero_vel_x
    JMP @done_horiz
@check_sub_decel:
    LDA mario_vel_x
    BEQ @done_horiz
    BPL @decel_pos
    JMP @decel_neg
@zero_vel_x:
    LDA #$00
    STA mario_vel_x
    STA mario_vel_x+1
@done_horiz:
    RTS

; ==============================================================================
; mario_apply_gravity
; ==============================================================================
mario_apply_gravity:
    LDA mario_on_ground
    BNE @done
    LDA mario_jump_held
    BEQ @full_gravity
    LDA mario_vel_y+1
    BMI @reduced_gravity
@full_gravity:
    CLC
    LDA mario_vel_y
    ADC #GRAVITY_LO
    STA mario_vel_y
    LDA mario_vel_y+1
    ADC #GRAVITY_HI
    STA mario_vel_y+1
    JMP @clamp_fall
@reduced_gravity:
    CLC
    LDA mario_vel_y
    ADC #JUMP_GRAV_LO
    STA mario_vel_y
    LDA mario_vel_y+1
    ADC #JUMP_GRAV_HI
    STA mario_vel_y+1
@clamp_fall:
    LDA mario_vel_y+1
    BMI @done
    CMP #FALL_MAX_HI
    BCC @done
    BNE @do_clamp
    LDA mario_vel_y
    CMP #FALL_MAX_LO
    BCC @done
@do_clamp:
    LDA #FALL_MAX_HI
    STA mario_vel_y+1
    LDA #FALL_MAX_LO
    STA mario_vel_y
@done:
    RTS

; ==============================================================================
; mario_apply_velocity
; ==============================================================================
mario_apply_velocity:
    CLC
    LDA mario_x
    ADC mario_vel_x
    STA mario_x
    LDA mario_x+1
    ADC mario_vel_x+1
    STA mario_x+1

    LDA mario_vel_x+1
    BMI @moving_left

@moving_right:
    LDA mario_x+1
    CMP #241
    BCC @apply_y
    LDA #240
    STA mario_x+1
    LDA #$00
    STA mario_x
    STA mario_vel_x
    STA mario_vel_x+1
    JMP @apply_y

@moving_left:
    LDA mario_x+1
    CMP #241
    BCC @apply_y
    LDA #$00
    STA mario_x
    STA mario_x+1
    STA mario_vel_x
    STA mario_vel_x+1

@apply_y:
    CLC
    LDA mario_y
    ADC mario_vel_y
    STA mario_y
    LDA mario_y+1
    ADC mario_vel_y+1
    STA mario_y+1
    RTS
