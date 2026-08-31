; To read a 2 digit dividend and a 2 digit divisor and display the quotient and remainder
data segment
msg1 db 0ah,0dh,  "Enter the divident(2 digit number):$"
msg2 db 0ah,0dh,  "Enter the divisor(2 digit number):$"
msg3 db 0ah,0dh,  "The quotient is:$"
msg4 db 0ah,0dh,  "The remainder is:$"
numA db ?
numB db ?
data ends

code segment
assume cs:code, ds:data
start: mov ax,data
mov ds,ax

lea dx,msg1
mov ah,09h
int 21h
call read
mov numA,bl

lea dx,msg2
mov ah,09h
int 21h
call read
mov numB,bl

xor ah,ah
mov al,numA
mov bl,numB
div bl
mov bh,ah

lea dx,msg3
mov ah,09h
int 21h
call display

lea dx,msg4
mov ah,09h
int 21h
mov al,bh
call display

mov ah,4ch
int 21h

display proc
xor ah,ah
mov bl,0ah
div bl
mov bl,ah
mov dl,al
add dl,30h
mov ah,02h
int 21h
mov dl,bl
add dl,30h
mov ah,02h
int 21h
ret
display endp


read proc
mov ah,01h
int 21h
sub al,30h
mov bl, 10
mul bl
mov bl, al
mov ah,01h
int 21h
sub al,30h
add bl,al
ret
read endp

code ends
end start