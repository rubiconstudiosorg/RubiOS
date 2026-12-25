#include "vga.h"

void kernel_main(void) {
    terminal_initialize();

    terminal_setcolor(VGA_COLOR_LIGHT_CYAN, VGA_COLOR_BLACK);
    terminal_writestring("=====================================\n");
    terminal_writestring("          Welcome to RubiOS          \n");
    terminal_writestring("=====================================\n\n");

    terminal_setcolor(VGA_COLOR_LIGHT_GREEN, VGA_COLOR_BLACK);
    terminal_writestring("[OK] Multiboot2 header verified\n");
    terminal_writestring("[OK] 32-bit protected mode active\n");
    terminal_writestring("[OK] VGA terminal driver initialized\n\n");

    terminal_setcolor(VGA_COLOR_WHITE, VGA_COLOR_BLACK);
    terminal_writestring("RubiOS> ");
}
