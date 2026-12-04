| A -resident program: its table of data-to-data relocs, a count and one
| entry, ends the text hunk, so .data starts after it, and .bss at the end
| of .data.  The DWARF addresses of the data and bss symbols must match.
	.text
	.globl	_start
_start:	rts
	.data
	.globl	_var
_var:	.long	_var
	.bss
	.globl	_zvar
_zvar:	.skip	4
	.section .debug_info
	.long	_var
	.long	_zvar
