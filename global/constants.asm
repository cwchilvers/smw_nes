; ==============================================================================
; constants.asm - Hardware Registers, Variables, RAM Addresses
; ==============================================================================

; --- Hardware Registers -------------------------------------------------------
PPU_STATUS      = $2002
OAM_ADDR        = $2003
PPU_SCROLL      = $2005
PPU_ADDR        = $2006
PPU_DATA        = $2007
OAM_DMA         = $4014
controller_1    = $4016

; --- RAM Variables ------------------------------------------------------------
    .rsset $0000

; Dragon OAM addresses (direct OAM references in $0200 space)
; X-Positions
DRAGON_X_T1     = $0203
DRAGON_x_T2     = $0207
DRAGON_x_T3     = $020B
DRAGON_x_TM1    = $020F
DRAGON_x_TM2    = $0213
DRAGON_x_TM3    = $0217
DRAGON_x_BM1    = $021B
DRAGON_x_BM2    = $021F
DRAGON_x_BM3    = $0223
DRAGON_x_B1     = $0227
DRAGON_x_B2     = $022B
DRAGON_x_B3     = $022F

; Tile slots
DRAGON_tile_T1  = $0201
DRAGON_tile_T2  = $0205
DRAGON_tile_T3  = $0209
DRAGON_tile_TM1 = $020D
DRAGON_tile_TM2 = $0211
DRAGON_tile_TM3 = $0215
DRAGON_tile_BM1 = $0219
DRAGON_tile_BM2 = $021D
DRAGON_tile_BM3 = $0221
DRAGON_tile_B1  = $0225
DRAGON_tile_B2  = $0229
DRAGON_tile_B3  = $022D

; Mario OAM addresses
MARIO_x_B1      = $0233
MARIO_x_B2      = $0237
MARIO_x_M1      = $023B
MARIO_x_M2      = $023F
MARIO_x_T1      = $0243
MARIO_x_T2      = $0247

MARIO_Tile_B1   = $0231
MARIO_Tile_B2   = $0235
MARIO_Tile_M1   = $0239
MARIO_Tile_M2   = $023D
MARIO_Tile_T1   = $0241
MARIO_Tile_T2   = $0245

; --- Zero Page RAM ($0000 space) ----------------------------------------------
    .rsset $0010        ; Start after any reserved zero page space

MOVE_HalfSpeed          .rs 1   ; Dragon half-speed toggle
ANIMATION_FrameCounter  .rs 1   ; Dragon animation frame counter
MARIO_Frame             .rs 1   ; Mario animation frame counter
controller_button       .rs 1   ; Raw controller bitmask