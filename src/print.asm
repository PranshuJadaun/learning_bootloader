[BITS 16]
[ORG 0x7c00]

start:
    cli ;Clear or Unable interrupts 
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    sti ;Enable interrupts
    mov si, msg

print:
    

msg: db "Hello World!",  0

     
