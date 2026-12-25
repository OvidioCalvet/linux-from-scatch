; Grub looks for this when handed the kernel
section .mykernel align=8
    ; x86 is little endian so it should be stored as "D6 50 52 E8"
    magic: dd 0xE85250D6 
    architecture: dd 0x00000000 ; 0 is the 32 bit protected mode
    length: dd 0x18
    checksum: dd 0x17ADAF12

align 8
dw 0 ; type = 0
dw 0 ; flags = 0
dd 8 ; size = 8
