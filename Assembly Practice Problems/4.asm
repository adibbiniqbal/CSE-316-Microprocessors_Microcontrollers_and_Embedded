.MODEL SMALL
.DATA

ARR DB 1,2,3,4, 10, 12, 11 
SIZE DW 7

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX 
    MOV CX, SIZE
    XOR SI, SI 
    MOV AL, 0
    MOV BL, 0
LOOP_ARR:
    MOV AH, ARR[SI] 
    INC SI
    CMP AH, AL
    JL END_IFB
    CMP AH, BL
    JL END_IFB
    MOV BL, AL
    MOV AL, AH
    JMP END_IF
END_IFB:
    CMP AH, BL
    JL END_IF
    MOV BL, AH
END_IF:
    LOOP LOOP_ARR
      
    MOV AL, BL  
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

END MAIN




