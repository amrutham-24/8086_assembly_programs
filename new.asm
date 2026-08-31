; To read a string from the keyboard and display the entered string
data segment
    msg1 db 0dh,0ah,'Enter a string: $'
    msg2 db 0dh,0ah,'You entered: $'

    input db 20          ; Max length = 20 chars
           db ?           ; Actual length (filled by DOS)
           db 20 dup('$') ; Buffer for input
data ends

code segment
assume cs:code, ds:data
start:
    mov ax, data
    mov ds, ax

    ; Display prompt
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; Read string from keyboard
    lea dx, input
    mov ah, 0Ah
    int 21h

    ; Display result message
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; Display the entered string
    lea dx, input+2   ; skip first two bytes (control bytes)
    mov ah, 09h
    int 21h

    mov ah, 4Ch
    int 21h
code ends
end start
