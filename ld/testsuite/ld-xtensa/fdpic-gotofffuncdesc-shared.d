#source: fdpic-gotofffuncdesc-m1.s
#as:
#ld: -shared
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries    m1gp
 15d8 00000000 00000000 00000000 00000520  .*
#     funcdesc m2g funcdesc      m0w
 .... 000015d8 00000000 00000000 00000000  .*
#     funcdesc m1g funcdesc      m1h
 .... 00000000 00000000 00000000 00000540  .*
#     funcdesc      m1l funcdesc
 .... 000015d8 00000550 000015d8           .*
#              m1g
#...
.*l32r\s+a2,.*(24 .*)
#              m2g
.*l32r\s+a4,.*(14 .*)
#              m1gp
.*l32r\s+a5,.*(c .*)
#              m1h
.*l32r\s+a8,.*(2c .*)
#               m1l
.*l32r\s+a10,.*(34 .*)
#               m0w
.*l32r\s+a12,.*(1c .*)
#               m0wp
.*l32r\s+a13,.*(fffffffe .*)
#               m0wh
.*l32r\s+a14,.*(fffffffe .*)
#...
\s+15e4:\s+R_XTENSA_SYM32\s+\.text\+0x220
#...
\s+15ec:\s+R_XTENSA_FUNCDESC_VALUE\s+m2g
#...
\s+15f4:\s+R_XTENSA_FUNCDESC_VALUE\s+m0w
#...
\s+15fc:\s+R_XTENSA_FUNCDESC_VALUE\s+m1g
#...
\s+1604:\s+R_XTENSA_SYM32\s+\.text\+0x240
#...
\s+160c:\s+R_XTENSA_SYM32\s+\.text\+0x250
#...
