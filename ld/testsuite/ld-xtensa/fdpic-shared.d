#source: fdpic-shared.s
#as:
#ld: -shared
#objdump: -dRs -j.got -j.data -j.text
#...
Contents of section .got:
 15b4 00000000 00000000 00000000 ........  .*
 .... ........ ........ ........ ........  .*
 .... ........ ........ ........ ........  .*
 .... 00000000 ........ ........ 0000052c  .*
 .... 000015b4 00001620                    .*
Contents of section .data:
 1600 12345678 00000000 000015f0 ........  .*
 .... 00001620 ........ ........ 23456789  .*
#...
.*l32r\s+a2,.*(30 .*)
.*l32r\s+a3,.*(3c .*)
#...
.*l32r\s+a5,.*(6c .*)
.*l32r\s+a6,.*(34 .*)
.*l32r\s+a7,.*(44 .*)
#...
0000052c\s+<m1f2>:
#...
\s+15e4:\s+R_XTENSA_FUNCDESC\s+m1f1
#...
\s+15e8:\s+R_XTENSA_GLOB_DAT\s+m1v1
#...
\s+15f0:\s+R_XTENSA_SYM32\s+.text\+0x12c
#...
\s+15f8:\s+R_XTENSA_SYM32\s+.data\+0x20
#...
