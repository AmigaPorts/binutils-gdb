#name: WarpOS absolute branches and pointer to a missing weak function
#source: warpos-weak.s
#ld: -e _start
#objdump: -s
#target: powerpc-*-warpos*

# Both branches use AA so they refer to address 0 regardless of where
# the loader places the code.  The bl instruction must retain LK too.

.*: +file format amiga
#...
Contents of section .text:
 +0+ 48000003 48000002 00000000 00000000 .*
#pass
