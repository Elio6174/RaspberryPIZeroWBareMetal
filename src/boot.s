.section .text
.global _start

_start:
    ldr sp, =0x8000
//    ldr r0, =0x20200000
    ldr r0, =START
//    ldr r1, =num
//    str r0, [r1]

    //Congiguracion del pin 18 como salida
    ldr r1, [r0, #4]
    bic r1, r1, #(7 << 24)
    orr r1, r1, #(1 << 24)
    str r1, [r0, #4]

loop:
//    cmp r4, r5
//    bne offLed
//    mov r0, #4
    mov r1, #(1 << 18)
    bl onLed

    mov r1, #(1 << 17)
    bl onLed
    
    b loop


offLed:
//    ldr r0, =START
    mov r1, #(1 << 18)
    str r1, [r0, #0x28]
    bx lr
    
onLed:
    ldr r0, =START
//    mov r1, #(1 << 18)
    str r1, [r0, #0x1c]
    bx lr

.section .data:
  //num: .word 34
  .equ START, 0x20200000
