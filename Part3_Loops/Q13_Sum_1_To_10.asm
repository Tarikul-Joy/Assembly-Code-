; Q13. Compute 1 + 2 + 3 + ... + 10 and store the result in AX.
; Result: AX = 55 (37h), also saved in SUM
; because the exit code MOV AH, 4CH changes AX.

.MODEL SMALL
.STACK 100H

.DATA
    SUM DW ?

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    XOR AX, AX           ; sum = 0
    MOV CX, 10

ADD_NEXT:
    ADD AX, CX           ; adds 10, 9, 8, ... 1
    LOOP ADD_NEXT

    MOV SUM, AX

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
