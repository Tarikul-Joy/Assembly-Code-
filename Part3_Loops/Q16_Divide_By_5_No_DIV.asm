; Q16. Without using DIV, find AX / 5 by repeated subtraction.
; Result: quotient in BX, remainder in AX, also saved in QUOT and REMAIN
; because the exit code MOV AH, 4CH changes AX.

.MODEL SMALL
.STACK 100H

.DATA
    QUOT   DW ?
    REMAIN DW ?

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AX, 37           ; sample value: 37 / 5 = 7, remainder 2
    XOR BX, BX           ; quotient = 0

DIVIDE:
    CMP AX, 5
    JB DONE              ; less than 5 is left, stop
    SUB AX, 5
    INC BX
    JMP DIVIDE

DONE:
    MOV QUOT, BX
    MOV REMAIN, AX

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
