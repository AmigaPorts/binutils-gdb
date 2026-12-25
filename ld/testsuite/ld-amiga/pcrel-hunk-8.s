| HUNK_RELRELOC32 has no 8-bit form, so a bsr.s into another hunk must
| stay an error with -amiga-pcrel32-reloc.
| _far is not at offset 0, for which gas would refuse the byte branch itself.
	.text
	.globl	_start
_start:	bsr.s	_far
	rts
	.data
	.space	12
	.globl	_far
_far:	rts
