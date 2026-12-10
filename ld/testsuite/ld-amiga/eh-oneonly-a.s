| The kept copy of the one-only section .text.inl, with an FDE in .eh_frame
| that refers to it through a local label, as gcc's do.  pers stands in for
| a personality routine: a global function outside any one-only section.
	.text
	.globl	f
f:	jsr	inl
	rts
	.globl	pers
pers:	rts
	.section .text.inl,"ax"
	.weak	inl
inl:
LFBa:	nop
	nop
	rts
	.section .eh_frame
	.long	0x11111111
	.long	LFBa
	.long	pers
