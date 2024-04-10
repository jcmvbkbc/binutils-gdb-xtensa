#source: fdpic-gotofffuncdesc-m1-dyn.s
#as:
#ld: -pie --export-dynamic-symbol=*dyn -e0 tmpdir/fdpic-gotfuncdesc-m2.so
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries    m1gp
 16f0 00000000 00000000 00000000 00000620  .*
#     funcdesc m2g funcdesc      m0w
 .... 000016f0 00000000 00000000 00000000  .*
#     funcdesc m1gpdyn funcdesc  m1g
 .... 00000000 00000630 000016f0 00000600  .*
#     funcdesc m1gdyn funcdesc   m1h
 .... 000016f0 00000610 000016f0 00000640  .*
#     funcdesc m1l funcdesc
 .... 000016f0 00000650 000016f0           .*
#              m1g
#...
.*l32r\s+a2,.*(2c .*)
#              m1gdyn
.*l32r\s+a3,.*(34 .*)
#              m2g
.*l32r\s+a4,.*(14 .*)
#              m1gp
.*l32r\s+a5,.*(c .*)
#              m1gpdyn
.*l32r\s+a6,.*(24 .*)
#              m1h
.*l32r\s+a8,.*(3c .*)
#               m1l
.*l32r\s+a10,.*(44 .*)
#               m0w
.*l32r\s+a12,.*(1c .*)
#               m0wp
.*l32r\s+a13,.*(fffffffe .*)
#               m0wh
.*l32r\s+a14,.*(fffffffe .*)
#...
\s+16fc:\s+R_XTENSA_SYM32\s+\.text\+0x220
#...
\s+1704:\s+R_XTENSA_FUNCDESC_VALUE\s+m2g
#...
\s+170c:\s+R_XTENSA_FUNCDESC_VALUE\s+m0w
#...
\s+1714:\s+R_XTENSA_SYM32\s+\.text\+0x230
#...
\s+171c:\s+R_XTENSA_SYM32\s+\.text\+0x200
#...
\s+1724:\s+R_XTENSA_SYM32\s+\.text\+0x210
#...
\s+172c:\s+R_XTENSA_SYM32\s+\.text\+0x240
#...
\s+1734:\s+R_XTENSA_SYM32\s+\.text\+0x250
#...
