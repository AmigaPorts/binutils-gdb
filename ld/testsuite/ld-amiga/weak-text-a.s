| A plain .text whose only symbol is a weak definition, as a library
| object of overridable functions has.  It is not a one-only section:
| weak-text-b.s has another plain .text like it, and both must be linked.
	.text
	.weak	ga
ga:	moveq	#1,%d0
	rts
