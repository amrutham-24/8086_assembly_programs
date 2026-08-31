; To display the hexadecimal representation of a given number
data segment
    num db 9Ah     
    msg db 0Dh,0Ah,'The number is: $'
data ends

code segment
assume cs:code, ds:data

start:
    mov ax, data
    mov ds, ax

    
    lea dx, msg
    mov ah, 09h
    int 21h

    
    mov bh, num
    mov bl, bh      

    
    mov cl,04h
    shr bh, cl
    mov ch, 9
    cmp bh, ch
    jg upper_hex
    add bh, 30h
    jmp upper_done

upper_hex:
    add bh, 37h

upper_done:
    mov dl, bh
    mov ah, 02h
    int 21h

    
    and bl, 0Fh
    cmp bl, ch
    jg lower_hex
    add bl, 30h
    jmp lower_done

lower_hex:
    add bl, 37h

lower_done:
    mov dl, bl
    mov ah, 02h
    int 21h

    mov ah, 4Ch
    int 21h

code ends
end start