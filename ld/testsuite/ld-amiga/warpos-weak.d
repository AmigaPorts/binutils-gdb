#name: WarpOS branches to absolute and missing weak symbols
#source: warpos-weak.s
#ld: -e _start --defsym abs=0x1000
#objdump: -fs
#target: powerpc-*-warpos*

# The weak branches use AA so they refer to address 0 regardless of where
# the loader places the code.  The bl instruction must retain LK too.

.*: +file format amiga
architecture: powerpc:common, .*
#...
Contents of section .text:
 +0+ 48000003 48000002 00000000 48001003 .*
 +0+10 48001006 48001003 00000000 .*
#pass
