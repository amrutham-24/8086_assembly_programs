; To read the temperature in Celsius and display the equivalent temperature in Kelvin (using a procedure to display the result)
data segment
msg1 db 0ah,0dh,  "Enter the temperature in Celsius:$"
msg2 db 0ah,0dh,  "The temperature in Kelvin is:$"
kelvin dw ?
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
mov kelvin,ax


lea dx,msg2
mov ah,09h
int 21h
call DisplayK
mov ah,4ch
int 21h

DisplayK proc
mov cx,00h
mov bx,10
mov ax,Kelvin
convert:xor dx,dx
div bx
push dx
inc cx
cmp ax,00h
jne convert



display: pop dx
add dl,30h
mov ah,02h
int 21h
loop display
ret 
DisplayK endp


code ends
end start