section .data
array db 0x01, 0x02, 0x03, 0x04  ; Array of 8-bit numbers
n     db 4                        ; Number of elements
sum   dw 0                        ; 16-bit sum storage

section .text
global _start

_start:
    mov esi, array        ; Address of array
    movzx ecx, byte [n]   ; Number of elements -> ECX
    xor eax, eax          ; Clear EAX (sum)

sum_loop:
    movzx ebx, byte [esi] ; Load 8-bit value into EBX
    add eax, ebx          ; Add to EAX
    inc esi               ; Next element
    loop sum_loop         

    mov [sum], ax         ; Store result (16-bit) in memory

    ; Exit
    mov eax, 1            ; sys_exit
    xor ebx, ebx
    int 0x80
