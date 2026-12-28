; Q19. Rewrite the "count the characters in an input line" program using
; a REPEAT loop instead of a WHILE loop. What changes if the user
; presses Enter immediately?
;
; ANSWER:
; A WHILE loop tests before the body, so the body runs 0 times and the
; count is 0.
; A REPEAT loop tests after the body, so the body always runs at least
; once. The Enter key itself is counted and the count is 1, which is
; wrong. For any line, the count is 1 too many.
;
; Fix: subtract 1 after the loop (DEC CX below). Then the count is
; correct, and it is 0 when Enter is pressed immediately.
; Remove DEC CX to see the wrong result.

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    XOR CX, CX           ; count = 0

REPEAT_LOOP:
    MOV AH, 1            ; read a character
    INT 21H
    INC CX               ; count it (Enter is counted too)
    CMP AL, 0DH          ; until Enter is pressed
    JNE REPEAT_LOOP

    DEC CX               ; do not count the Enter key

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
