| A weak definition of h in a plain .text, and a pointer to it in .data.
| weak-dup-b.s defines h too: ld picks this one, and both pointers must
| point to it.
	.text
	.weak	h
h:	moveq	#1,%d0
	rts

	.data
	.globl	pa
pa:	.long	h
