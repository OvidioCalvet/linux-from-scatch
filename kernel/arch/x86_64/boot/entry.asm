screection .text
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

section .bss
    align 4096
    pml4: ; CR3 points to page map level 4
        resb 4096

    align 4096
    pdpt: ; page directory pointer table
        resb 4096

    align 4096
    pd_low: ; page directory table with page information
        resb 4096
    align 4096
    pd_high:
        resb 4096

    align 16
    stack_bottom: ; bottom stack pointer
        resb 16384 ; reserve 16Kib for stack
    stack_top: ; top stack pointer

VIRTUAL_BASE  equ 0xFFFFFFFF80000000
PHYSICAL_BASE equ 0x200000
OFFSET        equ VIRTUAL_BASE - PHYSICAL_BASE

section .text
bits 32 ; tells nasm to execute 32 bit instructions
global _start
_start:
    cli
    cld

    ; initialize stack top ptr at esp
    mov esp, stack_top - OFFSET

