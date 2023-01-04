#source: fdpic-gotofffuncdesc-m1.s
#source: fdpic-gotfuncdesc-m2.s
#as:
#ld: -static
#objdump: -ds -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries      m1gp
 401388 00000000 00000000 00000000 00400320  .*
#       funcdesc m2g funcdesc      m1g
 ...... 00401388 00400354 00401388 00400300  .*
#       funcdesc m1h funcdesc      m1l
 ...... 00401388 00400340 00401388 00400350  .*
#       funcdesc
 ...... 00401388                             .*
#              m1g
#...
.*l32r\s+a2,.*(1c .*)
#              m2g
.*l32r\s+a4,.*(14 .*)
#              m1gp
.*l32r\s+a5,.*(c .*)
#              m1h
.*l32r\s+a8,.*(24 .*)
#               m1l
.*l32r\s+a10,.*(2c .*)
#               m0w
.*l32r\s+a12,.*(fffffffe .*)
#               m0wp
.*l32r\s+a13,.*(fffffffe .*)
#               m0wh
.*l32r\s+a14,.*(fffffffe .*)
#...
