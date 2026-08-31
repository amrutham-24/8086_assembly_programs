; To read a number N (<10) and a string of length N, read a number M (<N), and display the first M characters of the entered string
data segment
msg1 db 0ah,0dh,  "Enter a number N, less than 10:$"
msg2 db 0ah,0dh,  "Enter a number M, which is less than N:$"
msg3 db 0ah,0dh,  "Enter a string of length N:$"
msg4 db 0ah,0dh,  "The first M characters of the entered string is:$"
input db 10,?,10 dup('$')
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
mov bl,al
lea dx,msg3
mov ah,09h
int 21h
lea dx,input
mov ah,0ah
int 21h
lea dx,msg2
mov ah,09h
int 21h
mov ah,01h
int 21h
sub al,30h
mov cl,al
xor ch,ch
lea dx,msg4
mov ah,09h
int 21h
lea si,input
inc si
inc si


display: mov dl,[si]
inc si

mov ah,02h
int  21h
loop display

mov ah,4ch
int 21h
code ends
end start