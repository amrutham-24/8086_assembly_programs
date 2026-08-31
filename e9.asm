; To read a 9 digit binary string and display the octal number obtained by packing the bits in groups of 3
data segment
msg1 db 0ah,0dh,"Enter a 9 digit binary string:$"
msg3 db 0ah,0dh,"The string is:$"
msg2 db 0ah,0dh,"The octal number obtained by packing the bits in groups of 3 is:$"
num db 3 dup(?)
data ends

code segment
assume cs:code, ds:data
start:mov  ax,data
mov ds,ax
lea si,num
lea dx,msg1
mov ah,09h
int 21h
mov cl,9
xor bx,bx
xor dx,dx
inp:mov ah,01h
int 21h
sub al,30h
shl bx,1
or bl,al
loop inp

lea dx,msg2
mov ah,09h
int 21h
mov cl,2
shl bx,cl
mov [si],bh
mov dl,[si]
add dl,30h
mov ah,02h
int 21h

mov ch,2
again:xor bh,bh
mov cl,3
shl bx,cl
mov dl,bh
add dl,30h
mov ah,02h
int 21h
dec ch
jnz again


mov ah,4ch
int 21h

code ends
end start