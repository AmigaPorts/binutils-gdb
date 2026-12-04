| A branch too far for its 16-bit displacement: the linker appends a long
| jump to the input section, and the text hunk grows.  .data starts after
| the grown text hunk.  The branch is not in the first input section, as
| in a program, whose startup code comes first.
	.text
	.globl	_start
_start:	bra.w	_main
	.section .text.main,"ax"
	.globl	_main
_main:	bsr.w	_far
	rts
	.section .text.fill,"ax"
	.space	0x8000, 0x4e
	.section .text.far,"ax"
	.globl	_far
_far:	rts
	.data
	.globl	_var
_var:	.long	1
	.section .debug_info
	.long	_var
