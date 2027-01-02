; Coprocessors and privileged registers.
	section	.text,code
	machine	68030
	fpu	1
value	equ.x	1.5
list	freg	fp2-fp4
	fmove.x	#1.5,fp0
	fmove.x	#value,fp1
	fmove.s	#$.3f800000,fp2
	fmove.d	#$.3ff80000.00000000,fp3
	fmove.l	#3,fp4
	fmovem.x	list,-(sp)
	fmovem.x	(sp)+,fp2/fp3/fp4
	fmovem.l	fpcr/fpsr,-(sp)
	fmove.p	fp0,(a0){3}
	fmove	fpcr,d0
	pmove	tc,(a0)
	pmove	mmusr,(a0)
	machine	68040
	movec	tc,d0
	pflusha
	mc68000
	nop
	mc68010
	movec	vbr,d0
	mc68020
	extb.l	d0
	mc68030
	mc68851
	pmove	tc,(a0)
	mc68881
	fnop
	mc68882
	fnop
	mc68040
	pflusha
	mc68060
	movec	pcr,d0
	save
	mc68000
	fpu	0
	nop
	restore
	assert	__CPU=68060,"cpu"
	mc68060
	fnop
	movec	pcr,d0
