; ==============================================================================
; global/variables.s - Global Zero Page Variables
; ==============================================================================

.segment "ZEROPAGE"

controller_button:  .res 1  ; bitmask of all 8 buttons
nametable_ptr:      .res 2  ; 16-bit pointer used by nametable loader
