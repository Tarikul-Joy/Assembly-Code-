; Q17. AX = 7FFFh and BX = 8000h. What happens when CMP AX, BX is
; followed by JG LABEL, and by JA LABEL? Why are the results different?
;
; ANSWER:
; JG LABEL : the jump IS taken.
; JA LABEL : the jump is NOT taken.
;
; CMP computes 7FFFh - 8000h = FFFFh and sets
; CF = 1, SF = 1, OF = 1, ZF = 0
;
; JG is a signed jump. It jumps when ZF = 0 and SF = OF.
; Signed:   AX = +32767, BX = -32768, so AX > BX.
;
; JA is an unsigned jump. It jumps when CF = 0 and ZF = 0.
; Unsigned: AX = 32767, BX = 32768, so AX < BX.
;
; The bits and the flags are the same in both cases. The results differ
; because JG treats the numbers as signed and JA treats them as unsigned.
;
; This program shows both results on the screen.

.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'JG: jump taken', 0DH, 0AH, '$'
    MSG2 DB 'JG: jump not taken', 0DH, 0AH, '$'
    MSG3 DB 'JA: jump taken$'
    MSG4 DB 'JA: jump not taken$'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ; test JG (signed)
    MOV AX, 7FFFH
    MOV BX, 8000H
    LEA DX, MSG1
    CMP AX, BX
    JG SHOW_JG
    LEA DX, MSG2

SHOW_JG:
    MOV AH, 9
    INT 21H

    ; test JA (unsigned)
    MOV AX, 7FFFH
    MOV BX, 8000H
    LEA DX, MSG3
    CMP AX, BX
    JA SHOW_JA
    LEA DX, MSG4

SHOW_JA:
    MOV AH, 9
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
