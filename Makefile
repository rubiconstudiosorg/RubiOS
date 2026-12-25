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
