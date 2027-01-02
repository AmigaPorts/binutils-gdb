; Data, structures and alignment.
	section	.text,code
	rsreset
field1	rs.b	1
field2	rs.w	2
field3	rs.l	1
total	rs.b	0
	rsset	12
	rs.l	2
	rs.b	1
	rseven
rse	rs.s	1
rsd	rs.d	1
rsx	rs.x	1
rsp	rs.p	1
rsq	rs.q	1
	dc.w	field1,field2,field3,total,rse,rsd,rsx,rsp,rsq,__RS
	clrso
so1	so.w	1
so2	so.b	1
	setso	10
so3	so.b	1
	clrfo
	setfo	7
fo1	fo.b	1
	dc.w	so1,so2,so3,__SO,fo1,__FO
forward	rs.b	size
	rs.b	size
	dc.w	__RS
size	equ	3
	cargs	arg1,arg2.b,arg3.w
	cargs	#8,arg4
	dc.w	arg1,arg2,arg3,arg4
	offset	4
off1	ds.l	2
off2	ds.b	1
	section	.text,code
	dc.w	off1,off2
	dc.b	'it''s',"""",0
	dc.b	"a;b*c",1,2	comment, 3
	asciiz	"z"
	dc	1
	dc.l	1, 2	; comment
	dcb.b	3,$aa
	dcb.w	2,$bbbb
	blk.b	1,$cc
	ds.b	1
	even
	dc.q	$123456789abcdef0
	dc.s	1.5
	dc.d	-2.0
	dc.x	1.5
	dc.p	1.5
half	equ.x	0.5
	dc.s	half
	dc.b	1
	cnop	0,4
	dc.b	1
	cnop	2,4
	dc.w	$ffff
	align	4
	db	$12
	dw	$3456
	dl	$789abcde
	dx.b	2,$55
	dr.w	end
	ds.s	1
	ds.d	1
	ds.x	1
	ds.p	1
	ds.q	1
	dc.w	*-end
	dc.b	1
end
