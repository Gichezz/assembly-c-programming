section .data
sum db 0

section .text
global _start

_start:
    mov cx, 15      ; start number
    mov bl, 0       ; store sum in bl

loop_add:
    add bl, cl      ; add current number
    inc cl          ; move to next number
    cmp cl, 26      ; stop when 26 is reached
    jne loop_add

    ; result is in bl (sum)
    mov [sum], bl

    ; exit
    mov eax, 1
    int 0x80
