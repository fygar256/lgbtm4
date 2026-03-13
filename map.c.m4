divert(-1)dnl
dnl map.c.m4 -- C target map for the lgbt transpiler
dnl
dnl Usage:
dnl   lgbt map.c.m4 header.c file.bf tailor.c > out.c
dnl   cc out.c && ./a.out
define(`BF_GT',    `_EMIT(`ptr++;')')
define(`BF_LT',    `_EMIT(`ptr--;')')
define(`BF_PLUS',  `_EMIT(`(*ptr)++;')')
define(`BF_MINUS', `_EMIT(`(*ptr)--;')')
define(`BF_DOT',   `_EMIT(`putchar(*ptr);')')
define(`BF_COMMA', `_EMIT(`*ptr=getchar();')')
define(`BF_OPEN',  `_EMIT(`while(*ptr){')_INC_INDENT()')
define(`BF_CLOSE', `_DEC_INDENT()_EMIT(`}')')
divert(0)dnl
