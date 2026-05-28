; ==============================================================================
; game/player/mario/mario.s - Mario Init and Update
; ==============================================================================

.segment "CODE"

; ==============================================================================
; init_mario
; ==============================================================================
init_mario:
    LDA #$00
    STA mario_x
    LDA #32
    STA mario_x+1
    LDA #$00
    STA mario_y
    LDA #184
    STA mario_y+1
    LDA #$00
    STA mario_vel_x
    STA mario_vel_x+1
    STA mario_vel_y
    STA mario_vel_y+1
    LDA #$01
    STA mario_on_ground
    LDA #$00
    STA mario_facing
    STA mario_jump_held
    STA mario_anim_timer
    STA mario_anim_frame
    STA mario_anim_state
    STA mario_chr_pending
    JSR draw_mario_oam
    RTS

; ==============================================================================
; update_mario
; ==============================================================================
update_mario:
    JSR mario_handle_jump
    JSR mario_handle_horizontal
    JSR mario_apply_gravity
    JSR mario_apply_velocity
    JSR mario_check_ceiling
    JSR mario_check_floor
    JSR mario_check_left_wall
    JSR mario_check_right_wall
    JSR mario_update_anim
    JSR draw_mario_oam
    RTS
