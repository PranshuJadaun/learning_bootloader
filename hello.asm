bits 16
org 0x7C00

cli 

xor ax, ax
mov ds, ax
mov es, ax

mov ax, 0x9000
mov ss, ax
mov sp, 0xFFFF

sti


mov si, message

print_loop:
    mov al, [si]
    cmp al, 0
    je done_printing

    mov ah, 0x0E        ; BIOS: print character
    int 0x10

    inc si              ; move to next character
    jmp print_loop

done_printing:

hang:
    hlt
    jmp hang

message db "Hello World!", 0

times 510 - ($ - $$) db 0
dw 0xAA55