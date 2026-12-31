	.data
	.globl retained
retained:
	.ifdef provider
	.globl imported
imported:
	.long 1
	.else
	.long imported
	.endif
