	.ident "warpos-ctors"

	.section .ctors,"aw"
	.long 0x000c0003

	# init_priority (101)
	.section .ctors.65434,"aw"
	.long 0x000c0002
	.section .dtors.65434,"aw"
	.long 0x000d0002

	# init_priority (90)
	.section .ctors.65445,"aw"
	.long 0x000c0001
	.section .dtors.65445,"aw"
	.long 0x000d0003

	.section .dtors,"aw"
	.long 0x000d0001
