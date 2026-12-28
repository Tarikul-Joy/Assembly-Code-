; Q1. If BX > 100 (signed), set BX = 100. Otherwise leave it unchanged.
; Result: BX

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV BX, 150          ; sample value

    CMP BX, 100
    JLE DONE             ; BX <= 100, leave it unchanged
    MOV BX, 100

DONE:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
