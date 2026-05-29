; ==============================================================================
; game/levels/world_1/level_1/core.s - Level 1 Load
; ==============================================================================

.segment "CODE"

; ==============================================================================
; loadLevel1
; Sets up all level 1 data and loads assets into CHR-RAM and PPU.
; Call during VBlank (from init before enabling rendering).
;
; PPU BG table layout after load:
;   $0000-$00EF  grassland tiles $00-$0E  (15 tiles, 240 bytes)
;   $00F0-$016F  grassland tiles $0F-$16  ( 8 tiles, 128 bytes)
;   $0170-$01EF  rotating block  $17-$1E  ( 8 tiles, 128 bytes)
;
; Metatile table: Metatiles_Grassland ($00-$0F) followed immediately by
; Metatiles_RotatingBlock ($10-$11) in RODATA — contiguous by include order
; in _backgrounds.s. Base pointer set to Metatiles_Grassland.
; ==============================================================================
loadLevel1:
    ; --- Set active collision map ---------------------------------------------
    LDA #<W1_L1_CollisionMap
    STA current_collision_map
    LDA #>W1_L1_CollisionMap
    STA current_collision_map+1

    ; --- Set active metatile map and table ------------------------------------
    LDA #<W1_L1_MetatileMap
    STA current_metatile_map
    LDA #>W1_L1_MetatileMap
    STA current_metatile_map+1

    ; Base of contiguous grassland + rotating block table
    LDA #<Metatiles_Grassland
    STA current_metatile_table
    LDA #>Metatiles_Grassland
    STA current_metatile_table+1

    ; --- Set active attribute map ---------------------------------------------
    LDA #<W1_L1_Attributes
    STA current_attribute_map
    LDA #>W1_L1_Attributes
    STA current_attribute_map+1

    ; --- BG tiles into CHR-RAM ------------------------------------------------
    LDA #<BgTilesGrassland
    STA chr_src_ptr
    LDA #>BgTilesGrassland
    STA chr_src_ptr+1
    LDA #$00
    STA chr_dest_hi
    STA chr_dest_lo
    LDA #15*16
    STA chr_byte_count
    JSR loadBgTileBlob

    LDA #<(BgTilesGrassland + 15*16)
    STA chr_src_ptr
    LDA #>(BgTilesGrassland + 15*16)
    STA chr_src_ptr+1
    LDA #$00
    STA chr_dest_hi
    LDA #$F0
    STA chr_dest_lo
    LDA #8*16
    STA chr_byte_count
    JSR loadBgTileBlob

    LDA #<BgTilesRotatingBlock
    STA chr_src_ptr
    LDA #>BgTilesRotatingBlock
    STA chr_src_ptr+1
    LDA #$01
    STA chr_dest_hi
    LDA #$70
    STA chr_dest_lo
    LDA #8*16
    STA chr_byte_count
    JSR loadBgTileBlob

    ; --- Zero out the sky tile (slot $FF at PPU $0FF0) ------------------------
    ; CHR-RAM is uninitialized garbage on real hardware. The nametable uses $FF
    ; for empty/sky cells, so tile $FF must be explicitly zeroed or it shows
    ; noise on hardware (fine in emulators that init CHR-RAM to zero).
    LDA #$0F
    STA PPU_ADDR
    LDA #$F0
    STA PPU_ADDR
    LDA #$00
    LDX #16
@zero_sky_tile:
    STA PPU_DATA
    DEX
    BNE @zero_sky_tile

    ; --- Expand metatiles into PPU nametable ----------------------------------
    JSR expandMetatiles

    ; --- Write attribute table to PPU ----------------------------------------
    JSR loadAttributes

    RTS
