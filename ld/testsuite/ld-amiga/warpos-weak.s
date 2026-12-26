	.text
	.weak optional
	.globl _start
_start:
	bl optional@plt
	b optional
	.long optional
