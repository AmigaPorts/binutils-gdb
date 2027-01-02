#name: .cpu after .arch, without ELF's private flags
#source: arch-cpu-1.s
#objdump: -d --architecture=m68k:isa-a:emac

.*:     file format .*

Disassembly of section .text:

0+ <.text>:
   0:	a241 0280      	macw %d1l,%a1u,<<,%acc0
