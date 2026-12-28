	movem.l	%e1,-(%sp)
	move2.l	(%a0),%e1:%e2
	move.l	(%a0,%e8.l),%d0
	move.l	(%a0,%e16.l),%d0
	movem.l	%e16/%e17,-(%sp)
	movem.l	%e1-%e3,-(%sp)
	movem.l	(%sp)+,%d0/%b1
	bfextu	%d0{%e1:%d2},%d3
