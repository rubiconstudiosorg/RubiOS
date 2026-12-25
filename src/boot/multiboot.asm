section .multiboot
align 4
    dd 0x1BADB002              ; magic
    dd 0x00000000              ; flags
    dd -(0x1BADB002 + 0x0)     ; checksum

section .text
global _start
extern kmain

_start:
    mov esp, stack_top
    call kmain
.hang:
    cli
    hlt
    jmp .hang

section .bss
align 16
stack_bottom:
    resb 16384 ; 16 KiB stack
stack_top:
