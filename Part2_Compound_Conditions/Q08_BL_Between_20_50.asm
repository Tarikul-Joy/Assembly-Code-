; Q8. If BL is between 20 and 50 inclusive (signed), display 'Y'.
; Otherwise display 'N'.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV BL, 35           ; sample value

    CMP BL, 20
    JL NOT_IN_RANGE
    CMP BL, 50
    JG NOT_IN_RANGE

    MOV DL, 'Y'
    JMP DISPLAY

NOT_IN_RANGE:
    MOV DL, 'N'

DISPLAY:
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
