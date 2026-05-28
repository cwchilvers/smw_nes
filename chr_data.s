; ==============================================================================
; chr_data.s - CHR ROM
; Layout in one 16KB block:
;   $0000-$0FFF  BG tiles    (PPU pattern table 0 - grassland)
;   $1000-$1FFF  Sprite tiles (PPU pattern table 1 - small mario)
;   $2000-$2FFF  unused
;   $3000-$3FFF  unused
; ==============================================================================

.segment "CHR0"
.incbin "game/backgrounds/grassland/grassland.chr"  ; 4KB at $0000

.segment "CHR1"
.incbin "game/player/mario/states/small/small.chr"  ; 4KB at $1000
