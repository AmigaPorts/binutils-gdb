	section	.text,code
	movep.w	d0,(a0)
	movep.l	(a0),d0
	movep	d3,(a5)
	move.l	(16,[8,a5],a3.w*4),d0
	move.l	(16,[a5,8],a3.w*4),d0
	move.l	([a5,8],a3.w*4,16),d0
	move.l	(16,[8,a5,a3.w*4]),d0
	move.l	(16,[8,a5]),d0
	move.l	(16,[a5]),d0
	move.l	(16,[a5],a3.w*4),d0
	move.l	(16,[a5,a3.w*4]),d0
label:
	move.l	(a2,d2,label),d0
	move.l	(d2,a2,label),d0
	move.l	(a2,pc,label),d0
