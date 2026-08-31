; To read a family name string, find its middle letter and count the number of occurrences of that letter in the name
data segment
msg1 db 0ah,0dh,  "Enter your family name:$"
msg2 db 0ah,0dh,  "The middle letter of your family name is:$"
msg3 db 0ah,0dh,  "The number of occurences of the middle letter is:$"
famName db 25,?, 25 dup  ('$')
data ends

code segment
assume cs:code, ds:data
start: mov ax,data
mov ds,ax

lea dx,msg1
mov ah,09h
int 21h

lea dx,famName
mov ah,0ah
int 21h

lea dx,msg1
mov ah,09h
int 21h

lea si,famName
inc si
mov al,[si]
xor ah,ah
shr ax,1
jnc next
inc al

next:
add si,ax
mov dl,[si]
mov ah,02h
int 21h


lea si,famName
inc si
mov cl,[si]
inc si
mov bl,0
mov bh,'$'
checker: cmp dl,[si]
jne nextchar
inc bl
nextchar: inc si
cmp bh,[si]
je display
loop checker
display:lea dx,msg3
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