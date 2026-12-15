| .weak takes quoted names, which -mmangle-regparm makes, and lists.
	.text
	.weak	"@one"
	.weak	plain, "_d0@two" , "@three"
plain:
"@one":
"_d0@two":
"@three":
	rts
