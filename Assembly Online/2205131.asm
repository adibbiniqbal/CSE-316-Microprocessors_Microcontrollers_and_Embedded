.MODEL SMALL
.STACK 100H
.DATA 
N DW ?
TEN DW 10
CR DB 0DH
LF DB 0AH

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX 

    XOR AX, AX
    XOR CX, CX  
     
INPUT:   
    MOV AH, 1
    INT 21H
    CMP AL, CR
    JE END_INP
    SUB AL, '0'
    MOV BL, AL
    MOV AX, CX
    MUL TEN
    ADD AX, BX
    MOV CX, AX
    JMP INPUT


END_INP:

    MOV N, CX 

    MOV AH, 2 
    MOV DL, CR
    INT 21H
    MOV AH, 2 
    MOV DL, LF
    INT 21H  
    
    MOV AX, N
    CALL SUM
    
    AAM
    MOV BX, AX
    CMP BH, 0
    JE SINGLE_PRINT
    MOV AH, 2 
    MOV DL, BH
    ADD DL, '0'
    INT 21H
    
SINGLE_PRINT:
    MOV AH, 2
    MOV DL, BL
    ADD DL, '0'
    INT 21H

    
    
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP   

SUM PROC
    CMP AX, 10
    JL BASE
    XOR DX, DX
    DIV TEN
    PUSH DX
    CALL SUM
    POP BX
    ADD AX, BX
    RET 
BASE:
    RET    
    
SUM ENDP
END MAIN