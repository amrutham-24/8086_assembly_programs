;To read 4 digits to represent MMDD(MONTH ,DATE) and display next date..ex.. i/p 1030 o/p 1031
;dates of 2025
data segment
msg1  db 0ah, 0dh, "Enter month and date(MMDD):$"
msg2  db 0ah, 0dh, "The next date is(MMDD):$"
date db ?
month db ?
arr db 4,6,9,11 ; look up table for 30th
data ends

code segment
assume cs: code, ds: data
start: mov ax, data
mov ds, ax

lea si,arr
lea dx, msg1
mov ah,09h
int 21h

call read
mov month, bl
call read
mov date, bl


lea dx, msg2
mov ah,09h
int 21h

cmp date,28
jb add_date
cmp month,2
je add_month
cmp date,31
je add_month
cmp date,30
jne add_date
mov al,month
mov cl,4
lookup:cmp al,[si]
je add_month
inc si
loop lookup




add_date:
mov al,month
call display
mov al,date
add al,1
call display


jmp exit
add_month:

mov al,month
cmp al,12
je jan
add al,1
jmp disp
jan:mov al,1
disp:
call display
mov al,1
call display



exit:mov ah,4ch
int 21h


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

code ends
end start