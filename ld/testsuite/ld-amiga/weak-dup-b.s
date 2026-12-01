| The second weak definition of h, from weak-dup-a.s, with a pointer to h
| that must point to weak-dup-a.s's.
	.text
	.weak	h
h:	moveq	#2,%d0
	rts

	.data
	.globl	pb
pb:	.long	h
