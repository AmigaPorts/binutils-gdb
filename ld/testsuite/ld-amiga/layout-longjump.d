#name: Amiga hunk layout after long jumps
#source: layout-longjump.s
#ld: -amiga-debug-hunk -e _start
#warning: INFO: using long jump from .*layout-longjump\.o to .*:\.text\.far
#objdump: -h -s -j .data -j .dwarf2
#target: m68k-*-amigaos*

# The text hunk holds _start (4 bytes), _main (8) and its 6-byte long
# jump, 0x8000 bytes of fill and _far (4): 0x8016 bytes, rounded up to
# 0x8018.  .data and the DWARF address of _var follow it.

.*: +file format amiga

Sections:
Idx Name +Size +VMA +LMA +File off +Algn
 +[0-9]+ \.data +00000004 +00008018 +00008018 .*
#...
Contents of section \.dwarf2:
 0000 00000000 00000004 00008018 00000000  .*
#pass
