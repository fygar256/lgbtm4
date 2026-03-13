divert(-1)dnl
dnl map.ruby.m4 -- Ruby target map for the lgbt transpiler
dnl
dnl Usage:
dnl   lgbt map.ruby.m4 header.rb file.bf > out.rb
dnl   ruby out.rb
dnl
dnl Note: S() expands to a literal '$', needed for $stdin.
define(`BF_GT',    `_EMIT(`ptr += 1')')
define(`BF_LT',    `_EMIT(`ptr -= 1')')
define(`BF_PLUS',  `_EMIT(`tape[ptr] += 1')')
define(`BF_MINUS', `_EMIT(`tape[ptr] -= 1')')
define(`BF_DOT',   `_EMIT(`print tape[ptr].chr')')
define(`BF_COMMA', `_EMIT(`tape[ptr] = S()stdin.getbyte')')
define(`BF_OPEN',  `_EMIT(`while tape[ptr] != 0')_INC_INDENT()')
define(`BF_CLOSE', `_DEC_INDENT()_EMIT(`end')')
divert(0)dnl
