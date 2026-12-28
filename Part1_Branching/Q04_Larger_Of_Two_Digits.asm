; Q4. Read two digit characters from the keyboard and display the larger one.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 1            ; read the first digit
    INT 21H
    MOV BL, AL

    INT 21H              ; read the second digit
    MOV BH, AL

    MOV AH, 2            ; go to a new line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    CMP BL, BH
    JAE DISPLAY          ; first digit is larger (or equal)
    MOV BL, BH

DISPLAY:
    MOV AH, 2
    MOV DL, BL
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
