; OPT P+ forbids relocations.
	section	.text,code
	opt	p+
lab:	lea	lab(pc),a0
	dc.l	lab
