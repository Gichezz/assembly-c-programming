section .data
sum db 0

section .text
global _start

_start:
    mov cl, 25      ; start from 25
    mov bl, 0       ; sum in bl

loop_sub:
    add bl, cl      ; add number
    dec cl          ; decrease by 1
    cmp cl, 14      ; stop when below 15
    jne loop_sub

    mov [sum], bl

    ; exit
    mov eax, 1
    int 0x80