#source: fdpic-gotofffuncdesc-m1-dyn.s
#as:
#ld: --export-dynamic-symbol=*dyn -e0 tmpdir/fdpic-gotfuncdesc-m2.so
#objdump: -dRs -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries      m1gp
 401618 00000000 00000000 00000000 00400520  .*
#       funcdesc     m2g funcdesc  m0w
 ...... 00401618 00000000 00000000 00000000  .*
#       funcdesc m1gpdyn funcdesc  m1g
 ...... 00000000 00400530 00401618 00400500  .*
#       funcdesc m1gdyn funcdesc   m1h
 ...... 00401618 00400510 00401618 00400540  .*
#       funcdesc m1l funcdesc
 ...... 00401618 00400550 00401618           .*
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
\s+40162c:\s+R_XTENSA_FUNCDESC_VALUE\s+m2g
#...
\s+401634:\s+R_XTENSA_FUNCDESC_VALUE\s+m0w
#...
