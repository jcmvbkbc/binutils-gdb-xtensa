#source: fdpic-funcdesc-m1.s
#source: fdpic-funcdesc-m2.s
#as:
#ld: -pie -static --no-dynamic-linker
#objdump: -dRs -j.data -j.got -j.text
#...
Contents of section \.got:
#     Reserved ldso entries      m1gp
 13f0 00000000 00000000 00000000 00000320  .*
#     funcdesc m2g funcdesc      m1g func
 .... 000013f0 00000354 000013f0 00000300  .*
#     desc     m1h funcdesc      m1l
 .... 000013f0 00000340 000013f0 00000350  .*
#     funcdesc
 .... 000013f0                             .*
#...
Contents of section \.data:
#              m1g      m2g      m1gp
 1500 12345678 0000140c 00001404 000013fc  .*
#     m1h      m1l      m0w      m0wp
 .... 00001414 0000141c 00000000 00000000  .*
#     m0wh
 .... 00000000                             .*
#...
