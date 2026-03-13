    .global _start

    .bss
    .align 4
tape:
    .skip 30000

    .text
_start:
    ldr x19, =tape

