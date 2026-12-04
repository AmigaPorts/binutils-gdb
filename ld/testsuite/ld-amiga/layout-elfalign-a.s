| The hunk object of layout-elfalign: 4 bytes of code, and the DWARF
| address of the ELF object's data.
	.text
	.globl	_start
_start:	move.l	_elfvar,d0
	rts
	.section .debug_info
	.long	_elfvar
