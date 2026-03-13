divert(-1)dnl
dnl map.amd64_linux.m4 -- x86_64 Linux (AT&T syntax) assembly map
dnl
dnl BF_OPEN(N) and BF_CLOSE(N) use the label number N for jump targets.
dnl Labels are at column 0; instructions have no added indentation.
dnl
dnl Linux x86_64 syscalls:  write(1,buf,1) rax=1 rdi=1  read(0,buf,1) rax=0 rdi=0
dnl S() expands to '$' (needed for AT&T-syntax immediates like $1, $0).
dnl
dnl Usage:
dnl   lgbt --label map.amd64_linux.m4 header.amd64_linux.s file.bf tailor.amd64_linux.s > out.s
dnl   as out.s -o out.o && ld out.o -o out && ./out
define(`BF_GT',    `_EMIT(`inc %rsi')')
define(`BF_LT',    `_EMIT(`dec %rsi')')
define(`BF_PLUS',  `_EMIT(`incb (%rsi)')')
define(`BF_MINUS', `_EMIT(`decb (%rsi)')')
define(`BF_DOT',   `_EMIT(`mov S()1,%rax')_EMIT(`mov S()1,%rdi')_EMIT(`mov S()1,%rdx')_EMIT(`syscall')')
define(`BF_COMMA', `_EMIT(`xor %rax,%rax')_EMIT(`xor %rdi,%rdi')_EMIT(`mov S()1,%rdx')_EMIT(`syscall')')
define(`BF_OPEN',  `_EMIT(`LB$1:')_EMIT(`cmpb S()0,(%rsi)')_EMIT(`jz LE$1')')
define(`BF_CLOSE', `_EMIT(`jmp LB$1')_EMIT(`LE$1:')')
divert(0)dnl
