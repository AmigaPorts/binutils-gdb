#name: Amiga hunk layout of a base-relative .bss listed before .data
#source: layout-bss-first.s
#ld: -m amiga_bss -T layout-bss-first.ld -amiga-debug-hunk -e _start
#objdump: -h -s -j .data -j .dwarf2
#target: m68k-*-amigaos*

# The reader puts the data hunk, 4 bytes of .data and 4 of .bss, after the
# 4-byte text hunk, so _var is at 4 and _zvar at 8.

.*: +file format amiga

Sections:
Idx Name +Size +VMA +LMA +File off +Algn
 +[0-9]+ \.data +00000008 +00000004 +00000004 .*
#...
Contents of section \.dwarf2:
 0000 00000000 00000008 00000004 00000008  .*
#pass
