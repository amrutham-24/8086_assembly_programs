; To read the temperature in Celsius and display the equivalent temperature in Kelvin
data segment
msg1 db 0ah,0dh,  "Enter the temperature in Celsius:$"
msg2 db 0ah,0dh,  "The temperature in Kelvin is:$"

data ends

code segment
assume cs:code,ds:data
start: mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h

mov ah,01h
int 21h
sub al,30h
mov bl,0ah
mul bl
mov bh,al
mov ah,01h
int 21h
sub al,30h
add al,bh
mov ah,00h
add ax,273

mov cx,00h
mov bx,10
convert:xor dx,dx
div bx
push dx
inc cx
cmp ax,00h
jne convert

lea dx,msg2
mov ah,09h
int 21h

display: pop dx
add dl,30h
mov ah,02h
int 21h
loop display

mov ah,4ch
int 21h
code ends
end start