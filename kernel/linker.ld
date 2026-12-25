ENTRY(_start);
OUTPUT_FORMAT(elf64-x86-64);

SECTIONS
{
    /* set VMA where CPU executes */
    . = 0xFFFFFFFF80000000;

    _kernel_start = .;
    
    /* set LMA where GRUB copies bytes to phy mem addr */
    .text : AT(0x200000)
    {
        *(.mykernel*)
        *(.text*)
    }

    .rodata : ALIGN(4096)
    {
        *(.rodata*)
    }

    .data : ALIGN(4096)
    {
        *(.data*)
    }

    /* reserve .bss, stub will zero it */
    . = ALIGN(4096);
    _bss_start = .;
    .bss : { *(.bss*) *(COMMON) }
    _bss_end = .;

    /DISCARD/ : {
        *(.comment*)
        *(.note*)
    }

    _kernel_end = .;

}
