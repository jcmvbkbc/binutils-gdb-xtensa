#source: fdpic-funcdesc-m1.s
#source: fdpic-funcdesc-m2.s
#as:
#ld: -static
#objdump: -ds -j.data -j.got -j.text
#...
Contents of section \.got:
#       Reserved ldso entries      m1gp
 40129c 00000000 00000000 00000000 00400220  .*
#       funcdesc m2g funcdesc      m1g func
 ...... 0040129c 00400254 0040129c 00400200  .*
#       desc     m1h funcdesc      m1l
 ...... 0040129c 00400240 0040129c 00400250  .*
#       funcdesc
 ...... 0040129c                             .*
#...
Contents of section \.data:
#                m1g      m2g      m1gp
 401300 12345678 004012b8 004012b0 004012a8  .*
#       m1h      m1l      m0w      m0wp
 ...... 004012c0 004012c8 00000000 00000000  .*
#       m0wh
 ...... 00000000                             .*
#...
