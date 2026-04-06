ENTRY(_start)

MEMORY
{
    RAM_TEXT (rx) : ORIGIN = 0x8000, LENGTH = 0x4000
    RAM_DATA (rw) : ORIGIN = 0x9000, LENGTH = 0x4000
}

SECTIONS
{
    .text : { *(.text) } > RAM_TEXT

    
    .data : AT(ADDR(.text) + SIZEOF(.text))
    {
        _sdata = .;
        *(.data)
        _edata = .;
    } > RAM_DATA
    
    _sidata = LOADADDR(.data);
    
    _sbss = .;
    .bss :{*(.bss)*(COMMON)} > RAM_DATA
    _ebss = .;
}
