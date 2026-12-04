/* .bss before .data in a base-relative program.  */
SECTIONS
{
  .text : { *(.text) }
  .bss : { *(.bss) }
  .data : { *(.data) ___a4_init = 0x7ffe; }
  .debug_info 0 : { *(.debug_info) }
}
