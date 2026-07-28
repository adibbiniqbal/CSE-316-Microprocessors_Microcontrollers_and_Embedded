.MODEL SMALL
.DATA

N DW ?
CR DB 0DH
LF DB 0AH

.CODE

MAIN PROC 
    MOV AX, @DATA
    MOV DS, AX 
    MOV AH, 1
    INT 21H 
    CALL NEW_LINE 
    XOR AH, AH
    SUB AL, '0'
    MOV N, AX
    MOV CX, N
    MOV SI, 1
LOOP_ROW:
    MOV BX, CX
    LOOP_HASH:
        MOV DL, '#'
        MOV AH, 2
        INT 21H
        LOOP LOOP_HASH
    MOV CX, SI
    MOV AL, 1
    ADD AL, '0' 
    MOV DL, AL
    LOOP_NUM: 
        MOV AH, 2
        INT 21H
        INC DL
        LOOP LOOP_NUM
    MOV CX, BX
    INC SI
    CALL NEW_LINE
    LOOP LOOP_ROW

    MOV AH, 4CH
    INT 21H

MAIN ENDP

NEW_LINE PROC
    PUSH AX
    MOV AH, 2
    MOV DL, CR
    INT 21H
    MOV DL, LF
    INT 21H
    POP AX
    RET    
NEW_LINE ENDP

END MAIN




