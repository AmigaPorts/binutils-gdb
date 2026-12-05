| Two far branches to labels that are not at the start of their section:
| gas relocates both against the section's symbol, with the label's offset
| in the instruction, so each gets a long jump of its own to its label.
	.text
	.globl	_start
_start:	bsr.w	_far
	bsr.w	_far2
	rts
	.section .text.fill,"ax"
	.space	0x8000, 0x4e
	.section .text.far,"ax"
	nop
_far:	rts
_far2:	nop
	rts
