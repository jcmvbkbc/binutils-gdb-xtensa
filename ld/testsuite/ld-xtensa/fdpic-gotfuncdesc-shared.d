#source: fdpic-gotfuncdesc-m1.s
#as:
#ld: -shared
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m0wp
 15d8 00000000 00000000 00000000 00000000  .*
#     m1gp     m2g      m0w      m0wh
 .... 00000000 00000000 00000000 00000000  .*
#     m1g      m1h      m1h funcdesc
 .... 00000000 00001600 00000540 000015d8  .*
#     m1l      m1l funcdesc
 .... 0000160c 00000550 000015d8           .*
#              m1g
#...
.*l32r\s+a2,.*(20 .*)
#              m2g
.*l32r\s+a3,.*(14 .*)
#              m1gp
.*l32r\s+a4,.*(10 .*)
#              m1h
.*l32r\s+a6,.*(24 .*)
#              m1l
.*l32r\s+a8,.*(30 .*)
#               m0w
.*l32r\s+a10,.*(18 .*)
#               m0wp
.*l32r\s+a11,.*(c .*)
#               m0wh
.*l32r\s+a12,.*(1c .*)
#...
\s+15e8:\s+R_XTENSA_FUNCDESC\s+m1gp
#...
\s+15ec:\s+R_XTENSA_FUNCDESC\s+m2g
#...
\s+15f0:\s+R_XTENSA_FUNCDESC\s+m0w
#...
\s+15f8:\s+R_XTENSA_FUNCDESC\s+m1g
#...
