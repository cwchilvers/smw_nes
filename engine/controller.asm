; ==============================================================================
; controller.asm - Controller Input Reading
; ==============================================================================
; Reads all 8 buttons and stores as a bitmask in controller_button.
; Bit layout: A B Select Start Up Down Left Right
;             7 6   5      4   3   2    1     0
; ==============================================================================

read_controller:
    ; Latch buttons
    LDA #$01
    STA controller_1
    LDA #$00
    STA controller_1

    LDX #$08                ; 8 buttons to read
    LDA #$00
    STA controller_button

read_loop:
    LDA controller_1
    LSR A                   ; Bit 0 -> carry
    ROL controller_button   ; Carry -> bit 0 of result, shift left
    DEX
    BNE read_loop

    ; controller_button now holds bitmask of all 8 buttons
    RTS