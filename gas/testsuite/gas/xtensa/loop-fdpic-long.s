	.text
	.align	4
	.global	count_long
count_long:
	loop	a2, .Lend
	.rept	150
	_addi	a4, a4, 1
	.endr
.Lend:
	ret
