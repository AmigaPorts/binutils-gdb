#name: Amiga hunk layout with an ELF section aligned to 16 bytes
#source: layout-elfalign-a.s
#source: layout-elfalign-b.s RUN_OBJCOPY
#objcopy_objects: -O elf32-m68k --set-section-alignment .data=16
#ld: -amiga-debug-hunk -e _start
#objdump: -h -s -j .data -j .dwarf2
#target: m68k-*-amigaos*

# ld aligns .data to 16 bytes, but the hunk file keeps no alignment: the
# reader puts .data right after the 8-byte text hunk, and the DWARF
# address of _elfvar must say the same.

.*: +file format amiga

Sections:
Idx Name +Size +VMA +LMA +File off +Algn
 +[0-9]+ \.data +00000004 +00000008 +00000008 .*
#...
Contents of section \.dwarf2:
 0000 00000000 00000004 00000008 00000000  .*
#pass
