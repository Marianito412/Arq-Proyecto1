extrn TerminarPrograma:Far, PrintString:Far, ReadKey:Far, ReadString:Far

Datos Segment

Contacto struc 
    Empresa    db 20 dup(?)
    Nombre     db 20 dup(?)
    Puesto     dw 20 dup(?)
    Telefono   dw 20 dup(?)
    Email      dw 20 dup(?)
Contacto Ends 

    inputBuffer db 20       ; max length = 20
                db ?        ; actual length (filled by DOS)
                db 20 dup(?) ; actual characters typed
    contacto1 Contacto <>
    filename db "agenda.txt",0
    menu        db 10,13,"Menu agenda virtual: ", 10,13,
                db "    1. Agregar", 10,13,
                db "    2. Buscar", 10,13,
                db "    3. Modificar", 10,13,
                db "    4. Borrar", 10,13,
                db "    5. Salir", 10,13,
                db "Ingrese una opcion: $"
    key         db ?

    sinsertar   db 10,13, "Menu insertar: $"

    pEmpresa    db 10,13, "Ingrese la empresa del contacto: $"
    pNombre     db 10,13, "Ingrese el nombre del contacto: $"
    pPuesto     db 10,13, "Ingrese el puesto del contacto: $"
    pTelefono   db 10,13, "Ingrese el telefono del contacto: $"
    pEmail      db 10,13, "Ingrese el email del contacto: $"

    sbuscar     db 10,13, "Menu buscar: $"
    smodificar  db 10,13, "Menu modificar: $"
    sborrar     db 10,13, "Menu borrar: $"

Datos EndS

Codigo Segment 
    Assume CS: Codigo, DS: Datos
Begin:
    ; inicializar segmento de datos
    mov ax, Datos
    mov ds, ax

menuLoop:
    push offset menu
    call PrintString

    ;push word ptr key
    lea ax, key
    push ax
    call ReadKey
    ;add sp, 2

    sub key, 30h

    cmp key, 1
    jz agregar

    cmp key, 2
    jz buscar

    cmp key, 3
    jz modificar

    cmp key, 4
    jz borrar

    cmp key, 5
    jz salir

    jmp menuLoop

    agregar:
        push offset pEmpresa
        call PrintString

        push offset inputBuffer
        call ReadString
    
        jmp continuar

    buscar:
        push offset sbuscar
        call PrintString
        jmp continuar

    modificar:
        push offset smodificar
        call PrintString
        add sp, 2
        jmp continuar

    borrar:
        push offset sborrar
        call PrintString
        add sp, 2
        jmp continuar

    salir:
        jmp finalizar
    continuar:
        jmp menuLoop

finalizar:

    call TerminarPrograma

Codigo EndS
    End Begin