	.text
	.stabs "legacy.c",100,0,0,legacy
	.stabs "legacy:F1",36,0,0,legacy
	.globl legacy
	.type legacy,@function
legacy:
	.stabn 68,0,21,0
	nop
	.stabn 68,0,22,4
	blr
	.size legacy,.-legacy
.Lend:
	.stabs "",36,0,0,.Lend-legacy
	.stabs "",100,0,0,.Lend

	.globl plain
	.type plain,@function
plain:
	blr
	.size plain,.-plain

	.file 1 "recent.c"
	.globl recent
	.type recent,@function
recent:
	.loc 1 31
	blr
	.size recent,.-recent
