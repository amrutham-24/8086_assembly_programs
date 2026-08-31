; To find and display the number of occurrences of the first character of a given string
data segment
str db  "rubies are rare$"

msg1 db 0ah,0dh,  "The string is:$"
msg2 db 0ah,0dh,"The number of occurences of first character is:$"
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
mov al,[si]
mov cx,01h

compare:inc si
mov bl,[si]
cmp  al,bl
je equal
cmp bl,'$'
jne compare
jmp done
equal:inc cx
cmp bl,'$'
jne compare
done:mov dl,cl
add dl,30h
mov ah,02h
int 21h
mov ah,4ch
int 21h
code ends
end start