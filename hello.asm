BITS 64
default rel


section .data ; this is data section not treated like a code
msg: db "Hello world", 0x0A ; message + newline



section .text ; this is text section (code) it is treated like a code
global _start
_start:
    ; write(1,msg, len)
    mov rax, 1        ; sys_write
    mov rdi, 1        ; file descriptor 1 = stdout
    lea rsi, [rel msg]  ; Pointer  to message
    mov rdx, 12         ; 12 bytes to write to stdout
    mov rbx, 200
    add rbx, 20
    syscall 



    mov rax, 60         ; sys_exit 
    xor rdi, rdi        ; status 0
    syscall


