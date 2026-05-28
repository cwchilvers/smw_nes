; ==============================================================================
; engine/collision.s - Generic Tile Collision Utility
;
; Provides get_tile_type_safe for querying the active collision map.
; collision_ptr must be set to the current level's collision map before use.
; Each level's load routine sets collision_ptr (see game/levels/).
; ==============================================================================

.segment "CODE"

; ==============================================================================
; get_tile_type_safe
; Looks up a tile in the active collision map.
;
; Input:  temp  = pixel X
;         temp2 = pixel Y
; Output: A = $00 empty, $01 solid, $02 one-way platform (top only)
; ==============================================================================
get_tile_type_safe:
    LDA temp
    LSR A
    LSR A
    LSR A
    STA collision_ptr       ; col = pixel_x / 8

    LDA temp2
    LSR A
    LSR A
    LSR A                   ; row = pixel_y / 8
    TAX

    ASL A
    ASL A
    ASL A
    ASL A
    ASL A                   ; row * 32 (low bits)
    CLC
    ADC collision_ptr
    STA collision_ptr       ; index_lo = row*32 + col

    TXA
    LSR A
    LSR A
    LSR A
    STA collision_ptr+1     ; index_hi = row / 8

    CLC
    LDA collision_ptr
    ADC current_collision_map
    STA collision_ptr
    LDA collision_ptr+1
    ADC current_collision_map+1
    STA collision_ptr+1

    LDY #$00
    LDA (collision_ptr), y
    RTS
