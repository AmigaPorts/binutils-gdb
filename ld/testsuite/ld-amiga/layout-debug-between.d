#name: Amiga hunk layout with a debug section between the loaded ones
#source: layout-debug-between.s
#ld: -T layout-debug-between.ld -amiga-debug-hunk -e _start
#objdump: -h -s -j .data -j .dwarf2
#target: m68k-*-amigaos*

# The script puts .data at 0x10, and the reader right after the 4-byte
# text hunk.  .debug_info is linked after the hunks are placed, although
# the script lists it before .data, so the DWARF address of _var is 4 too.

.*: +file format amiga

Sections:
Idx Name +Size +VMA +LMA +File off +Algn
 +[0-9]+ \.data +00000004 +00000004 +00000004 .*
#...
Contents of section \.dwarf2:
 0000 00000000 00000004 00000004 00000000  .*
#pass
