; To read an 8 bit binary string; if it represents a valid BCD number display its Excess-3(XS3) code, otherwise display its Gray code
data segment
msg1 db 0ah,0dh,"Enter an 8 bit binary string:$"
msg2 db 0ah,0dh,"The string you entered is:$"
msg3 db 0ah,0dh,"The xS3 code is:$"
msg4 db 0ah,0dh,"The Gray code is:$"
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
loop read

lea dx,msg2
mov ah,09h
int 21h
mov cx,08h
mov bl,bh
call printf


mov bh,bl
and bh,0F0h
mov cl,04h
shr bh,cl
cmp bh,09h
jg not_bcd
mov bh,bl
and bh,0Fh
cmp bh,09h
jg not_bcd

lea dx,msg3
mov ah,09h
int 21h
add bl,33h
mov cx,08h
mov bh,bl
call printf


jmp exit

not_bcd: lea dx,msg4
mov ah,09h
int 21h

mov bh,bl
mov  cl,1
shr bh,cl
xor bh,bl

mov cx,08h
call printf

exit:mov ah,4ch
int 21h


printf proc
display:shl bh,1
jc printOne
mov dl,30h
jmp print
printOne:  mov dl,31h
print:mov  ah,02h
int 21h
loop display
ret
printf endp
code ends
end start