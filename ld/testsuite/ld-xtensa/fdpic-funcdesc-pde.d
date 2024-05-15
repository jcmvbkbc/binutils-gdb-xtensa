#source: fdpic-funcdesc-m1-dyn.s
#as:
#ld: --export-dynamic-symbol=*dyn -e0 tmpdir/fdpic-gotfuncdesc-m2.so
#objdump: -dRs -j.data -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries      m1gp
 401518 00000000 00000000 00000000 00400420  .*
#       funcdesc m1g funcdesc      m1h func
 ...... 00401518 00400400 00401518 00400440  .*
#       desc     m1l funcdesc
 ...... 00401518 00400450 00401518           .*
#...
Contents of section \.data:
#                m1g      m1gdyn   m2g
 401600 12345678 0040152c 00000000 00000000  .*
#       m1gp     m1gpdyn  m1h      m1l
 ...... 00401524 00000000 00401534 0040153c  .*
#       m0w      m0wp     m0wh
 ...... 00000000 00000000 00000000           .*
#...
\s+401608:\s+R_XTENSA_FUNCDESC\s+m1gdyn
#...
\s+40160c:\s+R_XTENSA_FUNCDESC\s+m2g
#...
\s+401614:\s+R_XTENSA_FUNCDESC\s+m1gpdyn
#...
\s+401620:\s+R_XTENSA_FUNCDESC\s+m0w
#...
