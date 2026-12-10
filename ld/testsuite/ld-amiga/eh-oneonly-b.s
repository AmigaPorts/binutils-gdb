| The discarded copy of .text.inl.  g calls it before the FDE refers to
| it, both relative to the section, as in a hunk object any reference to
| it is.  The call goes to the kept copy, the FDE's pc_begin becomes 0,
| and the reference to pers, a symbol of the other object, is relocated.
	.text
	.globl	g
g:	jsr	LFBb
	rts
	.section .text.inl,"ax"
	.weak	inl
inl:
LFBb:	rts
	.section .eh_frame
	.long	0x22222222
	.long	LFBb
	.long	pers
