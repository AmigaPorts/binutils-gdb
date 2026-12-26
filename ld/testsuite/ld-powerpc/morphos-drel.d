#source: morphos.s
#as: --defsym BASEREL=1
#ld: -m morphos_baserel
#objdump: -dr
#name: MorphOS DREL references use r13

.*:     file format elf32-morphos

Disassembly of section \.text:

0+ <__start>:
.*3c 6d 00 00 .*addis.*r3,r13,0
.*80 63 80 00 .*lwz.*r3,-32768\(r3\)
.*4e 80 00 20 .*blr
