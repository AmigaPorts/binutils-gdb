#name: Amiga long jumps to labels inside their section
#source: longjump-label.s
#ld: -e _start
#warning: INFO: using long jump from .*longjump-label\.o to .*:\.text\.far\+0x2
#objdump: -s -j .text --stop-address=0x18
#target: m68k-*-amigaos*

# The bsr.w at 0 and the one at 4 go to the long jumps at 0xc and 0x12, which
# go to _far at 0x801a and _far2 at 0x801c, 2 and 4 bytes into .text.far.

.*: +file format amiga

Contents of section \.text:
 0000 6100000a 6100000c 4e750000 4ef90000  .*
 0010 801a4ef9 0000801c +.*
#pass
