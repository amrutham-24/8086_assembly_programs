; To read a string, toggle its case and display it, then encrypt the string using a shift value N (entered by user) and display the encrypted string
data segment
msg1 db 0ah,0dh,"Enter a number N less than 10:$"
msg3 db 0ah,0dh,"The toggled string is:$"
msg2 db 0ah,0dh,"The encrypted string is:$"
str db "Abwz$"
num db ?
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
mov num,al

lea dx,msg3
mov ah,09h
int 21h

mov cl,4
lea si,str
toggle:
mov dl,[si]
xor dl,20h
mov ah,02h
int 21h
inc si
loop toggle

lea dx,msg2
mov ah,09h
int 21h

lea si,str
mov cl,4

encrypt: mov dl,[si]
add dl,num
xor dl,20h
cmp dl,5ah
ja check2
jmp disp
check2:cmp dl,61h
jb rollbackU
cmp dl,7ah
jb disp
rollbackU:sub dl,1ah
disp:mov ah,02h
int 21h
inc si
loop encrypt


mov ah,4ch
int 21h

code ends
end start