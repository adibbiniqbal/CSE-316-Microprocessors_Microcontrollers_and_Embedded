.MODEL SMALL
.DATA

N DW 1234
TEN DW 10

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV AX, N
    CALL SUM 
    AAM  
    MOV BX, AX
    CMP BH, 0
    JE ONE_PRINT
    MOV AH, 2 
    ADD BH, '0'
    MOV DL, BH
    INT 21H
ONE_PRINT:
    MOV AH, 2
    ADD BL, '0'
    MOV DL, BL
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




