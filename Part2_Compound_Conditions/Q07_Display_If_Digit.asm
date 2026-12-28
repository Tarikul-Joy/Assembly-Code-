; Q7. Read a character. If it is a digit ('0' to '9'), display it.
; Otherwise display nothing.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 1            ; read a character
    INT 21H
    MOV BL, AL

    MOV AH, 2            ; go to a new line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    CMP BL, '0'
    JB DONE              ; below '0', not a digit
    CMP BL, '9'
    JA DONE              ; above '9', not a digit

    MOV AH, 2
    MOV DL, BL
    INT 21H

DONE:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
