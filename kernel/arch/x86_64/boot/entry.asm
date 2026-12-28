section .text
align 8
gdt_start:
    null_descriptor:
        dq 0  ; 8 zero bytes required by the CPU

    code_descriptor:
        dw 0  ; limit low
        dw 0  ; base low
        db 0  ; base mid
        db 0x9A  ; code access
        db 0x20  ; code flags
        db 0  ; base high
    
    data_descriptor:
        dw 0  ; limit low
        dw 0  ; base low
        db 0  ; base mid
        db 0x92  ; code access
        db 0x00  ; code flags
        db 0  ; base high

gdt_end:

gdtr:
    dw 0x17  ; len of GDT - 1
gdtr_base:
    dd 0
