# Bare Metal Raspberry Pi Zero W
Direccion base:
```0x20200000```


| Registro | GPIO |
|   :---   | :---:|
| GPFSEL0  |  0–9 |
| GPFSEL1  | 10–19|
| GPFSEL2  | 20–29|




| Registro | Función |
|  :---    |  :---:  |
| GPFSEL   | config  |
| GPSET    | high    |
| GPCLR    | low     |


Ejemplo de uso GPIO18:
* GPFSEL1

```ldr r1, [r0, #4]```


```c
#define GPIO_BASE 0x20200000

#define GPFSEL1   (*(volatile unsigned int*)(GPIO_BASE + 0x04))
```
