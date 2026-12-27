	.text
	.globl _start
_start:
	blr

	.section .ctors,"aw"
	.globl __ctrslist
__ctrslist:

	.section .dtors,"aw"
	.globl __dtrslist
__dtrslist:
