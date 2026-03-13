divert(-1)dnl
dnl map.py.m4 -- Python target map for the lgbt transpiler
dnl
dnl Usage:
dnl   lgbt map.py.m4 header.py file.bf > out.py
dnl   python out.py
dnl
dnl Note: Python uses indentation for block structure, so ']' emits
dnl nothing -- _DEC_INDENT() alone closes the while block.
define(`BF_GT',    `_EMIT(`ptr += 1')')
define(`BF_LT',    `_EMIT(`ptr -= 1')')
define(`BF_PLUS',  `_EMIT(`tape[ptr] = (tape[ptr] + 1) & 0xFF')')
define(`BF_MINUS', `_EMIT(`tape[ptr] = (tape[ptr] - 1) & 0xFF')')
define(`BF_DOT',   `_EMIT(`sys.stdout.write(chr(tape[ptr]))')')
define(`BF_COMMA', `_EMIT(`tape[ptr] = ord(sys.stdin.read(1))')')
define(`BF_OPEN',  `_EMIT(`while tape[ptr]:')_INC_INDENT()')
define(`BF_CLOSE', `_DEC_INDENT()')
divert(0)dnl
