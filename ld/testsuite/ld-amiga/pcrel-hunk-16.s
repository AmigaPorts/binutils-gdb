| HUNK_RELRELOC32 has no 16-bit form, so a bsr.w into another hunk must
| stay an error with -amiga-pcrel32-reloc.
	.text
	.globl	_start
_start:	bsr.w	_far
	rts
	.data
	.globl	_far
_far:	rts
