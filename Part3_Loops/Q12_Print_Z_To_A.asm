; Q12. Display the letters Z down to A using the LOOP instruction.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 26           ; 26 letters
    MOV AH, 2
    MOV DL, 'Z'

PRINT:
    INT 21H
    DEC DL
    LOOP PRINT

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
