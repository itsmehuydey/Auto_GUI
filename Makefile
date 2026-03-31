CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy

INCLUDES = -I./Autosar_Drivers/Common \
           -I./Autosar_Drivers/DIO\ Autosar\ Driver \
           -I./Autosar_Drivers/Port\ Autosar\ Driver \
           -I./Autosar_Drivers/GPT\ Autosar\ Driver \
           -I./AUTOSAR_Project_WS/AUTOSAR_Project \
           -I./RTOS/inc

CFLAGS = -mcpu=cortex-m3 -mthumb -g -O0 \
         -ffunction-sections -fdata-sections \
         -specs=nosys.specs $(INCLUDES)

LDFLAGS = -T linker.ld -Wl,--gc-sections

SRCS = startup.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/main.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/App.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/Button.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/Led.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/Det.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/Mcu.c \
       AUTOSAR_Project_WS/AUTOSAR_Project/Os.c \
       Autosar_Drivers/DIO\ Autosar\ Driver/Dio.c \
       Autosar_Drivers/DIO\ Autosar\ Driver/Dio_PBcfg.c \
       Autosar_Drivers/Port\ Autosar\ Driver/Port.c \
       Autosar_Drivers/Port\ Autosar\ Driver/Port_PBcfg.c \
       Autosar_Drivers/GPT\ Autosar\ Driver/Gpt.c \
       Autosar_Drivers/GPT\ Autosar\ Driver/Gpt_PBcfg.c \
       Autosar_Drivers/GPT\ Autosar\ Driver/Gpt_IRQ.c \

all:
	$(CC) $(CFLAGS) $(SRCS) $(LDFLAGS) -o main.elf
	$(OBJCOPY) -O binary main.elf main.bin

clean:
	rm -f *.elf *.bin