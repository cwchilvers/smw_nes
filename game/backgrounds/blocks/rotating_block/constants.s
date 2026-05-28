; ==============================================================================
; game/backgrounds/blocks/rotating_block/constants.s
; ==============================================================================

; Maximum rotating blocks tracked per level
MAX_ROTATING_BLOCKS     = 8

; Block state
BLOCK_STATE_STOPPED     = $00
BLOCK_STATE_SPINNING    = $01

; Spin duration in frames (5 seconds at 60fps)
BLOCK_SPIN_FRAMES_HI    = $01
BLOCK_SPIN_FRAMES_LO    = $2C

; Animation frame toggle interval in frames
BLOCK_ANIM_INTERVAL     = 8

; Tile IDs for each visual frame.
; Normal (stopped): CHR slots $17-$1A  Spinning: CHR slots $1B-$1E
BLOCK_TILE_NORMAL_TL    = $17
BLOCK_TILE_NORMAL_TR    = $18
BLOCK_TILE_NORMAL_BL    = $19
BLOCK_TILE_NORMAL_BR    = $1A
BLOCK_TILE_SPIN_TL      = $1B
BLOCK_TILE_SPIN_TR      = $1C
BLOCK_TILE_SPIN_BL      = $1D
BLOCK_TILE_SPIN_BR      = $1E

; Collision map type for rotating blocks
TILE_TYPE_ROTATING_BLOCK = $03

; Sentinel value meaning no redraw is pending
BLOCK_REDRAW_NONE       = $FF
