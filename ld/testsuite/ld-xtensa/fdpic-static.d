#source: fdpic-static-m1.s
#source: fdpic-static-m2.s
#as:
#ld: -static --no-dynamic-linker
#objdump: -ds -j.data -j.got -j.text
#...
Contents of section .got:
.* 00000000 00000000 00000000 ........  .*
.* ........ ........ 00000000 ........  .*
.* ........ ........ 00000000 ........  .*
#...
.*l32r.*a2, .*(24 .*)
.*l32r.*a3, .*(2c .*)
.*l32r.*a4, .*(14 .*)
.*l32r.*a5, .*(38 .*)
.*l32r.*a6, .*(4c .*)
#...
.*l32r.*a9, .*(0 .*)
.*l32r.*a11, .*(28 .*)
.*l32r.*a12, .*(18 .*)
#...
