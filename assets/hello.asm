; hello.asm — Linux x86-64, NASM
section .data
    name db "Ali Philip", 10
    name_len equ $ - name

section .text
    global _start

_start:
    mov eax, 1              ; write
    mov edi, 1              ; stdout
    lea rsi, [rel name]
    mov edx, name_len
    syscall

    mov eax, 60             ; exit
    xor edi, edi
    syscall
