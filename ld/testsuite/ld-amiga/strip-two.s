# A reference to a local label in .bss: a reloc relative to its hunk.
	.text
	.globl	_f
_f:
	move.l	x,d0
	rts

	.bss
x:
	.skip	4
