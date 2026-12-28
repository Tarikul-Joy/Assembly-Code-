; Q3. Put |AX - BX| in CX.
; If AX >= BX, CX = AX - BX. Otherwise CX = BX - AX.
; Result: CX

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AX, 5            ; sample values
    MOV BX, 12

    CMP AX, BX
    JL ELSE_PART

    MOV CX, AX           ; AX >= BX
    SUB CX, BX
    JMP DONE

ELSE_PART:
    MOV CX, BX           ; AX < BX
    SUB CX, AX

DONE:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
