; To read an 8 bit binary string, display it, and display the modulo-2 sum (parity) of its bits
data segment
msg1 db 0ah,0dh,"Enter an 8 bit binary string:$"
msg2 db 0ah,0dh,"The string you entered is:$"
msg3 db 0ah,0dh,"The module 2 sum of its bits is:$"
data ends

code segment
assume cs:code,ds:data
start:mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h
mov cx,08h
xor bx,bx
read:mov ah,01h
int 21h
sub al,30h
shl bh,1
or bh,al
xor bl,al
loop read
lea dx,msg2
mov ah,09h
int 21h
mov cx,08h

display:shl bh,1
jc printOne
mov dl,30h
jmp print
printOne:  mov dl,31h
print:mov  ah,02h
int 21h
loop display

lea dx,msg3
mov ah,09h
int 21h
mov dl,bl
add dl,30h
mov ah,02h
int 21h




mov ah,4ch
int 21h
code ends
end start