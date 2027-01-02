#name: .restore keeps 68020 PC-index relaxation after settling 68000
#objdump: -s -j .text

.*: +file format .*

Contents of section .text:
 0000 4e7141fb 01200130 00000000 00000000 .*
#pass
