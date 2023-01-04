#source: fdpic-gotfuncdesc-m1.s
#source: fdpic-gotfuncdesc-m2.s
#as:
#ld: -pie -static --no-dynamic-linker
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m0wp
 14f0 00000000 00000000 00000000 00000000  .*
#     m1gp funcdesc     m1gp     m2g func
 .... 00000420 000014f0 00001500 00000454  .*
#     desc     m2g      m0w      m0wh
 .... 000014f0 0000150c 00000000 00000000  .*
#     m1g funcdesc      m1g      m1h
 .... 00000400 000014f0 00001520 00001530  .*
#     m1h funcdesc      m1l      m1l func
 .... 00000440 000014f0 0000153c 00000450  .*
#     desc
 .... 000014f0                             .*
#              m1g
#...
.*l32r\s+a2,.*(38 .*)
#              m2g
.*l32r\s+a3,.*(24 .*)
#              m1gp
.*l32r\s+a4,.*(18 .*)
#              m1h
.*l32r\s+a6,.*(3c .*)
#              m1l
.*l32r\s+a8,.*(48 .*)
#               m0w
.*l32r\s+a10,.*(28 .*)
#               m0wp
.*l32r\s+a11,.*(c .*)
#               m0wh
.*l32r\s+a12,.*(2c .*)
#...
