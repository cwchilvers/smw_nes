; ==============================================================================
; global/variables.s - Global Zero Page Variables
; ==============================================================================

.segment "ZEROPAGE"

controller_button:          .res 1
controller_button_prev:     .res 1
nmi_ready:                  .res 1
nametable_ptr:              .res 2
collision_ptr:              .res 2
current_collision_map:      .res 2  ; base address of active level collision map
current_metatile_map:       .res 2  ; base address of active level metatile map (.mtt)
current_metatile_table:     .res 2  ; base address of active combined metatile table
current_attribute_map:      .res 2  ; base address of active level attribute table

; Metatile expansion scratch
metatile_ptr:               .res 2
metatile_row_count:         .res 1
metatile_col_count:         .res 1

; CHR-RAM loader scratch
chr_src_ptr:                .res 2
chr_src_pages:              .res 1
chr_dest_hi:                .res 1
chr_dest_lo:                .res 1
chr_byte_count:             .res 1

temp:                       .res 2
temp2:                      .res 2
