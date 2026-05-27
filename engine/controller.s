; ==============================================================================
; engine/controller.s - Controller Input
; ==============================================================================
; Bitmask stored in controller_button:
; Bit: 7=A  6=B  5=Select  4=Start  3=Up  2=Down  1=Left  0=Right

.segment "CODE"

read_controller:
    LDA #$01
    STA CONTROLLER_1
    LDA #$00
    STA CONTROLLER_1

    LDX #$08
    LDA #$00
    STA controller_button

read_loop:
    LDA CONTROLLER_1
    LSR A
    ROL controller_button
    DEX
    BNE read_loop
    RTS
