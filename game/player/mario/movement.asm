; ==============================================================================
; mario.asm - Mario Movement and Animation
; ==============================================================================
; Bitmask reference (controller_button):
;   Bit 0 = Right
;   Bit 1 = Left
;   Bit 6 = B
;   Bit 7 = A
; ==============================================================================

update_mario:
    ; --- Check Right ----------------------------------------------------------
    LDA controller_button
    AND #%00000001
    BNE MOVE_Right

    ; --- Check Left -----------------------------------------------------------
    LDA controller_button
    AND #%00000010
    BNE MOVE_Left

    ; --- No direction pressed: idle -------------------------------------------
    JMP RESET_MarioFrame

; ------------------------------------------------------------------------------
MOVE_Right:
    LDA MARIO_x_B1
    CLC
    ADC #$01
    STA MARIO_x_B1
    STA MARIO_x_M1
    STA MARIO_x_T1

    LDA MARIO_x_B2
    CLC
    ADC #$01
    STA MARIO_x_B2
    STA MARIO_x_M2
    STA MARIO_x_T2

    ; Clear horizontal flip on all tiles (face right)
    LDA #%00000001      ; palette 1, no flip
    STA $0232           ; Mario B1 attr
    STA $0236           ; Mario B2 attr
    STA $023A           ; Mario M1 attr
    STA $023E           ; Mario M2 attr
    STA $0242           ; Mario T1 attr
    STA $0246           ; Mario T2 attr

    JMP advance_mario_frame

; ------------------------------------------------------------------------------
MOVE_Left:
    LDA MARIO_x_B1
    SEC
    SBC #$01
    STA MARIO_x_B1
    STA MARIO_x_M1
    STA MARIO_x_T1

    LDA MARIO_x_B2
    SEC
    SBC #$01
    STA MARIO_x_B2
    STA MARIO_x_M2
    STA MARIO_x_T2

    ; Horizontal flip on all tiles (face left)
    LDA #%01000001      ; palette 1, H-flip
    STA $0232
    STA $0236
    STA $023A
    STA $023E
    STA $0242
    STA $0246

    JMP advance_mario_frame

; ------------------------------------------------------------------------------
advance_mario_frame:
    LDX MARIO_Frame
    INX
    STX MARIO_Frame
    CPX #$00
    BEQ MARIO_Frame1
    CPX #$05
    BEQ MARIO_Frame2
    CPX #$09
    BEQ RESET_MarioFrame
    RTS

RESET_MarioFrame:
    LDX #$00
    STX MARIO_Frame
    RTS

MARIO_Frame1:
    LDA #$2A
    STA MARIO_Tile_B1
    LDA #$2B
    STA MARIO_Tile_B2
    LDA #$28
    STA MARIO_Tile_M1
    LDA #$29
    STA MARIO_Tile_M2
    LDA #$26
    STA MARIO_Tile_T1
    LDA #$27
    STA MARIO_Tile_T2
    RTS

MARIO_Frame2:
    LDA #$24
    STA MARIO_Tile_B1
    LDA #$25
    STA MARIO_Tile_B2
    LDA #$22
    STA MARIO_Tile_M1
    LDA #$23
    STA MARIO_Tile_M2
    LDA #$20
    STA MARIO_Tile_T1
    LDA #$21
    STA MARIO_Tile_T2
    RTS