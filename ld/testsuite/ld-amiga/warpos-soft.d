#name: WarpOS accepts soft-float and unmarked inputs
#source: ../ld-powerpc/attr-gnu-4-2.s
#source: warpos-eh.s
#ld: -e _start
#objdump: -f
#target: powerpc-*-warpos*

.*: +file format amiga
architecture: powerpc:common, .*
#pass
