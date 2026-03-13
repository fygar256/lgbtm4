divert(-1)dnl
dnl ============================================================
dnl lgbt_core.m4  --  Brainfuck Transpiler Core (m4 version)
dnl
dnl Port of lgbt.py (by fygar256) to GNU m4.
dnl
dnl Public utilities for map file authors:
dnl   _EMIT(text)        output text with current indent + newline
dnl   _INC_INDENT()      increase indentation level
dnl   _DEC_INDENT()      decrease indentation level (floors at 0)
dnl   S()                expands to a literal '$' (needed in AT&T asm)
dnl
dnl Implementation note:
dnl   m4 evaluates ALL branches of ifelse() before choosing, so a
dnl   recursive _SPACES(n) causes a stack overflow. Instead, _INDENT_STR
dnl   is an explicit string; _INC/_DEC_INDENT append/remove 4 spaces.
dnl   The `' pair in _EMIT's body breaks the token boundary so m4 does
dnl   not try to read _INDENT_STR concatenated with $1 as one long name.
dnl ============================================================

dnl Dollar-sign helper: S()1 -> $1, S()0 -> $0, etc.
define(`S', `$')

dnl Indentation (string-based, no recursion)
define(`_INDENT_STR', `')
define(`_INC_INDENT', `define(`_INDENT_STR', _INDENT_STR    )')
define(`_DEC_INDENT',
    `ifelse(_INDENT_STR, `', `',
        `define(`_INDENT_STR', substr(_INDENT_STR, 4))')')

dnl _EMIT(text): emit <indent><text><newline>
define(`_EMIT', `_INDENT_STR`'$1
')

dnl ============================================================
dnl Default BF macros (pseudo-assembly). Map files override these.
dnl BF_OPEN(N)/BF_CLOSE(N) always get a matched label number N.
dnl Generic maps ignore $1; label/asm maps use it for jump targets.
dnl ============================================================
define(`BF_GT',    `_EMIT(`inc p')')
define(`BF_LT',    `_EMIT(`dec p')')
define(`BF_PLUS',  `_EMIT(`inc *p')')
define(`BF_MINUS', `_EMIT(`dec *p')')
define(`BF_DOT',   `_EMIT(`output')')
define(`BF_COMMA', `_EMIT(`input')')
define(`BF_OPEN',  `_EMIT(`while *p')_INC_INDENT()')
define(`BF_CLOSE', `_DEC_INDENT()_EMIT(`wend')')

divert(0)dnl
