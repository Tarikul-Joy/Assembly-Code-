; Q18. What happens if a LOOP block is entered with CX = 0 and there is
; no JCXZ before it? How many times will the loop body execute?
;
; ANSWER:
; The loop body executes 65536 times.
;
; LOOP first decrements CX, then jumps if CX is not 0.
; The body runs once, then CX goes from 0000h to FFFFh (65535).
; FFFFh is not 0, so the body runs 65535 more times.
; Total = 1 + 65535 = 65536 times.
;
; To avoid this, put JCXZ before the loop to skip it when CX = 0.
;
; This program counts the executions in DX:BX.
; 65536 = 10000h, so at the end DX = 0001h and BX = 0000h.

.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'Loop body executed 65536 times$'
    MSG2 DB 'Some other count$'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    XOR BX, BX           ; DX:BX = 0 (32-bit counter)
    XOR DX, DX
    MOV CX, 0            ; enter the loop with CX = 0

AGAIN:
    ADD BX, 1            ; count this execution
    ADC DX, 0
    LOOP AGAIN

    CMP DX, 1            ; is DX:BX = 0001:0000h ?
    JNE OTHER
    CMP BX, 0
    JNE OTHER

    LEA DX, MSG1
    JMP DISPLAY

OTHER:
    LEA DX, MSG2

DISPLAY:
    MOV AH, 9
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
