#name: Amiga hunk FDE of a discarded one-only section
#source: eh-oneonly-a.s
#source: eh-oneonly-b.s
#as: -m68040
#ld: -e f
#objdump: -r -s
#target: m68k-*-amigaos*

# Both objects define the one-only section .text.inl and have an FDE for
# it in .eh_frame.  g's call to the discarded copy goes to the kept one at
# 0x14.  The kept copy's FDE, at 0x1c, and both references to pers (0x8)
# are relocated; the FDE of the discarded copy, at 0x28, has a pc_begin of
# 0 without a relocation.

.*: +file format amiga

RELOCATION RECORDS FOR \[.text\]:
OFFSET   TYPE              VALUE
00000002 RELOC32           .text
0000000e RELOC32           .text
00000024 RELOC32           .text
00000020 RELOC32           .text
00000030 RELOC32           .text


Contents of section .text:
 0000 4eb90000 00144e75 4e750000 4eb90000  .*
 0010 00144e75 4e714e71 4e750000 11111111  .*
 0020 00000014 00000008 22222222 00000000  .*
 0030 00000008 +.*
