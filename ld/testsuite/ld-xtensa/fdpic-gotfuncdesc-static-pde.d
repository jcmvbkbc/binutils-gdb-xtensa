#source: fdpic-gotfuncdesc-m1.s
#source: fdpic-gotfuncdesc-m2.s
#as:
#ld: -static
#objdump: -ds -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries      m0wp
 40139c 00000000 00000000 00000000 00000000  .*
#       m1gp funcdesc     m1gp     m2g func
 ...... 00400320 0040139c 004013ac 00400354  .*
#       desc     m2g      m0w      m0wh
 ...... 0040139c 004013b8 00000000 00000000  .*
#       m1g funcdesc      m1g      m1h
 ...... 00400300 0040139c 004013cc 004013dc  .*
#       m1h funcdesc      m1l      m1l func
 ...... 00400340 0040139c 004013e8 00400350  .*
#       desc
 ...... 0040139c                             .*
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
