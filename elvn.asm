; To display a given string and its reverse
data segment
str db  "rubies are rare$"
len db $-str-1
msg1 db 0ah,0dh,  "The string is:$"
msg2 db 0ah,0dh,"The reversed string is:$"
data ends

code segment
assume cs:code,ds:data
start: mov ax,data
mov ds,ax
lea dx,msg1
mov ah,09h
int 21h
lea dx,str
mov ah,09h
int 21h

lea dx,msg2
mov ah,09h
int 21h
lea si,str
mov cl,len
xor ch,ch
add si,cx
dec si
display:mov dl,[si]
mov ah,02h
int 21h
dec si
loop display


mov ah,4ch
int 21h
code ends
end start