#source: fdpic-funcdesc-m1-dyn.s
#as:
#ld: -pie --export-dynamic-symbol=*dyn -e0 tmpdir/fdpic-gotfuncdesc-m2.so
#objdump: -dRs -j.data -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m1gp
 15f0 00000000 00000000 00000000 00000520  .*
#     funcdesc m1g funcdesc      m1h func
 .... 000015f0 00000500 000015f0 00000540  .*
#     desc     m1l funcdesc
 .... 000015f0 00000550 000015f0           .*
#...
Contents of section \.data:
#              m1g      m1gdyn   m2g
 1700 12345678 00001604 00000000 00000000  .*
#     m1gp     m1gpdyn  m1h      m1l
 .... 000015fc 00000000 0000160c 00001614  .*
#     m0w      m0wp     m0wh
 .... 00000000 00000000 00000000           .*
#...
\s+1708:\s+R_XTENSA_FUNCDESC\s+m1gdyn
#...
\s+170c:\s+R_XTENSA_FUNCDESC\s+m2g
#...
\s+1714:\s+R_XTENSA_FUNCDESC\s+m1gpdyn
#...
\s+1720:\s+R_XTENSA_FUNCDESC\s+m0w
#...
