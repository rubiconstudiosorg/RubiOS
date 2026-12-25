#include <stdint.h>

static volatile uint16_t* const VGA = (uint16_t*)0xB8000;

static void vga_print(const char* str, uint8_t color) {
    for (int i = 0; str[i] != '\0'; i++) {
        VGA[i] = ((uint16_t)color << 8) | (uint8_t)str[i];
    }
}

void kmain(void) {
    vga_print("RubiOS 32-bit C Kernel Running!", 0x0A); // Light green on black
    while (1) {
        __asm__ volatile ("hlt");
    }
}
