AS = arm-none-eabi-as
LD = arm-none-eabi-ld
OBJCOPY = arm-none-eabi-objcopy

SRC = src/boot.s
OBJ = build/boot.o
ELF = build/kernel.elf
IMG = build/kernel.img
LDK = build/linker.ld

#arm-none-eabi-as -o kernel.o kernel.s
#arm-none-eabi-ld -Ttext=0x8000 -o kernel.elf kernel.o
#arm-none-eabi-ld -T build/linker.ld -o build/kernel.elf build/kernel.o
#arm-none-eabi-objcopy kernel.elf -O binary kernel.img

all: $(IMG)

$(IMG): $(ELF)
	$(OBJCOPY) $(ELF) -O binary $(IMG)
	cp $(IMG) bootfiles/

$(ELF): $(OBJ)
	$(LD) -T $(LDK) -o $(ELF) $(OBJ)

$(OBJ): $(SRC)
	$(AS) -g -o $(OBJ) $(SRC)


clean:
	rm -f $(OBJ) $(ELF) $(IMG)

