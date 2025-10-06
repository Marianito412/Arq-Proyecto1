Procedimientos Segment
    public TerminarPrograma, PrintString, ReadKey, ReadString

    ReadKey Proc Far
        push bp
        mov  bp, sp

        mov ah, 01h
        int 21h
        
        ; el valor del key está en AL
        mov  bx, [bp+6]
        mov  [bx], al
        ;push ax

        pop  bp
        RetF 2
    ReadKey EndP

    ReadString Proc Far
        push bp
        mov  bp, sp
        push ax
        push dx
        push si
        push di
        push cx

        mov  dx, [bp+6]   ; DX = pointer to buffer
        mov  ah, 0Ah      ; DOS buffered input
        int  21h

        mov si, dx
        mov cl, [si+1]
        mov si, dx
        add si, 2            ; SI -> first char
        mov di, si
        add di, cx           ; DI -> end of input
        mov byte ptr [di], 0 ; null terminator

        pop cx
        pop di
        pop si
        pop dx
        pop ax
        pop bp
        Retf 2
    ReadString ENDP

    PrintString Proc Far
        push bp

        mov bp, sp
        mov dx, [bp+6]

        ;xor dx, dx
        mov ah, 09h
        int 21h

        pop bp
        RetF 2
    PrintString EndP

    TerminarPrograma Proc Far
        mov ah, 4Ch
        mov al, 00
        int 21h
        RetF
    TerminarPrograma EndP

Procedimientos EndS
	End