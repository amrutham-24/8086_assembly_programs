; To display the message "hello"
data segment
msg db 0ah,0dh,"hello$"

data ends

code segment
assume cs: code, ds: data
start: mov ax,data
mov ds,ax
lea dx,msg
mov ah,09h
int 21h
mov ah,4ch
int 21h

code ends
end start