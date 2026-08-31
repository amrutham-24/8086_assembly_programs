; To find the largest number stored in an array and display it
data segment
arr db 21h,09H,0fah,0f4h,05h
Num db 05h
msg db 0ah,0dh,"The largest number is:$"
data ends

code segment
assume cs:code,ds:data
start: mov ax,data
mov ds,ax
lea dx,msg
mov ah,09h
int 21h
lea si,arr
mov cl,num

mov al,[si]
dec cl
inc si
arr_traverse:cmp [si],al

jbe no_change
change:mov al,[si]
no_change:inc si
loop arr_traverse

mov cx,0
mov bx,0ah

 xor ah,ah
decimal:xor dx,dx
div bx
push dx
inc cx
cmp ax,0 
jne decimal

printf: pop dx
add dl,30h
mov ah,02h
int 21h
loop printf





mov ah,4ch
int 21h
code ends
end start