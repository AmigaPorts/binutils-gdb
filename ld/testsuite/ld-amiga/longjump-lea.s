| A lea whose 16-bit pc-relative operand cannot reach its table: only a
| branch can take a long jump, so the link fails instead of pointing a0
| at a jmp.
	.text
	.globl	_start
_start:	lea	_tbl(pc),a0
	rts
	.section .text.fill,"ax"
	.space	0x8000, 0x4e
	.section .text.tbl,"ax"
_tbl:	.long	0x12345678
