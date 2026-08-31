; To count and display the number of uppercase and lowercase characters in a given array/string
data segment
msg1 db 0ah, 0dh, "The number of uppercase characters in the array is:$"
msg2 db 0ah, 0dh, "The number of lowercase characters in the array is:$"
msg3 db 0ah, 0dh, "The array is:$"
str db "Hello! CUSATpincode682022$"
data ends

code segment
assume cs:code,ds:data
start:mov ax,data
mov ds,ax
lea dx,msg3
mov ah,09h
int 21h
lea dx,str
mov ah,09h
int 21h

lea dx,msg1
mov ah,09h
int 21h
mov ch,41h
mov cl,5ah
call counter

lea dx,msg2
mov ah,09h
int 21h
mov ch,61h
mov cl,7ah
call counter


mov ah,4ch
int 21h

counter proc
lea si,str
dec si
xor bl,bl
check:
inc si
mov al,[si]
cmp al,'$'
je disp
cmp al,ch
jb check
cmp al,cl
ja check
inc bl
jmp check
disp:mov bh,10
xor ah,ah
mov al,bl
div bh
mov bh,ah
mov dl,al
add dl,30h
mov ah,02h
int 21h
mov dl,bh
add dl,30h
mov ah,02h
int 21h
ret
counter endp



code ends
end start
