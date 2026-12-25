[org 0x7c00]
mov ah, 0x0e
mov si, msg

print_loop:
    lodsb
    cmp al, 0
    je done
    int 0x10
    jmp print_loop

done:
    jmp $

msg:
    db "RubiOS Bootloader Loaded!", 0

times 510-($-$$) db 0
dw 0xaa55
