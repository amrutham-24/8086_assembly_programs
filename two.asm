; To display two given numbers


data segment
    Num1 db 0FAh         
	Num2 db 0FFh
    msg db 0ah,0dh, "The number is: $"
data ends

code segment
assume cs:code, ds:data

start:
    mov ax, data
    mov ds, ax
    lea dx, msg
    mov ah, 09h
    int 21h

    mov al, Num1
call printf
lea dx, msg
    mov ah, 09h
    int 21h
mov al, Num2
call printf

mov ah, 4Ch
    int 21h

printf  proc
    mov ah, 0
    mov bx, 0AH      
    mov cx, 0        
convert:
    mov dx, 0
    div bx           
    push dx         
    inc cx           
    cmp ax, 0
    jne convert

display:
    pop dx
    add dl, 30h      
    mov ah, 02h
    int 21h
    loop display
    ret
    printf endp


code ends
end start
