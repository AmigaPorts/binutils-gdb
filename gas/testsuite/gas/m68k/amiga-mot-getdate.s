; ASM-Pro %getdate and %gettime directives.
FORMAT_CDN	equ	3

	section	.data,data
	%getdate
	%getdate 1
	%getdate 2
	%getdate FORMAT_CDN
	%gettime
	dc.b	$de,$ad
