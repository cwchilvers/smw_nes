; ==============================================================================
; game/player/mario/mario_constants.s - Mario-Specific Constants
; ==============================================================================

; Hitbox dimensions
MARIO_W         = 12
MARIO_H         = 24
MARIO_X_OFFSET  = 2
MARIO_X_RIGHT   = 14

; Jump physics
JUMP_VEL        = $FC
JUMP_VEL_SUB    = $60
JUMP_GRAV_HI    = $00
JUMP_GRAV_LO    = $18

; Horizontal movement
ACCEL_HI        = $00
ACCEL_LO        = $18
AIR_ACCEL_HI    = $00
AIR_ACCEL_LO    = $08          ; ~1/3 of ground accel — less air control
DECEL_HI        = $00
DECEL_LO        = $40
MAX_WALK_HI     = $01
MAX_WALK_LO     = $80
MAX_RUN_HI      = $02
MAX_RUN_LO      = $80

; CHR frame IDs — set mario_chr_pending to one of these to trigger a tile swap
; Each maps to a 6-tile (96 byte) blob in engine/chr_tiles.s
MARIO_CHR_WALK_0    = $01
MARIO_CHR_WALK_1    = $02
MARIO_CHR_JUMP      = $03
MARIO_CHR_FALL      = $04
