/* Khai báo vùng nhớ cho LM3S6965 (Core M3) */
MEMORY
{
    FLASH (rx)      : ORIGIN = 0x00000000, LENGTH = 256K
    RAM (xrw)       : ORIGIN = 0x20000000, LENGTH = 64K
}

/* Chỉ định hàm chạy đầu tiên */
ENTRY(Reset_Handler)

/* Tính toán tự động địa chỉ đỉnh Stack (Top of Stack) để truyền cho startup.c */
_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
    .text :
    {
        /* Lệnh KEEP cực kỳ quan trọng: Ép linker KHÔNG ĐƯỢC xóa bảng vector */
        KEEP(*(.isr_vector))
        *(.text*)
        *(.rodata*)
    } > FLASH

    .data :
    {
        *(.data*)
    } > RAM AT > FLASH

    .bss :
    {
        *(.bss*)
    } > RAM
}