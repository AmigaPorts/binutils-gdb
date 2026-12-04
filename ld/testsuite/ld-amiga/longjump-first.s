| A branch too far for its 16-bit displacement in the first input section
| of .text, whose contents the long jump pass grows when it sizes .text.
	.text
	.globl	_start
_start:	bsr.w	_far
	rts
	.section .text.fill,"ax"
	.space	0x8000, 0x4e
	.section .text.far,"ax"
	.globl	_far
_far:	rts
