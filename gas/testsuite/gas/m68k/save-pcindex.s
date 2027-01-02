	.save
	.cpu	68000
	nop
	.restore
	lea	(far,%pc,%d0.w),%a0
	.space	300
far:
	nop
