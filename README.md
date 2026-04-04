# Bare Metal Raspberry Pi Zero W
Si quieres programar tu Raspberry pi Zero W directamente en el hardware y llegar a donde los ```\n``` son solo bytes y no saltos de linea y estar con un tremendo dolor de cabeza porque asm no perdona errores o empezar en un lugar donde las librerias no existen y solo eres tu y el hardware entonces estas en el repositorio correcto bienvenido al ```Bare Metal```.

Se me olvidaba, aqui no hay compilador que te diga que te equivocaste en la linea 17 asi que si en algun momento tu kernel deja de funcionar puede que te tardes hasta 1 semana en encontrar el error pero tranquilo es normal, todos pasamos por eso solo no te frustres y confia en que a lo maximo 1 semana ya funcionara



## Comienzo
Todo comienza aqui ```0x20200000``` la direccion de memoria donde tu raspberry pi Zero W comienza ejecutando el kernel magnifico que vas a correr, antes de ir a la explicacion de porque esto funciona hay que definir que ```base=0x20200000``` sera nuestra variable de inicio en este mar de bytes conocido como RAM, en seguida dejo algunas tablas de referencia que seguidamente usaremos en nuestro codigo.

<br><br>

## GPFSEL
Antes de usar cualquier pin debes configurarlo como input/output, en esta tabla podras ver los registros junto a las direcciones de memoria a usar
| Registro | GPIO | Address| Size | Read/Write|
|   :---   | :---:|   :---:| :---:|   :---:   |
| GPFSEL0  |  0–9 |  0x00  |32    |R/W        |
| GPFSEL1  | 10–19|  0x04  |32    |R/W        |
| GPFSEL2  | 20–29|  0x08  |32    |R/W        |
| GPFSEL3  | 30–39|  0x0c  |32    |R/W        |
| GPFSEL4  | 40–49|  0x10  |32    |R/W        |

<br><br>

# GPSET
Si quieres poner un pin como HIGH, toma en cuenta que GPIO vas a usar para configurar GPSET0 o GPSET1
| Registro |  Address | Read/Write| Rango |
|  :---    |   :---:  |   :---:   | :---: |
| GPSET0   |    0x1C  |     W     |  0-31 |
| GPSET1   |    0x20  |     W     | 32-53 |

<br><br>

# GPCLR
Si quieres poner un pin como LOW, toma en cuenta que GPIO vas a usar para configurar GPSET0 o GPSET1
| Registro |  Address | Read/Write| Rango |
|  :---    |   :---:  |   :---:   | :---: |
| GPCLR0   |    0x28  |     W     |  0-31 |
| GPCLR1   |    0x2c  |     W     | 32-53 |


| Registro | Función |
|  :---    |  :---:  |
| GPFSEL   | config  |
| GPSET    | high    |
| GPCLR    | low     |




## Ejemplos
Ya que aqui todavia no interactuamos con pantallas para hacer un ```Hello World``` haremos uno pero con el hardware, encenderemos un led. Ya que somos de TI y ademas usuarios de Linux (si eres de Windows aun estas a tiempo de cambiar tu vida CAMBIATE A LINUX). usaremos el buen ```assambly``` y hablaremos directamente con el procesador de nuestro Raspberry Pi Zero W comenzando con la estructura basica que es:
```assembly
.section .text
.global _start
```
La primer linea ```.section .text``` le dice a nuestro ```Firmware``` que este codigo va en la seccion de ejecutable  
La segunda linea ```.global _start``` pone como global a la etiqueta ```_start``` esto es equivalente a definir un metodo public en POO





