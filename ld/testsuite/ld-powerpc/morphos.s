	.text
	.globl __start
__start:
	.ifdef BASEREL
	addis 3,13,foo@drel@ha
	lwz 3,foo@drel@l(3)
	.else
	lis 3,foo@ha
	lwz 3,foo@l(3)
	.endif
	blr
	.data
foo:	.long 1
bar:	.long foo
