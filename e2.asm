;To read in birth  date and calculate age as on 1 st of this month(oct 2025) and display age (years) as in CUSAT electoral list..Assume you were born in this century..

data segment
msg1 db 0ah ,0dh, "Enter your birth date (DDMMYY):$"
msg2 db 0ah ,0dh, "Your age (on Oct 1st 2025) is:$"
date db ?
month db ?
year db ?
data ends

code segment
assume cs:code,ds:data
start:mov ax, data
mov ds,ax

lea dx,msg1
mov ah,09h
int 21h

call read
mov date,bl
call read
mov month,bl
call read
mov year,bl

lea dx,msg2
mov ah,09h
int 21h

mov bl,year
mov al,25
sub al,bl

cmp month,10
jb disp
je check1
sub al,1
jmp disp
check1:cmp date,1
je disp
sub al,1
disp:call display


exit:mov ah,4ch
int 21h

display proc
xor ah,ah
mov bl,0ah
div bl
mov bl,ah
mov dl,al
add dl,30h
mov ah,02h
int 21h
mov dl,bl
add dl,30h
mov ah,02h
int 21h
ret
display endp

read proc
mov ah,01h
int 21h
sub al,30h
mov bl, 10
mul bl
mov bl, al

mov ah,01h
int 21h
sub al,30h
add bl,al
ret
read endp

code ends
end start