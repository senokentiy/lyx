ASM=nasm
flags=-f elf64
ldflags=-T lyx.ld
ASMENV=-i ./include/

.PHONY: clean

all: boot.img

boot.img: lyx.elf
	objcopy -I elf64-x86-64 -O binary $^ $@ 
	truncate -s %512 $@

lyx.elf: lyx.o
	ld $(ldflags) $^ -o $@
	chmod 644 $@
	
lyx.o: lyx.asm
	$(ASM) $(flags) $^ -o $@

clean:
	rm -f *.o *.img *.elf

