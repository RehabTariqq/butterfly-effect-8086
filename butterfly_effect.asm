.MODEL SMALL
.STACK 100h

; Data: arrays for the results and the text messages
.DATA
seqA     DW 21 DUP(0)
seqB     DW 21 DUP(0)
diffArr  DW 21 DUP(0)

.CODE

; Main: read a digit, make the start value, then run every part
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

END MAIN
