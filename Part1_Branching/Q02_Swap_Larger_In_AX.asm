; Q2. If AX < BX (signed), swap them so that AX always holds the larger value.
; Result: AX (larger) and BX (smaller), also saved in MAXVAL and MINVAL
; because the exit code MOV AH, 4CH changes AX.

.MODEL SMALL
.STACK 100H

.DATA
    MAXVAL DW ?
    MINVAL DW ?

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AX, 5            ; sample values
    MOV BX, 9

    CMP AX, BX
    JGE DONE             ; AX is already the larger one
    XCHG AX, BX

DONE:
    MOV MAXVAL, AX
    MOV MINVAL, BX

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
