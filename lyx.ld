OUTPUT_FORMAT(elf64-x86-64)

MEMORY
{
  bootloader (rxai) : ORIGIN = 0x7c00, LENGTH = 0x01b8
  ptable (rai) : ORIGIN = 0x7dbe, LENGTH = 0x40
  sign (rai) : ORIGIN = 0x7dfe, LENGTH = 0x02
}

SECTIONS
{
  bootloader :
  {
    *(.bootloader)
  } > bootloader

  ptable :
  {
    *(.ptable)
  }

  sign :
  {
    *(.sign)
  } 
}
