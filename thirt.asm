; To read CEE and ESE marks (out of 50 each), determine pass/fail based on ESE and total marks, and display the grade if passed
data segment
msg1 db 0ah,0dh,  "Enter the CEE out of 50:$"
msg2 db 0ah,0dh,  "Enter the ESE out of 50:$"
msg3 db 0ah,0dh,  "You have passed$"
msg4 db 0ah,0dh,  "You have failed$"
msg5 db 0ah,0dh,  "Your grade is:$"

cee db ?
ese db ?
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
mov cee,al

lea dx,msg2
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
mov ese,al

cmp al,20
jge overall
jmp fail

overall: add al,cee
cmp al,50
jge pass

fail:lea dx,msg4
mov ah,09h
int 21h
jmp exit
pass: lea dx,msg3
mov ah,09h
int 21h
lea dx,msg5 
mov ah,09h
int 21h
cmp al,90
jge Sgrade
cmp al,80
jge Agrade
cmp al,70
jge Bgrade
cmp al,60
jge cgrade
cmp al,50
jge dgrade

Sgrade: mov  dl,53h
jmp print
Agrade: mov  dl,41H
jmp print
Bgrade: mov  dl,42H
jmp print
cgrade: mov  dl,43H
jmp print
Dgrade: mov  dl,44H
jmp print


print: mov ah,02h
int 21h

exit:mov ah,4ch
int 21h
code ends
end start