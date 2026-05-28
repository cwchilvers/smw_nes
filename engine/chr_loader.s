; ==============================================================================
; engine/chr_loader.s - CHR-RAM Tile Loading
;
; Call only during VBlank (from init or NMI).
; ==============================================================================

.segment "CODE"

; ------------------------------------------------------------------------------
; loadBgTileBlob
; Copies a blob of BG tile data into the PPU BG table at a given destination.
; Call only during VBlank.
;
; Input (set before calling):
;   chr_src_ptr      - address of tile data blob in PRG-ROM
;   chr_dest_hi      - high byte of PPU destination address ($00 = PPU $0000)
;   chr_dest_lo      - low byte of PPU destination address
;   chr_byte_count   - number of bytes to copy (max 255; for larger use chr_loader_pages)
; ------------------------------------------------------------------------------
loadBgTileBlob:
    LDA PPU_STATUS
    LDA chr_dest_hi
    STA PPU_ADDR
    LDA chr_dest_lo
    STA PPU_ADDR

    LDY #$00
@loop:
    LDA (chr_src_ptr), y
    STA PPU_DATA
    INY
    CPY chr_byte_count
    BNE @loop
    RTS

; ------------------------------------------------------------------------------
; loadBgTileBlobLarge
; Same as loadBgTileBlob but uses chr_src_pages for blobs larger than 255 bytes.
;
; Input:
;   chr_src_ptr      - address of tile data blob in PRG-ROM
;   chr_dest_hi      - high byte of PPU destination address
;   chr_dest_lo      - low byte of PPU destination address
;   chr_src_pages    - number of 256-byte pages to copy
; ------------------------------------------------------------------------------
loadBgTileBlobLarge:
    LDA PPU_STATUS
    LDA chr_dest_hi
    STA PPU_ADDR
    LDA chr_dest_lo
    STA PPU_ADDR

    LDX chr_src_pages
    LDY #$00
@loop:
    LDA (chr_src_ptr), y
    STA PPU_DATA
    INY
    BNE @loop
    INC chr_src_ptr+1
    DEX
    BNE @loop
    RTS

; ------------------------------------------------------------------------------
; loadMarioFrame
; Copies 96 bytes (6 tiles) from chr_src_ptr into PPU $1000-$105F.
; Always overwrites sprite slots $00-$05.
; Set chr_src_ptr before calling.
; ------------------------------------------------------------------------------
loadMarioFrame:
    LDA PPU_STATUS
    LDA #$10
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR

    LDY #$00
@loop:
    LDA (chr_src_ptr), y
    STA PPU_DATA
    INY
    CPY #96                 ; 6 tiles x 16 bytes
    BNE @loop
    RTS
