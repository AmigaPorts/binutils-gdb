/* A debug section between the loaded ones, and .data aligned to more than
   the hunk file records.  */
SECTIONS
{
  .text : { *(.text) }
  .debug_info 0 : { *(.debug_info) }
  .data ALIGN(16) : { *(.data) }
}
