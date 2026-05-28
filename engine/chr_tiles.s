; ==============================================================================
; engine/chr_tiles.s - Tile Data Blobs in PRG-ROM
;
; All CHR tile sets live here as raw binary data, copied into CHR-RAM at
; runtime via chr_loader.s.
;
; BG tilesets are loaded per-level via loadBgTileBlob.
; Mario sprite blobs are swapped per animation frame via loadMarioFrame.
; OAM always references sprite tile slots $00-$05.
;
; small.chr layout:
;   $00-$05  walk frame 0
;   $06-$0B  walk frame 1
;   $0C-$11  jump
;   $12-$17  fall
; ==============================================================================

.segment "RODATA"

; ------------------------------------------------------------------------------
; BG tilesets — copied into PPU $0000 at level load
; ------------------------------------------------------------------------------
BgTilesGrassland:
    .incbin "game/backgrounds/grassland/grassland.chr", 0, 23*16      ; tiles $00-$16

BgTilesRotatingBlock:
    .incbin "game/backgrounds/blocks/rotating_block/rotating_block.chr", 0, 8*16  ; tiles $00-$07

; ------------------------------------------------------------------------------
; Mario sprite frame blobs — 6 tiles (96 bytes) each
; Loaded into PPU $1000-$105F (slots $00-$05) on frame change.
; ------------------------------------------------------------------------------
MarioChrWalk0:
    .incbin "game/player/mario/states/small/small.chr", $00*16, 6*16

MarioChrWalk1:
    .incbin "game/player/mario/states/small/small.chr", $06*16, 6*16

MarioChrJump:
    .incbin "game/player/mario/states/small/small.chr", $0C*16, 6*16

MarioChrFall:
    .incbin "game/player/mario/states/small/small.chr", $12*16, 6*16
