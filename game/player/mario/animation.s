; ==============================================================================
; game/player/mario/animation.s - Mario Animation and OAM Drawing
; ==============================================================================

.segment "CODE"

; ==============================================================================
; mario_update_anim
; Determines the correct CHR frame based on state and animation tick.
; Sets mario_chr_pending when the frame needs to change.
; ==============================================================================
mario_update_anim:
    LDA mario_on_ground
    BNE @on_ground

    ; Airborne
    LDA mario_vel_y+1
    BMI @set_jump

@set_fall:
    LDA #$02
    STA mario_anim_state
    LDA #$00
    STA mario_anim_timer
    STA mario_anim_frame
    LDA #MARIO_CHR_FALL
    JMP @request_frame

@set_jump:
    LDA #$01
    STA mario_anim_state
    LDA #$00
    STA mario_anim_timer
    STA mario_anim_frame
    LDA #MARIO_CHR_JUMP
    JMP @request_frame

@on_ground:
    LDA #$00
    STA mario_anim_state

    ; Idle check
    LDA mario_vel_x
    BNE @is_moving
    LDA mario_vel_x+1
    BNE @is_moving

@idle:
    LDA #$00
    STA mario_anim_timer
    STA mario_anim_frame
    LDA #MARIO_CHR_WALK_0
    JMP @request_frame

@is_moving:
    ; Advance timer by speed (absolute value of full velocity).
    ; Use the integer byte so walk vs run produces a visible difference.
    LDA mario_vel_x+1
    BPL @positive_speed
    ; Negate: EOR #$FF + 1
    EOR #$FF
    CLC
    ADC #$01
@positive_speed:
    ; Scale: walk ($01) adds $20/frame -> ~12 frames/toggle
    ;        run  ($02) adds $40/frame -> ~6  frames/toggle
    ASL A
    ASL A
    ASL A
    ASL A
    ASL A                   ; * 32
    CLC
    ADC mario_anim_timer
    STA mario_anim_timer
    BCC @use_current_frame  ; timer didn't overflow, no frame advance

    ; Toggle walk frame
    LDA mario_anim_frame
    EOR #$01
    STA mario_anim_frame

@use_current_frame:
    LDA mario_anim_frame
    BNE @walk_frame_1
    LDA #MARIO_CHR_WALK_0
    JMP @request_frame
@walk_frame_1:
    LDA #MARIO_CHR_WALK_1
    ; Fall through to @request_frame

; ------------------------------------------------------------------------------
; @request_frame
; A = MARIO_CHR_* to load. Only sets mario_chr_pending if it differs from
; what is currently loaded, avoiding unnecessary NMI work.
; ------------------------------------------------------------------------------
@request_frame:
    CMP mario_chr_current
    BEQ @done               ; already loaded, nothing to do
    STA mario_chr_pending
@done:
    RTS

; ==============================================================================
; draw_mario_oam
; All frames always use tile slots $00-$05.
; Tile data for the correct frame is loaded into PPU $1000-$105F by NMI.
;
; Slot layout (right-facing):
;   $00 $01   top row
;   $02 $03   mid row
;   $04 $05   bot row
;
; Left-facing flips horizontally: left/right columns swap, H-flip bit set.
; ==============================================================================
draw_mario_oam:
    LDA mario_facing
    BEQ @skip_jump
    JMP @draw_left
@skip_jump:

@draw_right:
    LDA mario_y+1
    SEC
    SBC #1
    STA oam_buf+0           ; top-left Y
    LDA #$00
    STA oam_buf+1           ; tile $00
    LDA #$01
    STA oam_buf+2           ; palette 1
    LDA mario_x+1
    STA oam_buf+3           ; top-left X

    LDA mario_y+1
    SEC
    SBC #1
    STA oam_buf+4           ; top-right Y
    LDA #$01
    STA oam_buf+5           ; tile $01
    LDA #$01
    STA oam_buf+6
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+7           ; top-right X

    LDA mario_y+1
    CLC
    ADC #7
    STA oam_buf+8           ; mid-left Y
    LDA #$02
    STA oam_buf+9           ; tile $02
    LDA #$01
    STA oam_buf+10
    LDA mario_x+1
    STA oam_buf+11

    LDA mario_y+1
    CLC
    ADC #7
    STA oam_buf+12          ; mid-right Y
    LDA #$03
    STA oam_buf+13          ; tile $03
    LDA #$01
    STA oam_buf+14
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+15

    LDA mario_y+1
    CLC
    ADC #15
    STA oam_buf+16          ; bot-left Y
    LDA #$04
    STA oam_buf+17          ; tile $04
    LDA #$01
    STA oam_buf+18
    LDA mario_x+1
    STA oam_buf+19

    LDA mario_y+1
    CLC
    ADC #15
    STA oam_buf+20          ; bot-right Y
    LDA #$05
    STA oam_buf+21          ; tile $05
    LDA #$01
    STA oam_buf+22
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+23
    JMP @hide_rest

@draw_left:
    ; H-flip: columns swap, bit6 of attributes set
    LDA mario_y+1
    SEC
    SBC #1
    STA oam_buf+0
    LDA #$01
    STA oam_buf+1           ; tile $01 (right tile, flipped = left visual)
    LDA #%01000001
    STA oam_buf+2
    LDA mario_x+1
    STA oam_buf+3

    LDA mario_y+1
    SEC
    SBC #1
    STA oam_buf+4
    LDA #$00
    STA oam_buf+5           ; tile $00
    LDA #%01000001
    STA oam_buf+6
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+7

    LDA mario_y+1
    CLC
    ADC #7
    STA oam_buf+8
    LDA #$03
    STA oam_buf+9           ; tile $03
    LDA #%01000001
    STA oam_buf+10
    LDA mario_x+1
    STA oam_buf+11

    LDA mario_y+1
    CLC
    ADC #7
    STA oam_buf+12
    LDA #$02
    STA oam_buf+13          ; tile $02
    LDA #%01000001
    STA oam_buf+14
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+15

    LDA mario_y+1
    CLC
    ADC #15
    STA oam_buf+16
    LDA #$05
    STA oam_buf+17          ; tile $05
    LDA #%01000001
    STA oam_buf+18
    LDA mario_x+1
    STA oam_buf+19

    LDA mario_y+1
    CLC
    ADC #15
    STA oam_buf+20
    LDA #$04
    STA oam_buf+21          ; tile $04
    LDA #%01000001
    STA oam_buf+22
    LDA mario_x+1
    CLC
    ADC #8
    STA oam_buf+23

@hide_rest:
    LDA #$FF
    LDX #24
@hide_loop:
    STA oam_buf, x
    INX
    BNE @hide_loop
    RTS
