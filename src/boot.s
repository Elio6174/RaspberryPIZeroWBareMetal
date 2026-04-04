.section .text
.global _start

_start:
    ldr sp, =0x8000
    ldr r0, =0x20200000

    //Congiguracion del pin 18
    ldr r1, [r0, #4]
    bic r1, r1, #(7 << 24)
    orr r1, r1, #(1 << 24)
    str r1, [r0, #4]

    //Configuracion del pin 47
    ldr r2, [r0, #0x10]
    bic r2, r2, #(7 << 21)
    orr r2, r2, #(1 << 21)
    str r2, [r0, #0x10]

    mov r1, #(1 << 18)
    str r1, [r0, #0x1C]

    mov r2, #(1 << 15)
    str r2, [r0, #0x20]

hang:
    b hang
