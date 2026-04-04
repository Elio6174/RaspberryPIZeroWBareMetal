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

    bl onLed


offLed:
    mov r1, #(1 << 18)
    str r1, [r0, #0x28]
    bx lr
    
onLed:
    mov r1, #(1 << 18)
    str r1, [r0, #0x1c]
    bx lr

retraso:
    #mov r3, #0x34
d1:
    subs r3, r3, #1
    bne d1
    bx lr

hang:
    b hang
