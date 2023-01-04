#source: fdpic-gotfuncdesc-m1-dyn.s
#as:
#ld: -pie --export-dynamic-symbol=*dyn -e0 tmpdir/fdpic-gotfuncdesc-m2.so
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m0wp
 16f0 00000000 00000000 00000000 00000000  .*
#     m1gp funcdesc     m1gp     m2g
 .... 00000620 000016f0 00001700 00000000  .*
#     m0w      m1gpdyn  m0wh     m1g func
 .... 00000000 00000000 00000000 00000600  .*
#     desc     m1g      m1gdyn   m1h
 .... 000016f0 0000171c 00000000 00001730  .*
#     m1h funcdesc      m1l      m1l func
 .... 00000640 000016f0 0000173c 00000650  .*
#     desc
 .... 000016f0                             .*
#              m1g
#...
.*l32r\s+a2,.*(34 .*)
#              m1gdyn
.*l32r\s+a3,.*(38 .*)
#              m2g
.*l32r\s+a4,.*(1c .*)
#              m1gp
.*l32r\s+a5,.*(18 .*)
#              m1gpdyn
.*l32r\s+a6,.*(24 .*)
#              m1h
.*l32r\s+a8,.*(3c .*)
#               m1l
.*l32r\s+a10,.*(48 .*)
#               m0w
.*l32r\s+a12,.*(20 .*)
#               m0wp
.*l32r\s+a13,.*(c .*)
#               m0wh
.*l32r\s+a14,.*(28 .*)
#...
\s+170c:\s+R_XTENSA_FUNCDESC\s+m2g
#...
\s+1710:\s+R_XTENSA_FUNCDESC\s+m0w
#...
\s+1714:\s+R_XTENSA_FUNCDESC\s+m1gpdyn
#...
\s+1728:\s+R_XTENSA_FUNCDESC\s+m1gdyn
#...
