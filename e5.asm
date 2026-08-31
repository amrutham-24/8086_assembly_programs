; To read a number N less than 10 and display the multiplication table of 5 up to N*5
data segment
msg1 db 0ah, 0dh, "Enter a number N less than 10:$"
msg2 db 0ah, 0dh, "The multiplication table of 5 upto N*5 is:$"
msg3 db 0ah,0dh,"5*$"
Num db  ?
data ends
code segment
assume cs:code,ds:data
start:mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h
mov ah,01h
int 21h
sub al,30h
mov Num,al
lea dx,msg2
mov ah,09h
int 21h
xor bl,bl

calc:lea dx,msg3
mov ah,09h
int 21h
inc bl
add bl,30h
mov dl,bl
mov ah,02h
int 21h
mov  dl,3dh
int 21h
sub bl,30h
mov al,bl
mov bh,5
mul bh
mov bh,10
div bh
mov ch,ah
mov dl,al
add dl,30h
mov ah,02h
int 21h
mov dl,ch
add dl,30h
mov ah,02h
int 21h
cmp bl,Num
jb  calc
mov ah,4ch
int 21h
code ends
end start
