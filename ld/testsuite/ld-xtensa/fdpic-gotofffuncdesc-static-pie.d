#source: fdpic-gotofffuncdesc-m1.s
#source: fdpic-gotfuncdesc-m2.s
#as:
#ld: -pie -static --no-dynamic-linker
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries    m1gp
 14f0 00000000 00000000 00000000 00000420  .*
#     funcdesc m2g funcdesc      m1g
 .... 000014f0 00000454 000014f0 00000400  .*
#     funcdesc m1h funcdesc      m1l
 .... 000014f0 00000440 000014f0 00000450  .*
#     funcdesc
 .... 000014f0                             .*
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
\s+14fc:\s+R_XTENSA_SYM32\s+\.text\+0x220
#...
\s+1504:\s+R_XTENSA_SYM32\s+\.text\+0x254
#...
\s+150c:\s+R_XTENSA_SYM32\s+\.text\+0x200
#...
\s+1514:\s+R_XTENSA_SYM32\s+\.text\+0x240
#...
\s+151c:\s+R_XTENSA_SYM32\s+\.text\+0x250
#...
