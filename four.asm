; To find the sum of N numbers stored in an array (result saturated at 0FFh on overflow)
data segment
arr db 0FFh,89h,13h,04h,05h
Num db 05h
msg db 0ah,0dh,"The sum is:$"
data ends

code segment
assume cs:code,ds:data
start: mov ax,data
mov ds,ax
lea dx,msg
mov ah,09h
int 21h
xor ch,ch
mov cl,Num
lea si,arr
xor bh,bh
sum:add bh,[si]


jc limit
inc si
loop sum
mov al,bh
mov cx,0
jmp display
limit: mov al,0ffh
mov cx,0


display:
mov bx,10
xor ah,ah
xor dx,dx
div bx
push dx
inc cx
cmp ax,0
jne display


printf:  pop dx
add dl,30h
mov ah,02h
int 21h
loop printf
mov ah,4ch
int 21h

code ends
end start