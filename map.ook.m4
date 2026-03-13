divert(-1)dnl
dnl map.ook.m4 -- Ook! target map for the lgbt transpiler
dnl
dnl Ook! is a BF-equivalent language using three tokens: Ook. Ook? Ook!
dnl Each BF instruction maps to a token pair.
dnl
dnl Usage:
dnl   lgbt map.ook.m4 file.bf > out.ook
define(`BF_GT',    `_EMIT(`Ook. Ook? ')')
define(`BF_LT',    `_EMIT(`Ook? Ook. ')')
define(`BF_PLUS',  `_EMIT(`Ook. Ook. ')')
define(`BF_MINUS', `_EMIT(`Ook! Ook! ')')
define(`BF_DOT',   `_EMIT(`Ook! Ook. ')')
define(`BF_COMMA', `_EMIT(`Ook. Ook! ')')
define(`BF_OPEN',  `_EMIT(`Ook! Ook? ')')
define(`BF_CLOSE', `_EMIT(`Ook? Ook! ')')
divert(0)dnl
