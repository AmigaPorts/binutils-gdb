#name: Amiga hunk .eh_frame kept apart by ld -r
#source: eh-oneonly-a.s
#as: -m68040
#ld: -r
#objdump: -h
#target: m68k-*-amigaos*

# A relocatable link keeps .eh_frame a section of its own, so that the final
# link still tells its references from those of the code.

.*: +file format amiga

Sections:
Idx Name +Size .*
 +0 \.text .*
 +CONTENTS.*
 +1 \.eh_frame +0000000c .*
#pass
