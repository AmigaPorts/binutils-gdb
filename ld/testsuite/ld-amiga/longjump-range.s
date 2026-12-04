| A branch too far for its 16-bit displacement, at the start of a section
| larger than 32K: the long jump at the end of the section is out of
| range too.
	.text
	.globl	_start
_start:	bsr.w	_far
	rts
	.space	0x8000, 0x4e
	.section .text.far,"ax"
	.globl	_far
_far:	rts
