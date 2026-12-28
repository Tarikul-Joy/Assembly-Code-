; Q15. Read a line of text until Enter is pressed and count how many
; uppercase letters were typed. The count is displayed at the end.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    XOR CX, CX           ; count = 0

READ_CHAR:
    MOV AH, 1            ; read a character
    INT 21H
    CMP AL, 0DH          ; Enter pressed?
    JE END_READ
    CMP AL, 'A'
    JB READ_CHAR
    CMP AL, 'Z'
    JA READ_CHAR
    INC CX               ; it is an uppercase letter
    JMP READ_CHAR

END_READ:
    MOV AH, 2            ; go to a new line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    ; display the count as a decimal number
    MOV AX, CX
    MOV BX, 10
    XOR CX, CX           ; CX = number of digits

SPLIT:
    XOR DX, DX
    DIV BX               ; the remainder in DX is the next digit
    PUSH DX
    INC CX
    CMP AX, 0
    JNE SPLIT

    MOV AH, 2
SHOW:
    POP DX
    ADD DL, '0'
    INT 21H
    LOOP SHOW

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
