#name: Amiga long jump from the first text section
#source: longjump-first.s
#ld: -e _start
#warning: INFO: using long jump from .*longjump-first\.o to .*:\.text\.far
#objdump: -s -j .text --stop-address=0x10
#target: m68k-*-amigaos*

# The bsr.w at 0 goes to the long jump appended to _start's section, at 8,
# which goes to _far, after 0x8000 bytes of fill.

.*: +file format amiga

Contents of section \.text:
 0000 61000006 4e750000 4ef90000 800e4e4e  .*
#pass
