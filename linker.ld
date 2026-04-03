SECTIONS
{
    /* La Raspberry Pi carga el kernel en esta dirección por defecto */
    . = 0x8000;     

    .text : {
        KEEP(*(.text.boot)) /* Aquí irá el código de arranque */
        *(.text)
    }

    .rodata : {
        *(.rodata)
    }

    .data : {
        *(.data)
    }

    .bss : {
        *(.bss)
    }
}
