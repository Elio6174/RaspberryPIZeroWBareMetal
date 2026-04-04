.section .text
.global _start

_start:
    ldr sp, =0x8000
    ldr r0, =0x20200000

    ldr r1, [r0, #4]
    bic r1, r1, #(7 << 24)
    orr r1, r1, #(1 << 24)
    str r1, [r0, #4]

    mov r1, #(1 << 18)
    str r1, [r0, #0x1C]

hang:
    b hang
