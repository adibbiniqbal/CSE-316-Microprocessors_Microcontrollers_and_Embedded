.MODEL SMALL
.DATA

N DB ?                 

NEWLINE DB 0DH, 0AH,'$'

.CODE

MAIN PROC
	MOV AX, @DATA
	MOV DS,AX
	
	MOV AH,1
	INT 21H
	SUB AL,'0'
	MOV N,AL
	
    MOV AH,09H
    LEA DX,NEWLINE
    INT 21H
    
    MOV CH,1
ROW:
    CMP CH,N
    JG EXIT
    
    MOV CL,1
    COL:
        CMP CL,CH
        JG PRINT_LINE
        
        MOV AL,CL
        XOR AL,CH
        AND AL,1
        JNZ PRINT_STAR
        MOV AH,2
        MOV DL, CL
        ADD DL,'0'
        INT 21H
        INC CL
        JMP COL
        
        
        
        PRINT_STAR:
            MOV AH,2
            MOV DL,'*'
            INT 21H
            INC CL
            JMP COL
            
      PRINT_LINE:
        MOV AH,09
        LEA DX,NEWLINE
        INT 21H
        INC CH
        JMP ROW
            

    
	
EXIT:
    

	MOV AH, 04CH
	INT 21H
MAIN ENDP

END MAIN




