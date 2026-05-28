; ==============================================================================
; game/player/mario/mario_variables.s - Mario-Specific Variables
; ==============================================================================

.segment "ZEROPAGE"

mario_x:            .res 2
mario_y:            .res 2
mario_vel_x:        .res 2
mario_vel_y:        .res 2
mario_on_ground:    .res 1
mario_on_wall_l:    .res 1
mario_on_wall_r:    .res 1
mario_facing:       .res 1
mario_jump_held:    .res 1
mario_jump_ready:   .res 1
mario_anim_timer:   .res 1
mario_anim_frame:   .res 1
mario_anim_state:   .res 1  ; 0=ground, 1=jump, 2=fall
mario_chr_pending:  .res 1  ; MARIO_CHR_* to load next NMI, $00 = none
mario_chr_current:  .res 1  ; last loaded MARIO_CHR_* — skip swap if unchanged

.segment "BSS"
oam_buf: .res 256
