; To check whether a given string is a palindrome and display the result
data segment
str db  "malayalam$"
len dw $-str-1
msg1 db 0ah,0dh,  "The string is:$"
msg2 db 0ah,0dh,"The string is palindrome$"
msg3 db 0ah,0dh,"The string is not a palindrome:$"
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

mov cx,len


shr cx,1

lea si,str
lea di,str
add di,len
dec di

compare:mov al,[si]
cmp al,[di]
jne not_palindrome
inc si
dec di
loop compare
lea dx,msg2
mov ah,09h
int 21h


jmp exit
not_palindrome: lea dx,msg3
mov ah,09h
int 21h

exit: mov ah,4ch
int 21h
code ends
end start