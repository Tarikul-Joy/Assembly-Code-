; Q14. Read a digit n (0 to 9) and display n stars.
; The program works correctly when n = 0.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 1            ; read the digit
    INT 21H
    SUB AL, '0'          ; character to number
    MOV CL, AL
    XOR CH, CH           ; CX = n

    MOV AH, 2            ; go to a new line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    JCXZ DONE            ; n = 0, skip the loop

    MOV DL, '*'
PRINT:
    INT 21H
    LOOP PRINT

DONE:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
