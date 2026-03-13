.section .text
.globl _start
_start:
    movabs $_my_data,%rsi

inc %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
LB1:
cmpb $0,(%rsi)
jz LE1
dec %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
inc %rsi
decb (%rsi)
jmp LB1
LE1:
dec %rsi
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
inc %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
LB2:
cmpb $0,(%rsi)
jz LE2
dec %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
inc %rsi
decb (%rsi)
jmp LB2
LE2:
dec %rsi
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
incb (%rsi)
incb (%rsi)
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
LB3:
cmpb $0,(%rsi)
jz LE3
decb (%rsi)
jmp LB3
LE3:
inc %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
LB4:
cmpb $0,(%rsi)
jz LE4
dec %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
inc %rsi
decb (%rsi)
jmp LB4
LE4:
dec %rsi
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
inc %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
LB5:
cmpb $0,(%rsi)
jz LE5
dec %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
inc %rsi
decb (%rsi)
jmp LB5
LE5:
dec %rsi
decb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
incb (%rsi)
incb (%rsi)
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
decb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
LB6:
cmpb $0,(%rsi)
jz LE6
decb (%rsi)
jmp LB6
LE6:
inc %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
LB7:
cmpb $0,(%rsi)
jz LE7
dec %rsi
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
inc %rsi
decb (%rsi)
jmp LB7
LE7:
dec %rsi
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
LB8:
cmpb $0,(%rsi)
jz LE8
decb (%rsi)
jmp LB8
LE8:
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
incb (%rsi)
mov $4,%rax
mov $1,%rdi
mov $1,%rdx
syscall
mov     $1,%rax
xor     %rdi,%rdi
syscall
.section .bss
_my_data: .zero 65536


