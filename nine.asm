; To display a given string, then display the string with case toggled, and then display the string with only alternate letters case-toggled
data segment
str db  "HelloWorld$"
msg2 db 0ah,0dh,  "The toggled string is:$"
msg3 db 0ah,0dh,  "Alternate letters toggled is:$"
msg1 db 0ah,0dh,  "The string is:$"
data ends

code segment
assume cs:code,ds:data
start: mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h
lea dx,str
mov ah,09h
int 21h

lea dx,msg2
mov ah,09h
int 21h
lea si,str
toggle: mov al,[si]
cmp al,'$'
je done
xor al,20h
mov dl,al
mov ah,02h
int 21h
inc si
jmp toggle


done: lea dx,msg3
mov ah,09h
int 21h

lea si,str

toggle_: mov al,[si]
cmp al,'$'
je exit
xor al,20h
mov dl,al
mov ah,02h
int 21h
inc si
 mov al,[si]
cmp al,'$'
je exit
mov dl,al
mov ah,02h
int 21h
inc si
jmp toggle_

exit:mov ah,4ch
int 21h
code ends
end start