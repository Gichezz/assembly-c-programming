section .text
global factorial

factorial:
    mov eax, 1          ; result = 1
    cmp edi, 1          ; if n <= 1
    jle done            ; return 1
again:
    imul eax, edi       ; multiply result by n
    dec edi             ; n = n - 1
    cmp edi, 1
    jg again
done:
    ret