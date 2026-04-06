.section .data
  START: .word 0x20200000
  GPIO17: .word 17
  GPIO18: .word 18

.section .text
.global _start

_start:
    ldr sp, =0x8000
    
    ldr r1, =_sidata
    ldr r2, =_sdata
    ldr r3, =_edata

copy_data:
    cmp r2, r3
    ldrlt r0, [r1], #4
    strlt r0, [r2], #4
    blt copy_data


//    ldr r0, =START
//    ldr r0, [r0]
//    ldr r1, [r0, #4]
//    bic r1, r1, #(63 << 21)
//    orr r1, r1, #(9 << 21)
//    str r1, [r0, #4]

loop:
    //Primero elegimos que led queremos prender o apagar
//    ldr r1, =GPIO17
//    ldr r1, [r1]
//    mov r1, #(1 << 17)
//    bl onLed
    
    b loop


offLed:
//    ldr r0, =START
    str r1, [r0, #0x28]
    bx lr
    
onLed:
    str r1, [r0, #0x1c]
    bx lr

