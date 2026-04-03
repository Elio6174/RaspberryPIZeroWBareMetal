.section ".text.boot"

.global _start

_start:
    mov sp, #0x8000

    bl main

/* 3. Si el main termina, dejamos al procesador en un bucle infinito */
halt:
    b halt
