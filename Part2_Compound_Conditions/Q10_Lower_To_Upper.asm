; Q10. Read a character. If it is a lowercase letter, convert it to
; uppercase and display it. Otherwise display it unchanged.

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

    CMP BL, 'a'
    JB DISPLAY           ; not a lowercase letter
    CMP BL, 'z'
    JA DISPLAY           ; not a lowercase letter
    SUB BL, 20H          ; lowercase to uppercase

DISPLAY:
    MOV AH, 2
    MOV DL, BL
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
