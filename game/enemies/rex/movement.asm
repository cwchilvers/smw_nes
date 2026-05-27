; ==============================================================================
; rex.asm - Rex Movement and Animation
; ==============================================================================

update_dragon:

CheckSpeed:
    LDX MOVE_HalfSpeed
    CPX #$00
    BEQ DRAGON_MoveLeft
    JMP RESET_HalfSpeedCounter

DRAGON_MoveLeft:
    LDX ANIMATION_FrameCounter
    INX
    STX ANIMATION_FrameCounter

    LDA DRAGON_X_T1
    SEC
    SBC #$01
    STA DRAGON_X_T1
    STA DRAGON_x_TM1
    STA DRAGON_x_BM1
    STA DRAGON_x_B1

    LDA DRAGON_x_T2
    SEC
    SBC #$01
    STA DRAGON_x_T2
    STA DRAGON_x_TM2
    STA DRAGON_x_BM2
    STA DRAGON_x_B2

    LDA DRAGON_x_T3
    SEC
    SBC #$01
    STA DRAGON_x_T3
    STA DRAGON_x_TM3
    STA DRAGON_x_BM3
    STA DRAGON_x_B3

    LDX #$01
    STX MOVE_HalfSpeed
    JMP Dragon_Animation

RESET_HalfSpeedCounter:
    LDX #$00
    STX MOVE_HalfSpeed
    JMP Dragon_Animation

; ------------------------------------------------------------------------------
Dragon_Animation:
    LDX ANIMATION_FrameCounter
    CPX #$00
    BEQ Dragon_Frame1
    CPX #$05
    BEQ Dragon_Frame2
    JMP Dragon_ResetCounter

Dragon_Frame1:
    LDA #$00 : STA DRAGON_tile_T1
    LDA #$01 : STA DRAGON_tile_T2
    LDA #$02 : STA DRAGON_tile_T3
    LDA #$03 : STA DRAGON_tile_TM1
    LDA #$04 : STA DRAGON_tile_TM2
    LDA #$05 : STA DRAGON_tile_TM3
    LDA #$06 : STA DRAGON_tile_BM1
    LDA #$07 : STA DRAGON_tile_BM2
    LDA #$08 : STA DRAGON_tile_BM3
    LDA #$09 : STA DRAGON_tile_B1
    LDA #$0A : STA DRAGON_tile_B2
    LDA #$0B : STA DRAGON_tile_B3
    JMP Dragon_ResetCounter

Dragon_Frame2:
    LDA #$10 : STA DRAGON_tile_T1
    LDA #$11 : STA DRAGON_tile_T2
    LDA #$12 : STA DRAGON_tile_T3
    LDA #$13 : STA DRAGON_tile_TM1
    LDA #$14 : STA DRAGON_tile_TM2
    LDA #$15 : STA DRAGON_tile_TM3
    LDA #$16 : STA DRAGON_tile_BM1
    LDA #$17 : STA DRAGON_tile_BM2
    LDA #$18 : STA DRAGON_tile_BM3
    LDA #$19 : STA DRAGON_tile_B1
    LDA #$1A : STA DRAGON_tile_B2
    LDA #$1B : STA DRAGON_tile_B3
    JMP Dragon_ResetCounter

Dragon_ResetCounter:
    LDX ANIMATION_FrameCounter
    CPX #$0A
    BNE dragon_done
    LDX #$00
    STX ANIMATION_FrameCounter
dragon_done:
    RTS