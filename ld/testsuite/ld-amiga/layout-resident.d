#name: Amiga hunk layout of a -resident program
#source: layout-resident.s
#ld: -m amiga_bss -amiga-datadata-reloc -amiga-debug-hunk -e _start
#objdump: -h -s -j .data -j .dwarf2
#target: m68k-*-amigaos*

# The text hunk holds 4 bytes of code and the 8-byte table, so the reader
# puts .data at 0xc, and .bss, 4 bytes into the data hunk, at 0x10.  In
# .dwarf2, the DWARF addresses of _var and _zvar come after the two length
# words of .debug_frame (0) and .debug_info (8).

.*: +file format amiga

Sections:
Idx Name +Size +VMA +LMA +File off +Algn
 +[0-9]+ \.data +00000008 +0000000c +0000000c .*
#...
Contents of section \.dwarf2:
 0000 00000000 00000008 0000000c 00000010  .*
#pass
