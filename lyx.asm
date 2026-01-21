bits 16
global _start


section .bootloader
_start:
        hlt


section .ptable
        times 64 db 0x00


section .sign
        dw 0xaa55

