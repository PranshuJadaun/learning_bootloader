bits 16
org 0x7C00

start:
    cli
    mov ax, 0x07C0
    mov ds, ax
    mov es, ax
    
    mov ax, 0x07E0      ; 07E0h = (07C00h+200h)/10h, beginning of stack segment.
    mov ss, ax
    mov sp, 0x2000     ; 8k of stack space.
    sti

    call clearscreen

    push word 0x0000
    call movecursor
    add sp, 2

    push word msg
    call print
    add sp, 2

    cli
    hlt

clearscreen:
    push bp
    mov bp, sp
    pusha

    mov ah, 0x07
    mov al, 0x00
    mov bh, 0x07
    mov cx, 0x0000 
    mov dh, 0x18
    mov dl, 0x4f
    int 0x10

    popa
    mov sp, bp
    pop bp
    ret

movecursor:
    push bp
    mov bp, sp
    pusha
    mov dx, [bp+4]
    mov ah, 0x02    ; set cursor position
    mov bh, 0x00    ; page 0 - doesn't matter, we're not using double-buffering
    int 0x10

    popa
    mov sp, bp
    pop bp
    ret

print:
    push bp
    mov bp, sp
    pusha
    mov si, [bp+4]      ; grab the pointer to the data
    mov bh, 0x00        ; page number, 0 again
    mov bl, 0x00        ; foreground color, irrelevant - in text mode
    mov ah, 0x0E        ; print character to TTY
.char:
    mov al, [si]        ; get the current char from our pointer position
    inc si       ; keep incrementing si until we see a null char
    or al, al
    je .return          ; end if the string is done
    int 0x10            ; print the character if we're not done
    jmp .char       ; keep looping
.return:
    popa
    mov sp, bp
    pop bp
    ret

msg:    db "Oh boy do I sure love assembly!", 0

times 510 - ($ - $$) db 0
dw 0xAA55

