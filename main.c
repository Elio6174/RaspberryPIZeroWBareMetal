#define GPIO_BASE 0x20200000 
#define GPFSEL2   *(volatile unsigned int*)(GPIO_BASE + 0x08) // Controla 20-29
#define GPSET0    *(volatile unsigned int*)(GPIO_BASE + 0x1C) // Controla 0-31
#define GPCLR0    *(volatile unsigned int*)(GPIO_BASE + 0x28) // Controla 0-31

void main() {
    // GPIO 21 es el SEGUNDO pin del registro GPFSEL2 (bits 3, 4, 5)
    GPFSEL2 &= ~(7 << 3);  // Limpia bits 3,4,5
    GPFSEL2 |= (1 << 3);   // Configura GPIO 21 como Salida (001)

    while(1) {
        GPSET0 = (1 << 21); // Enciende GPIO 21
        for(volatile int i = 0; i < 500000; i++) __asm__("nop");

        GPCLR0 = (1 << 21); // Apaga GPIO 21
        for(volatile int i = 0; i < 500000; i++) __asm__("nop");
    }
}
