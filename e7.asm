; To read a 4 digit decimal number and display its BCD coded format
data segment
msg1 db 0ah, 0dh, "Enter a 4 digit number(decimal):$"
msg2 db 0ah, 0dh, "The BCD coded format is:$"
digits db 4  dup(?)
data ends

code segment
assume cs:code,ds:data
start:mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h
mov cl,4
lea si,digits
inp: mov ah,01h
int 21h
sub al,30h
mov [si],al
inc si
loop inp

lea dx,msg2
mov ah,09h
int 21h

mov ch,4
lea si,digits
next_digit:mov bl,[si]
mov cl,4
shl bl,cl
mov bh,4
convert:shl bl,1
jc printone
mov dl,30h
jmp disp
printone:mov dl,31h
disp:
mov  ah,02h
int 21h
clc
dec bh
jnz convert
inc si
dec ch
 jnz next_digit

exit:mov ah,4ch
int 21h

code ends
end start
