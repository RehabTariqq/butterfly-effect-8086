.MODEL SMALL
.STACK 100h

; Data: arrays for the results and the text messages
.DATA
seqA     DW 21 DUP(0)
seqB     DW 21 DUP(0)
diffArr  DW 21 DUP(0)

msgAsk   DB 'Press a digit 1-9 for the start value (3 = 0.3000): $'
msgHdr   DB 13,10,13,10,'Iter',9,'A',9,'B',9,'Diff',13,10,'$'
msgTab   DB 9,'$'
msgGraph DB 13,10,'Difference graph (1 star = 250):',13,10,'$'
msgBar   DB ' | $'
msgStart DB 13,10,'Start difference: 1',13,10,'$'
msgMax   DB 'Largest difference: $'
msgEnd   DB 13,10,'A tiny change grew into a big one: the Butterfly Effect.',13,10,'$'
msgKey   DB 13,10,'Press any key...$'

.CODE

; Main: read a digit, make the start value, then run every part
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV DX, OFFSET msgAsk
    CALL PRINT_STR
    MOV AH, 01h
    INT 21h
    SUB AL, '0'
    MOV AH, 0
    MOV BX, 1000
    MUL BX

    CALL RUN_SIM
    CALL PRINT_TABLE
    CALL PRINT_GRAPH
    CALL ANALYSIS

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

; Tent map: gives the next value of x (AX in, AX out)
TENT_STEP PROC
    PUSH DX
    CMP AX, 5000
    JBE DOUBLE
    MOV DX, 10000
    SUB DX, AX
    MOV AX, DX
DOUBLE:
    ADD AX, AX
    POP DX
    RET
TENT_STEP ENDP

; Simulation: runs systems A and B 21 times and saves the results
RUN_SIM PROC
    MOV BX, AX
    INC BX
    MOV SI, 0
    MOV CX, 21
SIM_LOOP:
    MOV seqA[SI], AX
    MOV seqB[SI], BX
    MOV DX, AX
    SUB DX, BX
    JNC POSITIVE
    NEG DX
POSITIVE:
    MOV diffArr[SI], DX
    CALL TENT_STEP
    XCHG AX, BX
    CALL TENT_STEP
    XCHG AX, BX
    ADD SI, 2
    LOOP SIM_LOOP
    RET
RUN_SIM ENDP

; Print text: shows a message that ends with $
PRINT_STR PROC
    MOV AH, 09h
    INT 21h
    RET
PRINT_STR ENDP

; Print number: shows the number in AX, one digit at a time
PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV CX, 0
    MOV BX, 10
DIGITS:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE DIGITS
SHOW:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP SHOW
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

; New line: moves the cursor to the next line
NEWLINE PROC
    PUSH AX
    PUSH DX
    MOV AH, 02h
    MOV DL, 13
    INT 21h
    MOV DL, 10
    INT 21h
    POP DX
    POP AX
    RET
NEWLINE ENDP

; Wait: stops until any key is pressed
WAIT_KEY PROC
    MOV DX, OFFSET msgKey
    CALL PRINT_STR
    MOV AH, 08h
    INT 21h
    RET
WAIT_KEY ENDP

; Table: prints iteration, A, B and difference for each step
PRINT_TABLE PROC
    MOV DX, OFFSET msgHdr
    CALL PRINT_STR
    MOV SI, 0
    MOV CX, 21
TABLE_LOOP:
    MOV AX, SI
    SHR AX, 1
    CALL PRINT_NUM
    MOV DX, OFFSET msgTab
    CALL PRINT_STR
    MOV AX, seqA[SI]
    CALL PRINT_NUM
    MOV DX, OFFSET msgTab
    CALL PRINT_STR
    MOV AX, seqB[SI]
    CALL PRINT_NUM
    MOV DX, OFFSET msgTab
    CALL PRINT_STR
    MOV AX, diffArr[SI]
    CALL PRINT_NUM
    CALL NEWLINE
    ADD SI, 2
    LOOP TABLE_LOOP
    CALL WAIT_KEY
    RET
PRINT_TABLE ENDP

; Graph: prints stars, one for every 250 of difference
PRINT_GRAPH PROC
    MOV DX, OFFSET msgGraph
    CALL PRINT_STR
    MOV SI, 0
    MOV CX, 21
GRAPH_LOOP:
    MOV AX, SI
    SHR AX, 1
    CALL PRINT_NUM
    MOV DX, OFFSET msgBar
    CALL PRINT_STR
    MOV AX, diffArr[SI]
    MOV DX, 0
    MOV BX, 250
    DIV BX
    INC AX
    PUSH CX
    MOV CX, AX
STARS:
    MOV DL, '*'
    MOV AH, 02h
    INT 21h
    LOOP STARS
    POP CX
    CALL NEWLINE
    ADD SI, 2
    LOOP GRAPH_LOOP
    CALL WAIT_KEY
    RET
PRINT_GRAPH ENDP

; Analysis: finds and prints the largest difference
ANALYSIS PROC
    MOV AX, 0
    MOV SI, 0
    MOV CX, 21
MAX_LOOP:
    CMP diffArr[SI], AX
    JBE SKIP
    MOV AX, diffArr[SI]
SKIP:
    ADD SI, 2
    LOOP MAX_LOOP
    PUSH AX
    MOV DX, OFFSET msgStart
    CALL PRINT_STR
    MOV DX, OFFSET msgMax
    CALL PRINT_STR
    POP AX
    CALL PRINT_NUM
    MOV DX, OFFSET msgEnd
    CALL PRINT_STR
    RET
ANALYSIS ENDP

END MAIN
