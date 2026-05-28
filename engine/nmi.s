; ==============================================================================
; engine/nmi.s - NMI Handler
; ==============================================================================

.segment "CODE"

NMI:
    PHA
    TXA
    PHA
    TYA
    PHA

    ; Disable rendering immediately — forced blank.
    ; All PPU writes below are now safe with no VBlank time constraint.
    LDA #$00
    STA PPU_MASK

    LDA #$00
    STA OAM_ADDR
    LDA #$02
    STA OAM_DMA

    ; Reset PPU latch
    BIT PPU_STATUS

    ; --- Mario CHR frame swap -------------------------------------------------
    LDA mario_chr_pending
    BEQ @no_chr_swap
    CMP mario_chr_current
    BEQ @clear_pending
    STA mario_chr_current
    JSR swapMarioFrame
@clear_pending:
    LDA #$00
    STA mario_chr_pending
@no_chr_swap:

    ; --- Rotating block nametable redraw --------------------------------------
    LDA block_redraw_pending
    CMP #BLOCK_REDRAW_NONE
    BEQ @no_block_redraw
    JSR redraw_rotating_block
    LDA #BLOCK_REDRAW_NONE
    STA block_redraw_pending
@no_block_redraw:

    ; --- Restore scroll and re-enable rendering --------------------------------
    ; Follows SMB3's exact sequence:
    ; 1. Set PPU_CTRL and scroll once (sets t register)
    ; 2. Reset latch, write PPU_ADDR $3F00 then $0000 x3 (forces v register)
    ; 3. Re-enable rendering via PPU_MASK
    ; 4. Set PPU_CTRL and scroll again (catches the post-enable state)
    ; The double scroll write + forced v register eliminates the 1-frame bounce.
    BIT PPU_STATUS
    LDA #%10001000
    STA PPU_CTRL
    LDA #$00
    STA PPU_SCROLL          ; X = 0 (first write)
    STA PPU_SCROLL          ; Y = 0
    ; Force v register to $0000 before re-enabling (SMB3 pattern)
    BIT PPU_STATUS
    LDA #$3F
    STA PPU_ADDR
    LDA #$00
    STA PPU_ADDR
    STA PPU_ADDR
    STA PPU_ADDR
    ; Re-enable rendering
    LDA #%00011110
    STA PPU_MASK
    ; Set PPU_CTRL and scroll again after rendering is on
    BIT PPU_STATUS
    LDA #%10001000
    STA PPU_CTRL
    LDA #$00
    STA PPU_SCROLL          ; X = 0 (second write)
    STA PPU_SCROLL          ; Y = 0

    LDA #$01
    STA nmi_ready

    PLA
    TAY
    PLA
    TAX
    PLA

    RTI

; ==============================================================================
; swapMarioFrame
; Points chr_src_ptr at the correct blob and tail-calls loadMarioFrame.
; Called from NMI only — PPU must be in VBlank.
; mario_chr_current is already updated before this is called.
; ==============================================================================
swapMarioFrame:
    LDA mario_chr_current
    CMP #MARIO_CHR_WALK_1
    BEQ @walk_1
    CMP #MARIO_CHR_JUMP
    BEQ @jump
    CMP #MARIO_CHR_FALL
    BEQ @fall

@walk_0:
    LDA #<MarioChrWalk0
    STA chr_src_ptr
    LDA #>MarioChrWalk0
    STA chr_src_ptr+1
    JMP loadMarioFrame

@walk_1:
    LDA #<MarioChrWalk1
    STA chr_src_ptr
    LDA #>MarioChrWalk1
    STA chr_src_ptr+1
    JMP loadMarioFrame

@jump:
    LDA #<MarioChrJump
    STA chr_src_ptr
    LDA #>MarioChrJump
    STA chr_src_ptr+1
    JMP loadMarioFrame

@fall:
    LDA #<MarioChrFall
    STA chr_src_ptr
    LDA #>MarioChrFall
    STA chr_src_ptr+1
    JMP loadMarioFrame
