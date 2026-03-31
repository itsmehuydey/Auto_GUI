#include <stdint.h>

extern int main(void);

// Khai báo biến _estack lấy từ file linker.ld
extern uint32_t _estack;

// Hàm xử lý Reset
void Reset_Handler(void) {
    main();
    while(1); 
}

// Hàm xử lý lỗi (để tránh Lockup khi có lỗi)
void Default_Handler(void) {
    while(1);
}

// Bảng Vector Table đặt vào section .isr_vector
__attribute__ ((section(".isr_vector"), used))
void (* const vector_table[])(void) = {
    (void (*)(void))(&_estack), // 1. Top of Stack (Lấy động từ Linker script)
    Reset_Handler,              // 2. Reset Handler
    Default_Handler,            // 3. NMI Handler
    Default_Handler,            // 4. Hard Fault Handler
};