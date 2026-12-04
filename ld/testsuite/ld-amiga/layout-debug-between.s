| Code, data, and the DWARF address of the data.
	.text
	.globl	_start
_start:	rts
	.data
	.globl	_var
_var:	.long	1
	.section .debug_info
	.long	_var
