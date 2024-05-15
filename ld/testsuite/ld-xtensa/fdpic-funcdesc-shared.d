#source: fdpic-funcdesc-m1.s
#as:
#ld: -shared
#objdump: -dRs -j.data -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m1h
 14d8 00000000 00000000 00000000 00000440  .*
#     funcdesc m1l funcdesc
 .... 000014d8 00000450 000014d8           .*
#...
Contents of section \.data:
#              m1g      m2g      m1gp
 1500 12345678 00000000 00000000 00000000  .*
#     m1h      m1l      m0w      m0wp
 .... 000014e4 000014ec 00000000 00000000  .*
#     m0wh
 .... 00000000                             .*
#...
\s+1504:\s+R_XTENSA_FUNCDESC\s+m1g
#...
\s+1508:\s+R_XTENSA_FUNCDESC\s+m2g
#...
\s+150c:\s+R_XTENSA_FUNCDESC\s+m1gp
#...
\s+1518:\s+R_XTENSA_FUNCDESC\s+m0w
#...
