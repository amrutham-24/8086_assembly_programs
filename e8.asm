; To read a 2 digit number, display the number obtained by reversing its digits, and display its hexadecimal value
data segment
msg1 db 0ah,0dh,"Enter a 2 digit number:$"
msg2 db 0ah,0dh,"The number obtained by reversing the digits is:$"
msg3 db 0ah,0dh,"Its hexadecimal value is:$"
num1 db ?
num2 db ?
data ends

code segment
assume cs:code, ds:data
start:mov  ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h

mov ah,01h
int 21h
sub al,30h
mov num1,al
mov ah,01h
int 21h
sub al,30h
mov num2,al
lea dx,msg2
mov ah,09h
int 21h

mov dl,num2
add dl,30h
mov ah,02h
int 21h
mov dl,num1
add dl,30h
mov ah,02h
int 21h
lea dx,msg3
mov ah,09h
int 21h

mov al,num2
mov bh,10
mul bh
add al,num1
xor ah,ah
mov bh,16
div bh
mov bh,ah
call print_hex
mov al,bh
call print_hex
mov ah,4ch
int 21h
print_hex proc
cmp al,9
jbe digit
add al,7
digit:add al,30h
mov dl,al
mov ah,02h
int 21h

ret
print_hex endp

code ends
end start