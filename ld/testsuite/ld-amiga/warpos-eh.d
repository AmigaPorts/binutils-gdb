#name: WarpOS PC-relative exception table references
#source: warpos-eh.s
#ld: -e _start
#objdump: -rs
#target: powerpc-*-warpos*

# The DW.ref pointers for typeinfo and personality routines must live
# in the code hunk with the exception table that references them.

.*: +file format amiga
#...
RELOCATION RECORDS FOR \[\.text\]:
OFFSET +TYPE +VALUE
0+4 RELOC32 +\.text
0+8 RELOC32 +\.text
0+c RELOC32 +\.text
#...
Contents of section .text:
 +0+ 4e800020 00000000 00000000 00000000 .*
 +0+10 00000000 fffffff0 fffffff4 ffffffec .*
#pass
