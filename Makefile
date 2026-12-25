CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2
TARGET := build/rubios
SRC := src/main.c

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(SRC)
	@mkdir -p build
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf build
boot:
	@mkdir -p build
	nasm -f bin src/boot/boot.asm -o build/boot.bin

qemu: boot
	qemu-system-x86_64 -drive format=raw,file=build/boot.bin
KERNEL_ISO := build/rubios.iso

iso:
	@mkdir -p build iso/boot/grub
	nasm -f elf32 src/boot/entry.asm -o build/entry.o
	gcc -m32 -ffreestanding -O2 -Wall -Wextra -Iinclude -c src/drivers/vga.c -o build/vga.o
	gcc -m32 -ffreestanding -O2 -Wall -Wextra -Iinclude -c src/kernel/kernel.c -o build/kernel.o
	ld -m elf_i386 -n -T linker.ld -o build/kernel.bin build/entry.o build/vga.o build/kernel.o
	grub-file --is-x86-multiboot2 build/kernel.bin
	cp build/kernel.bin iso/boot/kernel.bin
	grub-mkrescue -o $(KERNEL_ISO) iso

run-iso: iso
	qemu-system-x86_64 -cdrom $(KERNEL_ISO)
