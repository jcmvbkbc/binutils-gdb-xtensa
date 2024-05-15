	.globl		m1g
	.type		m1g,@function
	.globl		m1gdyn
	.type		m1gdyn,@function
	.globl		m2g
	.type		m2g,@function
	.globl		m1gp
	.protected	m1gp
	.type		m1gp,@function
	.globl		m1gpdyn
	.protected	m1gpdyn
	.type		m1gpdyn,@function
	.hidden		m1h
	.type		m1h,@function
	.local		m1l
	.type		m1l,@function
	.weak		m0w
	.type		m0w,@function
	.weak		m0wp
	.protected	m0wp
	.type		m0wp,@function
	.weak		m0wh
	.hidden		m0wh
	.type		m0wh,@function

	.data
	.align	256
	.word		0x12345678
	.word		m1g@funcdesc
	.word		m1gdyn@funcdesc
	.word		m2g@funcdesc
	.word		m1gp@funcdesc
	.word		m1gpdyn@funcdesc
	#.word		m2gp@funcdesc # impossible reference
	.word		m1h@funcdesc
	#.word		m2h@funcdesc # impossible reference
	.word		m1l@funcdesc
	#.word		m2l@funcdesc # impossible reference
	.word		m0w@funcdesc
	.word		m0wp@funcdesc
	.word		m0wh@funcdesc

	.text
	.globl		_start
_start:
	nop

	.align	256
m1g:
	ret
	.align	16
m1gdyn:
	ret
	.align	16
m1gp:
	ret
	.align	16
m1gpdyn:
	ret
	.align	16
m1h:
	ret
	.align	16
m1l:
	ret
