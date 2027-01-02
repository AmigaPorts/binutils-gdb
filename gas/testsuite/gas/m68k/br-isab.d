#name: br-isab.d
#objdump: -dr --architecture=m68k:isa-b
#as: -march=isab -pcrel

.*:     file format .*

Disassembly of section .text:

0+ <foo>:
   0:	4e71           	nop
   2:	61ff ffff fffc 	bsrl 0 <foo>
   8:	60f6           	bras 0 <foo>
   a:	60ff 0000 0000 	bral c <(foo|bar)\+0xc>
			c: (R_68K_PC32|RELRELOC32)	bar
  10:	61ee           	bsrs 0 <foo>
  12:	61ff 0000 0000 	bsrl 14 <(foo|bar)\+0x14>
			14: (R_68K_PC32|RELRELOC32)	bar
  18:	4e71           	nop
#pass
