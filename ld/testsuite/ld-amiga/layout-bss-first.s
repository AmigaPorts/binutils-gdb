| A base-relative program whose .bss the script lists before .data: .bss
| is still the end of the data hunk.  _zvar is referenced only from the
| debug information.
	.text
	.globl	_start
_start:	rts
	.data
	.globl	_var
_var:	.long	0
	.bss
	.globl	_zvar
_zvar:	.skip	4
	.section .debug_info
	.long	_var
	.long	_zvar
