; Q6. AL holds a score from 0 to 100 (unsigned).
; 80 or more -> 'A', 60 to 79 -> 'B', 40 to 59 -> 'C', otherwise 'F'

.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AL, 75           ; sample score

    CMP AL, 80
    JAE GRADE_A
    CMP AL, 60
    JAE GRADE_B
    CMP AL, 40
    JAE GRADE_C

    MOV DL, 'F'
    JMP DISPLAY

GRADE_A:
    MOV DL, 'A'
    JMP DISPLAY

GRADE_B:
    MOV DL, 'B'
    JMP DISPLAY

GRADE_C:
    MOV DL, 'C'

DISPLAY:
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
