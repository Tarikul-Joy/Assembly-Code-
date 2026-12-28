; Q5. Read a character. '1' -> 'L', '2' -> 'M', '3' -> 'H',
; any other character -> '?'

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 1            ; read a character
    INT 21H
    MOV BL, AL           ; save it, the next INT 21H changes AL

    MOV AH, 2            ; go to a new line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    CMP BL, '1'
    JE SHOW_L
    CMP BL, '2'
    JE SHOW_M
    CMP BL, '3'
    JE SHOW_H

    MOV DL, '?'          ; any other character
    JMP DISPLAY

SHOW_L:
    MOV DL, 'L'
    JMP DISPLAY

SHOW_M:
    MOV DL, 'M'
    JMP DISPLAY

SHOW_H:
    MOV DL, 'H'

DISPLAY:
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
