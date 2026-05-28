; ==============================================================================
; SMW_NES.s - Main entry point
; ==============================================================================

; --- Global definitions -------------------------------------------------------
.include "global/constants.s"
.include "global/variables.s"
.include "global/palettes.s"

; --- Player -------------------------------------------------------------------
.include "game/player/_player.s"

; --- Blocks ------------------------------------------------------------------
.include "game/backgrounds/blocks/_blocks.s"

; --- Engine -------------------------------------------------------------------
.include "engine/chr_tiles.s"
.include "engine/chr_loader.s"
.include "engine/metatiles.s"
.include "engine/init.s"
.include "engine/controller.s"
.include "engine/collision.s"
.include "engine/nmi.s"

; --- Game ---------------------------------------------------------------------
.include "game/enemies/_enemies.s"
.include "game/backgrounds/_backgrounds.s"
.include "game/levels/_levels.s"

; --- Vectors ------------------------------------------------------------------
.include "engine/vectors.s"
