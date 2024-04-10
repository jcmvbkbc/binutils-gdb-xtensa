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

	.text
	.globl		_start
_start:
	movi	a2, m1g@gotofffuncdesc
	movi	a3, m1gdyn@gotofffuncdesc
	movi	a4, m2g@gotofffuncdesc
	movi	a5, m1gp@gotofffuncdesc
	movi	a6, m1gpdyn@gotofffuncdesc
	#movi	a7, m2gp@gotofffuncdesc # impossible reference
	movi	a8, m1h@gotofffuncdesc
	#movi	a9, m2h@gotofffuncdesc # impossible reference
	movi	a10, m1l@gotofffuncdesc
	#movi	a11, m2l@gotofffuncdesc # impossible reference
	movi	a12, m0w@gotofffuncdesc
	movi	a13, m0wp@gotofffuncdesc
	movi	a14, m0wh@gotofffuncdesc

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
