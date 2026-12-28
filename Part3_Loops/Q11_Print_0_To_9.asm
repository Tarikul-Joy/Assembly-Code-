; Q11. Display the digits 0 to 9 on one line using the LOOP instruction.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 10           ; 10 digits
    MOV AH, 2
    MOV DL, '0'

PRINT:
    INT 21H
    INC DL
    LOOP PRINT

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
