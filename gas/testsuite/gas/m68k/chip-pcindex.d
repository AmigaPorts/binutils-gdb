#name: .chip 68020 after -m68000 enables PC-index relaxation
#as: -m68000
#objdump: -s -j .text

.*: +file format .*

Contents of section .text:
 0000 41fb0120 01300000 00000000 00000000 .*
#pass
