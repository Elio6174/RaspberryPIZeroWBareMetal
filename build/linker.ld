ENTRY(_start)

MEMORY
{
    RAM_TEXT (rx) : ORIGIN = 0x8000, LENGTH = 0x4000
    RAM_DATA (rw) : ORIGIN = 0xC000, LENGTH = 0x4000
}

SECTIONS
{
    .text : { *(.text) } > RAM_TEXT
    .data : { *(.data) } > RAM_DATA
    .bss  : { *(.bss)  } > RAM_DATA
}
