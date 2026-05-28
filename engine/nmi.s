; ==============================================================================
; engine/nmi.s - NMI Handler
; ==============================================================================

.segment "CODE"

NMI:
    LDA #$00
    STA OAM_ADDR
    LDA #$02
    STA OAM_DMA

    ; --- Mario CHR frame swap -------------------------------------------------
    ; Only runs when main loop flagged a new frame, and only if it changed.
    LDA mario_chr_pending
    BEQ @no_chr_swap
    CMP mario_chr_current
    BEQ @clear_pending      ; same frame already loaded, skip copy
    STA mario_chr_current
    JSR swapMarioFrame
@clear_pending:
    LDA #$00
    STA mario_chr_pending
@no_chr_swap:

    LDA #%10001000
    STA PPU_CTRL
    LDA #%00011110
    STA PPU_MASK
    LDA #$00
    STA PPU_SCROLL
    STA PPU_SCROLL

    LDA #$01
    STA nmi_ready

    RTI

; ------------------------------------------------------------------------------
; swapMarioFrame
; Points chr_src_ptr at the correct blob and calls loadMarioFrame.
; Called from NMI only — PPU must be in VBlank.
; mario_chr_current is already set to the new frame ID before this is called.
; ------------------------------------------------------------------------------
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
