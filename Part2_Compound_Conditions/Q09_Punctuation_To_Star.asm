; Q9. Read a character. If it is a space, a comma, or a full stop,
; display '*'. Otherwise display the character itself.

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

    CMP BL, ' '
    JE STAR
    CMP BL, ','
    JE STAR
    CMP BL, '.'
    JE STAR
    JMP DISPLAY          ; none of them, keep the character

STAR:
    MOV BL, '*'

DISPLAY:
    MOV AH, 2
    MOV DL, BL
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
